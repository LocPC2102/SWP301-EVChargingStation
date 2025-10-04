package dto;

import java.util.Date;

public class FacebookUser {
    private Long id;
    private String facebookId;
    private String email;
    private String name;
    private String pictureUrl;
    private Date createdAt;
    private Date updatedAt;
    
    // Constructors
    public FacebookUser() {}
    
    public FacebookUser(String facebookId, String email, String name, String pictureUrl) {
        this.facebookId = facebookId;
        this.email = email;
        this.name = name;
        this.pictureUrl = pictureUrl;
    }
    
    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getFacebookId() { return facebookId; }
    public void setFacebookId(String facebookId) { this.facebookId = facebookId; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getPictureUrl() { return pictureUrl; }
    public void setPictureUrl(String pictureUrl) { this.pictureUrl = pictureUrl; }
    
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
    
    public Date getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Date updatedAt) { this.updatedAt = updatedAt; }
}