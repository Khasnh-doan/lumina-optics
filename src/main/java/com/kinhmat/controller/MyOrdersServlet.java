package com.kinhmat.controller;
import com.kinhmat.dao.OrderDAO;
import com.kinhmat.model.User;
import com.kinhmat.model.Order;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        User u = (User)q.getSession().getAttribute("loginUser");
        if(u==null){ r.sendRedirect(q.getContextPath()+"/login"); return; }
        String action = q.getParameter("action");
        OrderDAO dao = new OrderDAO();
        if("view".equals(action)){
            q.setAttribute("order", dao.findById(Integer.parseInt(q.getParameter("id"))));
            q.getRequestDispatcher("/views/user/order-detail.jsp").forward(q,r);
        } else if("cancel".equals(action)) {
            int orderId = Integer.parseInt(q.getParameter("id"));
            Order o = dao.findById(orderId);
            if(o != null && o.getCustomerId() == u.getId() && "pending".equals(o.getStatus())) {
                dao.cancelOrder(orderId);
                r.sendRedirect(q.getContextPath() + "/profile?tab=orders&toast=cancelled");
            } else {
                r.sendRedirect(q.getContextPath() + "/profile?tab=orders&error=invalid_cancel");
            }
        } else {
            q.setAttribute("orders", dao.findByCustomer(u.getId()));
            q.getRequestDispatcher("/views/user/my-orders.jsp").forward(q,r);
        }
    }
}
