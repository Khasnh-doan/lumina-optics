<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <% request.setAttribute("pageTitle", "Quản lý sản phẩm" ); request.setAttribute("pageIcon", "fa-solid fa-glasses"
        ); String btnClass="btn btn-primary" ; String btnStyle="padding:8px 16px; font-weight:600; border-radius:8px;" ;
        String topbarX="<a href='" + request.getContextPath() + "/admin/products?action=add' " + "class='" + btnClass
        + "' style='" + btnStyle + "'>" + "<i class='fa fa-plus'></i> Thêm sản phẩm</a>" ;
        request.setAttribute("topbarExtra", topbarX); %>
        <%@ include file="_layout.jsp" %>

          <style>
            /* Filter bar */
            .filter-bar {
              background: #fff;
              padding: 16px 24px;
              border-radius: 12px;
              box-shadow: 0 1px 3px rgba(0, 0, 0, .05);
              margin-bottom: 20px;
              display: flex;
              gap: 16px;
              align-items: flex-end;
              flex-wrap: wrap;
            }

            .filter-group {
              flex: 1;
              min-width: 200px;
            }

            .filter-group label {
              display: block;
              font-size: 13px;
              font-weight: 600;
              color: #475569;
              margin-bottom: 6px;
            }

            .filter-group input,
            .filter-group select {
              width: 100%;
              padding: 9px 12px;
              border: 1.5px solid #e2e8f0;
              border-radius: 8px;
              font-size: 13px;
              outline: none;
              transition: all .2s;
            }

            .filter-group input:focus,
            .filter-group select:focus {
              border-color: #1db3ab;
              box-shadow: 0 0 0 3px rgba(29, 179, 171, .1);
            }

            .filter-actions {
              display: flex;
              gap: 10px;
            }

            .btn-filter {
              height: 40px;
              padding: 0 16px;
              border-radius: 8px;
              font-weight: 600;
              display: inline-flex;
              align-items: center;
              gap: 6px;
              border: none;
              cursor: pointer;
              transition: all .2s;
            }

            .btn-filter.primary {
              background: #1e293b;
              color: #fff;
            }

            .btn-filter.primary:hover {
              background: #0f172a;
            }

            .btn-filter.secondary {
              background: #f1f5f9;
              color: #475569;
            }

            .btn-filter.secondary:hover {
              background: #e2e8f0;
            }

            /* Table styling */
            .table-card {
              background: #fff;
              border-radius: 12px;
              box-shadow: 0 1px 3px rgba(0, 0, 0, .05);
              overflow: hidden;
            }

            .table-responsive {
              overflow-x: auto;
            }

            .table-modern {
              width: 100%;
              border-collapse: collapse;
            }

            .table-modern th {
              background: #f8fafc;
              padding: 14px 20px;
              text-align: left;
              font-size: 12px;
              font-weight: 600;
              color: #64748b;
              text-transform: uppercase;
              border-bottom: 1px solid #e2e8f0;
              white-space: nowrap;
            }

            .table-modern td {
              padding: 16px 20px;
              border-bottom: 1px solid #f1f5f9;
              font-size: 14px;
              color: #1e293b;
              vertical-align: middle;
            }

            .table-modern tbody tr {
              transition: background .15s;
            }

            .table-modern tbody tr:hover {
              background: #fdfdfd;
            }

            /* Product specific cell */
            .cell-product {
              display: flex;
              align-items: center;
              gap: 12px;
            }

            .product-img {
              width: 48px;
              height: 48px;
              border-radius: 8px;
              background: #f1f5f9;
              display: flex;
              align-items: center;
              justify-content: center;
              color: #94a3b8;
              font-size: 20px;
              flex-shrink: 0;
              overflow: hidden;
            }

            .product-img img {
              width: 100%;
              height: 100%;
              object-fit: cover;
            }

            .product-info {
              display: flex;
              flex-direction: column;
              gap: 4px;
            }

            .product-name {
              font-weight: 600;
              color: #1e293b;
              max-width: 250px;
              white-space: nowrap;
              overflow: hidden;
              text-overflow: ellipsis;
            }

            .product-sku {
              font-size: 12px;
              color: #94a3b8;
            }

            .product-brand {
              font-size: 12px;
              color: #1db3ab;
              font-weight: 500;
            }

            /* Tags & Badges */
            .cat-pill {
              background: #f1f5f9;
              color: #475569;
              padding: 4px 10px;
              border-radius: 6px;
              font-size: 12px;
              font-weight: 500;
            }

            .status-badge {
              display: inline-flex;
              align-items: center;
              gap: 6px;
              padding: 4px 10px;
              border-radius: 999px;
              font-size: 12px;
              font-weight: 600;
            }

            .status-badge.active {
              background: #ecfdf5;
              color: #059669;
            }

            .status-badge.inactive {
              background: #fee2e2;
              color: #dc2626;
            }

            .status-badge.active::before {
              content: '';
              width: 6px;
              height: 6px;
              border-radius: 50%;
              background: #10b981;
            }

            .status-badge.inactive::before {
              content: '';
              width: 6px;
              height: 6px;
              border-radius: 50%;
              background: #ef4444;
            }

            /* Stock coloring */
            .stock-safe {
              color: #1e293b;
              font-weight: 600;
            }

            .stock-warn {
              color: #d97706;
              font-weight: 600;
            }

            .stock-danger {
              color: #dc2626;
              font-weight: 600;
            }

            /* Actions */
            .action-btns {
              display: flex;
              gap: 8px;
            }

            .btn-icon {
              width: 32px;
              height: 32px;
              border-radius: 6px;
              border: 1px solid #e2e8f0;
              display: flex;
              align-items: center;
              justify-content: center;
              color: #64748b;
              transition: all .15s;
              background: #fff;
              cursor: pointer;
              text-decoration: none;
            }

            .btn-icon:hover {
              border-color: #1db3ab;
              color: #1db3ab;
            }

            .btn-icon.danger:hover {
              border-color: #ef4444;
              color: #ef4444;
              background: #fff1f1;
            }
          </style>

          <form method="get" action="${pageContext.request.contextPath}/admin/products" class="filter-bar">
            <div class="filter-group">
              <label>Tìm kiếm sản phẩm</label>
              <input name="kw" placeholder="Nhập tên, mã, thương hiệu..." value="${kw}">
            </div>
            <div class="filter-group">
              <label>Danh mục</label>
              <select name="catId">
                <option value="0">Tất cả danh mục</option>
                <c:forEach var="c" items="${categories}">
                  <option value="${c.id}" ${catId==c.id?'selected':''}>${c.name}</option>
                </c:forEach>
              </select>
            </div>
            <div class="filter-group">
              <label>Trạng thái</label>
              <select name="status">
                <option value="-1">Tất cả trạng thái</option>
                <option value="1" ${status==1?'selected':''}>Đang bán</option>
                <option value="0" ${status==0 ?'selected':''}>Ngừng bán</option>
              </select>
            </div>
            <div class="filter-group">
              <label>Khuyến mãi</label>
              <select name="saleFilter">
                <option value="0">Tất cả</option>
                <option value="1" ${saleFilter==1?'selected':''}>Đang sale</option>
              </select>
            </div>
            <div class="filter-actions">
              <button type="submit" class="btn-filter primary"><i class="fa fa-search"></i> Lọc</button>
              <a href="${pageContext.request.contextPath}/admin/products" class="btn-filter secondary"><i
                  class="fa fa-rotate-right"></i> Đặt lại</a>
            </div>
          </form>

          <div class="table-card">
            <div class="table-responsive">
              <table class="table-modern">
                <thead>
                  <tr>
                    <th style="width: 40px">#</th>
                    <th>Sản phẩm</th>
                    <th>Danh mục</th>
                    <th style="text-align:right">Giá nhập</th>
                    <th style="text-align:right">Giá bán</th>
                    <th style="text-align:center">Kho</th>
                    <th style="text-align:center">Sale</th>
                    <th style="text-align:center">Trạng thái</th>
                    <th style="text-align:right">Hành động</th>
                  </tr>
                </thead>
                <tbody>
                  <c:choose>
                    <c:when test="${empty products}">
                      <tr>
                        <td colspan="9" style="text-align:center; padding: 48px 20px; color: #94a3b8;">
                          <i class="fa fa-box-open" style="font-size: 32px; margin-bottom: 12px; display: block;"></i>
                          Không tìm thấy sản phẩm nào
                        </td>
                      </tr>
                    </c:when>
                    <c:otherwise>
                      <c:forEach var="p" items="${products}" varStatus="s">
                        <tr>
                          <td style="color:#94a3b8">${s.count}</td>
                          <td>
                            <div class="cell-product">
                              <div class="product-img">
                                <c:choose>
                                  <c:when test="${not empty p.image}"><img
                                      src="${pageContext.request.contextPath}/${p.image}"></c:when>
                                  <c:otherwise><i class="fa-solid fa-glasses"></i></c:otherwise>
                                </c:choose>
                              </div>
                              <div class="product-info">
                                <div class="product-name" title="${p.name}">${p.name}</div>
                                <div class="product-sku">Mã: ${p.code} <span style="margin:0 4px;color:#cbd5e1">|</span>
                                  <span class="product-brand">${p.brand}</span>
                                </div>
                              </div>
                            </div>
                          </td>
                          <td><span class="cat-pill">${p.categoryName} <c:if test="${not empty p.degree}"><small
                                  title="Độ kính">(${p.degree})</small></c:if></span></td>
                          <td style="text-align:right; color:#64748b;">
                            <fmt:formatNumber value="${p.priceImport}" type="number" />đ
                          </td>
                          <td style="text-align:right; font-weight:700; color:#1e293b;">
                            <fmt:formatNumber value="${p.priceSell}" type="number" />đ
                          </td>
                          <td style="text-align:center">
                            <span
                              class="${p.quantity == 0 ? 'stock-danger' : (p.quantity < 5 ? 'stock-warn' : 'stock-safe')}">${p.quantity}</span>
                          </td>
                          <td style="text-align:center">
                            <c:choose>
                              <c:when test="${p.onSale}">
                                <span style="background:linear-gradient(135deg,#ff4e50,#f44336);color:#fff;font-weight:700;padding:3px 8px;border-radius:4px;font-size:12px">-${p.salePercent}%</span>
                              </c:when>
                              <c:otherwise>
                                <span style="color:#cbd5e1;font-size:12px">Không</span>
                              </c:otherwise>
                            </c:choose>
                          </td>
                          <td style="text-align:center">
                            <span class="status-badge ${p.status == 1 ? 'active' : 'inactive'}">
                              ${p.status == 1 ? 'Hiển thị' : 'Ẩn'}
                            </span>
                          </td>
                          <td>
                            <div class="action-btns" style="justify-content: flex-end;">
                              <a href="${pageContext.request.contextPath}/admin/products?action=edit&id=${p.id}"
                                class="btn-icon" title="Chỉnh sửa"><i class="fa fa-pen"></i></a>
                              <a href="${pageContext.request.contextPath}/admin/products?action=delete&id=${p.id}"
                                class="btn-icon danger" title="Xóa"
                                onclick="return confirm('Bạn có chắc muốn xóa sản phẩm: ${p.name}?')"><i
                                  class="fa fa-trash"></i></a>
                            </div>
                          </td>
                        </tr>
                      </c:forEach>
                    </c:otherwise>
                  </c:choose>
                </tbody>
              </table>
            </div>
          </div>

          <%@ include file="_end.jsp" %>
