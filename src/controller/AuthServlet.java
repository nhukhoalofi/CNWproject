package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;
import model.bean.Account;
import model.bo.AuthBO;
import model.bo.BusinessException;

@WebServlet(name = "AuthServlet", urlPatterns = {"/login", "/register", "/logout"})
public final class AuthServlet extends MvcServlet {
    private final AuthBO auth = new AuthBO();

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        switch (request.getServletPath()) {
            case "/login" -> WebSupport.view(request, response, "login");
            case "/register" -> WebSupport.view(request, response, "register");
            default -> methodNotAllowed(request, response, "POST");
        }
    }

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException {
        if ("/logout".equals(request.getServletPath())) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            WebSupport.redirect(request, response, "/");
            return;
        }

        boolean registration = "/register".equals(request.getServletPath());
        String name = WebSupport.field(request, "name");
        String email = WebSupport.field(request, "email");
        String password = request.getParameter("password");
        try {
            if (registration) {
                auth.register(name, email, password, request.getParameter("confirmPassword"));
                WebSupport.flash(request, "Tạo tài khoản thành công. Bạn có thể đăng nhập.");
                WebSupport.redirect(request, response, "/login");
            } else {
                Account account = auth.login(email, password);
                WebSupport.signIn(request, account);
                WebSupport.flash(request, "Đăng nhập thành công.");
                WebSupport.redirect(request, response, "/");
            }
        } catch (BusinessException ex) {
            response.setStatus(ex.getStatus());
            request.setAttribute("error", ex.getMessage());
            request.setAttribute("form", Map.of("name", name, "email", email));
            WebSupport.view(request, response, registration ? "register" : "login");
        }
    }
}
