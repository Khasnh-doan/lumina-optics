<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <% com.kinhmat.model.User _cu=(com.kinhmat.model.User) session.getAttribute("loginUser"); String
        successId=request.getParameter("success"); %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
          <meta charset="UTF-8">
          <meta name="viewport" content="width=device-width,initial-scale=1">
          <title>Lumina Optics - Thanh toán</title>
          <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
          <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
          <style>
            body {
              background-color: #f8fafc !important;
            }

            .checkout-container {
              max-width: 1100px;
              margin: 40px auto;
              display: grid;
              grid-template-columns: 1.2fr 0.8fr;
              gap: 32px;
              padding: 0 24px;
            }

            .section-title {
              font-size: 15px;
              font-weight: 700;
              color: #10b981;
              display: flex;
              align-items: center;
              gap: 8px;
              margin-bottom: 24px;
            }

            .section-title i {
              color: #10b981;
            }

            .modern-form-group {
              position: relative;
              margin-bottom: 20px;
            }

            .modern-form-group i {
              position: absolute;
              left: 16px;
              top: 50%;
              transform: translateY(-50%);
              color: #94a3b8;
              z-index: 10;
            }

            .modern-input {
              width: 100%;
              background: #f1f5f9;
              border: 1px solid #e2e8f0;
              border-radius: 8px;
              padding: 16px 16px 16px 44px;
              font-size: 14px;
              font-weight: 500;
              color: #1e293b;
              outline: none;
              transition: all 0.2s;
            }

            .modern-input:focus {
              border-color: #10b981;
              background: #fff;
              box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
            }

            .modern-input::placeholder {
              color: #94a3b8;
              font-weight: 400;
            }

            .pm-title {
              font-size: 15px;
              font-weight: 700;
              color: #10b981;
              display: flex;
              align-items: center;
              gap: 8px;
              margin-bottom: 20px;
              margin-top: 40px;
            }

            .pm-title i {
              color: #10b981;
            }

            .pm-option {
              display: flex;
              align-items: center;
              padding: 16px;
              border: 1.5px solid #e2e8f0;
              border-radius: 8px;
              margin-bottom: 12px;
              cursor: pointer;
              transition: all 0.2s;
              background: #fff;
              position: relative;
            }

            .pm-option:hover {
              border-color: #cbd5e1;
            }

            .pm-option input[type="radio"] {
              display: none;
            }

            .pm-option-content {
              display: flex;
              align-items: center;
              gap: 16px;
              width: 100%;
            }

            .pm-icon-wrapper {
              width: 44px;
              height: 44px;
              border-radius: 8px;
              display: flex;
              align-items: center;
              justify-content: center;
              background: #f8fafc;
              border: 1px solid #f1f5f9;
              font-size: 18px;
            }

            .pm-text {
              flex: 1;
            }

            .pm-text-title {
              font-weight: 700;
              color: #1e293b;
              font-size: 14px;
              margin-bottom: 4px;
            }

            .pm-text-desc {
              font-size: 12px;
              color: #64748b;
            }

            .pm-option.active {
              border-color: #10b981;
              background: #f0fdf4;
            }

            .pm-check {
              color: #10b981;
              font-size: 18px;
              display: none;
            }

            .pm-option.active .pm-check {
              display: block;
            }

            .order-card {
              background: #fff;
              border-radius: 16px;
              padding: 24px;
              box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03);
              position: sticky;
              top: 24px;
            }

            .order-title {
              font-size: 16px;
              font-weight: 700;
              color: #1e293b;
              margin-bottom: 24px;
              padding-bottom: 16px;
              border-bottom: 1px solid #f1f5f9;
            }

            .order-item {
              display: flex;
              align-items: flex-start;
              gap: 16px;
              margin-bottom: 20px;
            }

            .order-item-img {
              width: 64px;
              height: 64px;
              background: #f8fafc;
              border-radius: 8px;
              border: 1px solid #f1f5f9;
              padding: 8px;
              object-fit: contain;
            }

            .order-item-info {
              flex: 1;
              margin-top: 2px;
            }

            .order-item-name {
              font-size: 14px;
              font-weight: 600;
              color: #1e293b;
              margin-bottom: 6px;
              line-height: 1.4;
            }

            .order-item-qty {
              font-size: 13px;
              color: #94a3b8;
            }

            .order-item-price {
              font-size: 14px;
              font-weight: 700;
              color: #475569;
              margin-top: 2px;
            }

            .summary-row {
              display: flex;
              justify-content: space-between;
              align-items: center;
              margin-bottom: 14px;
              font-size: 14px;
              color: #64748b;
            }

            .summary-total {
              display: flex;
              justify-content: space-between;
              align-items: center;
              margin-top: 24px;
              padding-top: 24px;
              border-top: 1px dashed #e2e8f0;
              margin-bottom: 24px;
            }

            .summary-total-label {
              font-size: 16px;
              font-weight: 700;
              color: #1e293b;
            }

            .summary-total-value {
              font-size: 22px;
              font-weight: 700;
              color: #10b981;
            }

            .btn-place-order {
              width: 100%;
              background: #10b981;
              color: white;
              border: none;
              padding: 16px;
              border-radius: 8px;
              font-size: 16px;
              font-weight: 700;
              cursor: pointer;
              transition: background 0.2s;
            }

            .btn-place-order:hover {
              background: #059669;
            }

            .trust-badges {
              margin-top: 24px;
              display: flex;
              flex-direction: column;
              gap: 12px;
            }

            .trust-badge {
              display: flex;
              align-items: center;
              gap: 8px;
              font-size: 13px;
              color: #64748b;
            }

            .trust-badge i {
              color: #10b981;
            }

            .back-btn {
              display: inline-flex;
              align-items: center;
              gap: 8px;
              color: #10b981;
              font-size: 14px;
              font-weight: 600;
              text-decoration: none;
              margin-top: 32px;
            }

            .back-btn:hover {
              text-decoration: underline;
            }

            @media(max-width: 900px) {
              .checkout-container {
                grid-template-columns: 1fr;
              }
            }
          </style>
        </head>

        <body>
          <%@ include file="_nav.jsp" %>

            <div class="checkout-container">

              <c:choose>
                <c:when test="${not empty orderSuccess}">
                  <div style="grid-column: 1 / -1; max-width:800px; margin: 0 auto; width: 100%;">
                    <!-- Top green header -->
                    <div
                      style="background:#10b981; color:#fff; border-radius:12px 12px 0 0; padding:24px; display:flex; justify-content:space-between; align-items:center;">
                      <div>
                        <div style="font-size:13px; opacity:0.9; margin-bottom:4px">Mã đơn hàng</div>
                        <div style="font-size:20px; font-weight:700; font-family:monospace">#${orderSuccess.id}</div>
                      </div>
                      <div
                        style="background:#fef3c7; color:#b45309; padding:6px 12px; border-radius:999px; font-size:13px; font-weight:600;">
                        Chờ xác nhận
                      </div>
                    </div>

                    <!-- Content card -->
                    <div
                      style="background:#fff; border:1px solid #e2e8f0; border-top:none; border-radius:0 0 16px 16px; padding:32px; box-shadow:0 4px 6px -1px rgba(0,0,0,0.05);">

                      <div style="margin-bottom:24px">
                        <div
                          style="font-size:15px; font-weight:700; color:#10b981; display:flex; align-items:center; gap:8px; margin-bottom:16px">
                          <i class="fa-solid fa-location-dot"></i> Thông tin giao hàng
                        </div>
                        <div style="padding-left:24px; color:#475569; font-size:14px; line-height:1.6">
                          <div style="font-weight:600; color:#1e293b; margin-bottom:4px">${orderSuccess.customerName}
                          </div>
                          <div>${orderSuccess.customerPhone}</div>
                          <div>${orderSuccess.customerAddress}</div>
                        </div>
                      </div>

                      <div style="margin-bottom:24px; padding-top:24px; border-top:1px dashed #e2e8f0">
                        <div
                          style="font-size:15px; font-weight:700; color:#10b981; display:flex; align-items:center; gap:8px; margin-bottom:12px">
                          <i class="fa-regular fa-credit-card"></i> Phương thức thanh toán
                        </div>
                        <div style="padding-left:24px; color:#475569; font-size:14px; font-weight:500">
                          Thanh toán theo phương thức đã chọn
                        </div>
                      </div>

                      <div style="margin-bottom:24px; padding-top:24px; border-top:1px dashed #e2e8f0">
                        <div
                          style="font-size:15px; font-weight:700; color:#10b981; display:flex; align-items:center; gap:8px; margin-bottom:16px">
                          <i class="fa-solid fa-box-open"></i> Sản phẩm đã đặt (${orderSuccess.details.size()})
                        </div>

                        <div style="padding-left:24px;">
                          <c:forEach var="detail" items="${orderSuccess.details}">
                            <div
                              style="display:flex; justify-content:space-between; align-items:flex-start; margin-bottom:16px">
                              <div style="display:flex; gap:16px">
                                <div
                                  style="width:48px;height:48px;background:#f8fafc;border:1px solid #f1f5f9;border-radius:8px;display:flex;align-items:center;justify-content:center;color:#cbd5e1;font-size:18px">
                                  <i class="fa-solid fa-glasses"></i>
                                </div>
                                <div>
                                  <div
                                    style="font-weight:600; color:#1e293b; font-size:14px; margin-bottom:4px; max-width:260px; line-height:1.4">
                                    ${detail.productName}</div>
                                  <div style="color:#94a3b8; font-size:13px">Số lượng: ${detail.quantity}</div>
                                </div>
                              </div>
                              <div style="font-weight:600; color:#475569; font-size:14px">
                                <fmt:formatNumber value="${detail.unitPrice * detail.quantity}" type="number" /> đ
                              </div>
                            </div>
                          </c:forEach>
                        </div>
                      </div>

                      <div style="padding-top:24px; border-top:1px solid #f1f5f9">
                        <div
                          style="display:flex; justify-content:space-between; margin-bottom:12px; font-size:14px; color:#64748b; padding-left:24px">
                          <span>Tạm tính</span>
                          <span style="font-weight:600; color:#1e293b">
                            <fmt:formatNumber value="${orderSuccess.totalAmount}" type="number" /> đ
                          </span>
                        </div>
                        <div
                          style="display:flex; justify-content:space-between; margin-bottom:12px; font-size:14px; color:#64748b; padding-left:24px">
                          <span>Giảm giá</span>
                          <span style="color:#10b981; font-weight:600">-0 đ</span>
                        </div>
                        <div
                          style="display:flex; justify-content:space-between; margin-bottom:16px; font-size:14px; color:#64748b; padding-left:24px">
                          <span>Phí vận chuyển</span>
                          <span style="color:#10b981; font-weight:600">Miễn phí</span>
                        </div>
                        <div
                          style="display:flex; justify-content:space-between; align-items:center; padding-top:20px; border-top:1px dashed #e2e8f0; padding-left:24px">
                          <span style="font-size:16px; font-weight:700; color:#1e293b">Tổng cộng</span>
                          <span style="font-size:22px; font-weight:700; color:#10b981">
                            <fmt:formatNumber value="${orderSuccess.totalAmount}" type="number" /> đ
                          </span>
                        </div>
                      </div>

                      <div style="display:flex; gap:16px; justify-content:center; margin-top:40px">
                        <a href="${pageContext.request.contextPath}/my-orders"
                          style="background:#fff; color:#10b981; border:2px solid #10b981; padding:12px 32px; border-radius:8px; font-weight:600; text-decoration:none; display:flex; align-items:center; gap:8px; transition:all 0.2s"><i
                            class="fa fa-eye"></i> Xem đơn hàng của tôi</a>
                        <a href="${pageContext.request.contextPath}/shop"
                          style="background:#10b981; color:#fff; border:2px solid #10b981; padding:12px 32px; border-radius:8px; font-weight:600; text-decoration:none; display:flex; align-items:center; gap:8px; transition:background 0.2s"><i
                            class="fa-solid fa-basket-shopping"></i> Tiếp tục mua sắm</a>
                      </div>
                    </div>
                  </div>
                </c:when>
                <c:otherwise>

                  <div class="checkout-left">
                    <c:if test="${not empty error}">
                      <div class="alert alert-danger"
                        style="background:#fef2f2; border:1px solid #fecaca; color:#ef4444; padding:16px; border-radius:8px; margin-bottom:24px">
                        <i class="fa fa-circle-exclamation"></i> ${error}
                      </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/checkout" method="post" id="checkoutForm">
                      <div class="section-title"><i class="fa-solid fa-location-dot"></i> Thông tin giao hàng</div>

                      <div class="modern-form-group">
                        <i class="fa-regular fa-user"></i>
                        <input type="text" name="name" class="modern-input" required
                          value="<%=_cu!=null?_cu.getFullName():""%>" placeholder="Họ và tên *">
                      </div>

                      <div class="modern-form-group">
                        <i class="fa-solid fa-phone"></i>
                        <input type="tel" name="phone" class="modern-input" required
                          value="<%=_cu!=null?(_cu.getPhone()!=null?_cu.getPhone():""):""%>"
                          placeholder="Số điện thoại *">
                      </div>

                      <div class="modern-form-group">
                        <i class="fa-solid fa-location-crosshairs"></i>
                        <input type="text" name="address" class="modern-input" required
                          value="<%=_cu!=null?(_cu.getAddress()!=null?_cu.getAddress():""):""%>"
                          placeholder="Địa chỉ giao hàng *">
                      </div>

                      <div class="modern-form-group" style="margin-bottom:0">
                        <textarea name="note" class="modern-input" rows="2" style="padding-left:16px; resize:vertical"
                          placeholder="Ghi chú (ví dụ: thời gian hay chỉ dẫn địa điểm giao hàng chi tiết hơn)"></textarea>
                      </div>

                      <div class="pm-title"><i class="fa-regular fa-credit-card"></i> Phương thức thanh toán</div>

                      <!-- COD Option -->
                      <label class="pm-option active" onclick="selectPayment(this)">
                        <input type="radio" name="payment" value="cod" checked>
                        <div class="pm-option-content">
                          <div class="pm-icon-wrapper" style="background:#fef3c7; color:#f59e0b; border-color:#fde68a">
                            <i class="fa-solid fa-money-bill-wave"></i>
                          </div>
                          <div class="pm-text">
                            <div class="pm-text-title">Thanh toán khi nhận hàng</div>
                            <div class="pm-text-desc">Thanh toán bằng tiền mặt khi nhận hàng</div>
                          </div>
                          <i class="fa-solid fa-circle-check pm-check"></i>
                        </div>
                      </label>

                      <!-- VNPay Option -->
                      <label class="pm-option" onclick="selectPayment(this)">
                        <input type="radio" name="payment" value="vnpay">
                        <div class="pm-option-content">
                          <div class="pm-icon-wrapper" style="background:#eff6ff; color:#3b82f6; border-color:#bfdbfe">
                            <b>VNP</b>
                          </div>
                          <div class="pm-text">
                            <div class="pm-text-title">VNPay</div>
                            <div class="pm-text-desc">Thanh toán qua VNPay (ATM/Visa/Master)</div>
                          </div>
                          <i class="fa-solid fa-circle-check pm-check"></i>
                        </div>
                      </label>

                      <a href="${pageContext.request.contextPath}/cart" class="back-btn"><i
                          class="fa fa-arrow-left"></i> Quay lại giỏ hàng</a>
                    </form>
                  </div>

                  <div class="checkout-right">
                    <div class="order-card">
                      <div class="order-title">Đơn hàng của bạn</div>

                      <div>
                        <c:forEach var="entry" items="${cart}">
                          <c:set var="item" value="${entry.value}" />
                          <div class="order-item">
                            <div class="order-item-img"
                              style="display:flex;align-items:center;justify-content:center;color:#cbd5e1;font-size:24px">
                              <i class="fa-solid fa-glasses"></i>
                            </div>
                            <div class="order-item-info">
                              <div class="order-item-name">${item.productName}</div>
                              <div class="order-item-qty">x${item.quantity}</div>
                            </div>
                            <div class="order-item-price">
                              <fmt:formatNumber value="${item.subtotal}" type="number" /> đ
                            </div>
                          </div>
                        </c:forEach>
                      </div>

                      <div style="margin-top:24px; padding-top:24px; border-top:1px solid #f1f5f9">
                        <div class="summary-row">
                          <span>Tạm tính</span>
                          <span style="font-weight:600; color:#1e293b">
                            <fmt:formatNumber value="${total}" type="number" /> đ
                          </span>
                        </div>
                        <div class="summary-row">
                          <span>Giảm giá</span>
                          <span style="color:#10b981; font-weight:600">-0 đ</span>
                        </div>
                        <div class="summary-row">
                          <span>Phí vận chuyển</span>
                          <span style="color:#10b981; font-weight:600">Miễn phí</span>
                        </div>
                      </div>

                      <div class="summary-total">
                        <span class="summary-total-label">Tổng cộng</span>
                        <span class="summary-total-value">
                          <fmt:formatNumber value="${total}" type="number" /> đ
                        </span>
                      </div>

                      <button type="submit" form="checkoutForm" class="btn-place-order">
                        Đặt hàng -
                        <fmt:formatNumber value="${total}" type="number" /> đ
                      </button>

                      <div class="trust-badges">
                        <div class="trust-badge">
                          <i class="fa-solid fa-shield"></i> Thanh toán an toàn & bảo mật
                        </div>
                        <div class="trust-badge">
                          <i class="fa-solid fa-truck"></i> Giao hàng toàn quốc
                        </div>
                      </div>
                    </div>
                  </div>
                </c:otherwise>
              </c:choose>

            </div>
            </div>

            <script>
              function selectPayment(el) {
                document.querySelectorAll('.pm-option').forEach(t => t.classList.remove('active'));
                el.classList.add('active');
                el.querySelector('input[type="radio"]').checked = true;
              }
            </script>
        </body>

        </html>