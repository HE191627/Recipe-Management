package model; // Hoặc com.recipe.model

public class User {
    private int userID;
    private String username;
    private String password;
    private String email;
    private String fullName;
    private int roleID; // 1 = Admin, 2 = User
    private boolean status; // 1 = Active, 0 = Banned

    // Thêm 2 constructor
    public User() {
    }

    public User(int userID, String username, String password, String email, String fullName, int roleID, boolean status) {
        this.userID = userID;
        this.username = username;
        this.password = password;
        this.email = email;
        this.fullName = fullName;
        this.roleID = roleID;
        this.status = status;
    }

    // Thêm đầy đủ Getters và Setters cho tất cả các trường
    // (Bấm chuột phải -> Insert Code -> Getters and Setters)
    
    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public int getRoleID() { return roleID; }
    public void setRoleID(int roleID) { this.roleID = roleID; }
    public boolean isStatus() { return status; }
    public void setStatus(boolean status) { this.status = status; }
}