package com.kinhmat.controller;
import com.kinhmat.dao.OrderDAO;
import com.kinhmat.model.Order;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/orders")
public class OrderServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        OrderDAO dao = new OrderDAO();
        String action = q.getParameter("action");
        if("view".equals(action)){
            Order o = dao.findById(Integer.parseInt(q.getParameter("id")));
            q.setAttribute("order",o);
            q.getRequestDispatcher("/views/admin/order-detail.jsp").forward(q,r);
        } else if("status".equals(action)){
            dao.updateStatus(Integer.parseInt(q.getParameter("id")), q.getParameter("val"));
            r.sendRedirect("orders?toast=updated");
        } else {
            q.setAttribute("orders", dao.findAll());
            q.getRequestDispatcher("/views/admin/order-list.jsp").forward(q,r);
        }
    }
}
