package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import model.bo.BusinessException;
import model.bo.FavoriteBO;

@WebServlet(name = "FavoriteServlet", urlPatterns = "/favorites")
public final class FavoriteServlet extends MvcServlet {
    private final FavoriteBO favorites = new FavoriteBO();

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException {
        int accountId = WebSupport.currentUser(request).id();
        request.setAttribute("majors", favorites.list(accountId));
        WebSupport.view(request, response, "favorites");
    }

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException, BusinessException {
        int accountId = WebSupport.currentUser(request).id();
        int majorId = WebSupport.positiveId(request.getParameter("majorId"), "Mã định danh ngành không hợp lệ.");
        switch (WebSupport.field(request, "action")) {
            case "add" -> {
                favorites.save(accountId, majorId);
                WebSupport.flash(request, "Đã lưu ngành vào danh sách quan tâm.");
            }
            case "remove" -> {
                favorites.remove(accountId, majorId);
                WebSupport.flash(request, "Đã bỏ lưu ngành khỏi danh sách quan tâm.");
            }
            default -> throw new BusinessException(HttpServletResponse.SC_BAD_REQUEST,
                    "Thao tác với ngành quan tâm không hợp lệ.");
        }

        String destination = switch (WebSupport.field(request, "source")) {
            case "detail" -> "/major?id=" + majorId;
            case "list" -> "/majors";
            default -> "/favorites";
        };
        WebSupport.redirect(request, response, destination);
    }
}
