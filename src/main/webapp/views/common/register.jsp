<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <!DOCTYPE html>
  <html lang="vi">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Đăng ký - Lumina Optics</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=99.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
      }

      body {
        font-family: 'Inter', sans-serif;
        background: #f8fafc;
        color: #1e293b;
      }

      /* Top Nav */
      .auth-nav {
        background: #fff;
        border-bottom: 1px solid #e2e8f0;
        padding: 14px 32px;
        display: flex;
        align-items: center;
        justify-content: space-between;
      }

      .auth-nav-logo {
        display: flex;
        align-items: center;
        gap: 8px;
        text-decoration: none;
        font-weight: 800;
        font-size: 17px;
        color: #1e293b;
        letter-spacing: 0.5px;
        text-transform: uppercase;
      }

      .auth-nav-logo i {
        color: #1db3ab;
        font-size: 20px;
      }

      .auth-nav-actions {
        display: flex;
        align-items: center;
        gap: 12px;
      }

      .auth-nav-actions .btn-login {
        padding: 8px 20px;
        border: 1.5px solid #1db3ab;
        border-radius: 8px;
        color: #1db3ab;
        font-weight: 600;
        font-size: 14px;
        text-decoration: none;
        transition: all .15s;
      }

      .auth-nav-actions .btn-login:hover {
        background: #1db3ab;
        color: #fff;
      }

      .auth-nav-actions .btn-signup {
        padding: 8px 20px;
        background: #1db3ab;
        border-radius: 8px;
        color: #fff;
        font-weight: 600;
        font-size: 14px;
        text-decoration: none;
        transition: all .15s;
      }

      .auth-nav-actions .btn-signup:hover {
        background: #159c95;
      }

      .auth-nav-search {
        flex: 1;
        max-width: 440px;
        margin: 0 24px;
        position: relative;
      }

      .auth-nav-search input {
        width: 100%;
        padding: 9px 16px 9px 38px;
        border: 1px solid #e2e8f0;
        border-radius: 999px;
        font-size: 14px;
        background: #f1f5f9;
        outline: none;
        transition: border .2s;
      }

      .auth-nav-search input:focus {
        border-color: #1db3ab;
        background: #fff;
      }

      .auth-nav-search i {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: #94a3b8;
        font-size: 14px;
      }

      /* Layout */
      .auth-bg {
        min-height: calc(100vh - 60px);
        background: #f8fafc;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 32px 16px;
      }

      .auth-card {
        background: #fff;
        border-radius: 16px;
        box-shadow: 0 4px 24px rgba(0, 0, 0, .08);
        padding: 36px 40px 32px;
        width: 100%;
        max-width: 480px;
      }

      .auth-card-logo {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 6px;
        margin-bottom: 20px;
      }

      .auth-card-logo i {
        font-size: 28px;
        color: #1db3ab;
      }

      .auth-card-logo .logo-brand {
        font-size: 20px;
        font-weight: 800;
        color: #1e293b;
        letter-spacing: 0.5px;
        text-transform: uppercase;
      }

      .auth-card h2 {
        font-size: 22px;
        font-weight: 700;
        color: #1e293b;
        text-align: center;
        margin-bottom: 4px;
      }

      .auth-card .subtitle {
        font-size: 13px;
        color: #64748b;
        text-align: center;
        margin-bottom: 24px;
      }

      /* Fields */
      .field-group {
        margin-bottom: 14px;
      }

      .field-group label {
        display: block;
        font-size: 13px;
        font-weight: 600;
        color: #374151;
        margin-bottom: 6px;
      }

      .input-icon-wrap {
        position: relative;
      }

      .input-icon-wrap i.left-icon {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #9ca3af;
        font-size: 14px;
      }

      .input-icon-wrap i.right-icon {
        position: absolute;
        right: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #9ca3af;
        font-size: 14px;
        cursor: pointer;
      }

      .field-input {
        width: 100%;
        padding: 11px 40px;
        border: 1px solid #e2e8f0;
        border-radius: 8px;
        font-size: 14px;
        color: #1e293b;
        outline: none;
        transition: border .2s, box-shadow .2s;
        font-family: 'Inter', sans-serif;
      }

      .field-input:focus {
        border-color: #1db3ab;
        box-shadow: 0 0 0 3px rgba(29, 179, 171, .12);
      }

      /* Terms */
      .terms-row {
        display: flex;
        align-items: flex-start;
        gap: 9px;
        margin: 16px 0;
      }

      .terms-row input[type="checkbox"] {
        margin-top: 2px;
        accent-color: #1db3ab;
        flex-shrink: 0;
      }

      .terms-row label {
        font-size: 13px;
        color: #475569;
        line-height: 1.5;
      }

      .terms-row label a {
        color: #1db3ab;
        text-decoration: none;
        font-weight: 500;
      }

      /* Error */
      .auth-error {
        background: #fee2e2;
        color: #b91c1c;
        border: 1px solid #fecaca;
        border-radius: 8px;
        padding: 10px 14px;
        font-size: 13px;
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 14px;
      }

      /* Buttons */
      .btn-auth-primary {
        width: 100%;
        padding: 12px;
        background: linear-gradient(135deg, #1db3ab, #15a89e);
        color: #fff;
        border: none;
        border-radius: 8px;
        font-size: 15px;
        font-weight: 700;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        transition: all .2s;
        font-family: 'Inter', sans-serif;
        letter-spacing: 0.3px;
      }

      .btn-auth-primary:hover {
        background: linear-gradient(135deg, #159c95, #0f817a);
        box-shadow: 0 4px 16px rgba(29, 179, 171, .35);
        transform: translateY(-1px);
      }

      .divider {
        display: flex;
        align-items: center;
        gap: 12px;
        margin: 16px 0;
        color: #94a3b8;
        font-size: 12px;
      }

      .divider::before,
      .divider::after {
        content: '';
        flex: 1;
        height: 1px;
        background: #e2e8f0;
      }

      .btn-google {
        width: 100%;
        padding: 11px;
        border: 1.5px solid #e2e8f0;
        border-radius: 8px;
        background: #fff;
        color: #374151;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        transition: all .15s;
        font-family: 'Inter', sans-serif;
      }

      .btn-google:hover {
        border-color: #1db3ab;
        background: #f0fdfb;
      }

      .btn-google img {
        width: 18px;
        height: 18px;
      }

      .auth-foot {
        text-align: center;
        margin-top: 18px;
        font-size: 13px;
        color: #64748b;
      }

      .auth-foot a {
        color: #1db3ab;
        font-weight: 600;
        text-decoration: none;
      }
    </style>
  </head>

  <body>

    <!-- Top Nav -->
    <nav class="auth-nav">
      <a href="${pageContext.request.contextPath}/shop" class="auth-nav-logo">
        <i class="fa-solid fa-glasses"></i> Lumina Optics
      </a>
      <div class="auth-nav-search">
        <i class="fa-solid fa-magnifying-glass"></i>
        <input type="text" placeholder="Tìm kiếm sản phẩm, thương hiệu...">
      </div>
      <div class="auth-nav-actions">
        <a href="${pageContext.request.contextPath}/login" class="btn-login">Đăng nhập</a>
        <a href="${pageContext.request.contextPath}/register" class="btn-signup">Đăng ký</a>
      </div>
    </nav>

    <!-- Main -->
    <div class="auth-bg">
      <div class="auth-card">
        <!-- Logo -->
        <div class="auth-card-logo">
          <i class="fa-solid fa-glasses"></i>
          <span class="logo-brand">Lumina</span>
        </div>

        <h2>Tạo tài khoản mới</h2>
        <p class="subtitle">Đăng ký để nhận ưu đãi độc quyền</p>

        <!-- Error -->
        <% if(request.getAttribute("error")!=null){ %>
          <div class="auth-error"><i class="fa fa-circle-exclamation"></i> ${error}</div>
          <% } %>

            <!-- Form -->
            <form action="${pageContext.request.contextPath}/register" method="post">
              <div class="field-group">
                <label>Họ và tên</label>
                <div class="input-icon-wrap">
                  <i class="fa fa-user left-icon"></i>
                  <input type="text" name="fullName" class="field-input" placeholder="Nguyễn Văn A" required>
                </div>
              </div>

              <div class="field-group">
                <label>Email</label>
                <div class="input-icon-wrap">
                  <i class="fa fa-envelope left-icon"></i>
                  <input type="email" name="email" class="field-input" placeholder="you@example.com" required>
                </div>
              </div>

              <div class="field-group">
                <label>Số điện thoại</label>
                <div class="input-icon-wrap">
                  <i class="fa fa-phone left-icon"></i>
                  <input type="tel" name="phone" class="field-input" placeholder="0912 345 678">
                </div>
              </div>

              <div class="field-group">
                <label>Mật khẩu</label>
                <div class="input-icon-wrap">
                  <i class="fa fa-lock left-icon"></i>
                  <input type="password" name="password" id="regPwd" class="field-input" placeholder="••••••••" required
                    minlength="6">
                  <i class="fa fa-eye right-icon" onclick="togglePwd('regPwd',this)"></i>
                </div>
              </div>

              <div class="field-group">
                <label>Xác nhận mật khẩu</label>
                <div class="input-icon-wrap">
                  <i class="fa fa-lock left-icon"></i>
                  <input type="password" name="confirmPassword" id="regPwd2" class="field-input" placeholder="••••••••"
                    required minlength="6">
                  <i class="fa fa-eye right-icon" onclick="togglePwd('regPwd2',this)"></i>
                </div>
              </div>

              <%-- Username hidden (use email as username if backend needs it) --%>
                <input type="hidden" name="username" id="hiddenUsername">

                <div class="terms-row">
                  <input type="checkbox" id="terms" required>
                  <label for="terms">
                    Tôi đồng ý với <a href="#">Điều khoản sử dụng</a> và <a href="#">Chính sách bảo mật</a>
                  </label>
                </div>

                <button type="submit" class="btn-auth-primary">
                  Đăng ký <i class="fa fa-arrow-right"></i>
                </button>
            </form>

            <div class="divider">hoặc</div>

            <button class="btn-google" type="button">
              <img src="https://www.svgrepo.com/show/475656/google-color.svg" alt="Google">
              Đăng ký với Google
            </button>

            <p class="auth-foot">
              Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
            </p>
      </div>
    </div>

    <script>
      function togglePwd(id, icon) {
        const input = document.getElementById(id);
        if (input.type === 'password') {
          input.type = 'text';
          icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
          input.type = 'password';
          icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
      }
      // Sync email -> username if backend needs username field
      document.querySelector('form').addEventListener('submit', function () {
        const email = document.querySelector('input[name="email"]').value;
        document.getElementById('hiddenUsername').value = email;
      });
    </script>
  </body>

  </html>
