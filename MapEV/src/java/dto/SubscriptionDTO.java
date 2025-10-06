package dto;

import java.math.BigDecimal;
import java.util.Date;
import java.util.UUID;

public class SubscriptionDTO {

    private UUID subscriptionId;
    private UUID userId;        // Cho B2C
    private UUID companyId;     // Cho B2B

    private String planName;
    private String planType;    // B2C hoặc B2B
    private BigDecimal monthlyFee;

    private BigDecimal monthlyFreeKWH;
    private BigDecimal priceDiscountPercent;

    private Date startDate;
    private Date endDate;
    private String status;

    private BigDecimal usedFreeKWH;
    private Date freeKWhResetDate;

    private String description;
    private Date createdAt;
    private Date updatedAt;

    // Constructor không tham số
    public SubscriptionDTO() {
    }

    // Constructor đầy đủ
    public SubscriptionDTO(UUID subscriptionId, UUID userId, UUID companyId, String planName, String planType,
            BigDecimal monthlyFee, BigDecimal monthlyFreeKWH, BigDecimal priceDiscountPercent,
            Date startDate, Date endDate, String status, BigDecimal usedFreeKWH,
            Date freeKWhResetDate, String description, Date createdAt, Date updatedAt) {
        this.subscriptionId = subscriptionId;
        this.userId = userId;
        this.companyId = companyId;
        this.planName = planName;
        this.planType = planType;
        this.monthlyFee = monthlyFee;
        this.monthlyFreeKWH = monthlyFreeKWH;
        this.priceDiscountPercent = priceDiscountPercent;
        this.startDate = startDate;
        this.endDate = endDate;
        this.status = status;
        this.usedFreeKWH = usedFreeKWH;
        this.freeKWhResetDate = freeKWhResetDate;
        this.description = description;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    // Getters & Setters
    public UUID getSubscriptionId() {
        return subscriptionId;
    }

    public void setSubscriptionId(UUID subscriptionId) {
        this.subscriptionId = subscriptionId;
    }

    public UUID getUserId() {
        return userId;
    }

    public void setUserId(UUID userId) {
        this.userId = userId;
    }

    public UUID getCompanyId() {
        return companyId;
    }

    public void setCompanyId(UUID companyId) {
        this.companyId = companyId;
    }

    public String getPlanName() {
        return planName;
    }

    public void setPlanName(String planName) {
        this.planName = planName;
    }

    public String getPlanType() {
        return planType;
    }

    public void setPlanType(String planType) {
        this.planType = planType;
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

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public BigDecimal getUsedFreeKWH() {
        return usedFreeKWH;
    }

    public void setUsedFreeKWH(BigDecimal usedFreeKWH) {
        this.usedFreeKWH = usedFreeKWH;
    }

    public Date getFreeKWhResetDate() {
        return freeKWhResetDate;
    }

    public void setFreeKWhResetDate(Date freeKWhResetDate) {
        this.freeKWhResetDate = freeKWhResetDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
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
