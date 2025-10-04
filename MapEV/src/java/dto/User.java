package dto;

import java.sql.Timestamp;

public class User {
    private String userId;  // UNIQUEIDENTIFIER
    private String fullName;
    private String email;
    private String phoneNumber;
    private String passwordHash;
    private String role;
    private String status;
    private double totalKWhConsumed;
    private double lifetimeSpending;
    private double walletBalance;
    private String googleId; // New field for Google ID
    private String facebookId; // New field for Facebook ID
    private String avatarUrl;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    // Constructors
    public User() {}

    public User(String email, String password, String fullName, String phone) {
        this.email = email;
        this.passwordHash = password;
        this.fullName = fullName;
        this.phoneNumber = phone;
        this.role = "DRIVER";
        this.status = "Active";
    }

    // Getters and Setters
    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public double getTotalKWhConsumed() {
        return totalKWhConsumed;
    }

    public void setTotalKWhConsumed(double totalKWhConsumed) {
        this.totalKWhConsumed = totalKWhConsumed;
    }

    public double getLifetimeSpending() {
        return lifetimeSpending;
    }

    public void setLifetimeSpending(double lifetimeSpending) {
        this.lifetimeSpending = lifetimeSpending;
    }

    public double getWalletBalance() {
        return walletBalance;
    }

    public void setWalletBalance(double walletBalance) {
        this.walletBalance = walletBalance;
    }

    public String getGoogleId() {
        return googleId;
    }

    public void setGoogleId(String googleId) {
        this.googleId = googleId;
    }

    public String getFacebookId() {
        return facebookId;
    }

    public void setFacebookId(String facebookId) {
        this.facebookId = facebookId;
    }

    public String getAvatarUrl() {
        return avatarUrl;
    }

    public void setAvatarUrl(String avatarUrl) {
        this.avatarUrl = avatarUrl;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
}