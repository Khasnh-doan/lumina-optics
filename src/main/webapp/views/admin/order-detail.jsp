<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt"%>
<% request.setAttribute("pageTitle","Chi tiết Đơn hàng"); request.setAttribute("pageIcon","fa fa-receipt");
   request.setAttribute("topbarExtra","<a href='"+request.getContextPath()+"/admin/orders' class='btn btn-outline btn-sm'><i class='fa fa-arrow-left'></i> Quay lại</a>"); %>
<%@ include file="_layout.jsp"%>

<div style="max-width:740px">
<div class="card">
  <div class="card-head">
    <span class="card-title">Đơn hàng <strong>#${order.id}</strong></span>
    <span class="badge ${order.statusClass}" style="font-size:13px;padding:5px 12px">${order.statusLabel}</span>
  </div>
  <div class="card-body">
    <div class="form-row" style="margin-bottom:16px">
      <div style="background:#f8fafc;border-radius:10px;padding:14px">
        <div style="font-size:11px;font-weight:600;text-transform:uppercase;color:#64748b;margin-bottom:8px">Thông tin khách hàng</div>
        <div class="fw-6" style="font-size:15px">${order.customerName}</div>
        <div class="text-muted mt-4"><i class="fa fa-phone" style="width:16px"></i> ${order.customerPhone}</div>
        <div class="text-muted mt-4"><i class="fa fa-location-dot" style="width:16px"></i> ${order.customerAddress}</div>
        <c:if test="${not empty order.note}"><div class="text-muted mt-4"><i class="fa fa-note-sticky" style="width:16px"></i> ${order.note}</div></c:if>
      </div>
      <div style="background:#f8fafc;border-radius:10px;padding:14px">
        <div style="font-size:11px;font-weight:600;text-transform:uppercase;color:#64748b;margin-bottom:8px">Thông tin đơn</div>
        <div class="text-muted">Ngày đặt: <strong style="color:#0f172a">${order.createdAt}</strong></div>
        <div class="text-muted mt-8">Trạng thái: <span class="badge ${order.statusClass}">${order.statusLabel}</span></div>
        <c:if test="${order.status=='pending'}">
          <div style="margin-top:12px;display:flex;gap:8px">
            <a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${order.id}&val=confirmed" class="btn btn-success btn-sm"><i class="fa fa-check"></i> Xác nhận</a>
            <a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${order.id}&val=cancelled" class="btn btn-danger btn-sm" onclick="return confirm('Hủy Đơn hàng nàyđ')"><i class="fa fa-xmark"></i> Hủy</a>
          </div>
        </c:if>
        <c:if test="${order.status=='confirmed'}"><div style="margin-top:12px"><a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${order.id}&val=shipping" class="btn btn-primary btn-sm"><i class="fa fa-truck"></i> Giao hàng</a></div></c:if>
        <c:if test="${order.status=='shipping'}"><div style="margin-top:12px"><a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${order.id}&val=done" class="btn btn-success btn-sm"><i class="fa fa-check-double"></i> Hoàn thành</a></div></c:if>
      </div>
    </div>
    <table class="tbl"><thead><tr><th>Sản phẩm</th><th>Đơn giá</th><th>SL</th><th class="text-right">Thành tiền</th></tr></thead>
    <tbody>
    <c:forEach var="d" items="${order.details}">
      <tr>
        <td><div class="fw-6">${d.productName}</div><div><code>${d.productCode}</code></div></td>
        <td><fmt:formatNumber value="${d.unitPrice}" type="number"/>đ</td>
        <td>${d.quantity}</td>
        <td class="text-right fw-6 text-success"><fmt:formatNumber value="${d.subtotal}" type="number"/>đ</td>
      </tr>
    </c:forEach>
    </tbody>
    <tfoot><tr><td colspan="3" class="text-right fw-6" style="padding:12px 14px">Tổng cộng:</td>
      <td class="text-right" style="padding:12px 14px;font-size:17px;font-weight:700;color:var(--success)"><fmt:formatNumber value="${order.totalAmount}" type="number"/>đ</td>
    </tr></tfoot></table>
  </div>
</div>
</div>
<%@ include file="_end.jsp"%>




