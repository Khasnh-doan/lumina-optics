<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <c:set var="isEdit" value="${mode=='edit'}" />
    <% String editTitle="Sửa sản phẩm" ; String addTitle="Thêm sản phẩm mới" ; request.setAttribute("pageTitle",
      request.getAttribute("mode").equals("edit") ? editTitle : addTitle); request.setAttribute("pageIcon",
      request.getAttribute("mode").equals("edit") ? "fa-pen" : "fa-plus" ); String
      btnStyle="padding:8px 16px; font-weight:600; border-radius:8px;" ; String topbarX="<a href='" +
      request.getContextPath() + "/admin/products' class='btn btn-outline' " + "style='" + btnStyle
      + "'><i class='fa fa-arrow-left'></i> Quay lại</a>" ; request.setAttribute("topbarExtra", topbarX); %>
      <%@ include file="_layout.jsp" %>

        <style>
          .form-container {
            max-width: 900px;
            margin: 0 auto;
          }

          .form-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, .05);
            padding: 32px;
            margin-bottom: 24px;
          }

          .form-section-title {
            font-size: 16px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f1f5f9;
          }

          .grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
          }

          .grid-3 {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
          }

          .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 20px;
          }

          .grid-2 .form-group,
          .grid-3 .form-group {
            margin-bottom: 0;
          }

          .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #475569;
          }

          .form-label span {
            color: #ef4444;
          }

          .form-control,
          .form-select {
            width: 100%;
            padding: 11px 14px;
            border: 1.5px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            color: #1e293b;
            outline: none;
            transition: all .2s;
            font-family: inherit;
          }

          .form-control:focus,
          .form-select:focus {
            border-color: #1db3ab;
            box-shadow: 0 0 0 3px rgba(29, 179, 171, .1);
          }

          textarea.form-control {
            resize: vertical;
            min-height: 100px;
          }

          /* Status Toggle */
          .switch-wrapper {
            display: flex;
            align-items: center;
            gap: 12px;
          }

          .switch {
            position: relative;
            display: inline-block;
            width: 44px;
            height: 24px;
          }

          .switch input {
            opacity: 0;
            width: 0;
            height: 0;
          }

          .slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #cbd5e1;
            transition: .3s;
            border-radius: 24px;
          }

          .slider:before {
            position: absolute;
            content: "";
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background-color: white;
            transition: .3s;
            border-radius: 50%;
            box-shadow: 0 1px 2px rgba(0, 0, 0, .2);
          }

          input:checked+.slider {
            background-color: #1db3ab;
          }

          input:checked+.slider:before {
            transform: translateX(20px);
          }

          .switch-label {
            font-size: 14px;
            font-weight: 500;
            color: #1e293b;
          }

          /* Form actions */
          .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            border-top: 1px solid #e2e8f0;
            padding-top: 24px;
          }

          .btn-action {
            padding: 10px 24px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            border: none;
            transition: all .2s;
          }

          .btn-save {
            background: #1db3ab;
            color: #fff;
          }

          .btn-save:hover {
            background: #159c95;
          }

          .btn-cancel {
            background: #f1f5f9;
            color: #475569;
            text-decoration: none;
            border: 1px solid #e2e8f0;
          }

          .btn-cancel:hover {
            background: #e2e8f0;
          }
        </style>

        <div class="form-container">

          <c:if test="${not empty error}">
            <div class="alert alert-danger"
              style="margin-bottom:20px; border-radius:8px; border:none; background:#fef2f2; color:#991b1b; padding:16px;">
              <i class="fa fa-circle-exclamation"></i> ${error}
            </div>
          </c:if>

          <form action="${pageContext.request.contextPath}/admin/products" method="post" enctype="multipart/form-data">
            <input type="hidden" name="mode" value="${mode}">
            <c:if test="${isEdit}"><input type="hidden" name="id" value="${product.id}"></c:if>

            <!-- General Info Card -->
            <div class="form-card">
              <div class="form-section-title">Thông tin chung</div>

              <div class="form-group">
                <label class="form-label">Tên sản phẩm <span>*</span></label>
                <input name="name" class="form-control" value="${product.name}"
                  placeholder="Nhập tên sản phẩm (VD: Kính râm aviator)" required>
              </div>

              <div class="grid-2">
                <div class="form-group">
                  <label class="form-label">Mã sản phẩm (SKU) <span>*</span></label>
                  <input name="code" class="form-control" value="${product.code}" placeholder="VD: SP-001" required>
                </div>
                <div class="form-group">
                  <label class="form-label">Thương hiệu</label>
                  <input name="brand" class="form-control" value="${product.brand}" placeholder="Nhập thương hiệu">
                </div>
              </div>

              <div class="grid-2">
                <div class="form-group">
                  <label class="form-label">Danh mục</label>
                  <select name="categoryId" class="form-select">
                    <option value="0">Chưa phân loại</option>
                    <c:forEach var="c" items="${categories}">
                      <option value="${c.id}" ${product.categoryId==c.id?'selected':''}>${c.name}</option>
                    </c:forEach>
                  </select>
                </div>
                <div class="form-group">
                  <label class="form-label">Thông số (Độ kính loại)</label>
                  <input name="degree" class="form-control" value="${product.degree}"
                    placeholder="VD: Không độ, -1.00...+3.00">
                </div>
              </div>

              <div class="form-group">
                <label class="form-label">Mô tả chi tiết</label>
                <textarea name="description" class="form-control"
                  placeholder="Nhập mô tả sản phẩm...">${product.description}</textarea>
              </div>

              <div class="form-group" style="margin-top: 20px;">
                <label class="form-label">Hình ảnh sản phẩm</label>
                <c:if test="${isEdit && not empty product.image}">
                  <div
                    style="margin-bottom: 12px; border: 1px solid #e2e8f0; display: inline-block; padding: 4px; border-radius: 8px;">
                    <img src="${pageContext.request.contextPath}/${product.image}" alt="Current image"
                      style="max-height: 120px; border-radius: 6px;">
                  </div>
                </c:if>
                <input type="file" name="imageFile" class="form-control" accept="image/*" style="padding: 8px;">
                <small style="color: #64748b; margin-top: 4px;">Kích thước tối đa: 5MB. Định dạng hỗ trợ: JPG, PNG,
                  WEBP.</small>
              </div>
            </div>

            <!-- Pricing & Inventory Card -->
            <div class="form-card">
              <div class="form-section-title">Giá và Tồn kho</div>

              <div class="grid-3">
                <div class="form-group">
                  <label class="form-label">Giá nhập <span>*</span></label>
                  <input type="number" name="priceImport" class="form-control" value="${product.priceImport}" min="0"
                    required>
                </div>
                <div class="form-group">
                  <label class="form-label">Giá bán <span>*</span></label>
                  <input type="number" name="priceSell" class="form-control" value="${product.priceSell}" min="0"
                    required>
                </div>
                <div class="form-group">
                  <label class="form-label">Tồn kho <span>*</span></label>
                  <input type="number" name="quantity" class="form-control" value="${product.quantity}" min="0"
                    required>
                </div>
              </div>
            </div>

            <!-- Status Card -->
            <div class="form-card" style="margin-bottom: 40px;">
              <div class="form-section-title">Trạng thái hiển thị</div>

              <div class="switch-wrapper">
                <label class="switch">
                  <input type="checkbox" name="status" value="1" ${(product.status==1 || mode=='add' ) ? 'checked' : ''
                    }>
                  <span class="slider"></span>
                </label>
                <span class="switch-label">Cho phép hiển thị sản phẩm trên web</span>
              </div>
            </div>

            <!-- Sale / Promotion Card -->
            <div class="form-card">
              <div class="form-section-title"><i class="fa fa-fire" style="color:#ef4444;margin-right:6px"></i>Khuyến mãi</div>

              <div class="grid-2">
                <div class="form-group">
                  <label class="form-label">Phần trăm giảm giá (%)</label>
                  <div style="display:flex;align-items:center;gap:12px">
                    <input type="range" id="saleRange" name="salePercent" min="0" max="99" value="${product.salePercent}" 
                      style="flex:1;accent-color:#ef4444;height:6px" oninput="updateSalePreview()">
                    <input type="number" id="saleNumInput" min="0" max="99" value="${product.salePercent}" 
                      class="form-control" style="width:70px;text-align:center;font-weight:700;color:#ef4444" 
                      oninput="document.getElementById('saleRange').value=this.value;updateSalePreview()">
                    <span style="font-weight:700;color:#ef4444;font-size:18px">%</span>
                  </div>
                </div>
                <div class="form-group">
                  <label class="form-label">Ngày kết thúc (để trống = vĩnh viễn)</label>
                  <input type="datetime-local" name="saleEnd" class="form-control" id="saleEndInput"
                    value="${not empty product.saleEnd ? product.saleEnd.split('\\.')[0].substring(0, 16).replace(' ','T') : ''}">
                </div>
              </div>

              <div id="salePreview" style="margin-top:12px;padding:16px;background:#fef2f2;border-radius:8px;border:1px solid #fecaca;display:none">
                <div style="display:flex;align-items:center;gap:12px;flex-wrap:wrap">
                  <span style="background:linear-gradient(135deg,#ff4e50,#f44336);color:#fff;font-weight:700;padding:4px 12px;border-radius:6px;font-size:14px" id="saleBadgePreview">-0%</span>
                  <span style="font-size:14px;color:#94a3b8;text-decoration:line-through" id="origPricePreview"></span>
                  <span style="font-size:20px;font-weight:800;color:#ef4444" id="salePricePreview"></span>
                  <span style="font-size:13px;color:#64748b;margin-left:auto" id="savingPreview"></span>
                </div>
              </div>
            </div>

            <script>
            function updateSalePreview() {
              var pct = parseInt(document.getElementById('saleRange').value) || 0;
              document.getElementById('saleNumInput').value = pct;
              var priceInput = document.querySelector('input[name="priceSell"]');
              var price = parseInt(priceInput ? priceInput.value : 0) || 0;
              var preview = document.getElementById('salePreview');
              if(pct > 0 && price > 0) {
                preview.style.display = 'block';
                var salePrice = Math.floor(price * (100 - pct) / 100);
                var saving = price - salePrice;
                document.getElementById('saleBadgePreview').textContent = '-' + pct + '%';
                document.getElementById('origPricePreview').textContent = price.toLocaleString('vi-VN') + 'đ';
                document.getElementById('salePricePreview').textContent = salePrice.toLocaleString('vi-VN') + 'đ';
                document.getElementById('savingPreview').textContent = 'Tiết kiệm: ' + saving.toLocaleString('vi-VN') + 'đ';
              } else {
                preview.style.display = 'none';
              }
            }
            // Init on page load
            document.addEventListener('DOMContentLoaded', function() {
              updateSalePreview();
              var priceInput = document.querySelector('input[name="priceSell"]');
              if(priceInput) priceInput.addEventListener('input', updateSalePreview);
            });
            </script>

            <!-- Form Actions Card -->
            <div class="form-card" style="margin-bottom: 40px;">
              <div class="form-actions">
                <a href="${pageContext.request.contextPath}/admin/products" class="btn-action btn-cancel">Hủy</a>
                <button type="submit" class="btn-action btn-save">
                  <i class="fa fa-save"></i> ${isEdit ? 'Cập nhật sản phẩm' : 'Tạo sản phẩm'}
                </button>
              </div>
            </div>

          </form>
        </div>

        <%@ include file="_end.jsp" %>