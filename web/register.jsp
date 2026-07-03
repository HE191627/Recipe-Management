<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> 
<!DOCTYPE html>
<html>
<jsp:include page="_header.jsp" />
<body data-bs-theme="light">
    
    <div class="container mt-5 mb-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="card shadow-lg border-0 rounded-lg">
                    <div class="card-header bg-success text-white text-center">
                        <h3 class="fw-bold my-4">Tạo Tài Khoản</h3>
                    </div>
                    <div class="card-body p-5">

                        
                        <c:if test="${requestScope.errorMessage != null}">
                            <div class="alert alert-danger" role="alert">
                                ${requestScope.errorMessage}
                            </div>
                        </c:if>
                        
                        <form action="register" method="POST">
                            <div class="form-floating mb-3">
                                <input class="form-control" id="inputUsername" name="username" type="text" placeholder="Tên đăng nhập" required 
                                       value="${param.username}"/> 
                                <label for="inputUsername">Tên đăng nhập (*)</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input class="form-control" id="inputFullName" name="fullName" type="text" placeholder="Họ và tên" required
                                       value="${param.fullName}"/>
                                <label for="inputFullName">Họ và tên (*)</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input class="form-control" id="inputEmail" name="email" type="email" placeholder="Email" required
                                       value="${param.email}"/>
                                <label for="inputEmail">Email (*)</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input class="form-control" id="inputPassword" name="password" type="password" placeholder="Mật khẩu" required />
                                <label for="inputPassword">Mật khẩu (*)</label>
                            </div>
                            <div class="form-floating mb-3">
                                <input class="form-control" id="inputConfirmPassword" name="confirmPassword" type="password" placeholder="Nhập lại mật khẩu" required />
                                <label for="inputConfirmPassword">Nhập lại mật khẩu (*)</label>
                            </div>
                            
                            <div class="d-grid mt-4 mb-0">
                                <button class="btn btn-success btn-lg" type="submit">
                                    <i class="fas fa-user-plus"></i> Đăng ký
                                </button>
                            </div>
                        </form>
                    </div>
                    <div class="card-footer text-center py-3">
                        <div class="small">
                            Đã có tài khoản? <a href="login">Đăng nhập ngay!</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="_footer.jsp" />
</body>
</html>