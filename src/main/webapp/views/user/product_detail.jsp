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
        <style>
          /* Lumina Detail Theme */
          .detail-layout-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 24px;
            display: grid;
            grid-template-columns: 55% 45%;
            gap: 60px;
          }

          .detail-left {
            display: flex;
            flex-direction: column;
          }

          .main-img-box {
            background: #f8fafc;
            border-radius: 8px;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 500px;
            overflow: hidden;
            position: relative;
            margin-bottom: 24px;
          }

          .main-img-box img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            padding: 40px;
            mix-blend-mode: multiply;
          }

          .wishlist-btn-overlay {
            position: absolute;
            top: 16px;
            right: 16px;
            width: 40px;
            height: 40px;
            background: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            color: #94a3b8;
            font-size: 18px;
            text-decoration: none;
            transition: all 0.2s;
          }

          .wishlist-btn-overlay:hover,
          .wishlist-btn-overlay.active {
            color: #ef4444;
          }

          .detail-right {
            display: flex;
            flex-direction: column;
          }

          .dr-brand-cat {
            font-size: 13px;
            font-weight: 600;
            color: #1db3ab;
            display: flex;
            gap: 8px;
            margin-bottom: 8px;
            text-transform: uppercase;
          }

          .dr-brand-cat span {
            color: #94a3b8;
            font-weight: 500;
          }

          .dr-title {
            font-size: 28px;
            font-weight: 700;
            color: #1e293b;
            line-height: 1.3;
            margin-bottom: 12px;
          }

          .dr-rating {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #64748b;
            margin-bottom: 24px;
          }

          .dr-rating i {
            color: #fbbf24;
          }

          .dr-price {
            font-size: 28px;
            font-weight: 700;
            color: #1db3ab;
            margin-bottom: 24px;
          }

          .dr-desc {
            font-size: 15px;
            color: #475569;
            line-height: 1.6;
            margin-bottom: 24px;
            padding-bottom: 24px;
            border-bottom: 1px solid #e2e8f0;
          }

          .dr-specs {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 24px;
            font-size: 14px;
            color: #475569;
          }

          .dr-spec-item {
            display: flex;
            flex-direction: column;
          }

          .dr-spec-item strong {
            color: #1e293b;
            font-weight: 600;
            margin-bottom: 4px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
          }

          .dr-status {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #10b981;
            font-weight: 600;
            margin-bottom: 24px;
          }

          .dr-status i {
            font-size: 10px;
          }

          .dr-actions {
            display: flex;
            gap: 16px;
            margin-bottom: 32px;
          }

          .qty-wrapper {
            display: flex;
            align-items: center;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            height: 48px;
            background: white;
            padding: 0 4px;
          }

          .qty-btn {
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f8fafc;
            border: none;
            border-radius: 4px;
            font-size: 18px;
            color: #475569;
            cursor: pointer;
            transition: background 0.2s;
          }

          .qty-btn:hover {
            background: #e2e8f0;
          }

          .qty-input {
            width: 40px;
            text-align: center;
            border: none;
            font-size: 15px;
            font-weight: 600;
            color: #1e293b;
            background: transparent;
          }

          .btn-add {
            flex: 1;
            height: 48px;
            background: #1db3ab;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.2s;
          }

          .btn-add:hover {
            background: #16968f;
          }

          .dr-features {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            border-top: 1px solid #e2e8f0;
            padding-top: 24px;
            text-align: center;
            font-size: 12px;
            color: #64748b;
            font-weight: 500;
          }

          .dr-features i {
            font-size: 20px;
            display: block;
            margin-bottom: 8px;
            color: #f59e0b;
          }

          .tabs-section {
            margin-top: 60px;
            grid-column: 1 / -1;
          }

          .tabs-nav {
            display: flex;
            gap: 32px;
            border-bottom: 1px solid #e2e8f0;
            margin-bottom: 24px;
          }

          .tab-link {
            font-size: 15px;
            font-weight: 600;
            color: #94a3b8;
            padding-bottom: 12px;
            cursor: pointer;
            position: relative;
          }

          .tab-link.active {
            color: #1db3ab;
          }

          .tab-link.active::after {
            content: '';
            position: absolute;
            bottom: -1px;
            left: 0;
            width: 100%;
            height: 2px;
            background: #1db3ab;
          }

          .tab-content {
            font-size: 15px;
            color: #475569;
            line-height: 1.7;
            display: none;
          }

          .tab-content.active {
            display: block;
          }

          .spec-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 24px;
          }

          .spec-table td {
            padding: 12px 0;
            border-bottom: 1px solid #f1f5f9;
            font-size: 14px;
          }

          .spec-table td:first-child {
            color: #64748b;
            width: 40%;
          }

          .spec-table td:last-child {
            color: #1e293b;
            font-weight: 500;
            text-align: right;
          }

          @media(max-width: 900px) {
            .detail-layout-container {
              grid-template-columns: 1fr;
              gap: 32px;
            }

            .main-img-box {
              height: 400px;
            }
          }
        </style>
      </head>

      <body style="background:#fff">
        <%@ include file="_nav.jsp" %>

          <div class="detail-layout-container">

            <div class="detail-left">
              <div class="main-img-box">
                <c:choose>
                  <c:when test="${not empty p.image}">
                    <img src="${pageContext.request.contextPath}/${p.image}" alt="${p.name}">
                  </c:when>
                  <c:otherwise>
                    <i class="fa-solid fa-glasses" style="font-size: 80px; color: #cbd5e1;"></i>
                  </c:otherwise>
                </c:choose>
                <a href="${pageContext.request.contextPath}/wishlist?action=toggle&id=${p.id}"
                  class="wishlist-btn-overlay" title="Yêu thích">
                  <i class="fa-regular fa-heart"></i>
                </a>
              </div>
            </div>

            <div class="detail-right">
              <div class="dr-brand-cat">
                ${empty p.brand ? 'Thương hiệu' : p.brand} <span>•</span> <a
                  href="${pageContext.request.contextPath}/shop?catId=${catId}"
                  style="color:inherit;text-decoration:none">${p.categoryName}</a>
              </div>

              <h1 class="dr-title">${p.name}</h1>

              <div class="dr-rating">
                <span style="color:#fbbf24"><i class="fa-solid fa-star"></i></span>
                <span style="font-weight:600; color:#1e293b">${avgRating == 0 ? '5.0' : String.format("%.1f",
                  avgRating)}</span>
                <span>(${reviews.size()} đánh giá)</span>
                <span style="color:#cbd5e1">|</span>
                <span>Đã bán ${p.quantity * 2}</span>
              </div>

              <div class="dr-price">
                <c:choose>
                  <c:when test="${p.onSale}">
                    <span style="background:linear-gradient(135deg,#ff4e50,#f44336);color:#fff;font-size:13px;font-weight:700;padding:4px 10px;border-radius:6px;margin-right:12px;vertical-align:middle;">-${p.salePercent}%</span>
                    <fmt:formatNumber value="${p.salePrice}" type="number" /> đ
                    <span style="font-size:16px;color:#94a3b8;text-decoration:line-through;font-weight:400;margin-left:8px;"><fmt:formatNumber value="${p.priceSell}" type="number" /> đ</span>
                  </c:when>
                  <c:otherwise>
                    <fmt:formatNumber value="${p.priceSell}" type="number" /> đ
                  </c:otherwise>
                </c:choose>
              </div>

              <div class="dr-desc">
                ${not empty p.description ? p.description : 'Kính mắt chính hãng, thiết kế thời trang hiện đại sang
                trọng, phù hợp với mọi khuôn mặt, mang lại sự thoải mái khi đeo trong thời gian dài.'}
              </div>

              <div class="dr-specs">
                <div class="dr-spec-item">
                  <strong>Giới tính</strong>
                  Unisex
                </div>
                <div class="dr-spec-item">
                  <strong>Chất liệu</strong>
                  Acetate
                </div>
                <div class="dr-spec-item">
                  <strong>Lọc ánh sáng xanh</strong>
                  <span style="color:#10b981"><i class="fa fa-check"></i> Có</span>
                </div>
              </div>

              <c:choose>
                <c:when test="${p.quantity > 0}">
                  <div class="dr-status"><i class="fa fa-circle"></i> Còn hàng (${p.quantity} sản phẩm)</div>
                  <form action="${pageContext.request.contextPath}/cart" method="get" class="dr-actions">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="pid" value="${p.id}">
                    <div
                      style="font-size:14px; font-weight:600; color:#475569; display:flex; align-items:center; margin-right:8px">
                      Số lượng:</div>
                    <div class="qty-wrapper">
                      <button type="button" class="qty-btn"
                        onclick="document.getElementById('qtyInput').stepDown()">-</button>
                      <input type="number" id="qtyInput" name="qty" class="qty-input" value="1" min="1"
                        max="${p.quantity}">
                      <button type="button" class="qty-btn"
                        onclick="document.getElementById('qtyInput').stepUp()">+</button>
                    </div>
                    <button type="submit" class="btn-add"><i class="fa fa-cart-shopping"></i> Thêm vào giỏ hàng</button>
                  </form>
                </c:when>
                <c:otherwise>
                  <div class="dr-status" style="color:#ef4444"><i class="fa fa-circle"></i> Tạm hết hàng</div>
                  <div class="dr-actions">
                    <button class="btn-add" disabled style="background:#cbd5e1; cursor:not-allowed"><i
                        class="fa fa-times"></i> Hết hàng</button>
                  </div>
                </c:otherwise>
              </c:choose>

              <div class="dr-features">
                <div>
                  <i class="fa-solid fa-shield-halved" style="color:#10b981"></i>
                  Hàng chính hãng 100%
                </div>
                <div>
                  <i class="fa-solid fa-truck-fast" style="color:#3b82f6"></i>
                  Miễn phí vận chuyển
                </div>
                <div>
                  <i class="fa-solid fa-rotate-left" style="color:#f59e0b"></i>
                  Đổi trả trong 30 ngày
                </div>
              </div>
            </div>

            <div class="tabs-section">
              <div class="tabs-nav">
                <div class="tab-link active" onclick="switchTab(this, 'tab1')">Mô tả sản phẩm</div>
                <div class="tab-link" onclick="switchTab(this, 'tab2')">Đánh giá (${reviews.size()})</div>
              </div>

              <div class="tab-content active" id="tab1">
                <p style="margin-bottom:24px">${not empty p.description ? p.description : 'Sản phẩm với thiết kế sang
                  trọng, tinh tế. Gọng kính được làm từ chất liệu Acetate cao cấp, bền bỉ và nhẹ nhàng. Sản phẩm chính
                  hãng với tem chống hàng giả. Phù hợp cho mọi khuôn mặt, mang lại sự thoải mái khi đeo trong thời gian
                  dài.'}</p>

                <h3 style="font-size:16px;font-weight:700;color:#1e293b;margin-bottom:16px">Thông số chi tiết</h3>
                <table class="spec-table">
                  <tr>
                    <td>Chất liệu gọng</td>
                    <td>Acetate</td>
                  </tr>
                  <tr>
                    <td>Giới tính</td>
                    <td>Unisex</td>
                  </tr>
                  <tr>
                    <td>Chống tia UV</td>
                    <td>Không</td>
                  </tr>
                  <tr>
                    <td>Lọc ánh sáng xanh</td>
                    <td style="color:#10b981">Có</td>
                  </tr>
                </table>
              </div>

              <div class="tab-content" id="tab2">
                <div style="margin-bottom: 32px; padding-bottom: 24px; border-bottom: 1px solid #e2e8f0;">
                  <h3 style="font-size:16px;font-weight:700;color:#1e293b;margin-bottom:16px">Gửi đánh giá của bạn</h3>
                  <c:choose>
                    <c:when test="${not empty sessionScope.loginUser}">
                      <form action="${pageContext.request.contextPath}/review" method="post"
                        style="display:flex; flex-direction:column; gap:16px;">
                        <input type="hidden" name="productId" value="${p.id}">
                        <div style="display:flex; align-items:center; gap:12px;">
                          <label style="font-size:14px; font-weight:600; color:#475569;">Chất lượng sản phẩm:</label>
                          <select name="rating"
                            style="padding:10px 16px; border:1.5px solid #e2e8f0; border-radius:8px; outline:none; font-size:14px; font-weight:500; cursor:pointer">
                            <option value="5">⭐⭐⭐⭐⭐ Ngon lành</option>
                            <option value="4">⭐⭐⭐⭐ Hài lòng</option>
                            <option value="3">⭐⭐⭐ Tạm được</option>
                            <option value="2">⭐⭐ Kém</option>
                            <option value="1">⭐ Quá tệ</option>
                          </select>
                        </div>
                        <textarea name="comment" rows="4" placeholder="Chia sẻ trải nghiệm của bạn về sản phẩm này..."
                          style="padding:16px; border:1.5px solid #e2e8f0; border-radius:8px; outline:none; font-size:14px; resize:vertical; font-family:inherit; transition:border 0.2s"
                          onfocus="this.style.borderColor='#1db3ab'"
                          onblur="this.style.borderColor='#e2e8f0'"></textarea>
                        <button type="submit"
                          style="align-self:flex-start; background:#1db3ab; color:#fff; border:none; padding:12px 28px; border-radius:8px; font-weight:600; cursor:pointer; transition:background 0.2s"
                          onmouseover="this.style.background='#16968f'" onmouseout="this.style.background='#1db3ab'"><i
                            class="fa fa-paper-plane" style="margin-right:6px"></i> Gửi đánh giá</button>
                      </form>
                    </c:when>
                    <c:otherwise>
                      <div
                        style="padding:20px; background:#f8fafc; border-radius:8px; color:#64748b; font-size:14px; border: 1px dashed #e2e8f0; display:flex; align-items:center; gap:12px">
                        <i class="fa-solid fa-circle-info" style="font-size:20px; color:#1db3ab"></i>
                        <div>Vui lòng <a href="${pageContext.request.contextPath}/login"
                            style="color:#1db3ab; font-weight:600; text-decoration:none">đăng nhập</a> để gửi đánh giá
                          và nhận xét về sản phẩm.</div>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </div>

                <h3 style="font-size:16px;font-weight:700;color:#1e293b;margin-bottom:20px">Đánh giá từ khách hàng</h3>
                <c:choose>
                  <c:when test="${empty reviews}">
                    <div
                      style="text-align:center; padding:48px 20px; color:#94a3b8; background:#f8fafc; border-radius:12px; border:1px dashed #e2e8f0">
                      <i class="fa-regular fa-comments"
                        style="font-size:40px; margin-bottom:16px; display:block; color:#cbd5e1"></i>
                      <div style="font-weight:500; color:#475569; margin-bottom:4px">Chưa có đánh giá nào</div>
                      <div style="font-size:13px">Hãy là người đầu tiên chia sẻ cảm nhận về sản phẩm này!</div>
                    </div>
                  </c:when>
                  <c:otherwise>
                    <div style="display:flex; flex-direction:column; gap:20px;">
                      <c:forEach var="r" items="${reviews}">
                        <div
                          style="padding:20px; background:#fff; border:1px solid #f1f5f9; border-radius:12px; box-shadow:0 2px 8px rgba(0,0,0,0.02)">
                          <div
                            style="display:flex; justify-content:space-between; margin-bottom:12px; align-items:flex-start">
                            <div style="display:flex; align-items:center; gap:12px">
                              <div
                                style="width:40px; height:40px; border-radius:50%; background:#f1f5f9; display:flex; align-items:center; justify-content:center; color:#94a3b8; font-size:18px">
                                <i class="fa-solid fa-user"></i>
                              </div>
                              <div>
                                <div style="font-weight:600; color:#1e293b; font-size:15px;">${r.userName}</div>
                                <div style="color:#fbbf24; font-size:11px; margin-top:2px;">
                                  <c:forEach begin="1" end="${r.rating}"><i class="fa-solid fa-star"></i></c:forEach>
                                  <c:forEach begin="1" end="${5 - r.rating}"><i class="fa-regular fa-star"
                                      style="color:#e2e8f0"></i></c:forEach>
                                </div>
                              </div>
                            </div>
                            <div style="color:#94a3b8; font-size:12px; font-weight:500">${r.createdAt}</div>
                          </div>
                          <div style="color:#475569; font-size:15px; line-height:1.6; padding-left:52px;">
                            ${not empty r.comment ? r.comment : '<i style="color:#94a3b8">Bình luận trống.</i>'}
                          </div>
                        </div>
                      </c:forEach>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>

          </div>

          <%@ include file="_footer.jsp" %>

            <script>
              function switchTab(el, tabId) {
                document.querySelectorAll('.tab-link').forEach(t => t.classList.remove('active'));
                document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));
                el.classList.add('active');
                document.getElementById(tabId).classList.add('active');
              }
            </script>
      </body>

      </html>