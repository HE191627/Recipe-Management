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

public class AllRecipesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Lấy tất cả công thức đã duyệt
        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> recipeList = recipeDAO.getAllRecipes();

        // Lấy danh sách category
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categoryList = categoryDAO.getAllCategories();

        request.setAttribute("recipeList", recipeList);
        request.setAttribute("categoryList", categoryList);

        request.getRequestDispatcher("/homepage.jsp").forward(request, response);
    }
}

