<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <% com.kinhmat.model.User _nu=(com.kinhmat.model.User) session.getAttribute("loginUser"); String
      _nctx=request.getContextPath(); java.util.Map<?,?> _cart = (java.util.Map
      <?,?>) session.getAttribute("cart");
      int _cartCount = (_cart != null) ? _cart.size() : 0;
      %>

      <nav class="shop-nav">
        <div class="shop-nav-inner">
          <button class="mobile-menu-toggle" aria-label="Menu">
            <i class="fa-solid fa-bars"></i>
          </button>

          <a href="<%=_nctx%>/shop" class="shop-logo">
            <i class="fa-solid fa-glasses logo-icon" style="color: #1db3ab;"></i>
            <span class="logo-text" style="text-transform: uppercase; font-weight: 800; letter-spacing: 1px;">Lumina
              Optics</span>
          </a>

          <div class="nav-center-search">
            <form action="<%=_nctx%>/shop" method="get" class="nav-search-form">
              <i class="fa-solid fa-magnifying-glass search-icon"></i>
              <input type="text" name="kw" placeholder="Tìm kiếm sản phẩm, thương hiệu..." value="${kw}">
            </form>
          </div>

          <div class="shop-icons">
            <a href="<%=_nctx%>/cart" class="cart-icon-wrap icon-link" title="Giỏ hàng">
              <div style="display:flex; align-items:center; gap:8px;">
                <div style="position:relative;">
                  <i class="fa-solid fa-cart-shopping" style="font-size:22px; color:#374151"></i>
                  <% if(_cartCount> 0){ %><span class="cart-badge">
                      <%=_cartCount%>
                    </span>
                    <% } %>
                </div>
                <span style="font-weight:600; font-size:14px; color:#374151">Gi&#7887; h&#224;ng</span>
              </div>
            </a>

            <div class="nav-user-dropdown-wrap ms-3">
              <% if(_nu !=null) { %>
                <div class="nav-user-btn">
                  <div class="nav-avatar-c">
                    <%=_nu.getFullName().substring(0,1).toUpperCase()%>
                  </div>
                  <div class="nav-user-info">
                    <div class="nu-name">
                      <%=_nu.getFullName()%>
                    </div>
                    <div class="nu-role">Thành viên</div>
                  </div>
                  <i class="fa-solid fa-chevron-down" style="font-size:10px; color:#94a3b8"></i>
                </div>
                <div class="nav-user-dropdown">
                  <% if(_nu.isAdmin()) { %>
                    <a href="<%=_nctx%>/admin/dashboard"><i class="fa fa-cog"></i> Admin Dashboard</a>
                    <% } %>
                      <a href="<%=_nctx%>/profile"><i class="fa-solid fa-user"></i> Tài khoản của tôi</a>
                      <a href="<%=_nctx%>/profile?tab=orders"><i class="fa-solid fa-list-check"></i> Đơn mua</a>
                      <a href="<%=_nctx%>/wishlist"><i class="fa-regular fa-heart"></i> Yêu thích</a>
                      <div class="dropdown-divider"></div>
                      <a href="<%=_nctx%>/logout" class="text-danger"><i
                          class="fa-solid fa-arrow-right-from-bracket"></i> Đăng xuất</a>
                </div>
                <% } else { %>
                  <a href="<%=_nctx%>/login" class="nav-user-btn" style="text-decoration:none;">
                    <div class="nav-avatar-c" style="background:#e2e8f0; color:#475569"><i
                        class="fa-regular fa-user"></i></div>
                    <div class="nav-user-info">
                      <div class="nu-name" style="color:#374151">Đăng nhập</div>
                    </div>
                  </a>
                  <% } %>
            </div>
          </div>
        </div>

        <div class="mobile-menu-overlay" id="mobile-menu-overlay"></div>
      </nav>

      <script>
        // Mobile Nav Toggle
        const mobileToggle = document.querySelector('.mobile-menu-toggle');
        const shopLinks = document.getElementById('main-nav-links');
        const mobileOverlay = document.getElementById('mobile-menu-overlay');

        if (mobileToggle && shopLinks && mobileOverlay) {
          mobileToggle.addEventListener('click', () => {
            shopLinks.classList.add('active');
            mobileOverlay.classList.add('active');
            document.body.style.overflow = 'hidden';
          });

          mobileOverlay.addEventListener('click', () => {
            shopLinks.classList.remove('active');
            mobileOverlay.classList.remove('active');
            document.body.style.overflow = '';
          });
        }

        // Mega Menu Accordion on Mobile
        const megaNavItems = document.querySelectorAll('.nav-item-mega > a');
        megaNavItems.forEach(item => {
          item.addEventListener('click', (e) => {
            if (window.innerWidth <= 900) {
              e.preventDefault();
              item.parentElement.classList.toggle('open-mega');
            }
          });
        });

        // Theme Toggle
        const themeToggleBtn = document.querySelector('.theme-toggle');
        const themeIcon = themeToggleBtn?.querySelector('i');

        const currentTheme = localStorage.getItem('theme') || 'light';
        if (currentTheme === 'dark') {
          document.documentElement.setAttribute('data-theme', 'dark');
          if (themeIcon) {
            themeIcon.classList.remove('fa-moon');
            themeIcon.classList.add('fa-sun');
          }
        }

        if (themeToggleBtn) {
          themeToggleBtn.addEventListener('click', () => {
            let theme = 'light';
            if (document.documentElement.getAttribute('data-theme') !== 'dark') {
              document.documentElement.setAttribute('data-theme', 'dark');
              theme = 'dark';
              themeIcon.classList.remove('fa-moon');
              themeIcon.classList.add('fa-sun');
            } else {
              document.documentElement.removeAttribute('data-theme');
              themeIcon.classList.remove('fa-sun');
              themeIcon.classList.add('fa-moon');
            }
            localStorage.setItem('theme', theme);
          });
        }
      </script>