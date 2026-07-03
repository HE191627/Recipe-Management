<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="java.io.File" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.List" %>
<%
    // Lấy danh sách file ảnh từ thư mục images
    String imagePath = application.getRealPath("/images");
    File imageDir = new File(imagePath);
    String[] imageFiles = null;
    
    if (imageDir.exists() && imageDir.isDirectory()) {
        imageFiles = imageDir.list((dir, name) -> {
            String lower = name.toLowerCase();
            return lower.endsWith(".jpg") || lower.endsWith(".jpeg") || 
                   lower.endsWith(".png") || lower.endsWith(".gif") || 
                   lower.endsWith(".webp");
        });
        
        if (imageFiles != null) {
            Arrays.sort(imageFiles);
        }
    }
    
    request.setAttribute("imageFiles", imageFiles);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thư viện ảnh có sẵn</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <style>
        .image-card {
            cursor: pointer;
            transition: transform 0.2s;
        }
        .image-card:hover {
            transform: scale(1.05);
        }
        .image-card img {
            height: 200px;
            object-fit: cover;
        }
        .selected {
            border: 3px solid #0d6efd !important;
        }
    </style>
</head>
<body>
    <jsp:include page="_header.jsp" />
    
    <div class="container mt-4 mb-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2><i class="fas fa-images"></i> Thư viện ảnh có sẵn</h2>
            <a href="submit-recipe" class="btn btn-primary">
                <i class="fas fa-arrow-left"></i> Quay lại đăng công thức
            </a>
        </div>
        
        <div class="alert alert-info">
            <i class="fas fa-info-circle"></i> 
            Click vào ảnh để copy đường dẫn, sau đó dán vào form đăng công thức.
        </div>
        
        <c:choose>
            <c:when test="${not empty imageFiles and imageFiles.length > 0}">
                <div class="row">
                    <c:forEach items="${imageFiles}" var="imageFile">
                        <div class="col-md-3 mb-4">
                            <div class="card image-card shadow-sm" onclick="copyImagePath('${imageFile}')">
                                <img src="${pageContext.request.contextPath}/images/${imageFile}" 
                                     class="card-img-top" 
                                     alt="${imageFile}"
                                     onerror="this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' width=\'200\' height=\'200\'%3E%3Crect fill=\'%23ddd\' width=\'200\' height=\'200\'/%3E%3Ctext fill=\'%23999\' font-family=\'sans-serif\' font-size=\'14\' dy=\'10.5\' x=\'50%25\' y=\'50%25\' text-anchor=\'middle\'%3ELỗi%3C/text%3E%3C/svg%3E';">
                                <div class="card-body p-2">
                                    <small class="text-muted d-block text-truncate" title="${imageFile}">
                                        ${imageFile}
                                    </small>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle"></i> 
                    Không tìm thấy ảnh nào trong thư mục images.
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <jsp:include page="_footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function copyImagePath(imageFile) {
            const imagePath = 'images/' + imageFile;
            
            // Copy vào clipboard
            navigator.clipboard.writeText(imagePath).then(function() {
                // Hiển thị thông báo
                const alert = document.createElement('div');
                alert.className = 'alert alert-success alert-dismissible fade show position-fixed';
                alert.style.top = '20px';
                alert.style.right = '20px';
                alert.style.zIndex = '9999';
                alert.innerHTML = `
                    <i class="fas fa-check-circle"></i> 
                    Đã copy đường dẫn: <strong>${imagePath}</strong>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                `;
                document.body.appendChild(alert);
                
                // Tự động xóa sau 3 giây
                setTimeout(() => {
                    alert.remove();
                }, 3000);
            }).catch(function(err) {
                // Fallback: hiển thị trong prompt
                prompt('Đường dẫn ảnh (copy thủ công):', imagePath);
            });
        }
    </script>
</body>
</html>

