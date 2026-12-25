package com.kinhmat.controller;
import com.kinhmat.dao.ProductDAO;
import com.kinhmat.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private Map<Integer,CartItem> getCart(HttpSession s){
        Map<Integer,CartItem> cart = (Map<Integer,CartItem>) s.getAttribute("cart");
        if(cart==null){ cart=new LinkedHashMap<>(); s.setAttribute("cart",cart); }
        return cart;
    }

    @Override protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException,IOException {
        String action = q.getParameter("action");
        HttpSession s = q.getSession();
        Map<Integer,CartItem> cart = getCart(s);

        if("add".equals(action)){
            int pid = Integer.parseInt(q.getParameter("pid"));
            int qty = parseInt(q.getParameter("qty"),1);
            Product p = new ProductDAO().findById(pid);
            if(p!=null && p.getQuantity()>0){
                CartItem existing = cart.get(pid);
                if(existing!=null){
                    int newQty = Math.min(existing.getQuantity()+qty, p.getQuantity());
                    existing.setQuantity(newQty);
                } else {
                    long unitPrice = p.isOnSale() ? p.getSalePrice() : p.getPriceSell();
                    cart.put(pid, new CartItem(pid, p.getName(), p.getCode(), unitPrice, Math.min(qty,p.getQuantity())));
                }
            }
            String ref = q.getHeader("Referer");
            r.sendRedirect(ref!=null?ref:q.getContextPath()+"/shop");

        } else if("update".equals(action)){
            int pid = Integer.parseInt(q.getParameter("pid"));
            int qty = parseInt(q.getParameter("qty"),1);
            if(qty<=0) cart.remove(pid);
            else if(cart.containsKey(pid)) cart.get(pid).setQuantity(qty);
            r.sendRedirect(q.getContextPath()+"/cart");

        } else if("remove".equals(action)){
            cart.remove(Integer.parseInt(q.getParameter("pid")));
            r.sendRedirect(q.getContextPath()+"/cart");

        } else if("clear".equals(action)){
            cart.clear();
            r.sendRedirect(q.getContextPath()+"/cart");

        } else {
            long total = cart.values().stream().mapToLong(CartItem::getSubtotal).sum();
            q.setAttribute("cart",  cart);
            q.setAttribute("total", total);
            q.getRequestDispatcher("/views/user/cart.jsp").forward(q,r);
        }
    }

    private int parseInt(String v,int def){ try{return Integer.parseInt(v);}catch(Exception e){return def;} }
}
