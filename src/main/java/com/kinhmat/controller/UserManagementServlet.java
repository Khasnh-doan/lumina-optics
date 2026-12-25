package com.kinhmat.controller;
import com.kinhmat.dao.UserDAO;
import com.kinhmat.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/users")
public class UserManagementServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        UserDAO dao = new UserDAO();
        String action = q.getParameter("action");

        if("view".equals(action)){
            User u = dao.findById(Integer.parseInt(q.getParameter("id")));
            q.setAttribute("user", u);
            q.getRequestDispatcher("/views/admin/user-detail.jsp").forward(q,r);

        } else if("toggle".equals(action)){
            User u = dao.findById(Integer.parseInt(q.getParameter("id")));
            if(u != null && !u.isAdmin()){           // không khóa admin
                dao.updateStatus(u.getId(), u.getStatus()==1 ? 0 : 1);
            }
            r.sendRedirect("users?toast=updated");

        } else if("resetpw".equals(action)){
            int id = Integer.parseInt(q.getParameter("id"));
            dao.changePassword(id, "123456");        // reset về mặc định
            r.sendRedirect("users?toast=resetpw");

        } else {
            q.setAttribute("users", dao.findAll());
            q.setAttribute("totalAll",      dao.countAll());
            q.setAttribute("totalAdmin",    dao.countWhere("admin"));
            q.setAttribute("totalCustomer", dao.countWhere("customer"));
            q.getRequestDispatcher("/views/admin/user-list.jsp").forward(q,r);
        }
    }
}
