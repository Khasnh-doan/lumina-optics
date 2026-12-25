<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<% request.setAttribute("pageTitle","Thống kê"); request.setAttribute("pageIcon","fa fa-chart-pie"); %>
<%@ include file="_layout.jsp" %>

<div class="stat-page-header">
  <div>
    <h2 class="stat-page-title"><i class="fa-solid fa-chart-line"></i> Thống kê hệ thống</h2>
    <p class="stat-page-sub">Tổng quan số liệu kinh doanh</p>
  </div>
  <form method="get" action="${pageContext.request.contextPath}/admin/dashboard" class="year-filter-form">
    <label class="year-filter-label"><i class="fa fa-calendar"></i> Năm:</label>
    <select name="year" class="year-select" onchange="this.form.submit()">
      <c:forEach var="y" items="${yearList}">
        <option value="${y}" <c:if test="${y == selectedYear}">selected</c:if>>${y}</option>
      </c:forEach>
    </select>
  </form>
</div>

<!-- ── 6 STAT CARDS ── -->
<div class="stat-grid-6">
  <div class="stat-card-v2">
    <div class="sc2-icon" style="background:linear-gradient(135deg,#667eea,#764ba2)">
      <i class="fa-solid fa-wallet"></i>
    </div>
    <div class="sc2-body">
      <div class="sc2-label">Tổng doanh thu</div>
      <div class="sc2-value rev-value"><fmt:formatNumber value="${revenue}" type="number"/>đ</div>
      <div class="sc2-sub"><span class="sc2-badge-green"><i class="fa fa-arrow-up"></i> Đơn hoàn thành</span></div>
    </div>
  </div>
  <div class="stat-card-v2">
    <div class="sc2-icon" style="background:linear-gradient(135deg,#11998e,#38ef7d)">
      <i class="fa fa-cart-shopping"></i>
    </div>
    <div class="sc2-body">
      <div class="sc2-label">Tổng đơn hàng</div>
      <div class="sc2-value">${totalOrders}</div>
      <div class="sc2-sub"><span class="sc2-badge-blue">${completedOrders} hoàn thành</span></div>
    </div>
  </div>
  <div class="stat-card-v2">
    <div class="sc2-icon" style="background:linear-gradient(135deg,#f093fb,#f5576c)">
      <i class="fa-solid fa-users"></i>
    </div>
    <div class="sc2-body">
      <div class="sc2-label">Khách hàng mới</div>
      <div class="sc2-value">${newCustomers}</div>
      <div class="sc2-sub"><span class="sc2-badge-purple">30 ngày gần đây</span></div>
    </div>
  </div>
  <div class="stat-card-v2">
    <div class="sc2-icon" style="background:linear-gradient(135deg,#4facfe,#00f2fe)">
      <i class="fa-solid fa-box-open"></i>
    </div>
    <div class="sc2-body">
      <div class="sc2-label">Sản phẩm đã bán</div>
      <div class="sc2-value">${itemsSold}</div>
      <div class="sc2-sub"><span class="sc2-badge-cyan">${totalProducts} tổng SP</span></div>
    </div>
  </div>
  <div class="stat-card-v2">
    <div class="sc2-icon" style="background:linear-gradient(135deg,#fa709a,#fee140)">
      <i class="fa-regular fa-star"></i>
    </div>
    <div class="sc2-body">
      <div class="sc2-label">Lượt đánh giá</div>
      <div class="sc2-value">${totalReviews}</div>
      <div class="sc2-sub"><span class="sc2-badge-amber">Từ khách hàng</span></div>
    </div>
  </div>
  <div class="stat-card-v2">
    <div class="sc2-icon" style="background:linear-gradient(135deg,#43e97b,#38f9d7)">
      <i class="fa-solid fa-receipt"></i>
    </div>
    <div class="sc2-body">
      <div class="sc2-label">Giá trị TB / đơn</div>
      <div class="sc2-value rev-value"><fmt:formatNumber value="${avgOrder}" type="number"/>đ</div>
      <div class="sc2-sub"><span class="sc2-badge-green">Đơn hoàn thành</span></div>
    </div>
  </div>
