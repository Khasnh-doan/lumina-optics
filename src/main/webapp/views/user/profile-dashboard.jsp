<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width,initial-scale=1">
                <title>Hồ sơ cá nhân - Lumina Optics</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
                    rel="stylesheet">
                <style>
                    *,
                    *::before,
                    *::after {
                        box-sizing: border-box;
                        margin: 0;
                        padding: 0;
                    }

                    body {
                        font-family: 'Inter', sans-serif;
                        background: #f1f5f9;
                        color: #1e293b;
                    }

                    /* ── Profile Page Layout ── */
                    .pd-page {
                        display: grid;
                        grid-template-columns: 260px 1fr;
                        gap: 0;
                        min-height: calc(100vh - 60px);
                    }

                    /* ── Sidebar ── */
                    .pd-sidebar {
                        background: #fff;
                        border-right: 1px solid #e2e8f0;
                        padding: 32px 20px 24px;
                        position: sticky;
                        top: 60px;
                        height: calc(100vh - 60px);
                        overflow-y: auto;
                    }

                    .pd-user-card {
                        text-align: center;
                        padding-bottom: 24px;
                        border-bottom: 1px solid #f1f5f9;
                        margin-bottom: 20px;
                    }

                    .pd-avatar {
                        width: 72px;
                        height: 72px;
                        border-radius: 50%;
                        background: linear-gradient(135deg, #1db3ab, #0891b2);
                        color: #fff;
                        font-size: 28px;
                        font-weight: 800;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        margin: 0 auto 12px;
                        box-shadow: 0 4px 16px rgba(29, 179, 171, .25);
                    }

                    .pd-user-name {
                        font-size: 15px;
                        font-weight: 700;
                        color: #1e293b;
                        margin-bottom: 3px;
                    }

                    .pd-user-email {
                        font-size: 12px;
                        color: #94a3b8;
                    }

                    .pd-user-badge {
                        display: inline-flex;
                        align-items: center;
                        gap: 4px;
                        background: #ecfdf5;
                        color: #059669;
                        border-radius: 999px;
                        font-size: 11px;
                        font-weight: 600;
                        padding: 3px 10px;
                        margin-top: 8px;
                    }

                    /* Sidebar Menu */
                    .pd-menu {
                        list-style: none;
                    }

                    .pd-menu-item {
                        margin-bottom: 4px;
                    }

                    .pd-menu-link {
                        display: flex;
                        align-items: center;
                        gap: 12px;
                        padding: 11px 14px;
                        border-radius: 10px;
                        text-decoration: none;
                        color: #475569;
                        font-size: 14px;
                        font-weight: 500;
                        transition: all .15s;
                    }

                    .pd-menu-link i {
                        font-size: 15px;
                        width: 18px;
                        text-align: center;
                    }

                    .pd-menu-link:hover {
                        background: #f8fafc;
                        color: #1db3ab;
                    }

                    .pd-menu-link.active {
                        background: #f0fdfb;
                        color: #1db3ab;
                        font-weight: 700;
                    }

                    .pd-menu-divider {
                        height: 1px;
                        background: #f1f5f9;
                        margin: 12px 0;
                    }

                    .pd-menu-link.danger {
                        color: #ef4444;
                    }

                    .pd-menu-link.danger:hover {
                        background: #fff1f1;
                    }

                    /* ── Main Content ── */
                    .pd-main {
                        padding: 28px 32px;
                    }

                    /* Content Card */
                    .pd-card {
                        background: #fff;
                        border-radius: 14px;
                        box-shadow: 0 1px 4px rgba(0, 0, 0, .06);
                        overflow: hidden;
                    }

                    .pd-card-header {
                        display: flex;
                        align-items: center;
                        justify-content: space-between;
                        padding: 20px 24px;
                        border-bottom: 1px solid #f1f5f9;
                    }

                    .pd-card-title {
                        font-size: 17px;
                        font-weight: 700;
                        color: #1e293b;
                        display: flex;
                        align-items: center;
                        gap: 10px;
                    }

                    .pd-card-title i {
                        color: #1db3ab;
                    }

                    .pd-card-body {
                        padding: 24px;
                    }

                    /* ── Info Form ── */
                    .form-grid {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 20px;
                    }

                    .form-grid.full {
                        grid-template-columns: 1fr;
                    }

                    .form-field {
                        display: flex;
                        flex-direction: column;
                        gap: 6px;
                    }

                    .form-field label {
                        font-size: 13px;
                        font-weight: 600;
                        color: #374151;
                    }

                    .form-field input,
                    .form-field select,
                    .form-field textarea {
                        width: 100%;
                        padding: 11px 14px;
                        border: 1.5px solid #e2e8f0;
                        border-radius: 9px;
                        font-size: 14px;
                        color: #1e293b;
                        outline: none;
                        transition: border .2s, box-shadow .2s;
                        font-family: 'Inter', sans-serif;
                        background: #fafafa;
                    }

                    .form-field input:focus,
                    .form-field textarea:focus {
                        border-color: #1db3ab;
                        background: #fff;
                        box-shadow: 0 0 0 3px rgba(29, 179, 171, .12);
                    }

                    .form-field input[readonly] {
                        background: #f1f5f9;
                        color: #94a3b8;
                        cursor: default;
                    }

                    .form-actions {
                        display: flex;
                        gap: 12px;
                        margin-top: 28px;
                    }

                    .btn-save {
                        padding: 11px 28px;
                        background: #1db3ab;
                        color: #fff;
                        border: none;
                        border-radius: 9px;
                        font-size: 14px;
                        font-weight: 700;
                        cursor: pointer;
                        display: inline-flex;
                        align-items: center;
                        gap: 8px;
                        transition: all .15s;
                        font-family: 'Inter', sans-serif;
                    }

                    .btn-save:hover {
                        background: #159c95;
                        box-shadow: 0 4px 14px rgba(29, 179, 171, .3);
                    }

                    /* Alert messages */
                    .pd-alert-success {
                        background: #f0fdf4;
                        border: 1px solid #bbf7d0;
                        color: #166534;
                        border-radius: 8px;
                        padding: 12px 16px;
                        font-size: 14px;
                        display: flex;
                        align-items: center;
                        gap: 10px;
                        margin-bottom: 20px;
                    }

                    .pd-alert-error {
                        background: #fff1f1;
                        border: 1px solid #fecaca;
                        color: #b91c1c;
                        border-radius: 8px;
                        padding: 12px 16px;
                        font-size: 14px;
                        display: flex;
                        align-items: center;
                        gap: 10px;
                        margin-bottom: 20px;
                    }

                    /* ── Order Tabs ── */
                    .ord-tabs {
                        display: flex;
                        gap: 0;
                        padding: 0 24px;
                        border-bottom: 1px solid #f1f5f9;
                        overflow-x: auto;
                    }

                    .ord-tab {
                        padding: 14px 16px;
                        border: none;
                        background: none;
                        cursor: pointer;
                        color: #64748b;
                        font-size: 13px;
                        font-weight: 500;
                        border-bottom: 2.5px solid transparent;
                        white-space: nowrap;
                        display: flex;
                        align-items: center;
                        gap: 6px;
                        transition: all .15s;
                        font-family: 'Inter', sans-serif;
                    }

                    .ord-tab:hover {
                        color: #1db3ab;
                    }

                    .ord-tab.active {
                        color: #1db3ab;
                        border-bottom-color: #1db3ab;
                        font-weight: 700;
                    }

                    .ord-tab .dot {
                        width: 7px;
                        height: 7px;
                        border-radius: 50%;
                        display: inline-block;
                    }

                    /* Order List */
                    .ord-list {
                        padding: 0 24px 24px;
                    }

                    .ord-card {
                        display: flex;
                        align-items: center;
                        gap: 16px;
                        border: 1.5px solid #f1f5f9;
                        border-radius: 12px;
                        padding: 16px;
                        margin-top: 16px;
                        transition: all .2s;
                    }

                    .ord-card:hover {
                        border-color: #1db3ab;
                        box-shadow: 0 4px 16px rgba(29, 179, 171, .08);
                    }

                    .ord-img {
                        width: 72px;
                        height: 72px;
                        border-radius: 10px;
                        background: #f1f5f9;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: #cbd5e1;
                        font-size: 28px;
                        flex-shrink: 0;
                    }

                    .ord-info {
                        flex: 1;
                        min-width: 0;
                    }

                    .ord-code {
                        font-size: 12px;
                        color: #94a3b8;
                        font-weight: 600;
                        margin-bottom: 4px;
                    }

                    .ord-name {
                        font-size: 14px;
                        font-weight: 600;
                        color: #1e293b;
                        margin-bottom: 4px;
                        white-space: nowrap;
                        overflow: hidden;
                        text-overflow: ellipsis;
                    }

                    .ord-qty {
                        font-size: 12px;
                        color: #64748b;
                    }

                    .ord-right {
                        display: flex;
                        flex-direction: column;
                        align-items: flex-end;
                        gap: 8px;
                        flex-shrink: 0;
                    }

                    .ord-price {
                        font-size: 16px;
                        font-weight: 800;
                        color: #1db3ab;
                    }

                    .ord-status {
                        display: inline-flex;
                        align-items: center;
                        gap: 5px;
                        padding: 4px 12px;
                        border-radius: 999px;
                        font-size: 12px;
                        font-weight: 600;
                    }

                    .s-pending {
                        background: #fef3c7;
                        color: #92400e;
                    }

                    .s-confirmed {
                        background: #dbeafe;
                        color: #1e3a8a;
                    }

                    .s-shipping {
                        background: #ede9fe;
                        color: #4c1d95;
                    }

                    .s-completed {
                        background: #dcfce7;
                        color: #14532d;
                    }

                    .s-cancelled {
                        background: #fee2e2;
                        color: #7f1d1d;
                    }

                    .ord-btns {
                        display: flex;
                        gap: 8px;
                    }

                    .ord-btn {
                        padding: 6px 14px;
                        border: 1.5px solid #e2e8f0;
                        border-radius: 7px;
                        font-size: 12px;
                        font-weight: 600;
                        color: #475569;
                        text-decoration: none;
                        display: inline-flex;
                        align-items: center;
                        gap: 6px;
                        transition: all .15s;
                    }

                    .ord-btn:hover {
                        border-color: #1db3ab;
                        color: #1db3ab;
                    }

                    .ord-btn.cancel {
                        color: #ef4444;
                        border-color: #fecaca;
                    }

                    .ord-btn.cancel:hover {
                        background: #fff1f1;
                    }

                    /* Empty state */
                    .empty-box {
                        text-align: center;
                        padding: 60px 24px;
                    }

                    .empty-box i {
                        font-size: 56px;
                        color: #e2e8f0;
                        display: block;
                        margin-bottom: 16px;
                    }

                    .empty-box p {
                        font-size: 15px;
                        color: #94a3b8;
                        margin-bottom: 20px;
                        font-weight: 500;
                    }

                    .btn-shop {
                        display: inline-flex;
                        align-items: center;
                        gap: 8px;
                        padding: 10px 24px;
                        background: #1db3ab;
                        color: #fff;
                        border-radius: 9px;
                        font-size: 14px;
                        font-weight: 700;
                        text-decoration: none;
                        transition: all .15s;
                    }

                    .btn-shop:hover {
                        background: #159c95;
                    }

                    /* Password Change section */
                    .section-divider {
                        height: 1px;
                        background: #f1f5f9;
                        margin: 28px 0;
                    }

                    .section-title {
                        font-size: 15px;
                        font-weight: 700;
                        color: #1e293b;
                        margin-bottom: 18px;
                        display: flex;
                        align-items: center;
                        gap: 8px;
                    }

                    .section-title i {
                        color: #1db3ab;
                        font-size: 14px;
                    }

                    .pass-input-wrap {
                        position: relative;
                    }

                    .pass-input-wrap input {
                        padding-right: 44px;
                    }

                    .pass-eye {
                        position: absolute;
                        right: 14px;
                        top: 50%;
                        transform: translateY(-50%);
                        color: #94a3b8;
                        cursor: pointer;
                        font-size: 14px;
                    }

                    @media (max-width: 900px) {
                        .pd-page {
                            grid-template-columns: 1fr;
                        }

                        .pd-sidebar {
                            position: static;
                            height: auto;
                            border-right: none;
                            border-bottom: 1px solid #e2e8f0;
                        }

                        .pd-main {
                            padding: 16px;
                        }
                    }
                </style>
            </head>

            <body>

                <%@ include file="_nav.jsp" %>

                    <div class="pd-page">

                        <!-- ─── Sidebar ─── -->
                        <aside class="pd-sidebar">
                            <div class="pd-user-card">
                                <div class="pd-avatar">
                                    <c:if test="${not empty sessionScope.loginUser}">
                                        <c:set var="fc">${sessionScope.loginUser.fullName.substring(0,1)}</c:set>
                                        ${fc.toUpperCase()}
                                    </c:if>
                                </div>
                                <div class="pd-user-name">
                                    <c:out value="${sessionScope.loginUser.fullName}" default="Khách" />
                                </div>
                                <div class="pd-user-email">
                                    <c:out value="${sessionScope.loginUser.email}" default="" />
                                </div>
                                <div class="pd-user-badge"><i class="fa fa-circle-check"></i> Thành viên</div>
                            </div>

                            <ul class="pd-menu">
                                <li class="pd-menu-item">
                                    <a href="${pageContext.request.contextPath}/profile"
                                        class="pd-menu-link ${empty param.tab || param.tab == 'info' ? 'active' : ''}">
                                        <i class="fas fa-user"></i> Thông tin cá nhân
                                    </a>
                                </li>
                                <li class="pd-menu-item">
                                    <a href="${pageContext.request.contextPath}/profile?tab=orders"
                                        class="pd-menu-link ${param.tab == 'orders' ? 'active' : ''}">
                                        <i class="fas fa-bag-shopping"></i> Đơn hàng của tôi
                                    </a>
                                </li>
                                <li class="pd-menu-item">
                                    <a href="${pageContext.request.contextPath}/wishlist" class="pd-menu-link">
                                        <i class="fas fa-heart"></i> Danh sách yêu thích
                                    </a>
                                </li>
                                <div class="pd-menu-divider"></div>
                                <li class="pd-menu-item">
                                    <a href="${pageContext.request.contextPath}/logout" class="pd-menu-link danger">
                                        <i class="fas fa-right-from-bracket"></i> Đăng xuất
                                    </a>
                                </li>
                            </ul>
                        </aside>

                        <!-- ─── Main ─── -->
                        <main class="pd-main">

                            <!-- ======== Personal Info Tab ======== -->
                            <c:if test="${empty param.tab || param.tab == 'info'}">
                                <div class="pd-card">
                                    <div class="pd-card-header">
                                        <div class="pd-card-title"><i class="fas fa-user-circle"></i> Thông tin cá nhân
                                        </div>
                                    </div>
                                    <div class="pd-card-body">

                                        <!-- Alert -->
                                        <c:if test="${param.msg == 'updated'}">
                                            <div class="pd-alert-success"><i class="fa fa-check-circle"></i> Cập nhật
                                                thông tin thành công!</div>
                                        </c:if>
                                        <c:if test="${not empty error}">
                                            <div class="pd-alert-error"><i class="fa fa-circle-exclamation"></i>
                                                ${error}</div>
                                        </c:if>

                                        <form method="POST" action="${pageContext.request.contextPath}/profile">
                                            <input type="hidden" name="type" value="profile">

                                            <div class="form-grid">
                                                <div class="form-field">
                                                    <label>Họ và tên <span style="color:#ef4444">*</span></label>
                                                    <input type="text" name="fullName"
                                                        value="${sessionScope.loginUser.fullName}" required
                                                        placeholder="Nguyễn Văn A">
                                                </div>
                                                <div class="form-field">
                                                    <label>Email</label>
                                                    <input type="email" name="email"
                                                        value="${sessionScope.loginUser.email}"
                                                        placeholder="email@example.com">
                                                </div>
                                                <div class="form-field">
                                                    <label>Số điện thoại</label>
                                                    <input type="tel" name="phone"
                                                        value="${sessionScope.loginUser.phone}"
                                                        placeholder="0912 345 678">
                                                </div>
                                                <div class="form-field">
                                                    <label>Địa chỉ</label>
                                                    <input type="text" name="address"
                                                        value="${sessionScope.loginUser.address}"
                                                        placeholder="12 Trần Hưng Đạo, Q.1, TP.HCM">
                                                </div>
                                            </div>

                                            <div class="form-actions">
                                                <button type="submit" class="btn-save">
                                                    <i class="fas fa-floppy-disk"></i> Lưu thay đổi
                                                </button>
                                            </div>
                                        </form>

                                        <div class="section-divider"></div>

                                        <!-- Change password section -->
                                        <div class="section-title"><i class="fas fa-lock"></i> Đổi mật khẩu</div>
                                        <form method="POST" action="${pageContext.request.contextPath}/profile">
                                            <input type="hidden" name="type" value="password">
                                            <div class="form-grid">
                                                <div class="form-field">
                                                    <label>Mật khẩu hiện tại</label>
                                                    <div class="pass-input-wrap">
                                                        <input type="password" name="oldPassword" id="pwd0"
                                                            placeholder="••••••••">
                                                        <i class="fa fa-eye pass-eye"
                                                            onclick="togglePwd('pwd0',this)"></i>
                                                    </div>
                                                </div>
                                                <div class="form-field"><!-- spacer --></div>
                                                <div class="form-field">
                                                    <label>Mật khẩu mới</label>
                                                    <div class="pass-input-wrap">
                                                        <input type="password" name="newPassword" id="pwd1"
                                                            placeholder="••••••••" minlength="6">
                                                        <i class="fa fa-eye pass-eye"
                                                            onclick="togglePwd('pwd1',this)"></i>
                                                    </div>
                                                </div>
                                                <div class="form-field">
                                                    <label>Xác nhận mật khẩu mới</label>
                                                    <div class="pass-input-wrap">
                                                        <input type="password" name="confirmPassword" id="pwd2"
                                                            placeholder="••••••••" minlength="6">
                                                        <i class="fa fa-eye pass-eye"
                                                            onclick="togglePwd('pwd2',this)"></i>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="form-actions">
                                                <button type="submit" class="btn-save" style="background:#475569">
                                                    <i class="fas fa-lock"></i> Đổi mật khẩu
                                                </button>
                                            </div>
                                        </form>

                                    </div>
                                </div>
                            </c:if>

                            <!-- ======== Orders Tab ======== -->
                            <c:if test="${param.tab == 'orders'}">
                                <div class="pd-card">
                                    <div class="pd-card-header">
                                        <div class="pd-card-title"><i class="fas fa-bag-shopping"></i> Đơn hàng của tôi
                                        </div>
                                    </div>

                                    <!-- Filter tabs -->
                                    <div class="ord-tabs">
                                        <button
                                            class="ord-tab ${empty param.filter || param.filter == 'all' ? 'active' : ''}"
                                            onclick="filterOrders('all')">Tất cả</button>
                                        <button class="ord-tab ${param.filter == 'pending' ? 'active' : ''}"
                                            onclick="filterOrders('pending')">
                                            <span class="dot" style="background:#f59e0b"></span> Chờ xác nhận
                                        </button>
                                        <button class="ord-tab ${param.filter == 'confirmed' ? 'active' : ''}"
                                            onclick="filterOrders('confirmed')">
                                            <span class="dot" style="background:#3b82f6"></span> Đã xác nhận
                                        </button>
                                        <button class="ord-tab ${param.filter == 'shipping' ? 'active' : ''}"
                                            onclick="filterOrders('shipping')">
                                            <span class="dot" style="background:#8b5cf6"></span> Đang giao
                                        </button>
                                        <button class="ord-tab ${param.filter == 'done' ? 'active' : ''}"
                                            onclick="filterOrders('done')">
                                            <span class="dot" style="background:#10b981"></span> Hoàn thành
                                        </button>
                                        <button class="ord-tab ${param.filter == 'cancelled' ? 'active' : ''}"
                                            onclick="filterOrders('cancelled')">
                                            <span class="dot" style="background:#ef4444"></span> Đã hủy
                                        </button>
                                    </div>

                                    <!-- Order list -->
                                    <div class="ord-list">
                                        <c:choose>
                                            <c:when test="${empty orders}">
                                                <div class="empty-box">
                                                    <i class="fas fa-bag-shopping"></i>
                                                    <p>Chưa có đơn hàng nào</p>
                                                    <a href="${pageContext.request.contextPath}/shop" class="btn-shop">
                                                        <i class="fas fa-store"></i> Mua sắm ngay
                                                    </a>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <c:forEach var="order" items="${orders}">
                                                    <div class="ord-card">
                                                        <div class="ord-img">
                                                            <c:choose>
                                                                <c:when test="${not empty order.details && order.details.size() > 0 && not empty order.details.get(0).productImage}">
                                                                    <img src="${pageContext.request.contextPath}/${order.details.get(0).productImage}" alt="Product" style="width:100%;height:100%;object-fit:cover;">
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <i class="fas fa-glasses"></i>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                        <div class="ord-info">
                                                            <div class="ord-code">
                                                                #${order.id} &nbsp;·&nbsp; ${order.createdAt}
                                                            </div>
                                                            <div class="ord-name">
                                                                <c:choose>
                                                                    <c:when
                                                                        test="${not empty order.details && order.details.size() > 0}">
                                                                        ${order.details.get(0).productName}
                                                                        <c:if test="${order.details.size() > 1}">
                                                                            <span style="color:#94a3b8; font-size:12px">
                                                                                + ${order.details.size()-1} sản phẩm
                                                                                khác
                                                                            </span>
                                                                        </c:if>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span
                                                                            style="color:#94a3b8">${order.customerName}</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                            <div class="ord-qty">
                                                                <c:if test="${not empty order.details}">
                                                                    <c:set var="totalQty" value="0" />
                                                                    <c:forEach var="d" items="${order.details}">
                                                                        <c:set var="totalQty"
                                                                            value="${totalQty + d.quantity}" />
                                                                    </c:forEach>
                                                                    Số lượng: ${totalQty}
                                                                </c:if>
                                                            </div>
                                                        </div>
                                                        <div class="ord-right">
                                                            <div class="ord-price">
                                                                <fmt:formatNumber value="${order.totalAmount}"
                                                                    type="number" />đ
                                                            </div>
                                                            <div class="ord-status
                       <c:choose>
                         <c:when test=" ${order.status=='pending' }">s-pending</c:when>
                                                                <c:when test="${order.status == 'confirmed'}">
                                                                    s-confirmed</c:when>
                                                                <c:when test="${order.status == 'shipping'}">s-shipping
                                                                </c:when>
                                                                <c:when test="${order.status == 'done'}">
                                                                    s-completed</c:when>
                                                                <c:when test="${order.status == 'cancelled'}">
                                                                    s-cancelled</c:when>
                                                                <c:otherwise>s-pending</c:otherwise>
                                        </c:choose>">
                                        <c:choose>
                                            <c:when test="${order.status == 'pending'}">Chờ xác nhận</c:when>
                                            <c:when test="${order.status == 'confirmed'}">Đã xác nhận</c:when>
                                            <c:when test="${order.status == 'shipping'}">Đang giao</c:when>
                                            <c:when test="${order.status == 'done'}">Hoàn thành</c:when>
                                            <c:when test="${order.status == 'cancelled'}">Đã hủy</c:when>
                                            <c:otherwise>${order.status}</c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="ord-btns">
                                        <a href="${pageContext.request.contextPath}/my-orders?action=view&id=${order.id}"
                                            class="ord-btn">
                                            <i class="fas fa-eye"></i> Chi tiết
                                        </a>
                                        <c:if test="${order.status == 'pending'}">
                                            <a href="${pageContext.request.contextPath}/my-orders?action=cancel&id=${order.id}"
                                                class="ord-btn cancel"
                                                onclick="return confirm('Bạn có chắc muốn hủy đơn #${order.id}?')">
                                                <i class="fas fa-times"></i> Hủy đơn
                                            </a>
                                        </c:if>
                                    </div>
                                </div>
                                </c:forEach>
                                </c:otherwise>
                                </c:choose>
                    </div>
                    </div>
                    </c:if>

                    </main>
                    </div>

                    <script>
                        function filterOrders(status) {
                            const base = '${pageContext.request.contextPath}/profile?tab=orders';
                            window.location.href = status === 'all' ? base : base + '&filter=' + status;
                        }
                        function togglePwd(id, icon) {
                            const inp = document.getElementById(id);
                            inp.type = inp.type === 'password' ? 'text' : 'password';
                            icon.classList.toggle('fa-eye');
                            icon.classList.toggle('fa-eye-slash');
                        }
                    </script>
            </body>

            </html>