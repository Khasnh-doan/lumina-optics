<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <% request.setAttribute("pageTitle","Người dùng"); request.setAttribute("pageIcon","fa fa-users"); %>
      <%@ include file="_layout.jsp" %>

        <div class="stats" style="grid-template-columns:repeat(3,1fr);margin-bottom:20px">
          <div class="stat">
            <div class="stat-icon si-blue"><i class="fa fa-users"></i></div>
            <div>
              <div class="stat-val">${totalAll}</div>
              <div class="stat-lbl">Tổng người dùng</div>
            </div>
          </div>
          <div class="stat">
            <div class="stat-icon si-purple"><i class="fa fa-shield-halved"></i></div>
            <div>
              <div class="stat-val">${totalAdmin}</div>
              <div class="stat-lbl">Quản trị viên</div>
            </div>
          </div>
          <div class="stat">
            <div class="stat-icon si-green"><i class="fa fa-user"></i></div>
            <div>
              <div class="stat-val">${totalCustomer}</div>
              <div class="stat-lbl">Khách hàng</div>
            </div>
          </div>
        </div>

        <div class="card">
          <div class="card-head"><span class="card-title"><i class="fa fa-list"></i> Danh sách tài khoản</span></div>
          <div class="tbl-wrap">
            <table class="tbl">
              <thead>
                <tr>
                  <th>#</th>
                  <th>Người dùng</th>
                  <th>Tên đăng nhập</th>
                  <th>Email</th>
                  <th>SĐT</th>
                  <th>Vai trò</th>
                  <th>Trạng thái</th>
                  <th>Ngày tạo</th>
                  <th>Thao tác</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="u" items="${users}" varStatus="s">
                  <tr>
                    <td class="text-muted">${s.count}</td>
                    <td>
                      <div class="flex items-center gap-8">
                        <div class="avatar-lg" style="width:34px;height:34px;font-size:13px">${u.initial}</div>
                        <div>
                          <div class="fw-6">${u.fullName}</div>
                        </div>
                      </div>
                    </td>
                    <td><code>${u.username}</code></td>
                    <td class="text-muted">${u.email}</td>
                    <td class="text-muted">${u.phone}</td>
                    <td>
                      <c:choose>
                        <c:when test="${u.role=='admin'}"><span class="badge badge-primary"><i
                              class="fa fa-shield-halved"></i> Admin</span></c:when>
                        <c:otherwise><span class="badge badge-secondary"><i class="fa fa-user"></i> Khách hàng</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${u.status==1}"><span class="badge badge-success">Hoạt động</span></c:when>
                        <c:otherwise><span class="badge badge-danger">Đã khóa</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td class="text-muted" style="font-size:12px">${u.createdAt}</td>
                    <td>
                      <div class="flex gap-8">
                        <a href="${pageContext.request.contextPath}/admin/users?action=view&id=${u.id}"
                          class="btn btn-outline btn-sm btn-icon" title="Chi tiết"><i class="fa fa-eye"></i></a>
                        <c:if test="${u.role!='admin'}">
                          <c:set var="_action" value="${u.status==1 ? 'Khoá' : 'Mở khoá'}" />
                          <a href="${pageContext.request.contextPath}/admin/users?action=toggle&id=${u.id}"
                            class="btn ${u.status==1?'btn-warning':'btn-success'} btn-sm btn-icon"
                            title="${u.status==1?'Khóa tài khoản':'Mở khóa'}"
                            onclick="return confirm('${_action} tài khoản ${u.username}?')">
                            <i class="fa ${u.status==1?'fa-lock':'fa-lock-open'}"></i>
                          </a>
                          <a href="${pageContext.request.contextPath}/admin/users?action=resetpw&id=${u.id}"
                            class="btn btn-outline btn-sm btn-icon" title="Reset mật khẩu về 123456"
                            onclick="return confirm('Reset mật khẩu ${u.username} về 123456?')">
                            <i class="fa fa-key"></i>
                          </a>
                        </c:if>
                      </div>
                    </td>
                  </tr>
                </c:forEach>
                <c:if test="${empty users}">
                  <tr>
                    <td colspan="9" class="text-center text-muted" style="padding:32px">Không có người dùng</td>
                  </tr>
                </c:if>
              </tbody>
            </table>
          </div>
        </div>
        <%@ include file="_end.jsp" %>
