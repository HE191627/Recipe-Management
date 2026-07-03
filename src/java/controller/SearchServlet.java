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

public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String keyword = request.getParameter("keyword");
        
        if (keyword == null || keyword.trim().isEmpty()) {
            response.sendRedirect("home");
            return;
        }
        
        keyword = keyword.trim();
        
        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> recipeList = recipeDAO.searchRecipes(keyword);
        
        // Lấy danh sách category để hiển thị trong header
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categoryList = categoryDAO.getAllCategories();
        
        request.setAttribute("recipeList", recipeList);
        request.setAttribute("categoryList", categoryList);
        request.setAttribute("keyword", keyword);
        request.setAttribute("resultCount", recipeList.size());
        
        request.getRequestDispatcher("/searchResults.jsp").forward(request, response);
    }
}

