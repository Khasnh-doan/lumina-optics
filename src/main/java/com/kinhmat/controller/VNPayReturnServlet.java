package com.kinhmat.controller;

import com.kinhmat.util.VNPayConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * Xử lý callback từ VNPay sau khi thanh toán.
 * Logic copy chính xác từ vnpay_return.jsp (CTT VNPAY):
 * - Encode value bằng US_ASCII rồi đưa vào Map, sau đó gọi hashAllFields()
 */
@WebServlet("/vnpay-return")
public class VNPayReturnServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // --- 1. Thu thập tham số – encode US_ASCII giống vnpay_return.jsp ---
        Map<String, String> fields = new HashMap<>();
        try {
            for (Enumeration<String> params = req.getParameterNames(); params.hasMoreElements();) {
                String fieldName = URLEncoder.encode(params.nextElement(), StandardCharsets.US_ASCII.toString());
                String fieldValue = URLEncoder.encode(req.getParameter(fieldName),
                        StandardCharsets.US_ASCII.toString());
                if (fieldValue != null && fieldValue.length() > 0) {
                    fields.put(fieldName, fieldValue);
                }
            }
        } catch (Exception e) {
            // ignore encoding errors
        }

        // --- 2. Lấy và loại bỏ secure hash ---
        String vnp_SecureHash = req.getParameter("vnp_SecureHash");
        fields.remove("vnp_SecureHashType");
        fields.remove("vnp_SecureHash");

        // --- 3. Xác minh chữ ký – copy từ vnpay_return.jsp ---
        String signValue = VNPayConfig.hashAllFields(fields);
        boolean validSignature = signValue.equals(vnp_SecureHash);

        // --- 4. Lấy orderId từ session ---
        HttpSession session = req.getSession(false);
        Object pendingId = (session != null) ? session.getAttribute("pendingVNPayOrderId") : null;

        if (!validSignature) {
            // Chữ ký không hợp lệ
            if (session != null)
                session.removeAttribute("pendingVNPayOrderId");
            resp.sendRedirect(req.getContextPath()
                    + "/cart?error=Ch%E1%BB%AF+k%C3%BD+VNPay+kh%C3%B4ng+h%E1%BB%A3p+l%E1%BB%87.");
            return;
        }

        String responseCode = req.getParameter("vnp_ResponseCode");

        if ("00".equals(responseCode) && pendingId != null) {
            // Thanh toán thành công
            session.removeAttribute("pendingVNPayOrderId");
            resp.sendRedirect(req.getContextPath()
                    + "/my-orders?action=view&id=" + pendingId + "&payment=success");
        } else if (pendingId != null) {
            // Thanh toán thất bại / hủy
            session.removeAttribute("pendingVNPayOrderId");
            resp.sendRedirect(req.getContextPath()
                    + "/cart?error=Giao+d%E1%BB%8Bch+VNPay+%C4%91%C3%A3+b%E1%BB%8B+h%E1%BB%A7y.");
        } else {
            resp.sendRedirect(req.getContextPath() + "/my-orders");
        }
    }
}
