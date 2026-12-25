package com.kinhmat.controller;
import com.kinhmat.dao.UserDAO;
import com.kinhmat.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        q.getRequestDispatcher("/views/common/register.jsp").forward(q,r);
    }
    @Override protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        q.setCharacterEncoding("UTF-8");
        String username=q.getParameter("username"), password=q.getParameter("password"),
               fullName=q.getParameter("fullName"), email=q.getParameter("email"),
               phone=q.getParameter("phone");
        UserDAO dao=new UserDAO();
        if(dao.existsUsername(username)){
            q.setAttribute("error","Tên đăng nhập đã tồn tại!"); q.setAttribute("old",q.getParameterMap());
            q.getRequestDispatcher("/views/common/register.jsp").forward(q,r); return;
        }
        User u=new User(); u.setUsername(username); u.setPassword(password);
        u.setFullName(fullName); u.setEmail(email); u.setPhone(phone);
        if(dao.register(u)) r.sendRedirect(q.getContextPath()+"/login?msg=registered");
        else{ q.setAttribute("error","Đăng ký thất bại!"); q.getRequestDispatcher("/views/common/register.jsp").forward(q,r); }
    }
}
