<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${recipe.title} - Chi tiết công thức</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <jsp:include page="_header.jsp" />
    
    <div class="container mt-4 mb-5">
        <c:if test="${not empty recipe}">
            <!-- Breadcrumb -->
            <nav aria-label="breadcrumb" class="mb-4">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="home">Trang chủ</a></li>
                    <c:if test="${not empty category}">
                        <li class="breadcrumb-item"><a href="home?category=${category.categoryID}">${category.categoryName}</a></li>
                    </c:if>
                    <li class="breadcrumb-item active">${recipe.title}</li>
                </ol>
            </nav>
            
            <div class="row">
                <!-- Ảnh và thông tin cơ bản -->
                <div class="col-md-5 mb-4">
                    <c:choose>
                        <c:when test="${not empty recipe.imageURL}">
                            <c:choose>
                                <c:when test="${recipe.imageURL.startsWith('http://') or recipe.imageURL.startsWith('https://')}">
                                    <!-- Ảnh từ internet -->
                                    <img src="${recipe.imageURL}" class="img-fluid rounded shadow" alt="${recipe.title}">
                                </c:when>
                                <c:otherwise>
                                    <!-- Ảnh từ thư mục images -->
                                    <c:set var="imgSrc" value="${recipe.imageURL}"/>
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
                                         class="img-fluid rounded shadow" alt="${recipe.title}"
                                         onerror="console.error('Lỗi load ảnh:', '${imgSrc}'); this.onerror=null; this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'600\' height=\'400\'%3E%3Crect fill=\'%23f8f9fa\' width=\'600\' height=\'400\'/%3E%3Ctext fill=\'%236c757d\' font-family=\'Arial\' font-size=\'24\' x=\'50%25\' y=\'50%25\' text-anchor=\'middle\' dy=\'.3em\'%3EKhông có ảnh%3C/text%3E%3C/svg%3E';">
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <div class="bg-light rounded shadow d-flex align-items-center justify-content-center" style="height: 400px;">
                                <i class="fas fa-image fa-5x text-muted"></i>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <!-- Thông tin công thức -->
                    <div class="card mt-3 shadow-sm">
                        <div class="card-body">
                            <h6 class="card-subtitle mb-3 text-muted"><i class="fas fa-info-circle"></i> Thông tin</h6>
                            <p class="mb-2"><strong><i class="fas fa-user text-primary"></i> Người đăng:</strong> 
                                <c:choose>
                                    <c:when test="${not empty author}">${author.fullName}</c:when>
                                    <c:otherwise>Không rõ</c:otherwise>
                                </c:choose>
                            </p>
                            <c:if test="${not empty category}">
                                <p class="mb-2"><strong><i class="fas fa-tag text-success"></i> Danh mục:</strong> 
                                    <a href="home?category=${category.categoryID}" class="text-decoration-none">${category.categoryName}</a>
                                </p>
                            </c:if>
                            <c:if test="${not empty recipe.createdDate}">
                                <p class="mb-0"><strong><i class="fas fa-calendar text-info"></i> Ngày đăng:</strong> 
                                    <fmt:formatDate value="${recipe.createdDate}" pattern="dd/MM/yyyy" />
                                </p>
                            </c:if>
                        </div>
                    </div>
                </div>
                
                <!-- Nội dung chi tiết -->
                <div class="col-md-7">
                    <h1 class="mb-3 text-primary">${recipe.title}</h1>
                    
                    <c:if test="${not empty recipe.description}">
                        <div class="card mb-4 shadow-sm">
                            <div class="card-header bg-warning text-dark">
                                <h5 class="mb-0"><i class="fas fa-list-ul"></i> Nguyên liệu</h5>
                            </div>
                            <div class="card-body">
                                <p class="card-text" style="white-space: pre-wrap; line-height: 1.8;">${recipe.description}</p>
                            </div>
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty recipe.instructions}">
                        <div class="card shadow-sm">
                            <div class="card-header bg-success text-white">
                                <h5 class="mb-0"><i class="fas fa-utensils"></i> Cách làm</h5>
                            </div>
                            <div class="card-body">
                                <p class="card-text" style="white-space: pre-wrap; line-height: 1.8;">${recipe.instructions}</p>
                            </div>
                        </div>
                    </c:if>
                    
                    <!-- Nút chức năng -->
                    <div class="mt-4 d-flex flex-wrap gap-2">
                        <a href="home" class="btn btn-secondary">
                            <i class="fas fa-arrow-left"></i> Quay lại trang chủ
                        </a>
                        <c:if test="${not empty category}">
                            <a href="home?category=${category.categoryID}" class="btn btn-outline-primary">
                                <i class="fas fa-tag"></i> Xem thêm trong danh mục
                            </a>
                        </c:if>
                        <a href="random-recipe" class="btn btn-outline-success">
                            <i class="fas fa-random"></i> Công thức ngẫu nhiên
                        </a>
                        <button onclick="window.print()" class="btn btn-outline-info">
                            <i class="fas fa-print"></i> In công thức
                        </button>
                        <button onclick="shareRecipe()" class="btn btn-outline-warning">
                            <i class="fas fa-share-alt"></i> Chia sẻ
                        </button>
                        <c:if test="${sessionScope.user != null && sessionScope.user.roleID == 1}">
                            <form method="post" action="admin">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="recipeID" value="${recipe.recipeID}">
                                <button type="submit" class="btn btn-outline-danger"
                                        onclick="return confirm('Bạn có chắc muốn xóa công thức này?');">
                                    <i class="fas fa-trash"></i> Xóa công thức
                                </button>
                            </form>
                        </c:if>
                    </div>
                </div>
            </div>
        </c:if>
        
        <c:if test="${empty recipe}">
            <div class="alert alert-danger" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Không tìm thấy công thức!
            </div>
            <a href="home" class="btn btn-primary">Quay lại trang chủ</a>
        </c:if>
    </div>
    
    <jsp:include page="_footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Chia sẻ công thức
        function shareRecipe() {
            const title = '${recipe.title}';
            const url = window.location.href;
            const text = `Hãy xem công thức: ${title}`;
            
            if (navigator.share) {
                navigator.share({
                    title: title,
                    text: text,
                    url: url
                }).catch(err => console.log('Lỗi chia sẻ:', err));
            } else {
                // Fallback: Copy link
                navigator.clipboard.writeText(url).then(() => {
                    alert('Đã copy link công thức vào clipboard!');
                }).catch(err => {
                    // Fallback: Hiển thị link
                    prompt('Copy link này:', url);
                });
            }
        }
        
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

