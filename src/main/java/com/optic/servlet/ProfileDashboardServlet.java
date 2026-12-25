package com.optic.servlet;

import com.kinhmat.dao.OrderDAO;
import com.kinhmat.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.kinhmat.model.User;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/profile-dashboard")
public class ProfileDashboardServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        
        // Check if user is logged in
        if (session == null || session.getAttribute("loginUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User loginUser = (User) session.getAttribute("loginUser");
        String filter = req.getParameter("filter");
        String action = req.getParameter("action");
        
        // Handle cancel order action
        if ("cancel".equals(action)) {
            String orderId = req.getParameter("id");
            if (orderId != null) {
                try {
                    OrderDAO oDao = new OrderDAO();
                    oDao.cancelOrder(Integer.parseInt(orderId));
                    resp.sendRedirect(req.getContextPath() + "/profile-dashboard");
                    return;
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        
        // Load orders
        try {
            OrderDAO oDao = new OrderDAO();
            List<Order> allOrders = oDao.findByCustomer(loginUser.getId());
            
            List<Order> filteredOrders = allOrders;
            
            // Apply filter
            if (filter != null && !filter.isEmpty() && !"all".equals(filter)) {
                filteredOrders = allOrders.stream()
                    .filter(o -> o.getStatus().equalsIgnoreCase(filter))
                    .collect(Collectors.toList());
            }
            
            req.setAttribute("orders", filteredOrders);
            req.setAttribute("filter", filter != null ? filter : "all");
            
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("orders", new ArrayList<>());
        }
        
        req.getRequestDispatcher("/views/user/profile-dashboard.jsp").forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Handle profile update if needed in future
        doGet(req, resp);
    }
}
