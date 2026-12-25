package com.kinhmat.controller;

import com.kinhmat.dao.ReviewDAO;
import com.kinhmat.model.Review;
import com.kinhmat.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/review")
public class ReviewServlet extends HttpServlet {
    private ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("loginUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?error=auth");
            return;
        }

        try {
            int productId = Integer.parseInt(req.getParameter("productId"));
            int rating = Integer.parseInt(req.getParameter("rating"));
            String comment = req.getParameter("comment");

            if (rating < 1)
                rating = 1;
            if (rating > 5)
                rating = 5;

            Review r = new Review();
            r.setProductId(productId);
            r.setUserId(user.getId());
            r.setRating(rating);
            r.setComment(comment != null ? comment.trim() : "");

            reviewDAO.insert(r);

            resp.sendRedirect(req.getContextPath() + "/product?id=" + productId + "&toast=review_added#tab2");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/shop");
        }
    }
}
