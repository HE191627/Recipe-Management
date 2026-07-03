package controller;

import dal.RecipeDAO;
import dal.CategoryDAO;
import model.Recipe;
import model.Category;
import model.User;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class MyRecipesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> recipeList = recipeDAO.getRecipesByUser(user.getUserID());
        
        // Lấy danh sách category
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categoryList = categoryDAO.getAllCategories();
        
        request.setAttribute("recipeList", recipeList);
        request.setAttribute("categoryList", categoryList);
        
        request.getRequestDispatcher("/myRecipes.jsp").forward(request, response);
    }
}

