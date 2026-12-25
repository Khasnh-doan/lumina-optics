<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <!DOCTYPE html>
      <html lang="vi">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Lumina Optics - Yêu thích</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
          .wl-container {
            max-width: 1200px;
            margin: 48px auto;
            padding: 0 24px;
          }

          .wl-header {
            text-align: center;
            margin-bottom: 40px;
          }

          .wl-title {
            font-size: 28px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
          }

          .wl-subtitle {
            font-size: 15px;
            color: #64748b;
          }

          .wl-empty {
            background: #f8fafc;
            border-radius: 12px;
            padding: 80px 20px;
            text-align: center;
            border: 1px dashed #cbd5e1;
          }

          .wl-empty i {
            font-size: 64px;
            color: #e2e8f0;
            margin-bottom: 24px;
          }

          .wl-empty h3 {
            font-size: 20px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 12px;
          }

          .wl-empty p {
            color: #64748b;
            margin-bottom: 24px;
          }

          .btn-primary {
            background: #1db3ab;
            color: white;
            padding: 12px 24px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: 0.2s;
            display: inline-block;
          }

          .btn-primary:hover {
            background: #16968f;
          }

          .wl-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
          }

          .wl-card {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            overflow: hidden;
            transition: 0.2s;
            position: relative;
            display: flex;
            flex-direction: column;
          }

          .wl-card:hover {
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            transform: translateY(-4px);
          }

          .wl-img-box {
            height: 280px;
            background: #f8fafc;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            padding: 24px;
          }

          .wl-img-box img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            mix-blend-mode: multiply;
          }

          .btn-remove {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 36px;
            height: 36px;
            background: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ef4444;
            text-decoration: none;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            border: none;
            cursor: pointer;
            transition: 0.2s;
          }

          .btn-remove:hover {
            background: #ef4444;
            color: white;
          }

          .wl-info {
            padding: 20px;
            flex: 1;
            display: flex;
            flex-direction: column;
          }

          .wl-cat {
            font-size: 12px;
            font-weight: 600;
            color: #1db3ab;
            text-transform: uppercase;
            margin-bottom: 8px;
          }

          .wl-name {
            font-size: 16px;
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 8px;
            text-decoration: none;
            line-height: 1.4;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
          }

          .wl-name:hover {
            color: #1db3ab;
          }

          .wl-price {
            font-size: 18px;
            font-weight: 700;
            color: #1e293b;
            margin-top: auto;
            margin-bottom: 16px;
          }

          .wl-date {
            font-size: 12px;
            color: #94a3b8;
            margin-bottom: 16px;
          }

          .btn-add-cart {
            width: 100%;
            background: white;
            color: #1e293b;
            border: 1px solid #cbd5e1;
            padding: 10px;
            border-radius: 6px;
            font-weight: 600;
            text-align: center;
            text-decoration: none;
            transition: 0.2s;
            font-size: 14px;
          }

          .btn-add-cart:hover {
            background: #f8fafc;
            border-color: #94a3b8;
          }
        </style>
      </head>

      <body style="background:#fff">
        <%@ include file="_nav.jsp" %>

          <div class="wl-container">
            <div class="wl-header">
              <h1 class="wl-title">Danh sách yêu thích</h1>
              <div class="wl-subtitle">Những sản phẩm bạn đang quan tâm tại Lumina Optics</div>
            </div>

            <c:choose>
              <c:when test="${empty wishlists}">
                <div class="wl-empty">
                  <i class="fa-regular fa-heart"></i>
                  <h3>Bạn chưa có sản phẩm yêu thích nào</h3>
                  <p>Lưu lại những khung kính bạn ưng ý nhất để dễ dàng theo dõi và mua sắm sau.</p>
                  <a href="${pageContext.request.contextPath}/shop" class="btn-primary"><i class="fa-solid fa-glasses"
                      style="margin-right:8px; font-size: 14px; color:white; margin-bottom:0"></i> Khám phá ngay</a>
                </div>
              </c:when>
              <c:otherwise>
                <div class="wl-grid">
                  <c:forEach var="w" items="${wishlists}">
                    <div class="wl-card">
                      <div class="wl-img-box">
                        <c:choose>
                          <c:when test="${not empty w.product.image}">
                            <a href="${pageContext.request.contextPath}/product?id=${w.product.id}">
                              <img src="${pageContext.request.contextPath}/${w.product.image}" alt="${w.product.name}">
                            </a>
                          </c:when>
                          <c:otherwise>
                            <i class="fa-solid fa-glasses" style="font-size: 40px; color: #cbd5e1;"></i>
                          </c:otherwise>
                        </c:choose>

                        <a href="${pageContext.request.contextPath}/wishlist?action=toggle&id=${w.product.id}"
                          class="btn-remove" title="Bỏ yêu thích">
                          <i class="fa-solid fa-trash-can"></i>
                        </a>
                      </div>

                      <div class="wl-info">
                        <div class="wl-cat">${w.product.categoryName}</div>
                        <a href="${pageContext.request.contextPath}/product?id=${w.product.id}"
                          class="wl-name">${w.product.name}</a>
                        <div class="wl-price">
                          <fmt:formatNumber value="${w.product.priceSell}" type="number" /> đ
                        </div>
                        <div class="wl-date">Thêm vào lúc: ${w.createdAt}</div>

                        <a href="${pageContext.request.contextPath}/product?id=${w.product.id}" class="btn-add-cart">Xem
                          chi tiết</a>
                      </div>
                    </div>
                  </c:forEach>
                </div>
              </c:otherwise>
            </c:choose>
          </div>

          <%@ include file="_footer.jsp" %>

      </body>

      </html>