package dal; // Hoặc com.recipe.dao hoặc db

import model.User; 
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO extends DBContext { // Kế thừa DBContext

    public User checkLogin(String username, String password) {
        String sql = "SELECT * FROM Users WHERE Username = ? AND Password = ? AND Status = 1";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // Nếu tìm thấy, tạo đối tượng User
                    return new User(
                        rs.getInt("UserID"),
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getString("Email"),
                        rs.getNString("FullName"),
                        rs.getInt("RoleID"),
                        rs.getBoolean("Status")
                    );
                }
            }
        } catch (SQLException e) {
            System.out.println("Lỗi checkLogin: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null; // Trả về null nếu không tìm thấy hoặc có lỗi
    } // <-- DẤU NGOẶC ĐÓNG CỦA HÀM checkLogin

    // Hàm 1: Kiểm tra username đã tồn tại chưa
    // (Phải nằm BÊN NGOÀI hàm checkLogin)
    public boolean checkUserExists(String username) {
        String sql = "SELECT * FROM Users WHERE Username = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return true; // Tồn tại
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false; // Không tồn tại
    }

    // Hàm 2: Đăng ký tài khoản mới
    // (Phải nằm BÊN NGOÀI hàm checkLogin)
    public void registerUser(String username, String password, String email, String fullName) {
        // Mặc định RoleID=2 (User) và Status=1 (Active)
        String sql = "INSERT INTO Users (Username, Password, Email, FullName, RoleID, Status) " +
                     "VALUES (?, ?, ?, ?, 2, 1)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password); // Cần hash mật khẩu ở dự án thật
            ps.setString(3, email);
            ps.setNString(4, fullName);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    /**
     * Lấy thông tin user theo ID
     * @param userID ID của user
     * @return Đối tượng User hoặc null nếu không tìm thấy
     */
    public User getUserById(int userID) {
        String sql = "SELECT * FROM Users WHERE UserID = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userID);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new User(
                        rs.getInt("UserID"),
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getString("Email"),
                        rs.getNString("FullName"),
                        rs.getInt("RoleID"),
                        rs.getBoolean("Status")
                    );
                }
            }
        } catch (SQLException e) {
            System.out.println("Lỗi getUserById: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null;
    }
    
} // <-- DẤU NGOẶC ĐÓNG CỦA CLASS UserDAO