<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý công thức của tôi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <jsp:include page="_header.jsp" />
    
    <div class="container mt-4 mb-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="text-primary"><i class="fas fa-book"></i> Công thức của tôi</h2>
            <a href="submit-recipe" class="btn btn-success">
                <i class="fas fa-plus"></i> Đăng công thức mới
            </a>
        </div>
        
        <!-- Success/Error messages -->
        <c:if test="${param.success == 'updated'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> Đã cập nhật công thức thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.success == 'deleted'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> Đã xóa công thức thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'invalidid'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> ID công thức không hợp lệ!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'unauthorized'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Bạn không có quyền thực hiện thao tác này!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'updatefailed'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Không thể cập nhật công thức!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'deletefailed'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Không thể xóa công thức!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:choose>
            <c:when test="${not empty recipeList && recipeList.size() > 0}">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-light">
                            <tr>
                                <th>Ảnh</th>
                                <th>Tên món</th>
                                <th>Danh mục</th>
                                <th>Trạng thái</th>
                                <th>Ngày đăng</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${recipeList}" var="r">
                                <tr>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty r.imageURL}">
                                                <c:choose>
                                                    <c:when test="${r.imageURL.startsWith('http://') or r.imageURL.startsWith('https://')}">
                                                        <img src="${r.imageURL}" alt="${r.title}" 
                                                             style="width: 80px; height: 80px; object-fit: cover;" 
                                                             class="rounded">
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
                                                             alt="${r.title}" 
                                                             style="width: 80px; height: 80px; object-fit: cover;" 
                                                             class="rounded"
                                                             onerror="console.error('Lỗi load ảnh:', '${imgSrc}');">
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="bg-light rounded d-flex align-items-center justify-content-center" 
                                                     style="width: 80px; height: 80px;">
                                                    <i class="fas fa-image text-muted"></i>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <strong>${r.title}</strong>
                                    </td>
                                    <td>
                                        <c:forEach var="cat" items="${categoryList}">
                                            <c:if test="${cat.categoryID == r.categoryID}">
                                                ${cat.categoryName}
                                            </c:if>
                                        </c:forEach>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.status == 1}">
                                                <span class="badge bg-success">Đã duyệt</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-warning text-dark">Chờ duyệt</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${not empty r.createdDate}">
                                            <fmt:formatDate value="${r.createdDate}" pattern="dd/MM/yyyy" />
                                        </c:if>
                                    </td>
                                    <td>
                                        <div class="btn-group btn-group-sm" role="group">
                                            <a href="recipe-detail?id=${r.recipeID}" 
                                               class="btn btn-outline-primary" 
                                               title="Xem chi tiết">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <a href="edit-recipe?id=${r.recipeID}" 
                                               class="btn btn-outline-warning" 
                                               title="Chỉnh sửa">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <c:if test="${r.status == 0}">
                                                <a href="delete-recipe?id=${r.recipeID}" 
                                                   class="btn btn-outline-danger" 
                                                   title="Xóa"
                                                   onclick="return confirm('Bạn có chắc muốn xóa công thức này?');">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-info" role="alert">
                    <i class="fas fa-info-circle"></i> Bạn chưa đăng công thức nào. 
                    <a href="submit-recipe" class="alert-link">Đăng công thức đầu tiên ngay!</a>
                </div>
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

