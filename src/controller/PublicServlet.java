package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import model.bean.Account;
import model.bo.BusinessException;
import model.bo.CatalogBO;
import model.bo.FavoriteBO;
import model.bo.NewsBO;

@WebServlet(name = "PublicServlet", urlPatterns = {"", "/about", "/about/history", "/about/mission",
        "/about/accreditation", "/departments", "/majors", "/major", "/students/union", "/students/clubs",
        "/students/activities", "/facilities", "/facilities/map", "/facilities/gallery", "/facilities/library",
        "/facilities/labs", "/contact", "/news", "/news/article"})
public final class PublicServlet extends MvcServlet {
    private final CatalogBO catalog = new CatalogBO();
    private final FavoriteBO favorites = new FavoriteBO();
    private final NewsBO news = new NewsBO();

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException, BusinessException {
        String page = switch (request.getServletPath()) {
            case "/about" -> "about";
            case "/about/history" -> "about-history";
            case "/about/mission" -> "about-mission";
            case "/about/accreditation" -> "about-accreditation";
            case "/contact" -> "contact";
            case "/students/union" -> "student-union";
            case "/students/clubs" -> "student-clubs";
            case "/students/activities" -> "student-activities";
            case "/facilities" -> "facilities";
            case "/facilities/map" -> "facilities-map";
            case "/facilities/gallery" -> "facilities-gallery";
            case "/facilities/library" -> "facilities-library";
            case "/facilities/labs" -> "facilities-labs";
            case "/news" -> {
                request.setAttribute("newsArticles", news.articles(Integer.MAX_VALUE));
                yield "news";
            }
            case "/news/article" -> {
                request.setAttribute("newsArticle", news.article(request.getParameter("slug")));
                yield "news-article";
            }
            case "/departments" -> {
                request.setAttribute("departments", catalog.departments());
                request.setAttribute("departmentWebsites", catalog.departmentWebsites());
                yield "departments";
            }
            case "/majors" -> {
                loadCatalog(request, catalog);
                request.setAttribute("latestAdmissionScores", catalog.latestAdmissionScores());
                yield "majors";
            }
            case "/major" -> {
                int id = WebSupport.positiveId(request.getParameter("id"), "Mã định danh ngành không hợp lệ.");
                request.setAttribute("major", catalog.major(id));
                loadCurricula(request, id);
                request.setAttribute("admissionScores", catalog.latestAdmissionScores().getOrDefault(id, List.of()));
                Account account = WebSupport.currentUser(request);
                request.setAttribute("saved", account != null && favorites.contains(account.id(), id));
                yield "major";
            }
            default -> {
                request.setAttribute("majors", catalog.featuredMajors());
                request.setAttribute("newsArticles", news.articles(3));
                yield "home";
            }
        };
        request.setAttribute("sectionPage", page);
        WebSupport.view(request, response, page);
    }

    private void loadCurricula(HttpServletRequest request, int majorId) throws SQLException, BusinessException {
        var cohorts = catalog.curriculumCohorts(majorId);
        request.setAttribute("curriculumCohorts", cohorts);
        String requestedCohort = request.getParameter("cohort");
        Integer selectedCohort;
        if (requestedCohort == null || requestedCohort.isBlank()) {
            selectedCohort = cohorts.stream().filter(year -> year <= 2023).findFirst()
                    .orElse(cohorts.isEmpty() ? null : cohorts.get(0));
        } else {
            selectedCohort = WebSupport.positiveId(requestedCohort, "Khóa đào tạo không hợp lệ.");
            if (!cohorts.contains(selectedCohort)) {
                throw new BusinessException(HttpServletResponse.SC_NOT_FOUND, "Chưa có khung đầy đủ cho khóa này.");
            }
        }
        if (selectedCohort != null) {
            request.setAttribute("selectedCohort", selectedCohort);
            request.setAttribute("curricula", catalog.curricula(majorId, selectedCohort));
        }
    }

    static void loadCatalog(HttpServletRequest request, CatalogBO catalog) throws SQLException, BusinessException {
        String keyword = WebSupport.field(request, "q").strip();
        Integer departmentId = WebSupport.selectedDepartment(request);
        request.setAttribute("q", keyword);
        request.setAttribute("departmentId", departmentId);
        request.setAttribute("majors", catalog.majors(keyword, departmentId));
        request.setAttribute("departments", catalog.departments());
    }
}
