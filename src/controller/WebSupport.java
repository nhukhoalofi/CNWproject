package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import model.bean.Account;
import model.bo.BusinessException;

final class WebSupport {
    static final String ACCOUNT = "currentUser";
    static final String CSRF_TOKEN = "csrfToken";
    static final String FLASH = "flashSuccess";

    private WebSupport() {
    }

    static void view(HttpServletRequest request, HttpServletResponse response, String page)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/" + page + ".jsp").forward(request, response);
    }

    static void error(HttpServletRequest request, HttpServletResponse response, int status, String message)
            throws ServletException, IOException {
        response.setStatus(status);
        request.setAttribute("status", status);
        request.setAttribute("error", message);
        view(request, response, "error");
    }

    static void redirect(HttpServletRequest request, HttpServletResponse response, String route) {
        response.setStatus(HttpServletResponse.SC_SEE_OTHER);
        response.setHeader("Location", request.getContextPath() + route);
    }

    static void flash(HttpServletRequest request, String message) {
        request.getSession().setAttribute(FLASH, message);
    }

    static Account currentUser(HttpServletRequest request) {
        return (Account) request.getAttribute(ACCOUNT);
    }

    static int positiveId(String value, String errorMessage) throws BusinessException {
        if (value != null) {
            try {
                int id = Integer.parseInt(value);
                if (id > 0) {
                    return id;
                }
            } catch (NumberFormatException ex) {
                // The same validation message applies to a malformed or out-of-range identifier.
            }
        }
        throw new BusinessException(HttpServletResponse.SC_BAD_REQUEST, errorMessage);
    }

    static Integer selectedDepartment(HttpServletRequest request) throws BusinessException {
        String department = request.getParameter("department");
        if (department == null || department.isBlank()) {
            return null;
        }
        return positiveId(department, "Bộ lọc khoa không hợp lệ.");
    }

    static String field(HttpServletRequest request, String name) {
        String value = request.getParameter(name);
        return value == null ? "" : value;
    }

    static void signIn(HttpServletRequest request, Account account) {
        HttpSession session = request.getSession();
        request.changeSessionId();
        session.setAttribute(CSRF_TOKEN, PortalFilter.newToken());
        session.setAttribute(ACCOUNT, account);
    }
}