</div>

<!-- ── CHART: Doanh thu (full-width) ── -->
<div class="chart-card chart-card-full">
  <div class="chart-card-head">
    <div class="chart-card-title"><i class="fa fa-chart-line" style="color:#667eea"></i> Biểu đồ doanh thu (${selectedYear})</div>
  </div>
  <div class="chart-body">
    <canvas id="revenueChart" height="100"></canvas>
  </div>
</div>

<!-- ── CHARTS ROW: Trạng thái đơn + Danh mục ── -->
<div class="charts-row-2">
  <div class="chart-card" style="margin-bottom:0">
    <div class="chart-card-head">
      <div class="chart-card-title"><i class="fa fa-chart-bar" style="color:#11998e"></i> Đơn hàng theo trạng thái (${selectedYear})</div>
      <div class="status-summary-pills">
        <span class="pill-pending">${pendingOrders} Chờ</span>
        <span class="pill-ship">${shippingOrders} Giao</span>
        <span class="pill-done">${completedOrders} Xong</span>
        <span class="pill-cancel">${cancelledOrders} Hủy</span>
      </div>
    </div>
    <div class="chart-body">
      <canvas id="statusChart" height="160"></canvas>
    </div>
  </div>
  <div class="chart-card" style="margin-bottom:0">
    <div class="chart-card-head">
      <div class="chart-card-title"><i class="fa fa-chart-pie" style="color:#f093fb"></i> Phân bố theo danh mục</div>
    </div>
    <div class="chart-body chart-donut-wrap">
      <canvas id="categoryChart"></canvas>
    </div>
  </div>
</div>


<!-- ── TOP PRODUCTS ── -->
<div class="chart-card chart-card-full" style="margin-bottom:20px">
  <div class="chart-card-head">
    <div class="chart-card-title"><i class="fa fa-trophy" style="color:#f59e0b"></i> Top sản phẩm bán chạy</div>
    <a href="${pageContext.request.contextPath}/admin/products" class="la-card-link">Xem tất cả</a>
  </div>
  <div class="tbl-wrap">
    <table class="tbl la-tbl">
      <thead>
        <tr>
          <th style="width:40px">#</th>
          <th>Sản phẩm</th>
          <th style="text-align:center">Đã bán</th>
          <th style="text-align:right">Doanh thu</th>
          <th style="text-align:center">Rating</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="p" items="${topProducts}" varStatus="s">
        <tr>
          <td style="font-weight:700;color:#94a3b8">${s.index+1}</td>
          <td>
            <div class="top-prod-cell">
              <div class="prod-thumb">
                <c:choose>
                  <c:when test="${not empty p.image}">
                    <img src="${pageContext.request.contextPath}/${p.image}" alt="${p.name}" onerror="this.style.display='none';this.parentElement.innerHTML='<i class=\'fa fa-glasses\'></i>'">
                  </c:when>
                  <c:otherwise><i class="fa fa-glasses"></i></c:otherwise>
                </c:choose>
              </div>
              <span class="top-prod-name">${p.name}</span>
            </div>
          </td>
          <td style="text-align:center">
            <span class="qty-badge">${p.qty_sold}</span>
          </td>
          <td style="text-align:right;font-weight:700;color:#10b981">
            <fmt:formatNumber value="${p.revenue}" type="number"/>đ
          </td>
          <td style="text-align:center">
            <span class="star-rating">
              <c:forEach begin="1" end="5" var="star">
                <c:choose>
                  <c:when test="${star <= p.avg_rating}">&#9733;</c:when>
                  <c:otherwise>&#9734;</c:otherwise>
                </c:choose>
              </c:forEach>
              <small>(${String.format("%.1f", p.avg_rating)})</small>
            </span>
          </td>
        </tr>
        </c:forEach>
        <c:if test="${empty topProducts}">
          <tr><td colspan="5" class="text-center text-muted" style="padding:24px">Chưa có dữ liệu</td></tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>

