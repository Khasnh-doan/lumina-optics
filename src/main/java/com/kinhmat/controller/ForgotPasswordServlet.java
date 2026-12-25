package com.kinhmat.controller;

import com.kinhmat.dao.UserDAO;
import com.kinhmat.model.User;
import com.kinhmat.util.EmailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Random;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/common/forgot-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        User user = userDAO.findByEmail(email);

        if (user == null) {
            request.setAttribute("error", "Email chưa được đăng ký trong hệ thống!");
            request.getRequestDispatcher("/views/common/forgot-password.jsp").forward(request, response);
            return;
        }

        // Thay bằng mã OTP mặc định để dễ test
        String otp = "123456";

        // Gửi email
        String subject = "Lumina Optics - Mã xác nhận Quên mật khẩu";
        String content = "<p>Xin chào <b>" + user.getFullName() + "</b>,</p>"
                + "<p>Bạn vừa yêu cầu khôi phục mật khẩu. Mã OTP của bạn là: <h2 style='color:red'>" + otp + "</h2></p>"
                + "<p>Mã này có hiệu lực trong phiên làm việc hiện tại. Vui lòng không chia sẻ mã này với bất kỳ ai.</p>"
                + "<br/><p>Trân trọng,<br/>Đội ngũ Lumina Optics</p>";

        boolean emailSent = EmailUtil.sendEmail(email, subject, content);

        if (emailSent) {
            HttpSession session = request.getSession();
            session.setAttribute("resetOtp", otp);
            session.setAttribute("resetEmail", email);
            session.setAttribute("resetUserId", user.getId());

            response.sendRedirect(request.getContextPath() + "/verify-otp");
        } else {
            request.setAttribute("error", "Có lỗi xảy ra khi gửi email, vui lòng thử lại sau.");
            request.getRequestDispatcher("/views/common/forgot-password.jsp").forward(request, response);
        }
    }
}
