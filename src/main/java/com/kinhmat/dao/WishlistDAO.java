package com.kinhmat.dao;

import com.kinhmat.model.Product;
import com.kinhmat.model.Wishlist;
import com.kinhmat.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class WishlistDAO {

    public boolean add(int customerId, int productId) {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement("INSERT INTO wishlists(customer_id, product_id) VALUES(?, ?) ON DUPLICATE KEY UPDATE product_id=product_id")) {
            ps.setInt(1, customerId);
            ps.setInt(2, productId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean remove(int customerId, int productId) {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement("DELETE FROM wishlists WHERE customer_id=? AND product_id=?")) {
            ps.setInt(1, customerId);
            ps.setInt(2, productId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isLiked(int customerId, int productId) {
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement("SELECT 1 FROM wishlists WHERE customer_id=? AND product_id=?")) {
            ps.setInt(1, customerId);
            ps.setInt(2, productId);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Wishlist> findByCustomer(int customerId) {
        List<Wishlist> list = new ArrayList<>();
        String sql = "SELECT w.*, p.name, p.price_sell as price, p.image " +
                     "FROM wishlists w JOIN products p ON w.product_id = p.id " +
                     "WHERE w.customer_id=? ORDER BY w.id DESC";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Wishlist w = new Wishlist();
                w.setId(rs.getInt("id"));
                w.setCustomerId(rs.getInt("customer_id"));
                w.setProductId(rs.getInt("product_id"));
                w.setCreatedAt(rs.getString("created_at"));

                Product p = new Product();
                p.setId(rs.getInt("product_id"));
                p.setName(rs.getString("name"));
                p.setPriceSell(rs.getLong("price"));
                p.setImage(rs.getString("image"));
                w.setProduct(p);

                list.add(w);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
