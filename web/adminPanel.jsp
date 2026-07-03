<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý công thức - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <style>
        .recipe-card {
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            background: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .recipe-card:hover {
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        .recipe-image {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 8px;
        }
        .status-badge {
            font-size: 0.9rem;
            padding: 0.5rem 1rem;
        }
    </style>
</head>
<body>
    <jsp:include page="_header.jsp" />
    
    <div class="container mt-4 mb-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="text-primary">
                <i class="fas fa-shield-alt"></i> Quản lý công thức - Duyệt công thức
            </h2>
            <a href="home" class="btn btn-outline-secondary">
                <i class="fas fa-arrow-left"></i> Về trang chủ
            </a>
        </div>
        
        <!-- Success/Error messages -->
        <c:if test="${param.success == 'approved'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> Đã duyệt công thức thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.success == 'rejected'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> Đã từ chối công thức thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.success == 'deleted'}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i> Đã xóa công thức thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'unauthorized'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Bạn không có quyền truy cập trang này!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'approvefailed'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Không thể duyệt công thức! Vui lòng thử lại.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'rejectfailed'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Không thể từ chối công thức! Vui lòng thử lại.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:if test="${param.error == 'deletefailed'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i> Không thể xóa công thức! Vui lòng thử lại.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        
        <c:choose>
            <c:when test="${not empty pendingRecipes && pendingRecipes.size() > 0}">
                <div class="alert alert-info">
                    <i class="fas fa-info-circle"></i> 
                    Có <strong>${pendingRecipes.size()}</strong> công thức đang chờ duyệt.
                </div>
                
                <c:forEach items="${pendingRecipes}" var="recipe">
                    <div class="recipe-card">
                        <div class="row">
                            <div class="col-md-3">
                                <c:choose>
                                    <c:when test="${not empty recipe.imageURL}">
                                        <c:choose>
                                            <c:when test="${recipe.imageURL.startsWith('http://') or recipe.imageURL.startsWith('https://')}">
                                                <img src="${recipe.imageURL}" alt="${recipe.title}" class="recipe-image">
                                            </c:when>
                                            <c:otherwise>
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
                                                <img src="${imgSrc}" alt="${recipe.title}" class="recipe-image"
                                                     onerror="this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'150\' height=\'150\'%3E%3Crect fill=\'%23ddd\' width=\'150\' height=\'150\'/%3E%3Ctext fill=\'%23999\' font-family=\'sans-serif\' font-size=\'14\' dy=\'10.5\' font-weight=\'bold\' x=\'50%25\' y=\'50%25\' text-anchor=\'middle\'%3ENo Image%3C/text%3E%3C/svg%3E';">
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="bg-light rounded d-flex align-items-center justify-content-center recipe-image">
                                            <i class="fas fa-image text-muted fa-3x"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="col-md-9">
                                <h4 class="mb-3">${recipe.title}</h4>
                                
                                <div class="mb-2">
                                    <strong><i class="fas fa-user"></i> Người đăng:</strong> 
                                    <c:choose>
                                        <c:when test="${not empty userMap[recipe.userID]}">
                                            <span class="text-muted">${userMap[recipe.userID].fullName} (${userMap[recipe.userID].username})</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">User ID: ${recipe.userID}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                
                                <div class="mb-2">
                                    <strong><i class="fas fa-calendar"></i> Ngày đăng:</strong> 
                                    <c:if test="${not empty recipe.createdDate}">
                                        <fmt:formatDate value="${recipe.createdDate}" pattern="dd/MM/yyyy HH:mm" />
                                    </c:if>
                                </div>
                                
                                <div class="mb-2">
                                    <strong><i class="fas fa-tag"></i> Danh mục:</strong> 
                                    <c:choose>
                                        <c:when test="${not empty categoryMap[recipe.categoryID]}">
                                            <span class="badge bg-secondary">${categoryMap[recipe.categoryID].categoryName}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">Category ID: ${recipe.categoryID}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                
                                <div class="mb-3">
                                    <strong><i class="fas fa-info-circle"></i> Mô tả:</strong>
                                    <p class="text-muted mt-1">${recipe.description}</p>
                                </div>
                                
                                <div class="mb-3">
                                    <strong><i class="fas fa-list-ol"></i> Hướng dẫn:</strong>
                                    <div class="text-muted mt-1" style="max-height: 150px; overflow-y: auto;">
                                        ${recipe.instructions}
                                    </div>
                                </div>
                                
                                <div class="d-flex gap-2">
                                    <form method="post" action="admin" style="display: inline;">
                                        <input type="hidden" name="action" value="approve">
                                        <input type="hidden" name="recipeID" value="${recipe.recipeID}">
                                        <button type="submit" class="btn btn-success" 
                                                onclick="return confirm('Bạn có chắc muốn duyệt công thức này?');">
                                            <i class="fas fa-check"></i> Duyệt
                                        </button>
                                    </form>
                                    
                                    <form method="post" action="admin" style="display: inline;">
                                        <input type="hidden" name="action" value="reject">
                                        <input type="hidden" name="recipeID" value="${recipe.recipeID}">
                                        <button type="submit" class="btn btn-danger"
                                                onclick="return confirm('Bạn có chắc muốn từ chối công thức này? Công thức sẽ bị xóa vĩnh viễn.');">
                                            <i class="fas fa-times"></i> Từ chối
                                        </button>
                                    </form>
                                    
                                    <form method="post" action="admin" style="display: inline;">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="recipeID" value="${recipe.recipeID}">
                                        <button type="submit" class="btn btn-outline-danger"
                                                onclick="return confirm('Bạn có chắc muốn xóa công thức này? Hành động không thể hoàn tác.');">
                                            <i class="fas fa-trash"></i> Xóa
                                        </button>
                                    </form>
                                    
                                    <a href="recipe-detail?id=${recipe.recipeID}" class="btn btn-outline-primary">
                                        <i class="fas fa-eye"></i> Xem chi tiết
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="alert alert-success" role="alert">
                    <i class="fas fa-check-circle"></i> 
                    Không có công thức nào đang chờ duyệt. Tất cả công thức đã được duyệt!
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <jsp:include page="_footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

