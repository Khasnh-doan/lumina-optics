package com.kinhmat.controller;
import com.kinhmat.dao.*;
import com.kinhmat.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.*;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null || !loginUser.isAdmin()) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // ── Năm được chọn (default = năm hiện tại)
        int currentYear = LocalDate.now().getYear();
        int selectedYear;
        try {
            selectedYear = Integer.parseInt(req.getParameter("year"));
        } catch (Exception e) {
            selectedYear = currentYear;
        }

        // ── DAOs
        ProductDAO pDao = new ProductDAO();
        OrderDAO   oDao = new OrderDAO();
        UserDAO    uDao = new UserDAO();

        // ── Thống kê tổng quan
        int totalProducts  = pDao.count(null, null);
        int lowStock       = pDao.count(null, "quantity BETWEEN 1 AND 4");
        int outOfStock     = pDao.count(null, "quantity = 0");

        int totalOrders    = oDao.countAll();
        int pendingOrders  = oDao.countByStatus("pending");
        int confirmedOrders= oDao.countByStatus("confirmed");
        int shippingOrders = oDao.countByStatus("shipping");
        int completedOrders= oDao.countByStatus("done");
        int cancelledOrders= oDao.countByStatus("cancelled");

        long totalRevenue  = oDao.sumRevenue();
        long avgOrder      = oDao.avgOrderValue();
        int  itemsSold     = oDao.getTotalItemsSold();
        int  totalReviews  = oDao.countTotalReviews();
        int  newCustomers  = oDao.countNewCustomers(30);
        int  totalUsers    = uDao.countAll();

        // ── Dữ liệu biểu đồ theo tháng
        Map<String, Long>    revByMonth    = oDao.getRevenueByMonth(selectedYear);
        Map<String, Integer> ordByMonth    = oDao.getOrderCountByMonth(selectedYear);

        // ── Top 8 sản phẩm bán chạy
        List<Map<String, Object>> topProducts = oDao.getTopSellingProducts(8);

        // ── Phân bố doanh thu theo danh mục
        Map<String, Long> revByCat = oDao.getRevenueByCategory();

        // ── Đơn hàng gần đây
        List<Order> recentOrders = oDao.findAll().stream().limit(6).toList();

        // ── Cảnh báo hàng tồn kho thấp
        List<Product> lowProducts = pDao.search(null, 0, -1)
            .stream().filter(p -> p.getQuantity() < 5).limit(6).toList();

        // ── Build JSON strings cho Chart.js (always 12 months)
        StringBuilder revLabels = new StringBuilder("[");
        StringBuilder revData   = new StringBuilder("[");
        StringBuilder ordData   = new StringBuilder("[");
        String[] monthNames = {"T1","T2","T3","T4","T5","T6","T7","T8","T9","T10","T11","T12"};
        for (int mi = 0; mi < 12; mi++) {
            if (mi > 0) { revLabels.append(","); revData.append(","); ordData.append(","); }
            String key = String.format("%02d", mi + 1);
            revLabels.append("\"").append(monthNames[mi]).append("\"");
            revData.append(revByMonth.getOrDefault(key, 0L));
            ordData.append(ordByMonth.getOrDefault(key, 0));
        }
        revLabels.append("]"); revData.append("]"); ordData.append("]");

        // Category doughnut
        StringBuilder catLabels = new StringBuilder("[");
        StringBuilder catData   = new StringBuilder("[");
        int ci = 0;
        for (Map.Entry<String, Long> e : revByCat.entrySet()) {
            if (ci > 0) { catLabels.append(","); catData.append(","); }
            catLabels.append("\"").append(e.getKey().replace("\"","'")).append("\"");
            catData.append(e.getValue());
            ci++;
        }
        catLabels.append("]"); catData.append("]");

        // ── Build năm cho dropdown (năm đầu tiên có đơn ~ 2023)
        List<Integer> yearList = new ArrayList<>();
        for (int y = 2023; y <= currentYear; y++) yearList.add(y);

        // ── Set attributes
        req.setAttribute("totalProducts",   totalProducts);
        req.setAttribute("lowStock",        lowStock);
        req.setAttribute("outOfStock",      outOfStock);
        req.setAttribute("totalOrders",      totalOrders);
        req.setAttribute("pendingOrders",    pendingOrders);
        req.setAttribute("confirmedOrders",  confirmedOrders);
        req.setAttribute("shippingOrders",   shippingOrders);
        req.setAttribute("completedOrders",  completedOrders);
        req.setAttribute("cancelledOrders",  cancelledOrders);
        req.setAttribute("revenue",          totalRevenue);
        req.setAttribute("avgOrder",         avgOrder);
        req.setAttribute("itemsSold",        itemsSold);
        req.setAttribute("totalReviews",     totalReviews);
        req.setAttribute("newCustomers",     newCustomers);
        req.setAttribute("totalUsers",       totalUsers);

        req.setAttribute("recentOrders",    recentOrders);
        req.setAttribute("lowProducts",     lowProducts);
        req.setAttribute("topProducts",     topProducts);

        req.setAttribute("revLabelsJson",   revLabels.toString());
        req.setAttribute("revDataJson",     revData.toString());
        req.setAttribute("ordDataJson",     ordData.toString());
        req.setAttribute("catLabelsJson",   catLabels.toString());
        req.setAttribute("catDataJson",     catData.toString());

        req.setAttribute("selectedYear",    selectedYear);
        req.setAttribute("yearList",        yearList);

        // Status chart
        Map<String, Integer> ordersByStatus = new LinkedHashMap<>();
        ordersByStatus.put("Chờ xác nhận", pendingOrders);
        ordersByStatus.put("Đã xác nhận",  confirmedOrders);
        ordersByStatus.put("Đang giao",     shippingOrders);
        ordersByStatus.put("Hoàn thành",   completedOrders);
        ordersByStatus.put("Đã hủy",       cancelledOrders);
        req.setAttribute("ordersByStatus", ordersByStatus);

        req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, res);
    }
}
