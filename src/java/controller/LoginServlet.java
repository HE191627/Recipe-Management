package controller; // Hoặc com.recipe.controller

import dal.UserDAO;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    // doGet: Chỉ để hiển thị trang login.jsp
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    // doPost: Xử lý thông tin đăng nhập từ form
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Lấy thông tin từ form
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        // 2. Gọi DAO để kiểm tra
        UserDAO dao = new UserDAO();
        User account = dao.checkLogin(user, pass);

        // 3. Xử lý kết quả
        if (account == null) {
            // Đăng nhập thất bại
            request.setAttribute("errorMessage", "Sai tên đăng nhập hoặc mật khẩu!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            // Đăng nhập thành công
            // 4. Lưu thông tin user vào Session
            HttpSession session = request.getSession();
            session.setAttribute("user", account); // Lưu đối tượng User vào session
            session.setMaxInactiveInterval(30 * 60); // Set timeout (vd: 30 phút)

            // 5. Chuyển hướng về trang chủ
            response.sendRedirect("home");
        }
    }
}