package controller;

import dal.RecipeDAO;
import dal.CategoryDAO;
import model.Recipe;
import model.User;
import model.Category;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.InputStream;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,   // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class EditRecipeServlet extends HttpServlet {
    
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
        int recipeID = 0;
        try {
            recipeID = Integer.parseInt(recipeIDStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("my-recipes?error=invalidid");
            return;
        }
        
        RecipeDAO recipeDAO = new RecipeDAO();
        Recipe recipe = recipeDAO.getRecipeById(recipeID);
        
        if (recipe == null || recipe.getUserID() != user.getUserID()) {
            response.sendRedirect("my-recipes?error=unauthorized");
            return;
        }
        
        CategoryDAO categoryDAO = new CategoryDAO();
        List<Category> categoryList = categoryDAO.getAllCategories();
        
        request.setAttribute("recipe", recipe);
        request.setAttribute("categoryList", categoryList);
        request.getRequestDispatcher("/editRecipe.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        
        String recipeIDStr = request.getParameter("recipeID");
        int recipeID = 0;
        try {
            recipeID = Integer.parseInt(recipeIDStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("my-recipes?error=invalidid");
            return;
        }
        
        RecipeDAO recipeDAO = new RecipeDAO();
        Recipe existingRecipe = recipeDAO.getRecipeById(recipeID);
        
        if (existingRecipe == null || existingRecipe.getUserID() != user.getUserID()) {
            response.sendRedirect("my-recipes?error=unauthorized");
            return;
        }
        
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String instructions = request.getParameter("instructions");
        int categoryID = Integer.parseInt(request.getParameter("categoryID"));
        String imageURL = existingRecipe.getImageURL(); // Giữ nguyên ảnh cũ nếu không upload mới
        
        // Xử lý upload file ảnh mới
        Part filePart = request.getPart("imageFile");
        String submittedFileName = null;
        
        if (filePart != null && filePart.getSize() > 0) {
            submittedFileName = filePart.getSubmittedFileName();
            if (submittedFileName != null && !submittedFileName.isEmpty()) {
                String fileExtension = "";
                int lastDot = submittedFileName.lastIndexOf('.');
                if (lastDot > 0) {
                    fileExtension = submittedFileName.substring(lastDot);
                }
                String uniqueFileName = UUID.randomUUID().toString() + fileExtension;
                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }
                String filePath = uploadPath + File.separator + uniqueFileName;
                try (InputStream fileContent = filePart.getInputStream()) {
                    Files.copy(fileContent, Paths.get(filePath), StandardCopyOption.REPLACE_EXISTING);
                }
                imageURL = "images/" + uniqueFileName;
            }
        }
        
        // Nếu không upload file mới, kiểm tra imageURL từ form
        if (imageURL == null || imageURL.equals(existingRecipe.getImageURL())) {
            String urlParam = request.getParameter("imageURL");
            if (urlParam != null && !urlParam.trim().isEmpty()) {
                imageURL = urlParam.trim();
            }
        }
        
        // Cập nhật recipe
        Recipe updatedRecipe = new Recipe();
        updatedRecipe.setRecipeID(recipeID);
        updatedRecipe.setTitle(title);
        updatedRecipe.setDescription(description);
        updatedRecipe.setInstructions(instructions);
        updatedRecipe.setImageURL(imageURL);
        updatedRecipe.setCategoryID(categoryID);
        updatedRecipe.setUserID(user.getUserID());
        updatedRecipe.setStatus(existingRecipe.getStatus()); // Giữ nguyên trạng thái
        
        boolean success = recipeDAO.updateRecipe(updatedRecipe);
        
        if (success) {
            response.sendRedirect("my-recipes?success=updated");
        } else {
            response.sendRedirect("my-recipes?error=updatefailed");
        }
    }
}

