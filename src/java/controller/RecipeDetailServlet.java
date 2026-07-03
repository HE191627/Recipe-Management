package controller;

import dal.RecipeDAO;
import dal.CategoryDAO;
import dal.UserDAO;
import model.Recipe;
import model.Category;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class RecipeDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String recipeIDStr = request.getParameter("id");
        
        if (recipeIDStr == null || recipeIDStr.isEmpty()) {
            response.sendRedirect("home");
            return;
        }
        
        try {
            int recipeID = Integer.parseInt(recipeIDStr);
            
            RecipeDAO recipeDAO = new RecipeDAO();
            Recipe recipe = recipeDAO.getRecipeById(recipeID);
            
            if (recipe == null) {
                request.setAttribute("errorMessage", "Không tìm thấy công thức!");
                request.getRequestDispatcher("/homepage.jsp").forward(request, response);
                return;
            }
            
            // Kiểm tra quyền xem công thức: chỉ hiển thị công thức đã duyệt cho người dùng thường
            // Chủ sở hữu và admin có thể xem công thức chờ duyệt của họ
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("user");
            boolean isAdmin = (currentUser != null && currentUser.getRoleID() == 1);
            boolean isOwner = (currentUser != null && currentUser.getUserID() == recipe.getUserID());
            
            // Nếu công thức chưa được duyệt và người xem không phải admin hoặc chủ sở hữu
            if (recipe.getStatus() == 0 && !isAdmin && !isOwner) {
                request.setAttribute("errorMessage", "Công thức này đang chờ duyệt và không thể xem!");
                request.getRequestDispatcher("/homepage.jsp").forward(request, response);
                return;
            }
            
            // Lấy thông tin category
            CategoryDAO categoryDAO = new CategoryDAO();
            Category category = null;
            if (recipe.getCategoryID() > 0) {
                var categories = categoryDAO.getAllCategories();
                for (Category cat : categories) {
                    if (cat.getCategoryID() == recipe.getCategoryID()) {
                        category = cat;
                        break;
                    }
                }
            }
            
            // Lấy thông tin người đăng
            UserDAO userDAO = new UserDAO();
            User author = userDAO.getUserById(recipe.getUserID());
            
            request.setAttribute("recipe", recipe);
            request.setAttribute("category", category);
            request.setAttribute("author", author);
            
            request.getRequestDispatcher("/recipeDetail.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("home");
        }
    }
}

