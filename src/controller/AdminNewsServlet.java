package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.bean.NewsEntry;
import model.bean.NewsInput;
import model.bo.BusinessException;
import model.bo.NewsBO;

@WebServlet(name = "AdminNewsServlet", urlPatterns = {"/admin/news", "/admin/news/new", "/admin/news/edit",
        "/admin/news/create", "/admin/news/update", "/admin/news/publish", "/admin/news/unpublish"})
public final class AdminNewsServlet extends MvcServlet {
    private static final NewsInput EMPTY = new NewsInput("", "", "", "", "", "", "");
    private final NewsBO news = new NewsBO();
    private List<String> images;

    @Override
    public void init() {
        var paths = new ArrayList<String>();
        collectImages("/assets/images/", paths);
        images = paths.stream().sorted().toList();
    }

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException, BusinessException {
        switch (request.getServletPath()) {
            case "/admin/news" -> {
                String keyword = WebSupport.field(request, "q").strip();
                String status = WebSupport.field(request, "status").strip();
                request.setAttribute("q", keyword);
                request.setAttribute("statusFilter", status);
                request.setAttribute("newsEntries", news.search(keyword, status));
                WebSupport.view(request, response, "admin-news");
            }
            case "/admin/news/new" -> form(request, response, null, "", EMPTY);
            case "/admin/news/edit" -> {
                NewsEntry entry = news.entry(id(request));
                form(request, response, entry, entry.slug(), entry.input());
            }
            default -> methodNotAllowed(request, response, "POST");
        }
    }

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException, BusinessException {
        switch (request.getServletPath()) {
            case "/admin/news/create" -> save(request, response, false);
            case "/admin/news/update" -> save(request, response, true);
            case "/admin/news/publish" -> setPublished(request, response, true);
            case "/admin/news/unpublish" -> setPublished(request, response, false);
            default -> methodNotAllowed(request, response, "GET, HEAD");
        }
    }

    private void save(HttpServletRequest request, HttpServletResponse response, boolean editing)
            throws ServletException, IOException, SQLException, BusinessException {
        NewsEntry entry = editing ? news.entry(id(request)) : null;
        String slug = editing ? entry.slug() : WebSupport.field(request, "slug").strip();
        NewsInput input = new NewsInput(WebSupport.field(request, "title"), WebSupport.field(request, "category"),
                WebSupport.field(request, "summary"), WebSupport.field(request, "image"),
                WebSupport.field(request, "imageAlt"), WebSupport.field(request, "source"),
                WebSupport.field(request, "body"));
        int version = editing ? version(request) : 0;
        if (editing && version != entry.version()) {
            throw new BusinessException(409, "Bài viết đã thay đổi. Hãy mở lại bài viết rồi thử lại.");
        }
        int savedId;
        try {
            if (editing) {
                news.update(entry.id(), version, input, images);
                savedId = entry.id();
            } else {
                savedId = news.create(slug, input, images);
            }
        } catch (BusinessException ex) {
            if (editing && ex.getStatus() != 400) {
                throw ex;
            }
            response.setStatus(ex.getStatus());
            request.setAttribute("error", ex.getMessage());
            form(request, response, entry, slug, input);
            return;
        }
        WebSupport.flash(request, editing ? "Đã cập nhật bài viết." : "Đã lưu bản nháp.");
        redirectToEdit(request, response, savedId);
    }

    private void setPublished(HttpServletRequest request, HttpServletResponse response, boolean published)
            throws SQLException, BusinessException {
        int id = id(request);
        news.setPublished(id, version(request), published);
        WebSupport.flash(request, published ? "Đã công khai bài viết." : "Đã ẩn bài viết.");
        redirectToEdit(request, response, id);
    }

    private void form(HttpServletRequest request, HttpServletResponse response, NewsEntry entry,
            String slug, NewsInput input) throws ServletException, IOException {
        request.setAttribute("entry", entry);
        request.setAttribute("slug", slug);
        request.setAttribute("form", input);
        request.setAttribute("newsImages", images);
        WebSupport.view(request, response, "admin-news-form");
    }

    private void collectImages(String directory, List<String> images) {
        var resources = getServletContext().getResourcePaths(directory);
        if (resources != null) {
            for (String resource : resources) {
                if (resource.endsWith("/")) {
                    collectImages(resource, images);
                } else if (NewsBO.validImagePath(resource)) {
                    images.add(resource);
                }
            }
        }
    }

    private static int id(HttpServletRequest request) throws BusinessException {
        return WebSupport.positiveId(request.getParameter("id"), "Mã bài viết không hợp lệ.");
    }

    private static int version(HttpServletRequest request) throws BusinessException {
        return WebSupport.positiveId(request.getParameter("version"), "Phiên bản bài viết không hợp lệ.");
    }

    private static void redirectToEdit(HttpServletRequest request, HttpServletResponse response, int id) {
        WebSupport.redirect(request, response, "/admin/news/edit?id=" + id);
    }
}
