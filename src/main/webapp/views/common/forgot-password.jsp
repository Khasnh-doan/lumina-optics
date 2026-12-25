<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Quên mật khẩu - Lumina Optics</title>
            <!-- Bootstrap CSS -->
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
            <!-- Google Fonts -->
            <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap"
                rel="stylesheet">
            <style>
                body {
                    font-family: 'Plus Jakarta Sans', sans-serif;
                    background-color: #f8f9fa;
                }

                .container-fluid {
                    min-height: 100vh;
                }

                .left-side {
                    background: linear-gradient(135deg, rgba(33, 37, 41, 0.95), rgba(73, 80, 87, 0.95)),
                        url('https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&q=80');
                    background-size: cover;
                    background-position: center;
                    color: white;
                    padding: 3rem;
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                }

                .right-side {
                    background-color: white;
                    display: flex;
                    align-items: center;
                    padding: 3rem;
                }

                .login-box {
                    width: 100%;
                    max-width: 400px;
                    margin: 0 auto;
                }

                .form-control {
                    padding: 0.8rem 1rem;
                    border-radius: 8px;
                    border: 1px solid #dee2e6;
                }

                .form-control:focus {
                    box-shadow: 0 0 0 0.25rem rgba(33, 37, 41, 0.1);
                    border-color: #212529;
                }

                .btn-primary {
                    background-color: #212529;
                    border-color: #212529;
                    padding: 0.8rem;
                    font-weight: 600;
                    border-radius: 8px;
                    width: 100%;
                }

                .btn-primary:hover {
                    background-color: #343a40;
                    border-color: #343a40;
                }
            </style>
        </head>

        <body>
            <div class="container-fluid p-0">
                <div class="row g-0 h-100">
                    <!-- Left Side -->
                    <div class="col-lg-6 d-none d-lg-flex left-side">
                        <div>
                            <h1 class="display-5 fw-bold mb-4">Lumina Optics</h1>
                            <p class="lead mb-4">Khôi phục mật khẩu để tiếp tục trải nghiệm mua sắm kính mắt cao cấp.
                            </p>
                        </div>
                    </div>

                    <!-- Right Side -->
                    <div class="col-lg-6 right-side">
                        <div class="login-box">
                            <div class="text-center mb-4">
                                <h2 class="fw-bold">Quên mật khẩu?</h2>
                                <p class="text-muted">Nhập email của bạn để nhận mã khôi phục</p>
                            </div>

                            <c:if test="${not empty error}">
                                <div class="alert alert-danger" role="alert">
                                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                                </div>
                            </c:if>

                            <form action="${pageContext.request.contextPath}/forgot-password" method="POST">
                                <div class="mb-4">
                                    <label class="form-label fw-medium">Địa chỉ Email</label>
                                    <input type="email" name="email" class="form-control"
                                        placeholder="example@gmail.com" required>
                                </div>

                                <button type="submit" class="btn btn-primary mb-3">
                                    <i class="fas fa-paper-plane me-2"></i>Gửi mã OTP
                                </button>
                            </form>

                            <div class="text-center mt-4">
                                <p class="mb-0 text-muted">Trở lại <a href="${pageContext.request.contextPath}/login"
                                        class="text-primary fw-medium text-decoration-none">Đăng nhập</a></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>