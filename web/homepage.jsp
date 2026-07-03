<%-- ĐẢM BẢO DÒNG NÀY LÀ DÒNG ĐẦU TIÊN --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"> <%-- Quan trọng cho tiếng Việt --%>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hệ thống Quản lý Công thức</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link href="css/style.css" rel="stylesheet">

    <style>
    /* Toàn trang nền đen, chữ sáng */
    body {
        background-color: #0d0d0d;
        color: #e6e6e6;
    }

    /* NAVBAR */
    .navbar {
        background-color: #1a1a1a !important;
        border-bottom: 2px solid #ffc107;
    }
    .navbar-brand {
        font-weight: bold;
        color: #ffc107 !important;
    }
    .navbar .nav-link {
        color: #dcdcdc !important;
        transition: color 0.3s;
    }
    .navbar .nav-link:hover,
    .navbar .nav-link.active {
        color: #ffc107 !important;
    }
    .dropdown-menu {
        background-color: #1f1f1f;
        border: 1px solid #333;
    }
    .dropdown-menu a {
        color: #e6e6e6 !important;
    }
    .dropdown-menu a:hover {
        background-color: #ffc107 !important;
        color: #000 !important;
    }

    /* HERO (banner đầu trang) */
    .bg-gradient {
        background: linear-gradient(135deg, #1a1a1a 0%, #000 100%) !important;
        color: #ffc107;
    }
    .bg-gradient p {
        color: #d4d4d4;
    }
    .btn-light.btn-lg {
        background-color: #ffc107;
        color: #000;
        border: none;
    }
    .btn-light.btn-lg:hover {
        background-color: #ffda3c;
        color: #000;
    }
    .btn-outline-light {
        color: #ffc107;
        border-color: #ffc107;
    }
    .btn-outline-light:hover {
        background-color: #ffc107;
        color: #000;
    }

    /* CARD MÓN ĂN */
    .card {
        background-color: #1b1b1b;
        color: #f5f5f5;
        border: 1px solid #333;
        transition: transform 0.3s, box-shadow 0.3s;
    }
    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(255, 193, 7, 0.3);
    }
    .card-title {
        color: #ffc107;
    }
    .card-text {
        color: #cfcfcf;
    }
    .card .btn-outline-primary {
        color: #ffc107;
        border-color: #ffc107;
    }
    .card .btn-outline-primary:hover {
        background-color: #ffc107;
        color: #000;
    }

    /* INPUT SEARCH */
    .form-control {
        background-color: #1a1a1a;
        color: #fff;
        border: 1px solid #444;
    }
    .form-control::placeholder {
        color: #999;
    }
    .form-control:focus {
        border-color: #ffc107;
        box-shadow: 0 0 0 0.25rem rgba(255, 193, 7, 0.25);
    }

    /* BUTTONS */
    .btn-warning {
        background-color: #ffc107;
        color: #000;
        border: none;
    }
    .btn-warning:hover {
        background-color: #ffca2c;
        color: #000;
    }
    .btn-outline-success {
        color: #ffc107;
        border-color: #ffc107;
    }
    .btn-outline-success:hover {
        background-color: #ffc107;
        color: #000;
    }
    .btn-danger {
        background-color: #b71c1c;
        border: none;
    }
    .btn-danger:hover {
        background-color: #d32f2f;
    }

    /* TEXT */
    .text-secondary {
        color: #ffc107 !important;
    }
    .text-primary {
        color: #ffcc33 !important;
    }

    /* ALERTS */
    .alert {
        background-color: #1f1f1f;
        border: 1px solid #333;
        color: #ffc107;
    }

    /* BACK TO TOP BUTTON */
    #backToTop {
        background: #ffc107;
        color: #000;
    }
    #backToTop:hover {
        background: #ffda3c;
    }

    /* Scrollbar vàng đen */
    ::-webkit-scrollbar {
        width: 8px;
    }
    ::-webkit-scrollbar-track {
        background: #1a1a1a;
    }
    ::-webkit-scrollbar-thumb {
        background-color: #ffc107;
        border-radius: 10px;
    }
    
    /* Footer */
    footer {
    background-color: #111;     /* nền đen */
    color: #FFD700;             /* chữ vàng */
    border-top: 2px solid #FFD700; /* viền vàng */
    padding: 20px 0;
    }

