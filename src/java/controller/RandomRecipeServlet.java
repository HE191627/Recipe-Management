package controller;

import dal.RecipeDAO;
import dal.CategoryDAO;
import model.Recipe;
import model.Category;
import java.io.IOException;
import java.util.List;
import java.util.Random;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RandomRecipeServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> allRecipes = recipeDAO.getAllRecipes();
        
        if (allRecipes != null && !allRecipes.isEmpty()) {
            Random random = new Random();
            Recipe randomRecipe = allRecipes.get(random.nextInt(allRecipes.size()));
            response.sendRedirect("recipe-detail?id=" + randomRecipe.getRecipeID());
        } else {
            response.sendRedirect("home");
        }
    }
}

