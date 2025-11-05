package dto;

import java.util.Date;

public class User {

    private String userId;
    private String fullName;
    private String email;
    private String phoneNumber;
    private String passwordHash;
    private String role;
    private String status;
    
    private double totalKWhConsumed;
    private double lifetimeSpending;
    private double walletBalance;
    private int dailyBookingLimit = 2; 
    private String googleId;
    private String avatarUrl;

    private String cccd;
    private byte[] cccdFront;
    private byte[] cccdBack;
    private String base64CccdFront;
    private String base64CccdBack;

    private Date createdAt;
    private Date updatedAt;

    public User() {
    }

    public User(String userId, String fullName, String email, String phoneNumber, String passwordHash, String role, String status, double totalKWhConsumed, double lifetimeSpending, double walletBalance, String googleId, String avatarUrl, String cccd, byte[] cccdFront, byte[] cccdBack, Date createdAt, Date updatedAt) {
        this.userId = userId;
        this.fullName = fullName;
        this.email = email;
        this.phoneNumber = phoneNumber;
        this.passwordHash = passwordHash;
        this.role = role;
        this.status = status;
        this.totalKWhConsumed = totalKWhConsumed;
        this.lifetimeSpending = lifetimeSpending;
        this.walletBalance = walletBalance;
        this.googleId = googleId;
        this.avatarUrl = avatarUrl;
        this.cccd = cccd;
        this.cccdFront = cccdFront;
        this.cccdBack = cccdBack;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public User(String email, String passwordHash, String fullName, String phoneNumber) {
        this.email = email;
        this.passwordHash = passwordHash;
        this.fullName = fullName;
        this.phoneNumber = phoneNumber;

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
        return null; // Add this method for compatibility
    }

    public String getAvatarUrl() {
        return avatarUrl;
    }

    public void setAvatarUrl(String avatarUrl) {
        this.avatarUrl = avatarUrl;
    }

    public String getCccd() {
        return cccd;
    }

    public void setCccd(String cccd) {
        this.cccd = cccd;
    }

    public byte[] getCccdFront() {
        return cccdFront;
    }

    public void setCccdFront(byte[] cccdFront) {
        this.cccdFront = cccdFront;
    }

    public byte[] getCccdBack() {
        return cccdBack;
    }

    public void setCccdBack(byte[] cccdBack) {
        this.cccdBack = cccdBack;
    }

    public String getBase64CccdFront() {
        // Auto convert nếu chưa có base64 nhưng có bytes
        if (base64CccdFront == null && cccdFront != null && cccdFront.length > 0) {
            base64CccdFront = java.util.Base64.getEncoder().encodeToString(cccdFront);
        }
        return base64CccdFront;
    }

    public void setBase64CccdFront(String base64CccdFront) {
        this.base64CccdFront = base64CccdFront;
    }

    public String getBase64CccdBack() {
        // Auto convert nếu chưa có base64 nhưng có bytes
        if (base64CccdBack == null && cccdBack != null && cccdBack.length > 0) {
            base64CccdBack = java.util.Base64.getEncoder().encodeToString(cccdBack);
        }
        return base64CccdBack;
    }

    public void setBase64CccdBack(String base64CccdBack) {
        this.base64CccdBack = base64CccdBack;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    public int getDailyBookingLimit() {
        return dailyBookingLimit;
    }

    public void setDailyBookingLimit(int dailyBookingLimit) {
        this.dailyBookingLimit = dailyBookingLimit;
    }
    
     public String getPassword() {
        return passwordHash;
    }
    
    public void setPassword(String password) {
        this.passwordHash = password;
    }

}
