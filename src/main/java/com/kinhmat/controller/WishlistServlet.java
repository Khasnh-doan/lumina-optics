package com.kinhmat.controller;

import com.kinhmat.dao.WishlistDAO;
import com.kinhmat.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/wishlist")
public class WishlistServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        User u = (User) q.getSession().getAttribute("loginUser");
        if (u == null) {
            r.sendRedirect(q.getContextPath() + "/login");
            return;
        }
        
        WishlistDAO dao = new WishlistDAO();
        String action = q.getParameter("action");
        if ("toggle".equals(action)) {
            int productId = Integer.parseInt(q.getParameter("id"));
            if (dao.isLiked(u.getId(), productId)) {
                dao.remove(u.getId(), productId);
            } else {
                dao.add(u.getId(), productId);
            }
            // Return to previous page or wishlist
            String referer = q.getHeader("referer");
            r.sendRedirect(referer != null ? referer : "wishlist");
        } else {
            q.setAttribute("wishlists", dao.findByCustomer(u.getId()));
            q.getRequestDispatcher("/views/user/wishlist.jsp").forward(q, r);
        }
    }
}
