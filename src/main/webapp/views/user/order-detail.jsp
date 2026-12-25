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

          <div class="shop-wrap" style="max-width:720px">

            <%-- Banner thanh toán VNPay thành công --%>
              <c:if test="${param.payment == 'success'}">
                <div
                  style="background:#dcfce7;border:1px solid #86efac;border-radius:10px;padding:14px 18px;margin-bottom:20px;display:flex;align-items:center;gap:12px">
                  <i class="fa fa-circle-check" style="color:#16a34a;font-size:22px"></i>
                  <div>
                    <div style="font-weight:700;color:#15803d;font-size:15px">Thanh toán VNPay thành công!</div>
                    <div style="color:#166534;font-size:13px;margin-top:2px">Đơn hàng của bạn đã được xác nhận. Cảm ơn
                      bạn đã mua sắm!</div>
                  </div>
                </div>
              </c:if>

              <div style="display:flex;align-items:center;gap:10px;margin-bottom:20px">
                <a href="${pageContext.request.contextPath}/my-orders" class="btn btn-outline btn-sm"><i
                    class="fa fa-arrow-left"></i> Quay lại</a>
                <h1 style="font-size:20px;font-weight:700">Đơn hàng <span style="color:#2563eb">#${order.id}</span></h1>
                <span class="badge ${order.statusClass}"
                  style="font-size:13px;padding:4px 12px">${order.statusLabel}</span>
              </div>

              <%-- Stepper trạng thái --%>
                <div class="card" style="margin-bottom:16px">
                  <div class="card-body">
                    <div class="stepper">
                      <c:set var="states" value="${['pending','confirmed','shipping','done']}" />
                      <c:set var="labels" value="${['Chờ xác nhận','Đã xác nhận','Đang giao','Hoàn thành']}" />
                      <c:set var="icons" value="${['fa-clock','fa-check','fa-truck','fa-check-double']}" />
                      <%-- fallback dùng điều kiđn đơn giản --%>
                        <c:forEach var="st"
                          items="${[['pending','Chờ xác nhận','fa-clock'],['confirmed','Đã xác nhận','fa-check'],['shipping','Đang giao','fa-truck'],['done','Hoàn thành','fa-check-double']]}"
                          varStatus="i">
                          <c:set var="isDone"
                            value="${order.status=='done' or (order.status=='shipping' and i.index < 2) or (order.status=='confirmed' and i.index < 1)}" />
                          <c:set var="isActive" value="${st[0]==order.status}" />
                          <div class="step ${isDone?'done':''} ${isActive? 'active':''}">
                            <div class="step-dot"><i class="fa ${st[2]}"></i></div>
                            <div class="step-label">${st[1]}</div>
                          </div>
                          <c:if test="${!i.last}">
                            <div class="step-line ${isDone?'done':''}"></div>
                          </c:if>
                        </c:forEach>
                    </div>
                    <c:if test="${order.status=='cancelled'}">
                      <div class="alert alert-danger" style="margin-top:8px"><i class="fa fa-xmark-circle"></i> Đơn hàng
                        đã bđ hủy</div>
                    </c:if>
                  </div>
                </div>

                <div class="form-row" style="margin-bottom:16px">
                  <div class="card" style="margin-bottom:0">
                    <div class="card-body">
                      <div
                        style="font-size:11px;font-weight:600;text-transform:uppercase;color:#64748b;margin-bottom:8px">
                        Địa chỉ giao hàng</div>
                      <div class="fw-6">${order.customerName}</div>
                      <div class="text-muted mt-4"><i class="fa fa-phone" style="width:16px"></i> ${order.customerPhone}
                      </div>
                      <div class="text-muted mt-4"><i class="fa fa-location-dot" style="width:16px"></i>
                        ${order.customerAddress}</div>
                      <c:if test="${not empty order.note}">
                        <div class="text-muted mt-4"><i class="fa fa-note-sticky" style="width:16px"></i> ${order.note}
                        </div>
                      </c:if>
                    </div>
                  </div>
                  <div class="card" style="margin-bottom:0">
                    <div class="card-body">
                      <div
                        style="font-size:11px;font-weight:600;text-transform:uppercase;color:#64748b;margin-bottom:8px">
                        Thông tin đơn</div>
                      <div class="text-muted">Ngày đặt: <strong style="color:#0f172a">${order.createdAt}</strong></div>
                      <div class="text-muted mt-8">Thanh toán: <strong>
                          <c:choose>
                            <c:when test="${order.paymentMethod == 'vnpay'}">VNPay (Online)</c:when>
                            <c:otherwise>Thanh toán khi nhận hàng</c:otherwise>
                          </c:choose>
                        </strong></div>
                    </div>
                  </div>
                </div>

                <div class="card">
                  <div class="card-head"><span class="card-title">Sản phẩm đặt mua</span></div>
                  <table class="tbl">
                    <thead>
                      <tr>
                        <th>Sản phẩm</th>
                        <th>Đơn giá</th>
                        <th>SL</th>
                        <th class="text-right">Thành tiền</th>
                      </tr>
                    </thead>
                    <tbody>
                      <c:forEach var="d" items="${order.details}">
                        <tr>
                          <td>
                            <div class="fw-6">${d.productName}</div><code>${d.productCode}</code>
                          </td>
                          <td>
                            <fmt:formatNumber value="${d.unitPrice}" type="number" />đ
                          </td>
                          <td>${d.quantity}</td>
                          <td class="text-right fw-6 text-success">
                            <fmt:formatNumber value="${d.subtotal}" type="number" />đ
                          </td>
                        </tr>
                      </c:forEach>
                    </tbody>
                    <tfoot>
                      <tr>
                        <td colspan="3" class="text-right fw-6" style="padding:12px 14px">Tổng cộng:</td>
                        <td class="text-right" style="padding:12px 14px;font-size:18px;font-weight:700;color:#16a34a">
                          <fmt:formatNumber value="${order.totalAmount}" type="number" />đ
                        </td>
                      </tr>
                    </tfoot>
                  </table>
                </div>
          </div>
      </body>

      </html>