</style>
</head>
<body data-bs-theme="light">

    <!-- 🧭 THANH NAVIGATION -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="home">
                <i class="fas fa-utensils"></i> Recipe Manager
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="home">Trang Chủ</a>
                    </li>

                    <!-- 🥗 DANH MỤC MÓN ĂN -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                            Danh mục
                        </a>
                        <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                            <c:forEach var="cat" items="${categoryList}">
                                <li>
                                    <a class="dropdown-item" href="home?category=${cat.categoryID}">
                                        ${cat.categoryName}
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </li>
                </ul>

                <!-- 🔍 Ô TÌM KIẾM -->
                <form class="d-flex mx-auto" action="search" method="GET">
                    <input class="form-control me-2" type="search" name="keyword" 
                           placeholder="Tìm tên món ăn..." aria-label="Search" style="width: 300px;">
                    <button class="btn btn-warning" type="submit">
                        <i class="fas fa-search"></i> Tìm
                    </button>
                </form>

                <!-- 👤 ĐĂNG NHẬP / ĐĂNG KÝ -->
                <ul class="navbar-nav">
                    <c:if test="${sessionScope.user == null}">
                        <li class="nav-item">
                            <a class="nav-link" href="login">Đăng nhập</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn btn-primary text-white ms-2" href="register">Đăng ký</a>
                        </li>
                    </c:if>
                    <c:if test="${sessionScope.user != null}">
                        <li class="nav-item">
                            <a class="nav-link" href="my-recipes">
                                <i class="fas fa-book"></i> Công thức của tôi
                            </a>
                        </li>
                        <li class="nav-item">
                            <span class="nav-link text-white">Xin chào, <strong>${sessionScope.user.fullName}</strong></span>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn btn-danger text-white ms-2" href="logout">Đăng xuất</a>
                        </li>
                    </c:if>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 🏠 NỘI DUNG CHÍNH -->
    <div class="container mt-4">
        <!-- Success message -->
        <c:if test="${param.success == '1'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> Công thức của bạn đã được gửi thành công và đang chờ duyệt!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        
        <div class="p-5 mb-4 bg-gradient rounded-3 shadow-sm" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
            <div class="container-fluid py-5 text-white">
                <h1 class="display-5 fw-bold mb-3">🍳 Khám phá Thế giới Ẩm thực!</h1>
                <p class="col-md-8 fs-5 mb-4" style="opacity: 0.9;">
                    Nơi bạn tìm thấy những công thức tuyệt vời và chia sẻ món ăn của riêng mình.
                </p>
                <div class="d-flex flex-wrap gap-2">
                <c:if test="${sessionScope.user == null}">
                        <a class="btn btn-light btn-lg" href="register" role="button">
                            <i class="fas fa-user-plus"></i> Tham gia ngay
                        </a>
                </c:if>
                <c:if test="${sessionScope.user != null}">
                     <a class="btn btn-success btn-lg" href="submit-recipe" role="button">
                         <i class="fas fa-plus-circle"></i> Đăng công thức mới
                     </a>
                </c:if>
                    <a class="btn btn-outline-light btn-lg" href="random-recipe" role="button">
                        <i class="fas fa-random"></i> Công thức ngẫu nhiên
                    </a>
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="text-secondary">
            <c:choose>
                <c:when test="${not empty param.category}">
                        <i class="fas fa-tag"></i> Công thức trong danh mục: 
                        <strong class="text-primary">
                        <c:forEach var="cat" items="${categoryList}">
                            <c:if test="${cat.categoryID == param.category}">${cat.categoryName}</c:if>
                        </c:forEach>
                    </strong>
                </c:when>
                <c:otherwise>
                        <i class="fas fa-fire"></i> Công thức mới nhất
                </c:otherwise>
            </c:choose>
        </h2>
            <a href="random-recipe" class="btn btn-outline-success">
                <i class="fas fa-random"></i> Công thức ngẫu nhiên
            </a>
        </div>

        <c:choose>
            <c:when test="${not empty requestScope.recipeList}">
        <div class="row">
            <c:forEach items="${requestScope.recipeList}" var="r">
                <div class="col-md-4 mb-4">
                    <div class="card shadow-sm h-100">
                                <c:choose>
                                    <c:when test="${not empty r.imageURL}">
                                        <c:choose>
                                            <c:when test="${r.imageURL.startsWith('http://') or r.imageURL.startsWith('https://')}">
                                                <!-- Ảnh từ internet -->
                        <img src="${r.imageURL}" class="card-img-top" alt="${r.title}" 
                             style="height: 250px; object-fit: cover;">
                                            </c:when>
                                            <c:otherwise>
                                                <!-- Ảnh từ thư mục images -->
                                                <c:set var="imgSrc" value="${r.imageURL}"/>
                                                <c:if test="${!imgSrc.startsWith('http://') and !imgSrc.startsWith('https://')}">
                                                    <c:choose>
                                                        <c:when test="${imgSrc.startsWith('/')}">
                                                            <c:set var="imgSrc" value="${pageContext.request.contextPath}${imgSrc}"/>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <c:set var="imgSrc" value="${pageContext.request.contextPath}/${imgSrc}"/>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:if>
                                                <img src="${imgSrc}" 
                                                     class="card-img-top" alt="${r.title}" 
                                                     style="height: 250px; object-fit: cover;"
                                                     onerror="console.error('Lỗi load ảnh:', '${imgSrc}'); this.onerror=null; this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'400\' height=\'250\'%3E%3Crect fill=\'%23f8f9fa\' width=\'400\' height=\'250\'/%3E%3Ctext fill=\'%236c757d\' font-family=\'Arial\' font-size=\'20\' x=\'50%25\' y=\'50%25\' text-anchor=\'middle\' dy=\'.3em\'%3EKhông có ảnh%3C/text%3E%3C/svg%3E';">
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <!-- Không có ảnh -->
                                        <div class="bg-light d-flex align-items-center justify-content-center" 
                                             style="height: 250px;">
                                            <i class="fas fa-image fa-3x text-muted"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title text-primary">${r.title}</h5>
                                    <p class="card-text text-muted" style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; min-height: 48px;">${r.description}</p>
                                    <a href="recipe-detail?id=${r.recipeID}" class="btn btn-outline-primary mt-auto">
                                        <i class="fas fa-eye"></i> Xem chi tiết
                                    </a>
                                    <c:if test="${sessionScope.user != null && sessionScope.user.roleID == 1}">
                                        <form method="post" action="admin" class="mt-2">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="recipeID" value="${r.recipeID}">
                                            <button type="submit" class="btn btn-outline-danger w-100"
                                                    onclick="return confirm('Bạn có chắc muốn xóa công thức này?');">
                                                <i class="fas fa-trash"></i> Xóa công thức
                                            </button>
                                        </form>
                                    </c:if>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-info" role="alert">
                    <i class="fas fa-info-circle"></i> Hiện tại chưa có công thức nào. 
                    <c:if test="${sessionScope.user != null}">
                        <a href="submit-recipe" class="alert-link">Hãy đăng công thức đầu tiên!</a>
                    </c:if>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Back to top button
        window.addEventListener('scroll', function() {
            const backToTop = document.getElementById('backToTop');
            if (backToTop) {
                if (window.pageYOffset > 300) {
                    backToTop.style.display = 'block';
                } else {
                    backToTop.style.display = 'none';
                }
            }
        });
    </script>
    
    <!-- Back to top button -->
    <button id="backToTop" onclick="window.scrollTo({top: 0, behavior: 'smooth'})" 
            style="display: none; position: fixed; bottom: 20px; right: 20px; z-index: 1000; 
                   width: 50px; height: 50px; border-radius: 50%; background: #007bff; 
                   color: white; border: none; cursor: pointer; box-shadow: 0 2px 10px rgba(0,0,0,0.3);">
        <i class="fas fa-arrow-up"></i>
    </button>
</body>
</html>
