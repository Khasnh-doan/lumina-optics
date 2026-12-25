<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đặt lại mật khẩu - Lumina Optics</title>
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

                .right-side {
                    background-color: white;
                    display: flex;
                    align-items: center;
                    padding: 3rem;
                    margin: auto;
                }

                .login-box {
                    width: 100%;
                    max-width: 400px;
                    margin: 0 auto;
                    border: 1px solid #ddd;
                    padding: 30px;
                    border-radius: 12px;
                    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
                }

                .form-control {
                    padding: 0.8rem 1rem;
                    border-radius: 8px;
                    border: 1px solid #dee2e6;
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
            <div class="container-fluid p-0 d-flex justify-content-center">
                <div class="right-side w-100">
                    <div class="login-box">
                        <div class="text-center mb-4">
                            <h2 class="fw-bold">Tạo mật khẩu mới</h2>
                            <p class="text-muted">Vui lòng nhập mật khẩu mới và xác nhận</p>
                        </div>

                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                <i class="fas fa-exclamation-circle me-2"></i>${error}
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/reset-password" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-medium">Mật khẩu mới</label>
                                <input type="password" name="newPassword" class="form-control" placeholder="••••••••"
                                    required>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-medium">Xác nhận mật khẩu</label>
                                <input type="password" name="confirmPassword" class="form-control"
                                    placeholder="••••••••" required>
                            </div>

                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-lock me-2"></i>Lưu mật khẩu
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </body>

        </html>