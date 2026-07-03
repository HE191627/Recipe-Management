package controller;

import dal.RecipeDAO;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class DeleteRecipeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        String recipeIDStr = request.getParameter("id");
        
        if (recipeIDStr == null || recipeIDStr.isEmpty()) {
            response.sendRedirect("my-recipes");
            return;
        }
        
        try {
            int recipeID = Integer.parseInt(recipeIDStr);
            
            RecipeDAO recipeDAO = new RecipeDAO();
            
            // Kiểm tra xem công thức có thuộc về user này không
            var recipe = recipeDAO.getRecipeById(recipeID);
            if (recipe != null && recipe.getUserID() == user.getUserID()) {
                recipeDAO.deleteRecipe(recipeID);
                response.sendRedirect("my-recipes?deleted=1");
            } else {
                response.sendRedirect("my-recipes?error=1");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("my-recipes");
        }
    }
}

