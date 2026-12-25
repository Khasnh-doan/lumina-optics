package com.kinhmat.controller;

import com.kinhmat.dao.OrderDAO;
import com.kinhmat.model.*;
import com.kinhmat.service.VNPayService;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        String successId = q.getParameter("success");
        if (successId != null && !successId.isEmpty()) {
            try {
                int id = Integer.parseInt(successId);
                Order o = new OrderDAO().findById(id);
                if (o != null) {
                    q.setAttribute("orderSuccess", o);
                    q.getRequestDispatcher("/views/user/checkout.jsp").forward(q, r);
                    return;
                }
            } catch (Exception ignored) {
            }
        }

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) q.getSession().getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            r.sendRedirect(q.getContextPath() + "/cart");
            return;
        }
        long total = cart.values().stream().mapToLong(CartItem::getSubtotal).sum();
        q.setAttribute("cart", cart);
        q.setAttribute("total", total);
        q.getRequestDispatcher("/views/user/checkout.jsp").forward(q, r);
    }

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) q.getSession().getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            r.sendRedirect(q.getContextPath() + "/cart");
            return;
        }

        User loginUser = (User) q.getSession().getAttribute("loginUser");
        Order o = new Order();
        if (loginUser != null)
            o.setCustomerId(loginUser.getId());
        o.setCustomerName(q.getParameter("name"));
        o.setCustomerPhone(q.getParameter("phone"));
        o.setCustomerAddress(q.getParameter("address"));
        o.setNote(q.getParameter("note"));
        String payment = q.getParameter("payment");
        o.setPaymentMethod("vnpay".equals(payment) ? "vnpay" : "cod");
        o.setTotalAmount(cart.values().stream().mapToLong(CartItem::getSubtotal).sum());

        int orderId = new OrderDAO().create(o, new ArrayList<>(cart.values()));
        if (orderId > 0) {
            cart.clear();
            if ("vnpay".equals(payment)) {
                // Lưu orderId vào session để VNPayReturnServlet dùng sau callback
                q.getSession().setAttribute("pendingVNPayOrderId", orderId);

                // Tạo returnUrl (servlet VNPayReturnServlet)
                String baseUrl = q.getScheme() + "://" + q.getServerName() + ":" + q.getServerPort()
                        + q.getContextPath();
                String returnUrl = baseUrl + "/vnpay-return";

                // Tạo URL thanh toán VNPay thật (có chữ ký HMAC-SHA512)
                String orderInfo = "Thanh toan don hang #" + orderId;
                String paymentUrl = new VNPayService().createOrder(o.getTotalAmount(), orderInfo, returnUrl, q);
                r.sendRedirect(paymentUrl);
            } else {
                r.sendRedirect(q.getContextPath() + "/checkout?success=" + orderId);
            }
        } else {
            q.setAttribute("error", "Đặt hàng thất bại! Có thể sản phẩm đã hết hàng.");
            long total = cart.values().stream().mapToLong(CartItem::getSubtotal).sum();
            q.setAttribute("cart", cart);
            q.setAttribute("total", total);
            q.getRequestDispatcher("/views/user/checkout.jsp").forward(q, r);
        }
    }
}
