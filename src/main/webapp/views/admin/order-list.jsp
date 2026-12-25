<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <% request.setAttribute("pageTitle","Đơn hàng"); request.setAttribute("pageIcon","fa fa-bag-shopping"); %>
        <%@ include file="_layout.jsp" %>

          <div class="card">
            <div class="card-head"><span class="card-title"><i class="fa fa-list"></i> Tất cả Đơn hàng</span></div>
            <div class="tbl-wrap">
              <table class="tbl">
                <thead>
                  <tr>
                    <th>#</th>
                    <th>Khách hàng</th>
                    <th>SĐT</th>
                    <th>Tổng tiền</th>
                    <th>Trạng thái</th>
                    <th>Ngày đặt</th>
                    <th>Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="o" items="${orders}">
                    <tr>
                      <td class="fw-6">#${o.id}</td>
                      <td class="fw-6">${o.customerName}</td>
                      <td class="text-muted">${o.customerPhone}</td>
                      <td class="fw-6 text-success">
                        <fmt:formatNumber value="${o.totalAmount}" type="number" />đ
                      </td>
                      <td><span class="badge ${o.statusClass}">${o.statusLabel}</span></td>
                      <td class="text-muted" style="font-size:12px">${o.createdAt}</td>
                      <td>
                        <div class="flex gap-8">
                          <a href="${pageContext.request.contextPath}/admin/orders?action=view&id=${o.id}"
                            class="btn btn-outline btn-sm"><i class="fa fa-eye"></i></a>
                          <c:if test="${o.status=='pending'}">
                            <a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${o.id}&val=confirmed"
                              class="btn btn-success btn-sm btn-icon" title="Xác nhận"><i class="fa fa-check"></i></a>
                            <a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${o.id}&val=cancelled"
                              class="btn btn-danger btn-sm btn-icon" title="Hủy"
                              onclick="return confirm('Hủy đơn #${o.id}?')"><i class="fa fa-xmark"></i></a>
                          </c:if>
                          <c:if test="${o.status=='confirmed'}">
                            <a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${o.id}&val=shipping"
                              class="btn btn-primary btn-sm btn-icon" title="Giao hàng"><i class="fa fa-truck"></i></a>
                          </c:if>
                          <c:if test="${o.status=='shipping'}">
                            <a href="${pageContext.request.contextPath}/admin/orders?action=status&id=${o.id}&val=done"
                              class="btn btn-success btn-sm btn-icon" title="Hoàn thành"><i
                                class="fa fa-check-double"></i></a>
                          </c:if>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                  <c:if test="${empty orders}">
                    <tr>
                      <td colspan="7" class="text-center text-muted" style="padding:32px">Chưa có Đơn hàng</td>
                    </tr>
                  </c:if>
                </tbody>
              </table>
            </div>
          </div>
          <%@ include file="_end.jsp" %>
