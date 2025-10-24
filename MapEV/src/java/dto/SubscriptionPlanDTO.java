/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dto;

import java.math.BigDecimal;
import java.util.Date;
import java.util.UUID;

/**
 *
 * @author MINH NHUT
 */
public class SubscriptionPlanDTO {
    private UUID planId;
    private String planName;
    private BigDecimal monthlyFee;
    private BigDecimal monthlyFreeKWH;
    private BigDecimal priceDiscountPercent;
    private String description;
    private String features; // JSON string hoặc text
    private Boolean isActive;
    private Date createdAt;
    private Date updatedAt;

    public SubscriptionPlanDTO() {
    }

    public SubscriptionPlanDTO(UUID planId, String planName, BigDecimal monthlyFee, BigDecimal monthlyFreeKWH, BigDecimal priceDiscountPercent, String description, String features, Boolean isActive, Date createdAt, Date updatedAt) {
        this.planId = planId;
        this.planName = planName;
        this.monthlyFee = monthlyFee;
        this.monthlyFreeKWH = monthlyFreeKWH;
        this.priceDiscountPercent = priceDiscountPercent;
        this.description = description;
        this.features = features;
        this.isActive = isActive;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public UUID getPlanId() {
        return planId;
    }

    public void setPlanId(UUID planId) {
        this.planId = planId;
    }

    public String getPlanName() {
        return planName;
    }

    public void setPlanName(String planName) {
        this.planName = planName;
    }

    public BigDecimal getMonthlyFee() {
        return monthlyFee;
    }

    public void setMonthlyFee(BigDecimal monthlyFee) {
        this.monthlyFee = monthlyFee;
    }

    public BigDecimal getMonthlyFreeKWH() {
        return monthlyFreeKWH;
    }

    public void setMonthlyFreeKWH(BigDecimal monthlyFreeKWH) {
        this.monthlyFreeKWH = monthlyFreeKWH;
    }

    public BigDecimal getPriceDiscountPercent() {
        return priceDiscountPercent;
    }

    public void setPriceDiscountPercent(BigDecimal priceDiscountPercent) {
        this.priceDiscountPercent = priceDiscountPercent;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getFeatures() {
        return features;
    }

    public void setFeatures(String features) {
        this.features = features;
    }

    public Boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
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
    
}

