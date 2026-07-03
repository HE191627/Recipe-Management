package controller;

import dal.RecipeDAO;
import dal.UserDAO;
import dal.CategoryDAO;
import model.Recipe;
import model.User;
import model.Category;
import java.io.IOException;
import java.util.List;
import java.util.HashMap;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class AdminServlet extends HttpServlet {
    
    /**
     * Kiểm tra xem user hiện tại có phải admin không
     */
    private boolean isAdmin(HttpSession session) {
        User user = (User) session.getAttribute("user");
        return user != null && user.getRoleID() == 1; // RoleID = 1 là Admin
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        
        // Kiểm tra quyền admin
        if (!isAdmin(session)) {
            response.sendRedirect("home?error=unauthorized");
            return;
        }
        
        RecipeDAO recipeDAO = new RecipeDAO();
        List<Recipe> pendingRecipes = recipeDAO.getPendingRecipes();
        
        // Lấy thông tin user và category cho mỗi công thức
        UserDAO userDAO = new UserDAO();
        CategoryDAO categoryDAO = new CategoryDAO();
        Map<Integer, User> userMap = new HashMap<>();
        Map<Integer, Category> categoryMap = new HashMap<>();
        
        // Lấy tất cả categories
        List<Category> allCategories = categoryDAO.getAllCategories();
        for (Category cat : allCategories) {
            categoryMap.put(cat.getCategoryID(), cat);
        }
        
        // Lấy thông tin user cho mỗi recipe
        for (Recipe recipe : pendingRecipes) {
            if (!userMap.containsKey(recipe.getUserID())) {
                User recipeUser = userDAO.getUserById(recipe.getUserID());
                if (recipeUser != null) {
                    userMap.put(recipe.getUserID(), recipeUser);
                }
            }
        }
        
        request.setAttribute("pendingRecipes", pendingRecipes);
        request.setAttribute("userMap", userMap);
        request.setAttribute("categoryMap", categoryMap);
        request.getRequestDispatcher("/adminPanel.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        
        // Kiểm tra quyền admin
        if (!isAdmin(session)) {
            response.sendRedirect("home?error=unauthorized");
            return;
        }
        
        String action = request.getParameter("action");
        String recipeIDStr = request.getParameter("recipeID");
        
        if (action == null || recipeIDStr == null) {
            response.sendRedirect("admin?error=invalidparams");
            return;
        }
        
        int recipeID;
        try {
            recipeID = Integer.parseInt(recipeIDStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("admin?error=invalidid");
            return;
        }
        
        RecipeDAO recipeDAO = new RecipeDAO();
        boolean success = false;
        
        if ("approve".equals(action)) {
            success = recipeDAO.approveRecipe(recipeID);
            if (success) {
                response.sendRedirect("admin?success=approved");
            } else {
                response.sendRedirect("admin?error=approvefailed");
            }
        } else if ("reject".equals(action)) {
            success = recipeDAO.rejectRecipe(recipeID);
            if (success) {
                response.sendRedirect("admin?success=rejected");
            } else {
                response.sendRedirect("admin?error=rejectfailed");
            }
        } else if ("delete".equals(action)) {
            success = recipeDAO.deleteRecipe(recipeID);
            if (success) {
                response.sendRedirect("admin?success=deleted");
            } else {
                response.sendRedirect("admin?error=deletefailed");
            }
        } else {
            response.sendRedirect("admin?error=invalidaction");
        }
    }
}

