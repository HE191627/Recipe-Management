<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa công thức</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body class="bg-white">
    <jsp:include page="_header.jsp" />

<div class="container mt-5">
    <div class="card shadow border-0 rounded-4">
        <div class="card-header bg-primary text-white text-center fw-bold fs-4">
            <i class="fas fa-edit"></i> Chỉnh sửa công thức
        </div>

        <div class="card-body p-4">
            <form action="edit-recipe" method="post" enctype="multipart/form-data">
                <input type="hidden" name="recipeID" value="${recipe.recipeID}">
                
                <div class="mb-3">
                    <label class="form-label">Tên món ăn</label>
                    <input type="text" class="form-control" name="title" value="${recipe.title}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Danh mục</label>
                    <select class="form-select" name="categoryID" required>
                        <option value="">-- Chọn danh mục --</option>
                        <c:forEach var="cat" items="${categoryList}">
                            <option value="${cat.categoryID}" 
                                <c:if test="${cat.categoryID == recipe.categoryID}">selected</c:if>>
                                ${cat.categoryName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Nguyên liệu</label>
                    <textarea class="form-control" name="description" rows="5" required>${recipe.description}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Cách làm</label>
                    <textarea class="form-control" name="instructions" rows="8" required>${recipe.instructions}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Ảnh món ăn</label>
                    
                    <!-- Hiển thị ảnh hiện tại -->
                    <c:if test="${not empty recipe.imageURL}">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Ảnh hiện tại:</label>
                            <div class="text-center">
                                <c:choose>
                                    <c:when test="${recipe.imageURL.startsWith('http://') or recipe.imageURL.startsWith('https://')}">
                                        <img src="${recipe.imageURL}" alt="${recipe.title}" 
                                             class="img-thumbnail" style="max-height: 200px; max-width: 100%;">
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
                                        <img src="${imgSrc}" alt="${recipe.title}" 
                                             class="img-thumbnail" style="max-height: 200px; max-width: 100%;">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <small class="form-text text-muted">
                                <i class="fas fa-info-circle"></i> Để giữ nguyên ảnh hiện tại, không cần upload ảnh mới.
                            </small>
                        </div>
                    </c:if>
                    
                    <!-- Upload file mới -->
                    <div class="mb-3">
                        <label class="form-label fw-bold">Cách 1: Upload ảnh mới từ máy tính</label>
                        <input type="file" class="form-control" name="imageFile" id="imageFile" 
                               accept="image/*" onchange="previewImage(this)">
                        <small class="form-text text-muted">
                            <i class="fas fa-info-circle"></i> Chọn file ảnh từ máy tính (JPG, PNG, GIF)
                        </small>
                    </div>
                    
                    <div class="text-center my-3">
                        <strong class="text-muted">HOẶC</strong>
                    </div>
                    
                    <!-- Nhập link mới -->
                    <div class="mb-2">
                        <label class="form-label fw-bold">Cách 2: Nhập link ảnh mới từ internet hoặc chọn ảnh có sẵn</label>
                        <div class="input-group">
                            <input type="text" class="form-control" name="imageURL" id="imageURL" 
                                   placeholder="Nhập link ảnh hoặc đường dẫn (ví dụ: images/banh-crape-xoai.jpg)"
                                   value="${recipe.imageURL}"
                                   oninput="previewImageURL(this.value)">
                            <a href="imageGallery.jsp" target="_blank" class="btn btn-outline-secondary" 
                               title="Xem thư viện ảnh có sẵn">
                                <i class="fas fa-images"></i> Chọn ảnh có sẵn
                            </a>
                        </div>
                        <small class="form-text text-muted">
                            <i class="fas fa-info-circle"></i> 
                            Dán link ảnh từ internet hoặc đường dẫn ảnh từ thư mục project (ví dụ: images/tên-file.jpg)
                        </small>
                    </div>
                    
                    <!-- Preview ảnh -->
                    <div id="imagePreview" class="mt-3 text-center" style="display: none;">
                        <p class="text-muted mb-2"><strong>Preview ảnh mới:</strong></p>
                        <img id="previewImg" src="" alt="Preview" class="img-thumbnail" style="max-height: 300px; max-width: 100%;">
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary flex-fill fw-bold">
                        <i class="fas fa-save"></i> Lưu thay đổi
                    </button>
                    <a href="my-recipes" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Hủy
                    </a>
                </div>
            </form>
        </div>

        <div class="card-footer text-center text-muted">
            &copy; 2025 Hệ thống công thức nấu ăn | Thiết kế bởi <strong>Nhóm 4</strong>
        </div>
    </div>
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
    <script>
        // Lấy context path
        const contextPath = '${pageContext.request.contextPath}';
        
        // Preview ảnh khi upload file
        function previewImage(input) {
            const previewDiv = document.getElementById('imagePreview');
            const previewImg = document.getElementById('previewImg');
            const urlInput = document.getElementById('imageURL');
            
            if (input.files && input.files[0]) {
                // Xóa giá trị trong ô link nếu đã chọn file
                urlInput.value = '';
                
                const reader = new FileReader();
                reader.onload = function(e) {
                    previewImg.src = e.target.result;
                    previewDiv.style.display = 'block';
                };
                reader.readAsDataURL(input.files[0]);
            } else {
                previewDiv.style.display = 'none';
            }
        }
        
        // Preview ảnh khi nhập link
        function previewImageURL(url) {
            const previewDiv = document.getElementById('imagePreview');
            const previewImg = document.getElementById('previewImg');
            const fileInput = document.getElementById('imageFile');
            
            if (url && url.trim()) {
                // Xóa file đã chọn nếu đã nhập link
                fileInput.value = '';
                
                let imageSrc = url.trim();
                
                // Nếu là đường dẫn tương đối (bắt đầu bằng images/), thêm context path
                if (imageSrc.startsWith('images/') && !imageSrc.startsWith('http')) {
                    imageSrc = contextPath + '/' + imageSrc;
                }
                
                previewImg.src = imageSrc;
                previewImg.onload = function() {
                    previewDiv.style.display = 'block';
                };
                previewImg.onerror = function() {
                    previewDiv.style.display = 'none';
                };
            } else {
                previewDiv.style.display = 'none';
            }
        }
    </script>
</body>
</html>

