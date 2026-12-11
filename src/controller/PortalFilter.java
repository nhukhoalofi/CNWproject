package controller;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.HexFormat;
import model.bean.Account;

@WebFilter("/*")
public final class PortalFilter implements Filter {
    private static final SecureRandom RANDOM = new SecureRandom();

    @Override
    public void doFilter(ServletRequest incoming, ServletResponse outgoing, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) incoming;
        HttpServletResponse response = (HttpServletResponse) outgoing;
        request.setCharacterEncoding(StandardCharsets.UTF_8.name());
        response.setCharacterEncoding(StandardCharsets.UTF_8.name());
        response.setHeader("X-Content-Type-Options", "nosniff");
        response.setHeader("X-Frame-Options", "DENY");
        response.setHeader("Referrer-Policy", "strict-origin-when-cross-origin");
        response.setHeader("Content-Security-Policy",
                "default-src 'self'; object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'self'");

        String servletName = request.getHttpServletMapping().getServletName();
        switch (servletName) {
            case "PublicServlet", "AuthServlet", "FavoriteServlet", "AdminMajorServlet", "AdminNewsServlet" -> {
                if (prepare(request, response, servletName)) {
                    chain.doFilter(request, response);
                }
            }
            default -> chain.doFilter(request, response);
        }
    }

    private boolean prepare(HttpServletRequest request, HttpServletResponse response, String servletName)
            throws ServletException, IOException {
        response.setHeader("Cache-Control", "no-store");
        HttpSession session = request.getSession(false);
        Account account = session == null ? null : (Account) session.getAttribute(WebSupport.ACCOUNT);
        String token = session == null ? null : (String) session.getAttribute(WebSupport.CSRF_TOKEN);
        request.setAttribute(WebSupport.ACCOUNT, account);
        request.setAttribute(WebSupport.CSRF_TOKEN, token);

        String route = request.getServletPath();
        boolean isGet = "GET".equals(request.getMethod()) || "HEAD".equals(request.getMethod());
        boolean authPage = "/login".equals(route) || "/register".equals(route);
        boolean adminPage = "AdminMajorServlet".equals(servletName) || "AdminNewsServlet".equals(servletName);
        boolean accountRequired = adminPage || "FavoriteServlet".equals(servletName) || "/logout".equals(route);

        if (accountRequired && account == null) {
            if (isGet && !"/logout".equals(route)) {
                WebSupport.redirect(request, response, "/login");
            } else {
                WebSupport.error(request, response, HttpServletResponse.SC_FORBIDDEN,
                        "Bạn cần đăng nhập để thực hiện thao tác này.");
            }
            return false;
        }
        if (adminPage && !account.isAdmin()) {
            WebSupport.error(request, response, HttpServletResponse.SC_FORBIDDEN,
                    "Chỉ quản trị viên mới có quyền truy cập chức năng này.");
            return false;
        }
        if (authPage && account != null) {
            WebSupport.redirect(request, response, "/");
            return false;
        }
        if ("POST".equals(request.getMethod()) && !validToken(token, request.getParameter(WebSupport.CSRF_TOKEN))) {
            WebSupport.error(request, response, HttpServletResponse.SC_FORBIDDEN,
                    "Phiên gửi biểu mẫu không hợp lệ hoặc đã hết hạn. Hãy tải lại trang và thử lại.");
            return false;
        }

        if (isGet && token == null && (authPage || account != null)) {
            session = request.getSession();
            synchronized (session) {
                token = (String) session.getAttribute(WebSupport.CSRF_TOKEN);
                if (token == null) {
                    token = newToken();
                    session.setAttribute(WebSupport.CSRF_TOKEN, token);
                }
            }
            request.setAttribute(WebSupport.CSRF_TOKEN, token);
        }
        if (session != null && "GET".equals(request.getMethod())) {
            synchronized (session) {
                request.setAttribute("success", session.getAttribute(WebSupport.FLASH));
                session.removeAttribute(WebSupport.FLASH);
            }
        }
        return true;
    }

    static String newToken() {
        byte[] bytes = new byte[32];
        RANDOM.nextBytes(bytes);
        return HexFormat.of().formatHex(bytes);
    }

    private boolean validToken(String token, String submitted) {
        return token != null && submitted != null && submitted.length() == token.length()
                && MessageDigest.isEqual(token.getBytes(StandardCharsets.US_ASCII),
                        submitted.getBytes(StandardCharsets.UTF_8));
    }
}
