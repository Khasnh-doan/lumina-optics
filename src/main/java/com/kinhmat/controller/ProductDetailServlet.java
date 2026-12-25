package com.kinhmat.controller;

import com.kinhmat.dao.ProductDAO;
import com.kinhmat.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.kinhmat.dao.ReviewDAO;
import com.kinhmat.model.Review;
import java.util.List;

@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    private ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        try {
            int id = Integer.parseInt(idParam);
            Product p = productDAO.findById(id);
            if (p != null) {
                req.setAttribute("p", p);

                // Fetch reviews
                List<Review> reviews = reviewDAO.getByProductId(id);
                double avgRating = reviewDAO.getAverageRating(id);
                req.setAttribute("reviews", reviews);
                req.setAttribute("avgRating", avgRating);

                req.getRequestDispatcher("/views/user/product_detail.jsp").forward(req, resp);
                return;
            }
        } catch (Exception e) {
            // ignore
        }
        resp.sendRedirect(req.getContextPath() + "/shop");
    }
}
