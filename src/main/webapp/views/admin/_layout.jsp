<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <% com.kinhmat.model.User _u=(com.kinhmat.model.User)session.getAttribute("loginUser"); String
        _ctx=request.getContextPath(); String _uri=request.getRequestURI(); String _toast=request.getParameter("toast");
        %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
          <meta charset="UTF-8">
          <meta name="viewport" content="width=device-width,initial-scale=1">
          <title>Lumina Optics</title>
          <link rel="stylesheet" href="<%=_ctx%>/css/style.css?v=101.0">
          <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        </head>

        <body>

          <nav class="sidebar lumina-admin-sidebar">
            <div class="sb-brand" style="border-bottom:none; padding:30px 24px;">
              <div class="sb-brand-name"
                style="font-size:18px; font-weight:800; color:#111827; letter-spacing:1px; text-transform:uppercase;">
                LUMINA <span style="color:#1db3ab">ADMIN</span></div>
            </div>
            <div class="sb-nav" style="padding:0 12px;">
              <a href="<%=_ctx%>/admin/dashboard" class="sb-link <%=_uri.contains(" dashboard")?"active":""%>"><i
                  class="fa-solid fa-chart-line"></i> Thống kê</a>
              <a href="<%=_ctx%>/admin/products" class="sb-link <%=_uri.contains(" /admin/product")?"active":""%>"><i
                  class="fa fa-boxes-stacked"></i> Quản lý sản phẩm</a>
              <a href="<%=_ctx%>/admin/products?saleFilter=1" class="sb-link <%=request.getParameter("saleFilter")!=null&&request.getParameter("saleFilter").equals("1")?"active":""%>" style="padding-left:44px;font-size:13px"><i
                  class="fa fa-fire" style="color:#ef4444"></i> Quản lý Sale</a>
              <a href="<%=_ctx%>/admin/orders" class="sb-link <%=_uri.contains(" /admin/order")?"active":""%>"><i
                  class="fa fa-cart-shopping"></i> Quản lý đơn hàng</a>
              <a href="<%=_ctx%>/admin/users" class="sb-link <%=_uri.contains(" /admin/user")?"active":""%>"><i
                  class="fa-regular fa-user"></i> Quản lý người dùng</a>
              <a href="<%=_ctx%>/admin/reviews" class="sb-link <%=_uri.contains(" /admin/review")?"active":" "%>"><i
                  class="fa-regular fa-star"></i> Quản lý đánh giá</a>
            </div>
            <div class="sb-footer" style="border-top:none; padding:12px;">
              <a href="<%=_ctx%>/" class="sb-link" style="color:#1db3ab" target="_blank"><i
                  class="fa-solid fa-store"></i> Xem Cửa Hàng</a>
              <a href="<%=_ctx%>/logout" class="sb-link" style="color:#dc2626"><i
                  class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
            </div>
          </nav>

          <div class="main lumina-admin-main">
            <div class="topbar lumina-topbar">
              <span class="topbar-title lumina-title">${pageTitle}</span>
              <div class="topbar-actions">
                ${topbarExtra}
                <div style="display:flex; align-items:center; gap:10px; margin-left:16px;">
                  <div
                    style="background:#1db3ab; color:#fff; width:36px; height:36px; border-radius:50%; display:flex; align-items:center; justify-content:center; font-weight:700; font-size:15px;">
                    <%=_u!=null?_u.getInitial():"A"%>
                  </div>
                  <div style="display:flex; flex-direction:column; line-height:1.2;">
                    <span style="font-size:13px; font-weight:700; color:#111827">
                      <%=_u!=null?_u.getFullName():"Admin"%>
                    </span>
                    <span style="font-size:11px; color:#6b7280">Administrator</span>
                  </div>
                </div>
              </div>
            </div>
            <div class="page">