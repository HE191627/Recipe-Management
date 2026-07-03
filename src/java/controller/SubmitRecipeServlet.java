package controller;

import dal.RecipeDAO;
import model.Recipe;
import model.User;
import java.io.IOException;
import java.io.InputStream;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,  // 1 MB
    maxFileSize = 1024 * 1024 * 10,   // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class SubmitRecipeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            // User not logged in, redirect to login
            response.sendRedirect("login");
            return;
        }
        
        // Chuyển đến trang form JSP
        request.getRequestDispatcher("submitRecipe.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Get userID from session
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            // User not logged in, redirect to login
            response.sendRedirect("login");
            return;
        }

        List<String> errors = new ArrayList<>();

        String titleParam = request.getParameter("title");
        String descriptionParam = request.getParameter("description");
        String instructionsParam = request.getParameter("instructions");
        String categoryParam = request.getParameter("categoryID");
        String imageUrlParam = request.getParameter("imageURL");

        String title = titleParam != null ? titleParam.trim() : null;
        String description = descriptionParam != null ? descriptionParam.trim() : null;
        String instructions = instructionsParam != null ? instructionsParam.trim() : null;
        String imageURL = null;
        Integer categoryID = null;

        request.setAttribute("formTitle", title);
        request.setAttribute("formDescription", description);
        request.setAttribute("formInstructions", instructions);
        if (imageUrlParam != null && !imageUrlParam.trim().isEmpty()) {
            request.setAttribute("formImageURL", imageUrlParam.trim());
        }

        if (title == null || title.isEmpty()) {
            errors.add("Tên món ăn không được để trống.");
        }
        if (description == null || description.isEmpty()) {
            errors.add("Nguyên liệu không được để trống.");
        }
        if (instructions == null || instructions.isEmpty()) {
            errors.add("Cách làm không được để trống.");
        }
        if (categoryParam == null || categoryParam.trim().isEmpty()) {
            errors.add("Vui lòng chọn danh mục.");
        } else {
            try {
                categoryID = Integer.parseInt(categoryParam.trim());
                if (categoryID <= 0) {
                    errors.add("Danh mục không hợp lệ.");
                    categoryID = null;
                }
            } catch (NumberFormatException ex) {
                errors.add("Danh mục không hợp lệ.");
            }
        }

        if (categoryID != null) {
            request.setAttribute("selectedCategoryID", categoryID);
        }

        Part filePart = null;
        try {
            filePart = request.getPart("imageFile");
        } catch (IllegalStateException ex) {
            errors.add("Tệp tải lên vượt quá kích thước cho phép.");
        }

        String savedFilePath = null;

        if (errors.isEmpty() && filePart != null && filePart.getSize() > 0) {
            String submittedFileName = filePart.getSubmittedFileName();
            if (submittedFileName != null && !submittedFileName.isEmpty()) {
                String fileExtension = "";
                int lastDot = submittedFileName.lastIndexOf('.');
                if (lastDot > 0) {
                    fileExtension = submittedFileName.substring(lastDot);
                }
                String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

                String realPath = getServletContext().getRealPath("");
                if (realPath == null) {
                    errors.add("Không thể xác định thư mục lưu trữ ảnh trên máy chủ.");
                } else {
                    String uploadPath = realPath + File.separator + "images";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists() && !uploadDir.mkdirs()) {
                        errors.add("Không thể tạo thư mục lưu ảnh.");
                    } else {
                        String filePath = uploadPath + File.separator + uniqueFileName;
                        try (InputStream fileContent = filePart.getInputStream()) {
                            Files.copy(fileContent, Paths.get(filePath), StandardCopyOption.REPLACE_EXISTING);
                            imageURL = "images/" + uniqueFileName;
                            savedFilePath = filePath;
                        } catch (IOException ex) {
                            errors.add("Có lỗi xảy ra khi lưu ảnh. Vui lòng thử lại.");
                        }
                    }
                }
            }
        }

        if ((imageURL == null || imageURL.isEmpty()) && imageUrlParam != null && !imageUrlParam.trim().isEmpty()) {
            imageURL = imageUrlParam.trim();
        }

        if (errors.isEmpty()) {
            int userID = user.getUserID();
            int status = 0; // 0 = Pending approval, 1 = Approved
            Recipe recipe = new Recipe(title, description, instructions, imageURL, status, userID, categoryID);

            RecipeDAO dao = new RecipeDAO();
            boolean insertSuccess = dao.insertRecipe(recipe);
            if (!insertSuccess) {
                errors.add("Không thể lưu công thức. Vui lòng thử lại sau.");
                if (savedFilePath != null) {
                    try {
                        Files.deleteIfExists(Paths.get(savedFilePath));
                    } catch (IOException ex) {
                        // Ghi log nếu cần thiết
                        ex.printStackTrace();
                    }
                }
            }
        }

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("submitRecipe.jsp").forward(request, response);
            return;
        }

        // Redirect to home with success message
        response.sendRedirect("home?success=1");
    }
}
