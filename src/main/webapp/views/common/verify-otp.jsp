<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Xác nhận mã OTP - Lumina Optics</title>
            <!-- Bootstrap CSS -->
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
            <!-- Google Fonts -->
            <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap"
                rel="stylesheet">
            <!-- Similar CSS as login -->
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
                    text-align: center;
                    letter-spacing: 2px;
                    font-size: 1.2rem;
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
                            <h2 class="fw-bold">Xác minh OTP</h2>
                            <p class="text-muted">Chúng tôi đã gửi một mã gồm 6 số vào email:
                                <b>${sessionScope.resetEmail}</b></p>
                        </div>

                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                <i class="fas fa-exclamation-circle me-2"></i>${error}
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/verify-otp" method="POST">
                            <div class="mb-4">
                                <label class="form-label fw-medium">Nhập mã OTP</label>
                                <input type="text" name="otp" class="form-control" maxlength="6" placeholder="000000"
                                    required autofocus>
                            </div>

                            <button type="submit" class="btn btn-primary mb-3">
                                <i class="fas fa-check-circle me-2"></i>Xác minh
                            </button>

                            <div class="text-center">
                                <p class="mb-0 text-muted"><a href="${pageContext.request.contextPath}/forgot-password"
                                        class="text-primary fw-medium text-decoration-none">Gửi lại mã?</a></p>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </body>

        </html>