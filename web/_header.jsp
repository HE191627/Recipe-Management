<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🍳 Hệ thống Quản lý Công thức</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <style>
        body {
            background-color: #fff8f0;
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
        .nav-link {
            color: white !important;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .nav-link:hover {
            text-decoration: underline;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg">
  <div class="container-fluid">
    <a class="navbar-brand" href="home">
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
      <span>Công thức ngon mỗi ngày</span>
    </a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="home"><i class="fas fa-home"></i> Trang chủ</a></li>
        <li class="nav-item"><a class="nav-link" href="random-recipe"><i class="fas fa-random"></i> Công thức ngẫu nhiên</a></li>
        <li class="nav-item"><a class="nav-link" href="recipes">Công thức</a></li>
        <li class="nav-item"><a class="nav-link" href="categories">Danh mục</a></li>

        <c:choose>
          <c:when test="${not empty sessionScope.user}">
            <li class="nav-item"><a class="nav-link" href="my-recipes">
              <i class="fas fa-book"></i> Công thức của tôi</a></li>
            <c:if test="${sessionScope.user.roleID == 1}">
              <li class="nav-item"><a class="nav-link" href="admin">
                <i class="fas fa-shield-alt"></i> Quản lý</a></li>
            </c:if>
            <li class="nav-item"><a class="nav-link" href="#">Xin chào, ${sessionScope.user.fullName}</a></li>
            <li class="nav-item"><a class="nav-link" href="logout">Đăng xuất</a></li>
          </c:when>
          <c:otherwise>
            <li class="nav-item"><a class="nav-link" href="login">Đăng nhập</a></li>
            <li class="nav-item"><a class="nav-link" href="register">Đăng ký</a></li>
          </c:otherwise>
        </c:choose>
      </ul>
    </div>
  </div>
</nav>
