<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kết quả tìm kiếm: ${keyword}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <jsp:include page="_header.jsp" />
    
    <div class="container mt-4 mb-5">
        <h2 class="mb-4">
            <i class="fas fa-search"></i> Kết quả tìm kiếm cho: 
            <strong class="text-primary">"${keyword}"</strong>
        </h2>
        
        <p class="text-muted mb-4">
            Tìm thấy <strong>${resultCount}</strong> công thức
        </p>
        
        <c:choose>
            <c:when test="${not empty recipeList && resultCount > 0}">
                <div class="row">
                    <c:forEach items="${recipeList}" var="r">
                        <div class="col-md-4 mb-4">
                            <div class="card shadow-sm h-100">
                                <c:choose>
                                    <c:when test="${not empty r.imageURL}">
                                        <c:choose>
                                            <c:when test="${r.imageURL.startsWith('http://') or r.imageURL.startsWith('https://')}">
                                                <img src="${r.imageURL}" class="card-img-top" alt="${r.title}" 
                                                     style="height: 250px; object-fit: cover;">
                                            </c:when>
                                            <c:otherwise>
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
                                                     onerror="console.error('Lỗi load ảnh:', '${imgSrc}');">
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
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
                    <i class="fas fa-info-circle"></i> Không tìm thấy công thức nào với từ khóa "<strong>${keyword}</strong>"
                </div>
                <a href="home" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Quay lại trang chủ
                </a>
            </c:otherwise>
        </c:choose>
    </div>
    
    <jsp:include page="_footer.jsp" />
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
    <button id="backToTop" onclick="window.scrollTo({top: 0, behavior: 'smooth'})" 
            style="display: none; position: fixed; bottom: 20px; right: 20px; z-index: 1000; 
                   width: 50px; height: 50px; border-radius: 50%; background: #007bff; 
                   color: white; border: none; cursor: pointer; box-shadow: 0 2px 10px rgba(0,0,0,0.3);">
        <i class="fas fa-arrow-up"></i>
    </button>
</body>
</html>

