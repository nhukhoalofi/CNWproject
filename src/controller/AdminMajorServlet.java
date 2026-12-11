package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.Map;
import model.bean.Major;
import model.bean.MajorInput;
import model.bo.BusinessException;
import model.bo.CatalogBO;
import model.bo.MajorAdminBO;

@WebServlet(name = "AdminMajorServlet", urlPatterns = {"/admin/majors", "/admin/majors/new", "/admin/majors/edit",
        "/admin/majors/create", "/admin/majors/update", "/admin/majors/delete"})
public final class AdminMajorServlet extends MvcServlet {
    private static final String ADMIN_LIST = "/admin/majors";
    private final CatalogBO catalog = new CatalogBO();
    private final MajorAdminBO admin = new MajorAdminBO();

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException, BusinessException {
        switch (request.getServletPath()) {
            case ADMIN_LIST -> {
                PublicServlet.loadCatalog(request, catalog);
                WebSupport.view(request, response, "admin-majors");
            }
            case "/admin/majors/new" -> form(request, response, Map.of(), false);
            case "/admin/majors/edit" -> {
                Major major = catalog.major(majorId(request));
                form(request, response, Map.of(
                        "id", major.id(),
                        "code", major.code(),
                        "name", major.name(),
                        "departmentId", major.department().id(),
                        "description", major.summary(),
                        "curriculum", major.curriculum(),
                        "knowledge", major.knowledge(),
                        "careers", major.career(),
                        "featured", major.featured()), true);
            }
            default -> methodNotAllowed(request, response, "POST");
        }
    }

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException, BusinessException {
        switch (request.getServletPath()) {
            case "/admin/majors/create" -> save(request, response, false);
            case "/admin/majors/update" -> save(request, response, true);
            case "/admin/majors/delete" -> {
                admin.delete(majorId(request));
                WebSupport.flash(request, "Đã xóa ngành đào tạo.");
                WebSupport.redirect(request, response, ADMIN_LIST);
            }
            default -> methodNotAllowed(request, response, "GET, HEAD");
        }
    }

    private void save(HttpServletRequest request, HttpServletResponse response, boolean editing)
            throws IOException, ServletException, SQLException, BusinessException {
        Integer id = editing ? majorId(request) : null;
        String code = WebSupport.field(request, "code");
        String name = WebSupport.field(request, "name");
        String department = WebSupport.field(request, "departmentId");
        String description = WebSupport.field(request, "description");
        String curriculum = WebSupport.field(request, "curriculum");
        String knowledge = WebSupport.field(request, "knowledge");
        String careers = WebSupport.field(request, "careers");
        boolean featured = "true".equals(request.getParameter("featured"));
        try {
            int departmentId = WebSupport.positiveId(department, "Vui lòng chọn khoa phụ trách.");
            MajorInput input = new MajorInput(code, name, departmentId, description, curriculum, knowledge,
                    careers, featured);
            if (editing) {
                admin.update(id, input);
                WebSupport.flash(request, "Đã cập nhật ngành đào tạo.");
            } else {
                admin.create(input);
                WebSupport.flash(request, "Đã thêm ngành đào tạo.");
            }
            WebSupport.redirect(request, response, ADMIN_LIST);
        } catch (BusinessException ex) {
            if (ex.getStatus() == HttpServletResponse.SC_NOT_FOUND) {
                throw ex;
            }
            response.setStatus(ex.getStatus());
            request.setAttribute("error", ex.getMessage());
            Map<String, Object> values = new HashMap<>(Map.of(
                    "code", code, "name", name, "departmentId", department, "description", description,
                    "curriculum", curriculum, "knowledge", knowledge, "careers", careers, "featured", featured));
            values.put("id", id);
            form(request, response, values, editing);
        }
    }

    private void form(HttpServletRequest request, HttpServletResponse response, Map<String, ?> values, boolean editing)
            throws IOException, ServletException, SQLException {
        request.setAttribute("editing", editing);
        request.setAttribute("form", values);
        request.setAttribute("departments", catalog.departments());
        WebSupport.view(request, response, "admin-major-form");
    }

    private int majorId(HttpServletRequest request) throws BusinessException {
        return WebSupport.positiveId(request.getParameter("id"), "Mã định danh ngành không hợp lệ.");
    }
}
