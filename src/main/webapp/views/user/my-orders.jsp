<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Lumina Optics</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body style="background:#f8fafc">
<%@ include file="_nav.jsp" %>

<div class="shop-wrap" style="max-width:860px">
  <h1 style="font-size:22px;font-weight:700;margin-bottom:20px"><i class="fa fa-bag-shopping" style="color:#2563eb"></i> Đơn hàng của tôi</h1>

  <c:choose>
    <c:when test="${empty orders}">
      <div class="card" style="text-align:center;padding:48px">
        <i class="fa fa-bag-shopping" style="font-size:48px;color:#e2e8f0;display:block;margin-bottom:16px"></i>
        <h3 style="color:#475569;margin-bottom:8px">Chưa có Đơn hàng nào</h3>
        <a href="${pageContext.request.contextPath}/shop" class="btn btn-primary" style="margin-top:12px"><i class="fa fa-store"></i> Mua sắm ngay</a>
      </div>
    </c:when>
    <c:otherwise>
      <div class="card">
        <div class="tbl-wrap"><table class="tbl">
          <thead><tr><th>#</th><th>Ngày đặt</th><th>Địa chỉ</th><th>Tổng tiền</th><th>Trạng thái</th><th></th></tr></thead>
          <tbody>
          <c:forEach var="o" items="${orders}">
            <tr>
              <td class="fw-6">#${o.id}</td>
              <td class="text-muted" style="font-size:12px">${o.createdAt}</td>
              <td class="text-muted" style="max-width:180px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">${o.customerAddress}</td>
              <td class="fw-6 text-success"><fmt:formatNumber value="${o.totalAmount}" type="number"/>đ</td>
              <td><span class="badge ${o.statusClass}">${o.statusLabel}</span></td>
              <td>
                <div style="display:flex;gap:8px">
                  <a href="${pageContext.request.contextPath}/my-orders?action=view&id=${o.id}" class="btn btn-outline btn-sm"><i class="fa fa-eye"></i> Xem</a>
                  <c:if test="${o.status == 'pending'}">
                    <a href="${pageContext.request.contextPath}/my-orders?action=cancel&id=${o.id}" class="btn btn-outline btn-sm" style="color:#ef4444;border-color:#ef4444" onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng #${o.id} không?')"><i class="fa fa-times"></i> Hủy</a>
                  </c:if>
                </div>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table></div>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>



