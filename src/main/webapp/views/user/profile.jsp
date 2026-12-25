<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%  com.kinhmat.model.User _pu = (com.kinhmat.model.User) session.getAttribute("loginUser"); %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Lumina Optics</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
.tab-pills{display:flex;gap:4px;margin-bottom:20px;background:#f1f5f9;border-radius:10px;padding:4px}
.tab-pill{flex:1;padding:8px;border-radius:8px;border:none;background:none;font-size:13px;font-weight:500;color:#64748b;cursor:pointer;transition:all .15s;text-align:center}
.tab-pill.active{background:#fff;color:#0f172a;box-shadow:0 1px 4px rgba(0,0,0,.1)}
.tab-content{display:none}.tab-content.active{display:block}
</style>
</head>
<body style="background:#f8fafc">
<%@ include file="_nav.jsp" %>

<div class="shop-wrap" style="max-width:640px">
  <div style="display:flex;align-items:center;gap:16px;margin-bottom:24px">
    <div class="avatar-lg" style="width:60px;height:60px;font-size:24px"><%=_pu.getInitial()%></div>
    <div>
      <h1 style="font-size:20px;font-weight:700"><%=_pu.getFullName()%></h1>
      <div class="text-muted" style="font-size:13px">@<%=_pu.getUsername()%> · <span class="badge ${_pu.isAdmin()?'badge-primary':'badge-secondary'}">${loginUser.role=='admin'?'Quản trị viên':'Khách hàng'}</span></div>
    </div>
  </div>

  <c:if test="${not empty msg}"><div class="alert alert-success"><i class="fa fa-check-circle"></i> ${msg}</div></c:if>

  <div class="tab-pills">
    <button class="tab-pill active" onclick="showTab('info',this)"><i class="fa fa-user"></i> Thông tin</button>
    <button class="tab-pill"        onclick="showTab('pw',this)"><i class="fa fa-lock"></i> Mật khẩu</button>
  </div>

  <div id="tab-info" class="tab-content active">
    <div class="card">
      <div class="card-head"><span class="card-title">Thông tin cá nhân</span></div>
      <div class="card-body">
        <form action="${pageContext.request.contextPath}/profile" method="post">
          <input type="hidden" name="type" value="profile">
          <div class="form-row">
            <div class="form-group"><label class="form-label">Họ và tên</label><input name="fullName" class="form-control" value="<%=_pu.getFullName()%>" required></div>
            <div class="form-group"><label class="form-label">Số điện thoại</label><input name="phone" class="form-control" value="<%=_pu.getPhone()!=null?_pu.getPhone():""%>"></div>
          </div>
          <div class="form-group"><label class="form-label">Email</label><input type="email" name="email" class="form-control" value="<%=_pu.getEmail()!=null?_pu.getEmail():""%>"></div>
          <div class="form-group"><label class="form-label">Địa chỉ</label><textarea name="address" class="form-control" rows="2"><%=_pu.getAddress()!=null?_pu.getAddress():""%></textarea></div>
          <button type="submit" class="btn btn-primary"><i class="fa fa-save"></i> Lưu thay đổi</button>
        </form>
      </div>
    </div>
  </div>

  <div id="tab-pw" class="tab-content">
    <div class="card">
      <div class="card-head"><span class="card-title">Đổi mật khẩu</span></div>
      <div class="card-body">
        <c:if test="${not empty pwError}"><div class="alert alert-danger"><i class="fa fa-circle-exclamation"></i> ${pwError}</div></c:if>
        <form action="${pageContext.request.contextPath}/profile" method="post">
          <input type="hidden" name="type" value="password">
          <div class="form-group"><label class="form-label">Mật khẩu hiện tại</label><input type="password" name="current" class="form-control" required></div>
          <div class="form-group"><label class="form-label">Mật khẩu mới</label><input type="password" name="newPass" class="form-control" required minlength="6"></div>
          <button type="submit" class="btn btn-primary"><i class="fa fa-lock"></i> Đổi mật khẩu</button>
        </form>
      </div>
    </div>
  </div>
</div>

<script>
function showTab(id,btn){
  document.querySelectorAll('.tab-content').forEach(t=>t.classList.remove('active'));
  document.querySelectorAll('.tab-pill').forEach(b=>b.classList.remove('active'));
  document.getElementById('tab-'+id).classList.add('active');
  btn.classList.add('active');
}
</script>
</body>
</html>



