<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Image Path</title>
</head>
<body>
    <h2>Test Image Loading</h2>
    <p>Context Path: <%= request.getContextPath() %></p>
    <p>Real Path: <%= application.getRealPath("/images") %></p>
    
    <h3>Test với context path:</h3>
    <img src="<%= request.getContextPath() %>/images/banh crape xoai.jpg" 
         alt="Test 1" style="max-width: 300px; border: 1px solid red;">
    
    <h3>Test không có context path:</h3>
    <img src="images/banh crape xoai.jpg" 
         alt="Test 2" style="max-width: 300px; border: 1px solid blue;">
    
    <h3>Test với đường dẫn tuyệt đối:</h3>
    <img src="/images/banh crape xoai.jpg" 
         alt="Test 3" style="max-width: 300px; border: 1px solid green;">
</body>
</html>

