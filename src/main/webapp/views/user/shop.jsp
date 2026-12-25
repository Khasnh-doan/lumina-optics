<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
      <!DOCTYPE html>
      <html lang="vi">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Lumina Optics</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=102.0">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/Swiper/11.0.5/swiper-bundle.min.css">
        <style>
          .filter-panel {
            background: #fff;
            border-bottom: 1px solid #e2e8f0;
            position: sticky;
            top: 60px;
            z-index: 90;
            padding: 12px 0
          }

          .filter-inner {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 24px;
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap
          }

          .cat-pill {
            padding: 6px 14px;
            border-radius: 999px;
            border: 1px solid #e2e8f0;
            font-size: 13px;
            color: #475569;
            text-decoration: none;
            transition: all .15s;
            white-space: nowrap
          }

          .cat-pill:hover,
          .cat-pill.active {
            background: #2563eb;
            color: #fff;
            border-color: #2563eb
          }

          .empty-state {
            text-align: center;
            padding: 64px 20px;
            color: #94a3b8
          }

          .empty-state i {
            font-size: 48px;
            display: block;
            margin-bottom: 12px;
            color: #e2e8f0
          }

          .result-info {
            max-width: 1200px;
            margin: 0 auto;
            padding: 16px 24px 0;
            font-size: 13px;
            color: #64748b
          }

          /* Flash Sale Section */
          .flash-sale-section {
            background: linear-gradient(135deg, #ff4e50 0%, #fc913a 50%, #f9d423 100%);
            padding: 48px 0;
            margin: 0;
            position: relative;
            overflow: hidden;
          }
          .flash-sale-section::before {
            content: '';
            position: absolute;
            top: -50%; left: -50%;
            width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 60%);
            animation: salePulse 4s ease-in-out infinite;
          }
          @keyframes salePulse {
            0%, 100% { transform: scale(1); opacity: 0.3; }
            50% { transform: scale(1.1); opacity: 0.6; }
          }
          .flash-sale-inner {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 24px;
            position: relative;
            z-index: 1;
          }
          .flash-sale-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 28px;
            flex-wrap: wrap;
            gap: 12px;
          }
          .flash-sale-title {
            display: flex;
            align-items: center;
            gap: 12px;
          }
          .flash-sale-title h2 {
            font-size: 28px;
            font-weight: 800;
            color: #fff;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 1px;
          }
          .flash-sale-title .fire-icon {
            font-size: 32px;
            animation: fireShake 0.5s ease-in-out infinite alternate;
          }
          @keyframes fireShake {
            0% { transform: rotate(-5deg) scale(1); }
            100% { transform: rotate(5deg) scale(1.1); }
          }
          .sale-countdown {
            display: flex;
            gap: 8px;
            align-items: center;
          }
          .sale-countdown-label {
            color: rgba(255,255,255,0.9);
            font-size: 13px;
            font-weight: 600;
            margin-right: 4px;
          }
          .cd-box {
            background: rgba(0,0,0,0.3);
            color: #fff;
            font-weight: 800;
            font-size: 18px;
            padding: 6px 10px;
            border-radius: 6px;
            min-width: 40px;
            text-align: center;
            backdrop-filter: blur(4px);
          }
          .cd-sep {
            color: rgba(255,255,255,0.7);
            font-weight: 700;
            font-size: 18px;
          }
          /* Sale product card in carousel */
          .sale-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
            transition: transform 0.3s, box-shadow 0.3s;
            position: relative;
          }
          .sale-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 30px rgba(0,0,0,0.2);
          }
          .sale-card-img {
            height: 180px;
            background: #f8fafc;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            position: relative;
          }
          .sale-card-img a {
            display: block;
            width: 100%;
            height: 100%;
          }
          .sale-card-img img {
            width: 100%; height: 100%; object-fit: cover;
          }
          .sale-badge {
            position: absolute;
            top: 10px; left: 10px;
            background: linear-gradient(135deg, #ff4e50, #f44336);
            color: #fff;
            font-weight: 800;
            font-size: 13px;
            padding: 4px 10px;
            border-radius: 6px;
            z-index: 2;
            box-shadow: 0 2px 8px rgba(244,67,54,0.4);
          }
          .sale-card-body {
            padding: 14px;
          }
          .sale-card-name {
            font-weight: 600;
            font-size: 14px;
            color: #1e293b;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-bottom: 8px;
          }
          .sale-card-name a { color: inherit; text-decoration: none; }
          .sale-card-price {
            display: flex;
            align-items: center;
            gap: 8px;
          }
          .sale-price-new {
            font-size: 18px;
            font-weight: 800;
            color: #ef4444;
          }
          .sale-price-old {
            font-size: 13px;
            color: #94a3b8;
            text-decoration: line-through;
          }
          .sale-card-footer {
            padding: 0 14px 14px;
          }
          .sale-card-footer .btn {
            width: 100%;
            text-align: center;
          }
          /* Sale badge on regular product cards */
          .prod-card .sale-tag {
            position: absolute;
            top: 10px; left: 10px;
            background: linear-gradient(135deg, #ff4e50, #f44336);
            color: #fff;
            font-weight: 700;
            font-size: 11px;
            padding: 3px 8px;
            border-radius: 4px;
            z-index: 2;
            box-shadow: 0 2px 8px rgba(244,67,54,0.3);
          }
          .prod-card-img { position: relative; }
          .prod-card-price .price-original {
            text-decoration: line-through;
            color: #94a3b8;
            font-size: 13px;
            font-weight: 400;
            margin-right: 6px;
          }
          .prod-card-price .price-sale {
            color: #ef4444;
            font-weight: 700;
          }
          .sale-swiper .swiper-button-prev,
          .sale-swiper .swiper-button-next {
            color: #fff;
            background: rgba(0,0,0,0.25);
            width: 36px; height: 36px;
            border-radius: 50%;
            backdrop-filter: blur(4px);
          }
          .sale-swiper .swiper-button-prev::after,
          .sale-swiper .swiper-button-next::after {
            font-size: 16px;
          }
        </style>
      </head>

      <body style="background:#f8fafc">
        <%@ include file="_nav.jsp" %>

          <!-- Hero Swiper -->
          <div class="swiper hero-swiper">
            <div class="swiper-wrapper">
              <!-- Slide 1 -->
              <div class="swiper-slide hero-slide bg-slide-1">
                <div class="hero-content">
                  <div class="hero-badge"><i class="fa-solid fa-sparkles"></i> NEW COLLECTION 2026</div>
                  <h1>See The World.<br><span class="hero-cyan">Clearly.</span></h1>
                  <p>Khám phá bộ sưu tập kính mắt cao cấp — thiết kế tinh tế, bảo vệ hoàn hảo, phong cách vượt thời gian.</p>
                  <a href="${pageContext.request.contextPath}/shop?catId=1" class="btn btn-hero">Mua ngay <i class="fa fa-arrow-right"></i></a>
                </div>
              </div>
              <!-- Slide 2 -->
              <div class="swiper-slide hero-slide bg-slide-2">
                <div class="hero-content">
                  <div class="hero-badge"><i class="fa-solid fa-sun"></i> SUMMER VIBES</div>
                  <h1>Kính Râm<br><span class="hero-cyan">Đẳng Cấp.</span></h1>
                  <p>Bảo vệ đôi mắt bạn khỏi tia UV với phong cách thời thượng nhất mùa hè này.</p>
                  <a href="${pageContext.request.contextPath}/shop?catId=2" class="btn btn-hero">Khám phá <i class="fa fa-arrow-right"></i></a>
                </div>
              </div>
            </div>
            <div class="swiper-pagination"></div>
            <div class="swiper-button-prev"></div>
            <div class="swiper-button-next"></div>
          </div>

          <!-- Services / Features Section -->
          <div class="services-section" data-aos="fade-up">
            <div class="services-grid">
              <div class="service-card">
                <div class="svc-icon"><i class="fa-solid fa-truck-fast"></i></div>
                <div class="svc-info">
                  <h4>Giao hàng siêu tốc</h4>
                  <p>Miễn phí toàn quốc cho đơn từ 500k</p>
                </div>
              </div>
              <div class="service-card">
                <div class="svc-icon"><i class="fa-solid fa-rotate-left"></i></div>
                <div class="svc-info">
                  <h4>Đổi trả 7 ngày</h4>
                  <p>Lỗi 1 đổi 1 nhanh chóng, dễ dàng</p>
                </div>
              </div>
              <div class="service-card">
                <div class="svc-icon"><i class="fa-solid fa-shield-halved"></i></div>
                <div class="svc-info">
                  <h4>Bảo hành 2 năm</h4>
                  <p>Chính hãng 100%, an tâm sử dụng</p>
                </div>
              </div>
              <div class="service-card">
                <div class="svc-icon"><i class="fa-solid fa-eye"></i></div>
                <div class="svc-info">
                  <h4>Đo mắt miễn phí</h4>
                  <p>Trang thiết bị chuẩn quốc tế</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Brands Ticker -->
          <div class="brands-section" data-aos="fade-in">
            <div class="brands-track">
               <span class="brand-item"><i class="fa-brands fa-diaspora"></i> Ray-Ban</span>
               <span class="brand-item"><i class="fa-brands fa-gg"></i> Gucci</span>
               <span class="brand-item"><i class="fa-brands fa-drupal"></i> Dior</span>
               <span class="brand-item"><i class="fa-brands fa-pied-piper"></i> Prada</span>
               <span class="brand-item"><i class="fa-brands fa-goodreads"></i> Gentle Monster</span>
               <span class="brand-item"><i class="fa-brands fa-opera"></i> Oakley</span>
               <!-- Duplicate for infinite scroll -->
               <span class="brand-item"><i class="fa-brands fa-diaspora"></i> Ray-Ban</span>
               <span class="brand-item"><i class="fa-brands fa-gg"></i> Gucci</span>
               <span class="brand-item"><i class="fa-brands fa-drupal"></i> Dior</span>
               <span class="brand-item"><i class="fa-brands fa-pied-piper"></i> Prada</span>
               <span class="brand-item"><i class="fa-brands fa-goodreads"></i> Gentle Monster</span>
               <span class="brand-item"><i class="fa-brands fa-opera"></i> Oakley</span>
            </div>
          </div>

          <!-- Flash Sale Section -->
          <c:if test="${not empty saleProducts}">
          <div class="flash-sale-section" data-aos="fade-up">
            <div class="flash-sale-inner">
              <div class="flash-sale-header">
                <div class="flash-sale-title">
                  <span class="fire-icon">🔥</span>
                  <h2>Flash Sale</h2>
                </div>
                <div class="sale-countdown">
                  <span class="sale-countdown-label">Kết thúc sau:</span>
                  <span class="cd-box" id="cd-h">00</span>
                  <span class="cd-sep">:</span>
                  <span class="cd-box" id="cd-m">00</span>
                  <span class="cd-sep">:</span>
                  <span class="cd-box" id="cd-s">00</span>
                </div>
              </div>
              <div class="swiper sale-swiper">
                <div class="swiper-wrapper">
                  <c:forEach var="sp" items="${saleProducts}">
                    <div class="swiper-slide">
                      <div class="sale-card">
                        <div class="sale-card-img">
                          <span class="sale-badge">-${sp.salePercent}%</span>
                          <c:choose>
                            <c:when test="${not empty sp.image}">
                              <a href="${pageContext.request.contextPath}/product?id=${sp.id}">
                                <img src="${pageContext.request.contextPath}/${sp.image}" alt="${sp.name}">
                              </a>
                            </c:when>
                            <c:otherwise>
                              <i class="fa-solid fa-glasses" style="font-size:48px;color:#cbd5e1"></i>
                            </c:otherwise>
                          </c:choose>
                        </div>
                        <div class="sale-card-body">
                          <div class="sale-card-name"><a href="${pageContext.request.contextPath}/product?id=${sp.id}">${sp.name}</a></div>
                          <div class="sale-card-price">
                            <span class="sale-price-new"><fmt:formatNumber value="${sp.salePrice}" type="number"/>đ</span>
                            <span class="sale-price-old"><fmt:formatNumber value="${sp.priceSell}" type="number"/>đ</span>
                          </div>
                        </div>
                        <div class="sale-card-footer">
                          <c:choose>
                            <c:when test="${sp.quantity > 0}">
                              <a href="${pageContext.request.contextPath}/cart?action=add&pid=${sp.id}&qty=1" class="btn btn-primary btn-sm">
                                <i class="fa fa-cart-plus"></i> Mua ngay
                              </a>
                            </c:when>
                            <c:otherwise>
                              <button class="btn btn-outline btn-sm" disabled style="opacity:.5;cursor:not-allowed">Hết hàng</button>
                            </c:otherwise>
                          </c:choose>
                        </div>
                      </div>
                    </div>
                  </c:forEach>
                </div>
                <div class="swiper-button-prev sale-prev"></div>
                <div class="swiper-button-next sale-next"></div>
              </div>
            </div>
          </div>
          </c:if>

          <div class="lumina-categories-section">
            <div class="lc-header">
              <div class="lc-subtitle">DANH MỤC</div>
              <h2>Khám phá theo <span class="hero-cyan">phong cách</span> của bạn</h2>
              <p>Từ cổ điển đến hiện đại, chúng tôi có mọi thứ bạn cần</p>
            </div>
            <div class="lc-grid">
              <c:forEach var="cat" items="${categories}" varStatus="s">
                <a href="${pageContext.request.contextPath}/shop?catId=${cat.id}" class="lc-card" data-aos="fade-up" data-aos-delay="${s.index * 100}">
                  <div class="lc-info">
                    <h3>${cat.name}</h3>
                    <p>Khám phá danh mục ${cat.name}</p>
                  </div>
                  <i class="fa-solid fa-arrow-right lc-arrow"></i>
                </a>
              </c:forEach>
            </div>
          </div>
          <div class="filter-panel">
            <div class="filter-inner">
              <a href="${pageContext.request.contextPath}/shop" class="cat-pill ${catId==0? 'active':''}"><i
                  class="fa fa-border-all"></i> Tất cả</a>
              <c:forEach var="cat" items="${categories}">
                <a href="${pageContext.request.contextPath}/shop?catId=${cat.id}"
                  class="cat-pill ${catId==cat.id? 'active':''}">${cat.name}</a>
              </c:forEach>
              <form method="get" action="${pageContext.request.contextPath}/shop"
                style="margin-left:auto;display:flex;gap:6px">
                <input type="hidden" name="catId" value="${catId}">
                <input name="kw" class="form-control" style="width:220px" placeholder="Tìm tên, thương hiệu..."
                  value="${kw}">
                <button class="btn btn-primary btn-sm"><i class="fa fa-search"></i></button>
              </form>
            </div>
          </div>

          <div class="result-info">
            <c:choose>
              <c:when test="${not empty kw}">Kết quả tìm kiếm cho "<strong>${kw}</strong>": ${products.size()} sản phẩm
              </c:when>
              <c:otherwise>${products.size()} sản phẩm</c:otherwise>
            </c:choose>
          </div>

          <div class="shop-wrap">
            <c:choose>
              <c:when test="${empty products}">
                <div class="empty-state"><i class="fa fa-glasses"></i>
                  <p style="font-size:16px;font-weight:600;color:#475569">Không tìm thấy sản phẩm</p>
                  <p>Thử tìm với từ khóa khác hoặc xem tất cả danh mục</p><a
                    href="${pageContext.request.contextPath}/shop" class="btn btn-primary" style="margin-top:16px">Xem
                    tất cả</a>
                </div>
              </c:when>
              <c:otherwise>
                <div class="product-grid">
                  <c:forEach var="p" items="${products}" varStatus="s">
                    <div class="prod-card" data-aos="fade-up" data-aos-delay="${(s.index % 4) * 100}">
                      <div class="prod-card-img">
                        <c:choose>
                          <c:when test="${not empty p.image}">
                            <a href="${pageContext.request.contextPath}/product?id=${p.id}">
                              <img src="${pageContext.request.contextPath}/${p.image}" alt="${p.name}"
                                style="width:100%; height:100%; object-fit:cover;">
                            </a>
                          </c:when>
                          <c:otherwise>
                            <i class="fa-solid fa-glasses"></i>
                          </c:otherwise>
                        </c:choose>
                      </div>
                      <c:if test="${p.onSale}">
                        <span class="sale-tag">-${p.salePercent}%</span>
                      </c:if>
                      <div class="prod-card-body">
                        <div class="prod-card-cat">${p.categoryName}</div>
                        <div class="prod-card-name"><a href="${pageContext.request.contextPath}/product?id=${p.id}"
                            style="color:inherit; text-decoration:none;">${p.name}</a></div>
                        <div class="prod-card-brand"><i class="fa fa-tag" style="font-size:10px"></i> ${p.brand}
                          &nbsp;·&nbsp; Độ: <strong>${p.degree}</strong></div>
                        <div class="prod-card-price">
                          <c:choose>
                            <c:when test="${p.onSale}">
                              <span class="price-original"><fmt:formatNumber value="${p.priceSell}" type="number" />đ</span>
                              <span class="price-sale"><fmt:formatNumber value="${p.salePrice}" type="number" />đ</span>
                            </c:when>
                            <c:otherwise>
                              <fmt:formatNumber value="${p.priceSell}" type="number" />đ
                            </c:otherwise>
                          </c:choose>
                        </div>
                      </div>
                      <div class="prod-card-footer">
                        <span class="badge ${p.stockClass}">${p.stockLabel}</span>
                        <c:choose>
                          <c:when test="${p.quantity > 0}">
                            <a href="${pageContext.request.contextPath}/cart?action=add&pid=${p.id}&qty=1"
                              class="btn btn-primary btn-sm">
                              <i class="fa fa-cart-plus"></i> Thêm vào giỏ
                            </a>
                          </c:when>
                          <c:otherwise>
                            <button class="btn btn-outline btn-sm" disabled style="opacity:.5;cursor:not-allowed">Hết
                              hàng</button>
                          </c:otherwise>
                        </c:choose>
                      </div>
                    </div>
                  </c:forEach>
                </div>
              </c:otherwise>
            </c:choose>
          </div>

          <%@ include file="_footer.jsp" %>
          
          <script src="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.js"></script>
          <script src="https://cdnjs.cloudflare.com/ajax/libs/Swiper/11.0.5/swiper-bundle.min.js"></script>
          <script>
            AOS.init({ duration: 800, once: true, offset: 50 });
            var heroSwiper = new Swiper(".hero-swiper", {
                loop: true,
                effect: "fade",
                autoplay: { delay: 4000, disableOnInteraction: false },
                pagination: { el: ".swiper-pagination", clickable: true },
                navigation: { nextEl: ".swiper-button-next", prevEl: ".swiper-button-prev" },
            });
            // Sale Swiper
            var saleSwiper = new Swiper(".sale-swiper", {
                slidesPerView: 2,
                spaceBetween: 16,
                loop: true,
                autoplay: { delay: 3000, disableOnInteraction: false },
                navigation: { nextEl: ".sale-next", prevEl: ".sale-prev" },
                breakpoints: {
                    640: { slidesPerView: 3 },
                    900: { slidesPerView: 4 },
                },
            });
            // Countdown timer (resets every 24h cycle)
            function startCountdown() {
                var now = new Date();
                var end = new Date(now);
                end.setHours(23,59,59,0);
                function tick() {
                    var diff = Math.max(0, end - new Date());
                    var h = Math.floor(diff/3600000);
                    var m = Math.floor((diff%3600000)/60000);
                    var s = Math.floor((diff%60000)/1000);
                    document.getElementById('cd-h').textContent = String(h).padStart(2,'0');
                    document.getElementById('cd-m').textContent = String(m).padStart(2,'0');
                    document.getElementById('cd-s').textContent = String(s).padStart(2,'0');
                    if(diff > 0) setTimeout(tick, 1000);
                }
                tick();
            }
            if(document.getElementById('cd-h')) startCountdown();
          </script>
      </body>

      </html>