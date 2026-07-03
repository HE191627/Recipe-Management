<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - Công thức nấu ăn</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #ffffff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            background: linear-gradient(90deg, #ffa62b, #ff7b00);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            font-weight: bold;
            color: #fff !important;
            display: flex;
            align-items: center;
            font-size: 1.2rem;
            transition: transform 0.3s ease;
        }
        .navbar-brand:hover {
            transform: scale(1.05);
        }
        .logo-container {
            width: 50px;
            height: 50px;
            margin-right: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 12px;
            padding: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .logo-svg {
            width: 100%;
            height: 100%;
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.2));
        }
        .login-container {
            flex-grow: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px;
        }
        .login-box {
            background: #fff;
            padding: 40px 45px;
            border-radius: 15px;
            box-shadow: 0 4px 25px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 420px;
        }
        .login-box h3 {
            color: #f57c00;
            font-weight: 700;
        }
        .btn-login {
            background-color: #f57c00;
            border: none;
            color: white;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-login:hover {
            background-color: #e65100;
        }
        footer {
            text-align: center;
            padding: 15px;
            font-size: 14px;
            color: #777;
            opacity: 0.8;
            background-color: #fafafa;
            border-top: 1px solid #eee;
        }
        .form-label {
            font-weight: 500;
        }
    </style>
</head>
<body>

    <!-- Header -->
    <nav class="navbar navbar-expand-lg navbar-light">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="home">
                <div class="logo-container">
                    <svg class="logo-svg" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">
                        <!-- Nồi nấu ăn -->
                        <ellipse cx="50" cy="70" rx="35" ry="15" fill="#fff" opacity="0.9"/>
                        <ellipse cx="50" cy="65" rx="35" ry="15" fill="#fff" opacity="0.7"/>
                        <path d="M 25 65 Q 25 50, 35 45 L 40 40 Q 50 35, 60 40 L 65 45 Q 75 50, 75 65" 
                              fill="none" stroke="#fff" stroke-width="3" stroke-linecap="round"/>
                        <!-- Nắp nồi -->
                        <ellipse cx="50" cy="40" rx="30" ry="8" fill="#fff" opacity="0.9"/>
                        <circle cx="50" cy="38" r="3" fill="#ffa62b"/>
                        <!-- Hơi nước -->
                        <path d="M 35 30 Q 35 20, 30 15" fill="none" stroke="#fff" stroke-width="2" 
                              stroke-linecap="round" opacity="0.8"/>
                        <path d="M 50 28 Q 50 18, 50 12" fill="none" stroke="#fff" stroke-width="2" 
                              stroke-linecap="round" opacity="0.8"/>
                        <path d="M 65 30 Q 65 20, 70 15" fill="none" stroke="#fff" stroke-width="2" 
                              stroke-linecap="round" opacity="0.8"/>
                        <!-- Ngôi sao trang trí -->
                        <path d="M 50 15 L 52 20 L 57 20 L 53 23 L 55 28 L 50 25 L 45 28 L 47 23 L 43 20 L 48 20 Z" 
                              fill="#fff" opacity="0.9"/>
                    </svg>
                </div>
                <span><strong>Công thức ngon mỗi ngày</strong></span>
            </a>
        </div>
    </nav>

    <!-- Login Form -->
    <div class="login-container">
        <div class="login-box">
            <h3 class="text-center mb-4">Đăng Nhập</h3>
            
            <c:if test="${not empty requestScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    ${requestScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>
            
            <c:if test="${not empty requestScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ${requestScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>
            
            <form action="login" method="post">
                <div class="mb-3">
                    <label class="form-label">Tên đăng nhập</label>
                    <input type="text" name="username" class="form-control" placeholder="Nhập tên đăng nhập" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Mật khẩu</label>
                    <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu" required>
                </div>

                <button type="submit" class="btn btn-login w-100 py-2">Đăng nhập</button>

                <div class="text-center mt-3">
                    <a href="register" class="text-decoration-none text-secondary">Chưa có tài khoản? 
                        <strong class="text-primary">Đăng ký ngay!</strong>
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        © 2025 Nhóm 4 thiết kế - Hệ thống công thức nấu ăn
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
