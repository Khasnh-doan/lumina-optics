package com.kinhmat.controller;
import com.kinhmat.dao.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet({"/shop",""})
public class ShopServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        String kw  = q.getParameter("kw");
        int catId  = parseInt(q.getParameter("catId"),0);
        ProductDAO pDao = new ProductDAO();
        q.setAttribute("products",   pDao.search(kw,catId,1));
        q.setAttribute("saleProducts", pDao.findOnSale());
        q.setAttribute("categories", new CategoryDAO().findAll());
        q.setAttribute("kw",    kw);
        q.setAttribute("catId", catId);
        q.getRequestDispatcher("/views/user/shop.jsp").forward(q,r);
    }
    private int parseInt(String v,int def){ try{return Integer.parseInt(v);}catch(Exception e){return def;} }
}
