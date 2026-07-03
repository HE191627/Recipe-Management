package controller;

import dal.RecipeDAO;
import dal.CategoryDAO;
import model.Recipe;
import model.Category;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class CategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        String catIDStr = request.getParameter("categoryID");
        
        // Nếu không có categoryID, hiển thị trang chủ với danh sách danh mục
        if (catIDStr == null || catIDStr.isEmpty()) {
            // Redirect về home để hiển thị tất cả danh mục
            response.sendRedirect("home");
            return;
        }

        int categoryID = 0;
        try {
            categoryID = Integer.parseInt(catIDStr);
        } catch (NumberFormatException e) {
            // Nếu categoryID không hợp lệ, redirect về home
            response.sendRedirect("home");
            return;
        }

        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> recipes = recipeDAO.getRecipesByCategory(categoryID);
        
        // Lấy thông tin category
        CategoryDAO categoryDAO = new CategoryDAO();
        Category category = null;
        List<Category> allCategories = categoryDAO.getAllCategories();
        for (Category cat : allCategories) {
            if (cat.getCategoryID() == categoryID) {
                category = cat;
                break;
            }
        }

        request.setAttribute("recipes", recipes);
        request.setAttribute("recipeList", recipes); // Để tương thích với homepage.jsp
        request.setAttribute("category", category);
        request.setAttribute("categoryList", allCategories);
        
        // Sử dụng homepage.jsp để hiển thị (hoặc category.jsp nếu có)
        request.getRequestDispatcher("/homepage.jsp").forward(request, response);
    }
}