<!-- ── ROW: Đơn gần đây + Hàng sắp hết ── -->
<div class="la-grid-2">
  <div class="la-card">
    <div class="la-card-header">
      <h3><i class="fa fa-clock text-primary"></i> Đơn hàng gần đây</h3>
      <a href="${pageContext.request.contextPath}/admin/orders" class="la-card-link">Xem tất cả</a>
    </div>
    <div class="tbl-wrap">
      <table class="tbl la-tbl">
        <thead><tr><th>Mã ĐH</th><th>Khách hàng</th><th>Tổng tiền</th><th>Trạng thái</th></tr></thead>
        <tbody>
          <c:forEach var="o" items="${recentOrders}">
          <tr>
            <td><a href="${pageContext.request.contextPath}/admin/orders?action=view&id=${o.id}" class="la-link-hl">#${o.id}</a></td>
            <td>${o.customerName}</td>
            <td style="font-weight:600;color:#10b981"><fmt:formatNumber value="${o.totalAmount}" type="number"/>đ</td>
            <td><span class="badge ${o.statusClass}">${o.statusLabel}</span></td>
          </tr>
          </c:forEach>
          <c:if test="${empty recentOrders}">
            <tr><td colspan="4" class="text-center text-muted" style="padding:24px">Chưa có đơn hàng</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
  <div class="la-card">
    <div class="la-card-header">
      <h3><i class="fa fa-triangle-exclamation" style="color:#f59e0b"></i> Cảnh báo sắp hết hàng</h3>
      <a href="${pageContext.request.contextPath}/admin/products" class="la-card-link">Xem tất cả</a>
    </div>
    <div class="tbl-wrap">
      <table class="tbl la-tbl">
        <thead><tr><th>Mã SP</th><th>Tên sản phẩm</th><th>Kho</th><th>Trạng thái</th></tr></thead>
        <tbody>
          <c:forEach var="p" items="${lowProducts}">
          <tr>
            <td><code class="la-code">${p.code}</code></td>
            <td>${p.name}</td>
            <td>
              <c:choose>
                <c:when test="${p.quantity == 0}"><strong style="color:#dc2626">${p.quantity}</strong></c:when>
                <c:otherwise><strong style="color:#d97706">${p.quantity}</strong></c:otherwise>
              </c:choose>
            </td>
            <td><span class="badge ${p.stockClass}">${p.stockLabel}</span></td>
          </tr>
          </c:forEach>
          <c:if test="${empty lowProducts}">
            <tr><td colspan="4" class="text-center text-muted" style="padding:24px"><i class="fa fa-check-circle" style="color:#10b981"></i> Đủ hàng</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>

<!-- Chart.js data island: type="application/json" so IDE won't parse JSP EL as JS -->
<script id="chartData" type="application/json">
{
  "revLabels": ${revLabelsJson},
  "revData":   ${revDataJson},
  "ordData":   ${ordDataJson},
  "catLabels": ${catLabelsJson},
  "catData":   ${catDataJson},
  "statusData": [${pendingOrders}, ${confirmedOrders}, ${shippingOrders}, ${completedOrders}, ${cancelledOrders}]
}
</script>

