package controller;

import dal.UserDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
// KHÔNG import @WebServlet
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {

    // doGet: Hiển thị trang đăng ký
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    // doPost: Xử lý logic đăng ký
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String user = request.getParameter("username");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        String confirmPass = request.getParameter("confirmPassword");

        // 1. Kiểm tra mật khẩu có khớp không
        if (!pass.equals(confirmPass)) {
            request.setAttribute("errorMessage", "Mật khẩu không khớp!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return; 
        }

        UserDAO dao = new UserDAO();
        // 2. Kiểm tra tên đăng nhập đã tồn tại chưa
        if (dao.checkUserExists(user)) {
            request.setAttribute("errorMessage", "Tên đăng nhập đã tồn tại!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return; 
        }
        
        // 3. (Bạn có thể thêm kiểm tra email tồn tại ở đây nếu muốn)

        // 4. Nếu mọi thứ ổn, tiến hành đăng ký
        dao.registerUser(user, pass, email, fullName);

        // 5. Đặt thông báo thành công và chuyển về trang login
        request.setAttribute("successMessage", "Đăng ký thành công! Vui lòng đăng nhập.");
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
}