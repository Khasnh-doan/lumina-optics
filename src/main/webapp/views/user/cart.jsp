<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <!DOCTYPE html>
      <html lang="vi">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Lumina Optics</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
      </head>

      <body style="background:#f8fafc">
        <%@ include file="_nav.jsp" %>

          <div class="shop-wrap" style="max-width:900px">
            <div style="display:flex;align-items:center;gap:12px;margin-bottom:20px">
              <h1 style="font-size:22px;font-weight:700"><i class="fa fa-cart-shopping" style="color:#2563eb"></i> Giỏ
                hàng</h1>
              <c:if test="${not empty cart}">
                <span class="badge badge-primary">${cart.size()} sản phẩm</span>
              </c:if>
            </div>

            <c:choose>
              <c:when test="${empty cart}">
                <div class="card" style="text-align:center;padding:48px">
                  <i class="fa fa-cart-shopping"
                    style="font-size:48px;color:#e2e8f0;display:block;margin-bottom:16px"></i>
                  <h3 style="color:#475569;margin-bottom:8px">Giỏ hàng trống</h3>
                  <p style="color:#94a3b8;margin-bottom:20px">Hãy thêm sản phẩm vào giỏ hàng!</p>
                  <a href="${pageContext.request.contextPath}/shop" class="btn btn-primary"><i class="fa fa-store"></i>
                    Tiếp tục mua sắm</a>
                </div>
              </c:when>
              <c:otherwise>
                <div style="display:grid;grid-template-columns:1fr 320px;gap:20px;align-items:start">
                  <div class="card">
                    <div class="card-head">
                      <span class="card-title">Sản phẩm trong giỏ hàng</span>
                      <a href="${pageContext.request.contextPath}/cart?action=clear" class="btn btn-outline btn-sm"
                        onclick="return confirm('Xóa toàn bộ giỏ hàng')"><i class="fa fa-trash"></i> Xóa tất cả</a>
                    </div>
                    <div class="card-body">
                      <c:forEach var="entry" items="${cart}">
                        <c:set var="item" value="${entry.value}" />
                        <div class="cart-item">
                          <div
                            style="width:52px;height:52px;background:#f1f5f9;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:22px;color:#94a3b8;flex-shrink:0">
                            <i class="fa fa-glasses"></i>
                          </div>
                          <div style="flex:1;min-width:0">
                            <div class="fw-6" style="white-space:nowrap;overflow:hidden;text-overflow:ellipsis">
                              ${item.productName}</div>
                            <div style="font-size:12px;color:#94a3b8"><code>${item.productCode}</code></div>
                            <div style="color:#16a34a;font-weight:600;margin-top:2px">
                              <fmt:formatNumber value="${item.unitPrice}" type="number" />đ / cái
                            </div>
                          </div>
                          <div class="cart-qty">
                            <a href="${pageContext.request.contextPath}/cart?action=update&pid=${item.productId}&qty=${item.quantity-1}"
                              class="qty-btn">−</a>
                            <input type="number" value="${item.quantity}" min="1" class="qty-input"
                              onchange="location.href='${pageContext.request.contextPath}/cart?action=update&pid=${item.productId}&qty='+this.value">
                            <a href="${pageContext.request.contextPath}/cart?action=update&pid=${item.productId}&qty=${item.quantity+1}"
                              class="qty-btn">+</a>
                          </div>
                          <div style="min-width:90px;text-align:right">
                            <div class="fw-6 text-success">
                              <fmt:formatNumber value="${item.subtotal}" type="number" />đ
                            </div>
                            <a href="${pageContext.request.contextPath}/cart?action=remove&pid=${item.productId}"
                              style="font-size:12px;color:#ef4444;display:block;margin-top:4px"><i
                                class="fa fa-xmark"></i> Xóa</a>
                          </div>
                        </div>
                      </c:forEach>
                    </div>
                  </div>

                  <div>
                    <div class="card">
                      <div class="card-head"><span class="card-title">Tóm tắt đơn hàng</span></div>
                      <div class="card-body">
                        <div
                          style="display:flex;justify-content:space-between;margin-bottom:10px;font-size:14px;color:#64748b">
                          <span>Tạm tính (${cart.size()} sản phẩm)</span>
                          <span>
                            <fmt:formatNumber value="${total}" type="number" />đ
                          </span>
                        </div>
                        <div
                          style="display:flex;justify-content:space-between;margin-bottom:10px;font-size:14px;color:#64748b">
                          <span>Phí vận chuyển</span><span style="color:#16a34a">Miễn phí</span>
                        </div>
                        <hr class="divider">
                        <div
                          style="display:flex;justify-content:space-between;font-size:17px;font-weight:700;color:#0f172a">
                          <span>Tổng cộng</span>
                          <span style="color:#16a34a">
                            <fmt:formatNumber value="${total}" type="number" />đ
                          </span>
                        </div>
                        <a href="${pageContext.request.contextPath}/checkout" class="btn btn-primary w-full"
                          style="justify-content:center;padding:11px;margin-top:16px;font-size:15px">
                          <i class="fa fa-credit-card"></i> Đặt hàng ngay
                        </a>
                        <a href="${pageContext.request.contextPath}/shop" class="btn btn-outline w-full"
                          style="justify-content:center;margin-top:8px">
                          <i class="fa fa-arrow-left"></i> Tiếp tục mua sắm
                        </a>
                      </div>
                    </div>
                  </div>
                </div>
              </c:otherwise>
            </c:choose>
          </div>
      </body>

      </html>