package com.kinhmat.controller;

import com.kinhmat.dao.ReviewDAO;
import com.kinhmat.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/reviews")
public class AdminReviewServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        // Admin guard
        User u = (User) q.getSession().getAttribute("loginUser");
        if (u == null || !"admin".equals(u.getRole())) {
            r.sendRedirect(q.getContextPath() + "/login");
            return;
        }
        List<com.kinhmat.model.Review> reviews = new ReviewDAO().getAll();
        q.setAttribute("reviews", reviews);
        q.setAttribute("pageTitle", "Quản lý đánh giá");
        q.setAttribute("pageIcon", "fa-regular fa-star");
        q.getRequestDispatcher("/views/admin/reviews.jsp").forward(q, r);
    }

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        User u = (User) q.getSession().getAttribute("loginUser");
        if (u == null || !"admin".equals(u.getRole())) {
            r.sendRedirect(q.getContextPath() + "/login");
            return;
        }
        String action = q.getParameter("action");
        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(q.getParameter("id"));
                new ReviewDAO().delete(id);
            } catch (NumberFormatException ignored) {
            }
        }
        r.sendRedirect(q.getContextPath() + "/admin/reviews?toast=deleted");
    }
}
