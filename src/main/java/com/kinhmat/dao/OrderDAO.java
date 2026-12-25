package com.kinhmat.dao;

import com.kinhmat.model.*;
import com.kinhmat.util.DBConnection;
import java.sql.*;
import java.util.*;

public class OrderDAO {

    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setCustomerId(rs.getInt("customer_id"));
        o.setCustomerName(rs.getString("customer_name"));
        o.setCustomerPhone(rs.getString("customer_phone"));
        o.setCustomerAddress(rs.getString("customer_address"));
        o.setTotalAmount(rs.getLong("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setNote(rs.getString("note"));
        o.setCreatedAt(rs.getString("created_at"));
        try {
            o.setPaymentMethod(rs.getString("payment_method"));
        } catch (Exception ignored) {
        }
        return o;
    }

    public List<Order> findAll() {
        List<Order> list = new ArrayList<>();
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c.prepareStatement("SELECT * FROM orders ORDER BY id DESC");
                ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                list.add(mapOrder(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Order> findByCustomer(int customerId) {
        List<Order> list = new ArrayList<>();
        // Bước 1: load danh sách orders (đóng connection trước)
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c
                        .prepareStatement("SELECT * FROM orders WHERE customer_id=? ORDER BY id DESC")) {
            ps.setInt(1, customerId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapOrder(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        // Bước 2: load details cho từng order (connection riêng biệt)
        for (Order o : list) {
            try (Connection c2 = DBConnection.get()) {
                o.setDetails(findDetails(o.getId(), c2));
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return list;
    }

    public Order findById(int id) {
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c.prepareStatement("SELECT * FROM orders WHERE id=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Order o = mapOrder(rs);
                o.setDetails(findDetails(id, c));
                return o;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private List<OrderDetail> findDetails(int orderId, Connection c) throws SQLException {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT od.*,p.name product_name,p.code product_code,p.image product_image FROM order_details od JOIN products p ON od.product_id=p.id WHERE od.order_id=?";
        PreparedStatement ps = c.prepareStatement(sql);
        ps.setInt(1, orderId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            OrderDetail d = new OrderDetail();
            d.setId(rs.getInt("id"));
            d.setOrderId(orderId);
            d.setProductId(rs.getInt("product_id"));
            d.setProductName(rs.getString("product_name"));
            d.setProductCode(rs.getString("product_code"));
            d.setProductImage(rs.getString("product_image"));
            d.setQuantity(rs.getInt("quantity"));
            d.setUnitPrice(rs.getLong("unit_price"));
            list.add(d);
        }
        return list;
    }

    /** Tạo đơn hàng + trừ tồn kho trong 1 transaction */
    public int create(Order o, List<CartItem> items) {
        try (Connection c = DBConnection.get()) {
            c.setAutoCommit(false);
            try {
                // Đảm bảo cột payment_method tồn tại (migration tự động)
                try {
                    c.prepareStatement(
                            "ALTER TABLE orders ADD COLUMN IF NOT EXISTS payment_method VARCHAR(20) DEFAULT 'cod'")
                            .execute();
                } catch (Exception ignored) {
                }

                PreparedStatement ps = c.prepareStatement(
                        "INSERT INTO orders(customer_id,customer_name,customer_phone,customer_address,total_amount,note,payment_method) VALUES(?,?,?,?,?,?,?)",
                        Statement.RETURN_GENERATED_KEYS);
                if (o.getCustomerId() > 0)
                    ps.setInt(1, o.getCustomerId());
                else
                    ps.setNull(1, Types.INTEGER);
                ps.setString(2, o.getCustomerName());
                ps.setString(3, o.getCustomerPhone());
                ps.setString(4, o.getCustomerAddress());
                ps.setLong(5, o.getTotalAmount());
                ps.setString(6, o.getNote());
                ps.setString(7, o.getPaymentMethod() != null ? o.getPaymentMethod() : "cod");
                ps.executeUpdate();
                ResultSet keys = ps.getGeneratedKeys();
                keys.next();
                int orderId = keys.getInt(1);

                PreparedStatement dps = c.prepareStatement(
                        "INSERT INTO order_details(order_id,product_id,quantity,unit_price) VALUES(?,?,?,?)");
                PreparedStatement ups = c
                        .prepareStatement("UPDATE products SET quantity=quantity-? WHERE id=? AND quantity>=?");
                for (CartItem item : items) {
                    dps.setInt(1, orderId);
                    dps.setInt(2, item.getProductId());
                    dps.setInt(3, item.getQuantity());
                    dps.setLong(4, item.getUnitPrice());
                    dps.addBatch();
                    ups.setInt(1, item.getQuantity());
                    ups.setInt(2, item.getProductId());
                    ups.setInt(3, item.getQuantity());
                    ups.addBatch();
                }
                dps.executeBatch();
                int[] upd = ups.executeBatch();
                for (int u : upd)
                    if (u == 0) {
                        c.rollback();
                        return -1;
                    }
                c.commit();
                return orderId;
            } catch (Exception e) {
                c.rollback();
                e.printStackTrace();
                return -1;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return -1;
        }
    }

    public boolean updateStatus(int id, String status) {
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c.prepareStatement("UPDATE orders SET status=? WHERE id=?")) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancelOrder(int id) {
        try (Connection c = DBConnection.get()) {
            c.setAutoCommit(false);
            try {
                // Check if already cancelled
                PreparedStatement psCheck = c.prepareStatement("SELECT status FROM orders WHERE id=?");
                psCheck.setInt(1, id);
                ResultSet rs = psCheck.executeQuery();
                if (rs.next() && "cancelled".equals(rs.getString("status"))) {
                    return false;
                }

                // Update status
                PreparedStatement psStatus = c.prepareStatement("UPDATE orders SET status='cancelled' WHERE id=?");
                psStatus.setInt(1, id);
                if (psStatus.executeUpdate() == 0) {
                    c.rollback();
                    return false;
                }

                // Restore stock
                List<OrderDetail> details = findDetails(id, c);
                PreparedStatement psStock = c.prepareStatement("UPDATE products SET quantity=quantity+? WHERE id=?");
                for (OrderDetail d : details) {
                    psStock.setInt(1, d.getQuantity());
                    psStock.setInt(2, d.getProductId());
                    psStock.addBatch();
                }
                psStock.executeBatch();
                c.commit();
                return true;
            } catch (Exception e) {
                c.rollback();
                e.printStackTrace();
                return false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public long sumRevenue() {
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c
                        .prepareStatement("SELECT IFNULL(SUM(total_amount),0) FROM orders WHERE status='done'");
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getLong(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countAll() {
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM orders");
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int countByStatus(String status) {
        try (Connection c = DBConnection.get();
                PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM orders WHERE status=?")) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public long sumRevenueByMonth(String currentMonth) {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(
                "SELECT IFNULL(SUM(total_amount),0) FROM orders WHERE status='done' AND DATE_FORMAT(created_at,'%Y-%m')=?")) {
            ps.setString(1, currentMonth);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getLong(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public long sumRevenueByDate(String currentDate) {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(
                "SELECT IFNULL(SUM(total_amount),0) FROM orders WHERE status='done' AND DATE(created_at)=?")) {
            ps.setString(1, currentDate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getLong(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** Doanh thu theo từng tháng trong năm (chỉ đơn 'done') */
    public Map<String, Long> getRevenueByMonth(int year) {
        Map<String, Long> map = new LinkedHashMap<>();
        for (int m = 1; m <= 12; m++) map.put(String.format("%02d", m), 0L);
        String sql = "SELECT DATE_FORMAT(created_at,'%m') as mon, IFNULL(SUM(total_amount),0) as rev " +
                     "FROM orders WHERE status='done' AND YEAR(created_at)=? GROUP BY mon";
        try (Connection c = DBConnection.get(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, year);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) map.put(rs.getString("mon"), rs.getLong("rev"));
        } catch (SQLException e) { e.printStackTrace(); }
        return map;
    }

    /** Số đơn theo từng tháng trong năm */
    public Map<String, Integer> getOrderCountByMonth(int year) {
        Map<String, Integer> map = new LinkedHashMap<>();
        for (int m = 1; m <= 12; m++) map.put(String.format("%02d", m), 0);
        String sql = "SELECT DATE_FORMAT(created_at,'%m') as mon, COUNT(*) as cnt " +
                     "FROM orders WHERE YEAR(created_at)=? GROUP BY mon";
        try (Connection c = DBConnection.get(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, year);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) map.put(rs.getString("mon"), rs.getInt("cnt"));
        } catch (SQLException e) { e.printStackTrace(); }
        return map;
    }

    /** Top sản phẩm bán chạy: id, name, image, qty_sold, revenue, avg_rating */
    public List<Map<String, Object>> getTopSellingProducts(int limit) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT p.id, p.name, p.image, p.price_sell, " +
                     "  IFNULL(SUM(od.quantity),0) as qty_sold, " +
                     "  IFNULL(SUM(od.quantity * od.unit_price),0) as revenue, " +
                     "  IFNULL(AVG(r.rating),0) as avg_rating " +
                     "FROM products p " +
                     "LEFT JOIN order_details od ON od.product_id = p.id " +
                     "LEFT JOIN orders o ON od.order_id = o.id AND o.status='done' " +
                     "LEFT JOIN reviews r ON r.product_id = p.id " +
                     "GROUP BY p.id, p.name, p.image, p.price_sell " +
                     "ORDER BY qty_sold DESC LIMIT ?";
        try (Connection c = DBConnection.get(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("name", rs.getString("name"));
                row.put("image", rs.getString("image"));
                row.put("price_sell", rs.getLong("price_sell"));
                row.put("qty_sold", rs.getInt("qty_sold"));
                row.put("revenue", rs.getLong("revenue"));
                row.put("avg_rating", rs.getDouble("avg_rating"));
                list.add(row);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Doanh thu theo danh mục */
    public Map<String, Long> getRevenueByCategory() {
        Map<String, Long> map = new LinkedHashMap<>();
        String sql = "SELECT IFNULL(c.name,'Khác') as cat_name, " +
                     "  IFNULL(SUM(od.quantity * od.unit_price),0) as revenue " +
                     "FROM order_details od " +
                     "JOIN orders o ON od.order_id = o.id AND o.status='done' " +
                     "JOIN products p ON od.product_id = p.id " +
                     "LEFT JOIN categories c ON p.category_id = c.id " +
                     "GROUP BY c.name ORDER BY revenue DESC";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) map.put(rs.getString("cat_name"), rs.getLong("revenue"));
        } catch (SQLException e) { e.printStackTrace(); }
        return map;
    }

    /** Đếm khách hàng mới trong N ngày gần đây */
    public int countNewCustomers(int days) {
        String sql = "SELECT COUNT(DISTINCT customer_id) FROM orders " +
                     "WHERE customer_id IS NOT NULL AND created_at >= DATE_SUB(NOW(), INTERVAL ? DAY)";
        try (Connection c = DBConnection.get(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, days);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** Giá trị trung bình đơn hàng hoàn thành */
    public long avgOrderValue() {
        String sql = "SELECT IFNULL(AVG(total_amount),0) FROM orders WHERE status='done'";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getLong(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** Tổng số sản phẩm đã bán (từ đơn hoàn thành) */
    public int getTotalItemsSold() {
        String sql = "SELECT IFNULL(SUM(od.quantity),0) FROM order_details od " +
                     "JOIN orders o ON od.order_id=o.id AND o.status='done'";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** Tổng lượt đánh giá */
    public int countTotalReviews() {
        String sql = "SELECT COUNT(*) FROM reviews";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}
