package model;

import java.sql.Date;

public class Recipe {
    private int recipeID;
    private String title;
    private String description;
    private String instructions;
    private String imageURL;
    private Date createdDate;
    private int status;
    private int userID;
    private int categoryID;

    public Recipe() {}

    public Recipe(String title, String description, String instructions,
                  String imageURL, int status, int userID, int categoryID) {
        this.title = title;
        this.description = description;
        this.instructions = instructions;
        this.imageURL = imageURL;
        this.status = status;
        this.userID = userID;
        this.categoryID = categoryID;
    }

    public int getRecipeID() { return recipeID; }
    public void setRecipeID(int recipeID) { this.recipeID = recipeID; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getInstructions() { return instructions; }
    public void setInstructions(String instructions) { this.instructions = instructions; }
    public String getImageURL() { return imageURL; }
    public void setImageURL(String imageURL) { this.imageURL = imageURL; }
    public Date getCreatedDate() { return createdDate; }
    public void setCreatedDate(Date createdDate) { this.createdDate = createdDate; }
    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }
    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }
    public int getCategoryID() { return categoryID; }
    public void setCategoryID(int categoryID) { this.categoryID = categoryID; }
}
