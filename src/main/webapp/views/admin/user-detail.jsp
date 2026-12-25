<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Chi tiết người dùng"); request.setAttribute("pageIcon","fa fa-user");
   request.setAttribute("topbarExtra","<a href='"+request.getContextPath()+"/admin/users' class='btn btn-outline btn-sm'><i class='fa fa-arrow-left'></i> Quay lại</a>"); %>
<%@ include file="_layout.jsp"%>

<div style="max-width:600px">
<div class="card">
  <div class="card-head">
    <div style="display:flex;align-items:center;gap:12px">
      <div class="avatar-lg">${user.initial}</div>
      <div>
        <div class="fw-6" style="font-size:16px">${user.fullName}</div>
        <div class="text-muted">@${user.username}</div>
      </div>
    </div>
    <span class="badge ${user.role=='admin'?'badge-primary':'badge-secondary'}" style="font-size:13px;padding:5px 12px">
      ${user.role=='admin'?'Admin':'Khách hàng'}
    </span>
  </div>
  <div class="card-body">
    <table class="tbl">
      <tbody>
        <tr><td class="text-muted" style="width:150px">Họ tên</td><td class="fw-6">${user.fullName}</td></tr>
        <tr><td class="text-muted">Tên đăng nhập</td><td><code>${user.username}</code></td></tr>
        <tr><td class="text-muted">Email</td><td>${not empty user.email?user.email:'—'}</td></tr>
        <tr><td class="text-muted">Số điện thoại</td><td>${not empty user.phone?user.phone:'—'}</td></tr>
        <tr><td class="text-muted">�ĐịĐịa chỉỉ</td><td>${not empty user.address?user.address:'—'}</td></tr>
        <tr><td class="text-muted">Vai trò</td><td><span class="badge ${user.role=='admin'?'badge-primary':'badge-secondary'}">${user.role=='admin'?'Admin':'Khách hàng'}</span></td></tr>
        <tr><td class="text-muted">Trạng thái</td><td><span class="badge ${user.status==1?'badge-success':'badge-danger'}">${user.status==1?'Hoạt động':'Đã khóa'}</span></td></tr>
        <tr><td class="text-muted">Ngày tạo</td><td class="text-muted">${user.createdAt}</td></tr>
      </tbody>
    </table>
    <c:if test="${user.role!='admin'}">
      <div style="display:flex;gap:8px;margin-top:16px">
        <c:set var="_action" value="${user.status==1 ? 'Khoá' : 'Mở khoá'}"/>
        <a href="${pageContext.request.contextPath}/admin/users?action=toggle&id=${user.id}"
           class="btn ${user.status==1?'btn-warning':'btn-success'} btn-sm"
           onclick="return confirm('${_action} t\u00e0i kho\u1ea3n ${user.username}?')">
          <i class="fa ${user.status==1?'fa-lock':'fa-lock-open'}"></i> ${user.status==1?'Khoá tài khoản':'Mở khoá'}
        </a>
        <a href="${pageContext.request.contextPath}/admin/users?action=resetpw&id=${user.id}"
           class="btn btn-outline btn-sm" onclick="return confirm('Reset mật khẩu về 123456?')">
          <i class="fa fa-key"></i> Reset mật khẩu
        </a>
      </div>
    </c:if>
  </div>
</div>
</div>

<%@ include file="_end.jsp"%>





