package com.kinhmat.controller;

import com.kinhmat.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Boolean verified = (Boolean) session.getAttribute("otpVerified");

        if (verified == null || !verified) {
            response.sendRedirect(request.getContextPath() + "/forgot-password");
            return;
        }

        request.getRequestDispatcher("/views/common/reset-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Boolean verified = (Boolean) session.getAttribute("otpVerified");

        if (verified == null || !verified) {
            response.sendRedirect(request.getContextPath() + "/forgot-password");
            return;
        }

        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
            request.getRequestDispatcher("/views/common/reset-password.jsp").forward(request, response);
            return;
        }

        Integer userId = (Integer) session.getAttribute("resetUserId");
        if (userId != null) {
            // Cập nhật đổi mật khẩu
            boolean success = userDAO.changePassword(userId, newPassword);
            if (success) {
                // Xóa session
                session.removeAttribute("resetOtp");
                session.removeAttribute("resetEmail");
                session.removeAttribute("resetUserId");
                session.removeAttribute("otpVerified");

                // Chuyển về trang đăng nhập với thông báo
                session.setAttribute("successMessage",
                        "Mật khẩu đã được thiết lập lại thành công. Vui lòng đăng nhập!");
                response.sendRedirect(request.getContextPath() + "/login");
            } else {
                request.setAttribute("error", "Có lỗi khi lưu mật khẩu, vui lòng thử lại!");
                request.getRequestDispatcher("/views/common/reset-password.jsp").forward(request, response);
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/forgot-password");
        }
    }
}
