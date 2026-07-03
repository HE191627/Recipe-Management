<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Debug Image Path</title>
    <style>
        body { font-family: Arial; padding: 20px; }
        .info { background: #f0f0f0; padding: 10px; margin: 10px 0; border-radius: 5px; }
        .error { background: #ffebee; padding: 10px; margin: 10px 0; border-radius: 5px; color: red; }
        .success { background: #e8f5e9; padding: 10px; margin: 10px 0; border-radius: 5px; color: green; }
        img { max-width: 300px; border: 2px solid #333; margin: 10px; }
    </style>
</head>
<body>
    <h1>🔍 Debug Image Path</h1>
    
    <div class="info">
        <strong>Context Path:</strong> <%= request.getContextPath() %><br>
        <strong>Request URI:</strong> <%= request.getRequestURI() %><br>
        <strong>Server Name:</strong> <%= request.getServerName() %><br>
        <strong>Server Port:</strong> <%= request.getServerPort() %><br>
        <strong>Real Path (/images):</strong> <%= application.getRealPath("/images") %><br>
    </div>
    
    <h2>Test các cách load ảnh:</h2>
    
    <div class="info">
        <h3>1. Với context path:</h3>
        <c:set var="testPath1" value="${pageContext.request.contextPath}/images/banh-crepe-xoai.jpg"/>
        <p>Đường dẫn: <code>${testPath1}</code></p>
        <img src="${testPath1}" alt="Test 1" onerror="this.parentElement.className='error'; this.parentElement.innerHTML+='<br><strong>❌ Lỗi load ảnh!</strong>'">
    </div>
    
    <div class="info">
        <h3>2. Không có context path (tương đối):</h3>
        <c:set var="testPath2" value="images/banh-crepe-xoai.jpg"/>
        <p>Đường dẫn: <code>${testPath2}</code></p>
        <img src="${testPath2}" alt="Test 2" onerror="this.parentElement.className='error'; this.parentElement.innerHTML+='<br><strong>❌ Lỗi load ảnh!</strong>'">
    </div>
    
    <div class="info">
        <h3>3. Đường dẫn tuyệt đối:</h3>
        <c:set var="testPath3" value="/images/banh-crepe-xoai.jpg"/>
        <p>Đường dẫn: <code>${testPath3}</code></p>
        <img src="${testPath3}" alt="Test 3" onerror="this.parentElement.className='error'; this.parentElement.innerHTML+='<br><strong>❌ Lỗi load ảnh!</strong>'">
    </div>
    
    <div class="info">
        <h3>4. Với context path + đường dẫn tuyệt đối:</h3>
        <c:set var="testPath4" value="${pageContext.request.contextPath}/images/banh-crepe-xoai.jpg"/>
        <p>Đường dẫn: <code>${testPath4}</code></p>
        <img src="${testPath4}" alt="Test 4" onerror="this.parentElement.className='error'; this.parentElement.innerHTML+='<br><strong>❌ Lỗi load ảnh!</strong>'">
    </div>
    
    <h2>Danh sách file ảnh trong thư mục:</h2>
    <div class="info">
        <%
        java.io.File imageDir = new java.io.File(application.getRealPath("/images"));
        if (imageDir.exists() && imageDir.isDirectory()) {
            java.io.File[] files = imageDir.listFiles((dir, name) -> {
                String lower = name.toLowerCase();
                return lower.endsWith(".jpg") || lower.endsWith(".jpeg") || 
                       lower.endsWith(".png") || lower.endsWith(".gif") || 
                       lower.endsWith(".webp");
            });
            if (files != null && files.length > 0) {
                out.println("<ul>");
                for (java.io.File file : files) {
                    out.println("<li>" + file.getName() + " (" + file.length() + " bytes)</li>");
                }
                out.println("</ul>");
            } else {
                out.println("<p class='error'>Không tìm thấy file ảnh nào!</p>");
            }
        } else {
            out.println("<p class='error'>Thư mục images không tồn tại!</p>");
        }
        %>
    </div>
    
    <script>
        // Log tất cả các ảnh đã load thành công
        window.addEventListener('load', function() {
            const images = document.querySelectorAll('img');
            images.forEach((img, index) => {
                if (img.complete && img.naturalHeight !== 0) {
                    console.log('✅ Ảnh ' + (index + 1) + ' load thành công:', img.src);
                } else {
                    console.error('❌ Ảnh ' + (index + 1) + ' load thất bại:', img.src);
                }
            });
        });
    </script>
</body>
</html>

