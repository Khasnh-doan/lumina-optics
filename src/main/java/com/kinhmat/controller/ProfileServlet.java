package com.kinhmat.controller;

import com.kinhmat.dao.UserDAO;
import com.kinhmat.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        HttpSession session = q.getSession(false);
        if (session == null || session.getAttribute("loginUser") == null) {
            r.sendRedirect(q.getContextPath() + "/login");
            return;
        }

        User loginUser = (User) session.getAttribute("loginUser");
        String filter = q.getParameter("filter");
        String action = q.getParameter("action");

        // Handle cancel order action
        if ("cancel".equals(action)) {
            String orderId = q.getParameter("id");
            if (orderId != null) {
                try {
                    com.kinhmat.dao.OrderDAO oDao = new com.kinhmat.dao.OrderDAO();
                    oDao.cancelOrder(Integer.parseInt(orderId));
                    r.sendRedirect(q.getContextPath() + "/profile?tab=orders");
                    return;
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }

        // Load orders
        try {
            com.kinhmat.dao.OrderDAO oDao = new com.kinhmat.dao.OrderDAO();
            java.util.List<com.kinhmat.model.Order> allOrders = oDao.findByCustomer(loginUser.getId());

            java.util.List<com.kinhmat.model.Order> filteredOrders = allOrders;

            // Apply filter
            if (filter != null && !filter.isEmpty() && !"all".equals(filter)) {
                filteredOrders = allOrders.stream()
                        .filter(o -> o.getStatus().equalsIgnoreCase(filter))
                        .collect(java.util.stream.Collectors.toList());
            }

            q.setAttribute("orders", filteredOrders);
            q.setAttribute("filter", filter != null ? filter : "all");

        } catch (Exception e) {
            e.printStackTrace();
            q.setAttribute("orders", new java.util.ArrayList<>());
        }

        q.getRequestDispatcher("/views/user/profile-dashboard.jsp").forward(q, r);
    }

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        User u = (User) q.getSession().getAttribute("loginUser");
        if (u == null) {
            r.sendRedirect(q.getContextPath() + "/login");
            return;
        }
        String type = q.getParameter("type");
        UserDAO dao = new UserDAO();
        if ("profile".equals(type)) {
            u.setFullName(q.getParameter("fullName"));
            u.setEmail(q.getParameter("email"));
            u.setPhone(q.getParameter("phone"));
            u.setAddress(q.getParameter("address"));
            dao.updateProfile(u);
            q.getSession().setAttribute("loginUser", u);
            q.setAttribute("msg", "Cập nhật thành công!");
        } else if ("password".equals(type)) {
            String cur = q.getParameter("current"), nw = q.getParameter("newPass");
            User check = dao.login(u.getUsername(), cur);
            if (check == null) {
                q.setAttribute("pwError", "Mật khẩu hiện tại không đúng!");
            } else {
                dao.changePassword(u.getId(), nw);
                q.setAttribute("msg", "Đổi mật khẩu thành công!");
            }
        }
        q.getRequestDispatcher("/views/user/profile-dashboard.jsp").forward(q, r);
    }
}
