package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import model.bo.BusinessException;

abstract class MvcServlet extends HttpServlet {
    @FunctionalInterface
    private interface Handler {
        void handle(HttpServletRequest request, HttpServletResponse response)
                throws IOException, ServletException, SQLException, BusinessException;
    }

    @Override
    protected final void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        handle(this::get, request, response);
    }

    @Override
    protected final void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        handle(this::post, request, response);
    }

    private void handle(Handler handler, HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        try {
            handler.handle(request, response);
        } catch (BusinessException ex) {
            WebSupport.error(request, response, ex.getStatus(), ex.getMessage());
        } catch (SQLException ex) {
            log("Lỗi truy cập cơ sở dữ liệu tại " + request.getServletPath(), ex);
            WebSupport.error(request, response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Hệ thống tạm thời không thể xử lý yêu cầu. Vui lòng thử lại sau.");
        }
    }

    protected void get(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException, BusinessException {
        methodNotAllowed(request, response, "POST");
    }

    protected void post(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException, SQLException, BusinessException {
        methodNotAllowed(request, response, "GET, HEAD");
    }

    protected final void methodNotAllowed(HttpServletRequest request, HttpServletResponse response, String allow)
            throws IOException, ServletException {
        response.setHeader("Allow", allow);
        WebSupport.error(request, response, HttpServletResponse.SC_METHOD_NOT_ALLOWED,
                "Phương thức gửi yêu cầu không được hỗ trợ tại địa chỉ này.");
    }
}
