package dal;

import model.Recipe;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

/**
 * Lớp DAO quản lý các thao tác truy vấn CSDL cho đối tượng Recipe.
 * Kế thừa từ DBContext để sử dụng Connection.
 */
public class RecipeDAO extends DBContext {

    /**
     * Hàm này chèn một công thức mới vào CSDL.
     * @param recipe Đối tượng Recipe chứa toàn bộ thông tin.
     */
    public boolean insertRecipe(Recipe recipe) {
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return false;
        }
        
        String sql = "INSERT INTO Recipes (Title, Description, Instructions, ImageURL, Status, UserID, CategoryID) " +
                      "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, recipe.getTitle());
            ps.setString(2, recipe.getDescription());
            ps.setString(3, recipe.getInstructions());
            ps.setString(4, recipe.getImageURL()); // Lưu link ảnh
            ps.setInt(5, recipe.getStatus()); // 0 = Chờ duyệt
            ps.setInt(6, recipe.getUserID()); // ID người đăng
            ps.setInt(7, recipe.getCategoryID()); // Category ID

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Lỗi khi chèn công thức: " + e.getMessage());
            e.printStackTrace();
        } catch (NullPointerException e) {
            System.out.println("Lỗi: Connection là null trong insertRecipe!");
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Hàm này lấy TẤT CẢ công thức đã được duyệt (Status = 1).
     * @return Một danh sách (List) các đối tượng Recipe.
     */
    public List<Recipe> getAllRecipes() {
        List<Recipe> list = new ArrayList<>();
        
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return list;
        }
        
        // Lấy các công thức đã duyệt, mới nhất lên đầu
        String sql = "SELECT * FROM Recipes WHERE Status = 1 ORDER BY CreatedDate DESC";

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Recipe recipe = extractRecipeFromResultSet(rs);
                list.add(recipe);
            }
        } catch (SQLException e) {
            System.out.println("Lỗi khi lấy danh sách công thức: " + e.getMessage());
            e.printStackTrace();
        } catch (NullPointerException e) {
            System.out.println("Lỗi: Connection là null trong getAllRecipes!");
            e.printStackTrace();
        }
        return list; 
    }

    /**
     * Hàm này chỉ lấy [số lượng] công thức mới nhất (đã duyệt).
     * @param top Số lượng công thức muốn lấy.
     * @return Một danh sách (List) các đối tượng Recipe.
     */
    public List<Recipe> getTopRecipes(int top) {
        List<Recipe> list = new ArrayList<>();
        
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return list;
        }
        
        // Dùng "SELECT TOP (?)" để giới hạn số lượng (Dùng cho SQL Server)
        // Nếu dùng MySQL/PostgreSQL, cần thay bằng LIMIT ?
        String sql = "SELECT TOP (?) * FROM Recipes WHERE Status = 1 ORDER BY CreatedDate DESC";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, top); 

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Recipe recipe = extractRecipeFromResultSet(rs);
                    list.add(recipe);
                }
            }
        } catch (SQLException e) {
            System.out.println("Lỗi khi lấy Top Recipes: " + e.getMessage());
            e.printStackTrace();
        } catch (NullPointerException e) {
            System.out.println("Lỗi: Connection là null trong getTopRecipes!");
            e.printStackTrace();
        }
        return list; 
    } 

    /**
     * Hàm này lấy danh sách công thức theo CategoryID (đã duyệt).
     * @param categoryID ID của thể loại muốn lấy.
     * @return Một danh sách (List) các đối tượng Recipe.
     */
    public List<Recipe> getRecipesByCategory(int categoryID) {
        List<Recipe> list = new ArrayList<>();
        
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return list;
        }
        
        // Lưu ý: Cột CategoryID phải có trong bảng Recipes
        String sql = "SELECT * FROM Recipes WHERE Status = 1 AND CategoryID = ? ORDER BY CreatedDate DESC";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, categoryID);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Recipe recipe = extractRecipeFromResultSet(rs);
                    // Đảm bảo cột CategoryID có trong Result Set nếu bạn set nó ở đây
                    // recipe.setCategoryID(rs.getInt("CategoryID")); 
                    list.add(recipe);
                }
            }

        } catch (SQLException e) {
            System.out.println("Lỗi khi lấy công thức theo Category: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Hàm hỗ trợ để ánh xạ ResultSet sang đối tượng Recipe, tránh lặp lại code.
     */
    private Recipe extractRecipeFromResultSet(ResultSet rs) throws SQLException {
        Recipe recipe = new Recipe();
        recipe.setRecipeID(rs.getInt("RecipeID"));
        // Đã đổi từ getNString sang getString để tương thích rộng hơn
        recipe.setTitle(rs.getString("Title")); 
        recipe.setDescription(rs.getString("Description"));
        recipe.setInstructions(rs.getString("Instructions"));
        recipe.setImageURL(rs.getString("ImageURL"));
        recipe.setCreatedDate(rs.getDate("CreatedDate"));
        recipe.setStatus(rs.getInt("Status"));
        recipe.setUserID(rs.getInt("UserID"));
        
        // Set CategoryID if column exists
        try {
            recipe.setCategoryID(rs.getInt("CategoryID")); 
        } catch (SQLException ex) {
            // Column might not exist in some queries, set to 0
            recipe.setCategoryID(0);
        }
        
        return recipe;
    }

    /**
     * Lấy công thức theo ID
     * @param recipeID ID của công thức
     * @return Đối tượng Recipe hoặc null nếu không tìm thấy
     */
    public Recipe getRecipeById(int recipeID) {
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return null;
        }
        
        String sql = "SELECT * FROM Recipes WHERE RecipeID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, recipeID);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractRecipeFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            System.out.println("Lỗi khi lấy công thức theo ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null;
    }
    
    /**
     * Tìm kiếm công thức theo từ khóa (tìm trong Title và Description)
     * @param keyword Từ khóa tìm kiếm
     * @return Danh sách công thức đã duyệt
     */
    public List<Recipe> searchRecipes(String keyword) {
        List<Recipe> list = new ArrayList<>();
        
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return list;
        }
        
        String sql = "SELECT * FROM Recipes WHERE Status = 1 AND " +
                     "(Title LIKE ? OR Description LIKE ?) " +
                     "ORDER BY CreatedDate DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Recipe recipe = extractRecipeFromResultSet(rs);
                    list.add(recipe);
                }
            }
        } catch (SQLException e) {
            System.out.println("Lỗi khi tìm kiếm công thức: " + e.getMessage());
            e.printStackTrace();
        }
        
        return list;
    }
    
    /**
     * Lấy danh sách công thức của một user cụ thể
     * @param userID ID của user
     * @return Danh sách công thức của user đó
     */
    public List<Recipe> getRecipesByUser(int userID) {
        List<Recipe> list = new ArrayList<>();
        
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return list;
        }
        
        String sql = "SELECT * FROM Recipes WHERE UserID = ? ORDER BY CreatedDate DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userID);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Recipe recipe = extractRecipeFromResultSet(rs);
                    list.add(recipe);
                }
            }
        } catch (SQLException e) {
            System.out.println("Lỗi khi lấy công thức của user: " + e.getMessage());
            e.printStackTrace();
        }
        
        return list;
    }
    
    /**
     * Xóa công thức theo ID
     * @param recipeID ID của công thức cần xóa
     * @return true nếu xóa thành công, false nếu có lỗi
     */
    public boolean deleteRecipe(int recipeID) {
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return false;
        }
        
        String sql = "DELETE FROM Recipes WHERE RecipeID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, recipeID);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi khi xóa công thức: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Cập nhật công thức
     * @param recipe Đối tượng Recipe với thông tin đã cập nhật
     * @return true nếu cập nhật thành công
     */
    public boolean updateRecipe(Recipe recipe) {
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return false;
        }
        
        String sql = "UPDATE Recipes SET Title = ?, Description = ?, Instructions = ?, " +
                     "ImageURL = ?, CategoryID = ? WHERE RecipeID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, recipe.getTitle());
            ps.setString(2, recipe.getDescription());
            ps.setString(3, recipe.getInstructions());
            ps.setString(4, recipe.getImageURL());
            ps.setInt(5, recipe.getCategoryID());
            ps.setInt(6, recipe.getRecipeID());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi khi cập nhật công thức: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Phương thức này có thể được gỡ bỏ nếu không cần thiết
    public boolean addRecipe(Recipe recipe) {
        // Bạn có thể thay thế bằng cách gọi insertRecipe(recipe) và trả về true/false nếu muốn
        return false;
    }
    
    /**
     * Lấy danh sách công thức chờ duyệt (Status = 0)
     * @return Danh sách công thức chờ duyệt
     */
    public List<Recipe> getPendingRecipes() {
        List<Recipe> list = new ArrayList<>();
        
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return list;
        }
        
        String sql = "SELECT * FROM Recipes WHERE Status = 0 ORDER BY CreatedDate DESC";
        
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Recipe recipe = extractRecipeFromResultSet(rs);
                list.add(recipe);
            }
        } catch (SQLException e) {
            System.out.println("Lỗi khi lấy danh sách công thức chờ duyệt: " + e.getMessage());
            e.printStackTrace();
        }
        
        return list;
    }
    
    /**
     * Duyệt công thức (cập nhật Status từ 0 thành 1)
     * @param recipeID ID của công thức cần duyệt
     * @return true nếu duyệt thành công, false nếu có lỗi
     */
    public boolean approveRecipe(int recipeID) {
        // Kiểm tra connection
        if (connection == null) {
            System.out.println("Lỗi: Connection là null! Kiểm tra lại cấu hình database.");
            return false;
        }
        
        String sql = "UPDATE Recipes SET Status = 1 WHERE RecipeID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, recipeID);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Lỗi khi duyệt công thức: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Từ chối công thức (xóa công thức chờ duyệt)
     * @param recipeID ID của công thức cần từ chối
     * @return true nếu từ chối thành công, false nếu có lỗi
     */
    public boolean rejectRecipe(int recipeID) {
        // Xóa công thức chờ duyệt
        return deleteRecipe(recipeID);
    }

}