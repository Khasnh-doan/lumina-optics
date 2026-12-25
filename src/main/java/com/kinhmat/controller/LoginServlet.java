package com.kinhmat.controller;
import com.kinhmat.dao.UserDAO;
import com.kinhmat.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        HttpSession s=q.getSession(false);
        if(s!=null&&s.getAttribute("loginUser")!=null){
            User u=(User)s.getAttribute("loginUser");
            r.sendRedirect(q.getContextPath()+(u.isAdmin()?"/admin/dashboard":"/shop"));
            return;
        }
        q.getRequestDispatcher("/views/common/login.jsp").forward(q,r);
    }
    @Override protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        q.setCharacterEncoding("UTF-8");
        User u=new UserDAO().login(q.getParameter("username"),q.getParameter("password"));
        if(u!=null){
            HttpSession s=q.getSession(); s.setAttribute("loginUser",u); s.setMaxInactiveInterval(1800);
            r.sendRedirect(q.getContextPath()+(u.isAdmin()?"/admin/dashboard":"/shop"));
        }else{
            q.setAttribute("error","Tên đăng nhập hoặc mật khẩu không đúng!");
            q.getRequestDispatcher("/views/common/login.jsp").forward(q,r);
        }
    }
}
