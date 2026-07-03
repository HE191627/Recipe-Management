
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

public class HomeServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        // 🥗 Lấy danh sách công thức
        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> recipeList;
        
        // Check if filtering by category
        String categoryParam = request.getParameter("category");
        if (categoryParam != null && !categoryParam.isEmpty()) {
            try {
                int categoryID = Integer.parseInt(categoryParam);
                recipeList = recipeDAO.getRecipesByCategory(categoryID);
            } catch (NumberFormatException e) {
                // Invalid category ID, get top recipes instead
                recipeList = recipeDAO.getTopRecipes(10);
            }
        } else {
            // Get top recipes (show more on homepage)
            recipeList = recipeDAO.getTopRecipes(10);
        }

        // 🍜 Lấy danh mục món ăn
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categoryList = categoryDAO.getAllCategories();

        // 🧩 Gửi dữ liệu qua JSP
        request.setAttribute("recipeList", recipeList);
        request.setAttribute("categoryList", categoryList);

        // 🧭 Chuyển tiếp
        request.getRequestDispatcher("/homepage.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
