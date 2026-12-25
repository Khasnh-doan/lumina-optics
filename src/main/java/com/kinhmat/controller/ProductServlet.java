package com.kinhmat.controller;

import com.kinhmat.dao.*;
import com.kinhmat.model.Product;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/admin/products")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        String action = nvl(q.getParameter("action"), "list");
        ProductDAO dao = new ProductDAO();
        CategoryDAO cDao = new CategoryDAO();

        switch (action) {
            case "add" -> {
                q.setAttribute("categories", cDao.findAll());
                q.setAttribute("mode", "add");
                q.getRequestDispatcher("/views/admin/product-form.jsp").forward(q, r);
            }
            case "edit" -> {
                Product p = dao.findById(Integer.parseInt(q.getParameter("id")));
                if (p == null) {
                    r.sendRedirect("products");
                    return;
                }
                q.setAttribute("product", p);
                q.setAttribute("categories", cDao.findAll());
                q.setAttribute("mode", "edit");
                q.getRequestDispatcher("/views/admin/product-form.jsp").forward(q, r);
            }
            case "delete" -> {
                boolean success = dao.delete(Integer.parseInt(q.getParameter("id")));
                if (success) {
                    r.sendRedirect("products?toast=deleted");
                } else {
                    r.sendRedirect("products?toast=error");
                }
            }
            default -> {
                String kw = q.getParameter("kw");
                int catId = parseInt(q.getParameter("catId"), 0);
                int status = parseInt(q.getParameter("status"), -1);
                int saleFilter = parseInt(q.getParameter("saleFilter"), 0);
                q.setAttribute("products", dao.findBySaleFilter(kw, catId, status, saleFilter));
                q.setAttribute("categories", cDao.findAll());
                q.setAttribute("kw", kw);
                q.setAttribute("catId", catId);
                q.setAttribute("status", status);
                q.setAttribute("saleFilter", saleFilter);
                q.getRequestDispatcher("/views/admin/product-list.jsp").forward(q, r);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        String mode = nvl(q.getParameter("mode"), "add");
        ProductDAO dao = new ProductDAO();

        Product p = new Product();
        p.setCode(q.getParameter("code").trim());
        p.setName(q.getParameter("name").trim());
        p.setCategoryId(parseInt(q.getParameter("categoryId"), 0));
        p.setBrand(nvl(q.getParameter("brand"), ""));
        p.setDegree(nvl(q.getParameter("degree"), ""));
        p.setPriceImport(parseLong(q.getParameter("priceImport"), 0));
        p.setPriceSell(parseLong(q.getParameter("priceSell"), 0));
        p.setQuantity(parseInt(q.getParameter("quantity"), 0));
        p.setDescription(nvl(q.getParameter("description"), ""));
        p.setStatus("1".equals(q.getParameter("status")) ? 1 : 0);
        p.setSalePercent(parseInt(q.getParameter("salePercent"), 0));
        String saleEndVal = q.getParameter("saleEnd");
        if(saleEndVal != null && !saleEndVal.isBlank()) {
            p.setSaleEnd(saleEndVal.replace("T", " "));
        } else {
            p.setSaleEnd(null);
        }

        try {
            Part filePart = q.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists())
                    uploadDir.mkdir();
                String finalName = System.currentTimeMillis() + "_" + fileName;
                filePart.write(uploadPath + File.separator + finalName);
                p.setImage("images/" + finalName);
            } else if ("edit".equals(mode)) {
                int pid = parseInt(q.getParameter("id"), 0);
                Product old = dao.findById(pid);
                if (old != null)
                    p.setImage(old.getImage());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // validation
        if (p.getCode().isEmpty() || p.getName().isEmpty() || p.getPriceSell() <= 0) {
            q.setAttribute("error", "Vui lòng nhập đầy đủ mã, tên và giá bán!");
            q.setAttribute("product", p);
            q.setAttribute("mode", mode);
            q.setAttribute("categories", new CategoryDAO().findAll());
            q.getRequestDispatcher("/views/admin/product-form.jsp").forward(q, r);
            return;
        }

        if ("edit".equals(mode)) {
            p.setId(parseInt(q.getParameter("id"), 0));
            dao.update(p);
            r.sendRedirect("products?toast=updated");
        } else {
            dao.insert(p);
            r.sendRedirect("products?toast=added");
        }
    }

    private String nvl(String v, String def) {
        return (v == null || v.isBlank()) ? def : v;
    }

    private int parseInt(String v, int def) {
        try {
            return Integer.parseInt(v);
        } catch (Exception e) {
            return def;
        }
    }

    private long parseLong(String v, long def) {
        try {
            return Long.parseLong(v);
        } catch (Exception e) {
            return def;
        }
    }
}