<!-- Chart.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
window.addEventListener('load', function() {
  try {
    var d = JSON.parse(document.getElementById('chartData').textContent);
    var revLabels  = d.revLabels;
    var revData    = d.revData;
    var ordData    = d.ordData;
    var catLabels  = d.catLabels;
    var catData    = d.catData;
    var statusData = d.statusData;

    // ── Doanh thu theo tháng (Line)
    var ctxR = document.getElementById('revenueChart').getContext('2d');
    new Chart(ctxR, {
      type: 'line',
      data: {
        labels: revLabels,
        datasets: [{
          label: 'Doanh thu (\u0111)',
          data: revData,
          fill: true,
          backgroundColor: 'rgba(102,126,234,0.12)',
          borderColor: '#667eea',
          borderWidth: 2.5,
          pointBackgroundColor: '#667eea',
          pointRadius: 4,
          tension: 0.4
        }, {
          label: 'S\u1ed1 \u0111\u01a1n',
          data: ordData,
          fill: false,
          borderColor: '#11998e',
          borderWidth: 2,
          pointBackgroundColor: '#11998e',
          pointRadius: 4,
          tension: 0.4,
          yAxisID: 'y2'
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        interaction: { mode: 'index', intersect: false },
        plugins: {
          legend: { position: 'top', labels: { font: { size: 12 } } },
          tooltip: { callbacks: { label: function(ctx) {
            if(ctx.datasetIndex===0) return ' ' + ctx.parsed.y.toLocaleString('vi-VN') + '\u0111';
            return ' ' + ctx.parsed.y + ' \u0111\u01a1n';
          }}}
        },
        scales: {
          y:  { position:'left',  ticks: { callback: function(v){ return v>=1000000 ? (v/1000000).toFixed(0)+'M' : v; } }, grid: { color:'rgba(0,0,0,0.04)' } },
          y2: { position:'right', ticks: { stepSize: 1 }, grid: { drawOnChartArea: false } },
          x:  { grid: { color:'rgba(0,0,0,0.04)' } }
        }
      }
    });

    // ── Danh mục (Doughnut)
    if (catData && catData.length > 0 && catData.some(function(v){ return v > 0; })) {
      var ctxC = document.getElementById('categoryChart').getContext('2d');
      new Chart(ctxC, {
        type: 'doughnut',
        data: {
          labels: catLabels,
          datasets: [{ data: catData,
            backgroundColor: ['#667eea','#11998e','#f093fb','#4facfe','#fa709a','#43e97b','#f59e0b','#dc2626'],
            borderWidth: 2, borderColor: '#fff' }]
        },
        options: {
          responsive: true,
          maintainAspectRatio: false,
          cutout: '65%',
          plugins: {
            legend: { position:'bottom', labels:{ font:{size:11}, padding:12 } },
            tooltip: { callbacks: { label: function(ctx) {
              return ' ' + ctx.label + ': ' + ctx.parsed.toLocaleString('vi-VN') + '\u0111';
            }}}
          }
        }
      });
    } else {
      document.getElementById('categoryChart').parentElement.innerHTML =
        '<div style="display:flex;align-items:center;justify-content:center;height:180px;color:#94a3b8;font-size:13px">' +
        '<i class="fa fa-circle-info" style="margin-right:6px"></i>Ch\u01b0a c\u00f3 d\u1eef li\u1ec7u doanh thu</div>';
    }

    // ── Trạng thái đơn (Bar)
    var ctxS = document.getElementById('statusChart').getContext('2d');
    new Chart(ctxS, {
      type: 'bar',
      data: {
        labels: ['Ch\u1edd x\u00e1c nh\u1eadn', '\u0110\u00e3 x\u00e1c nh\u1eadn', '\u0110ang giao', 'Ho\u00e0n th\u00e0nh', '\u0110\u00e3 h\u1ee7y'],
        datasets: [{
          label: 'S\u1ed1 \u0111\u01a1n',
          data: statusData,
          backgroundColor: ['#fbbf24','#60a5fa','#34d399','#10b981','#f87171'],
          borderRadius: 6, borderSkipped: false
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { display: false } },
        scales: {
          y: { ticks:{stepSize:1}, grid:{color:'rgba(0,0,0,0.04)'} },
          x: { grid:{display:false} }
        }
      }
    });

  } catch(e) {
    console.error('Chart init error:', e);
  }
});
</script>

<%@ include file="_end.jsp" %>