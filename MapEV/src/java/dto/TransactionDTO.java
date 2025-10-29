package dto;

import java.util.Date;
import java.util.List;

public class TransactionDTO {

    // Core transaction fields
    private String transactionId;
    private String transactionType; // CHARGE_PAYMENT, WALLET_TOPUP, REFUND
    private double amount;
    private String paymentDetails; // JSON string
    private Double walletBalanceAfter; // nullable
    private String status; // Pending, Completed, Failed, etc.
    private String processedByStaffId; // nullable
    private Date createdAt;
    private Date updatedAt;

    // Invoice fields
    private String userInvoiceId;
    private String invoiceNumber;

    // User fields
    private String userId;
    private String userFullName;

    // Session related fields (for CHARGE_PAYMENT transactions)
    private String sessionId;
    private Double energyDeliveredKWH;
    private String licensePlate;
    private String chargingType;
    private String poleName;
    private String stationName;
    private String stationAddress;

    // Vehicle info
    private String vehicleBrand;
    private String vehicleModel;

    private Double walletBalanceBefore; // nullable
    private List<ChargingSessionDTO> chargingSessions;
    
    private Double freeKWhUsed; //Neww them geter seter
    private String subscriptionPlanName; //Neww them geter seter

    public TransactionDTO() {
    }

    public TransactionDTO(String transactionId, String transactionType, double amount, String paymentDetails, Double walletBalanceAfter, String status, String processedByStaffId, Date createdAt, Date updatedAt, String userInvoiceId, String invoiceNumber, String userId, String userFullName, String sessionId, Double energyDeliveredKWH, String licensePlate, String chargingType, String poleName, String stationName, String stationAddress, String vehicleBrand, String vehicleModel, Date billingPeriodStartDate, Date billingPeriodEndDate, Double walletBalanceBefore) {
        this.transactionId = transactionId;
        this.transactionType = transactionType;
        this.amount = amount;
        this.paymentDetails = paymentDetails;
        this.walletBalanceAfter = walletBalanceAfter;
        this.status = status;
        this.processedByStaffId = processedByStaffId;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.userInvoiceId = userInvoiceId;
        this.invoiceNumber = invoiceNumber;
        this.userId = userId;
        this.userFullName = userFullName;
        this.sessionId = sessionId;
        this.energyDeliveredKWH = energyDeliveredKWH;
        this.licensePlate = licensePlate;
        this.chargingType = chargingType;
        this.poleName = poleName;
        this.stationName = stationName;
        this.stationAddress = stationAddress;
        this.vehicleBrand = vehicleBrand;
        this.vehicleModel = vehicleModel;
        this.walletBalanceBefore = walletBalanceBefore;
    }

    public Double getFreeKWhUsed() {
        return freeKWhUsed;
    }

    public void setFreeKWhUsed(Double freeKWhUsed) {
        this.freeKWhUsed = freeKWhUsed;
    }

    public String getSubscriptionPlanName() {
        return subscriptionPlanName;
    }

    public void setSubscriptionPlanName(String subscriptionPlanName) {
        this.subscriptionPlanName = subscriptionPlanName;
    }

    // Getters and Setters
    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public String getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(String transactionType) {
        this.transactionType = transactionType;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getPaymentDetails() {
        return paymentDetails;
    }

    public void setPaymentDetails(String paymentDetails) {
        this.paymentDetails = paymentDetails;
    }

    public Double getWalletBalanceAfter() {
        return walletBalanceAfter;
    }

    public void setWalletBalanceAfter(Double walletBalanceAfter) {
        this.walletBalanceAfter = walletBalanceAfter;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getProcessedByStaffId() {
        return processedByStaffId;
    }

    public void setProcessedByStaffId(String processedByStaffId) {
        this.processedByStaffId = processedByStaffId;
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

    public String getUserInvoiceId() {
        return userInvoiceId;
    }

    public void setUserInvoiceId(String userInvoiceId) {
        this.userInvoiceId = userInvoiceId;
    }

    public String getInvoiceNumber() {
        return invoiceNumber;
    }

    public void setInvoiceNumber(String invoiceNumber) {
        this.invoiceNumber = invoiceNumber;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getUserFullName() {
        return userFullName;
    }

    public void setUserFullName(String userFullName) {
        this.userFullName = userFullName;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public Double getEnergyDeliveredKWH() {
        return energyDeliveredKWH;
    }

    public void setEnergyDeliveredKWH(Double energyDeliveredKWH) {
        this.energyDeliveredKWH = energyDeliveredKWH;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public String getChargingType() {
        return chargingType;
    }

    public void setChargingType(String chargingType) {
        this.chargingType = chargingType;
    }

    public String getPoleName() {
        return poleName;
    }

    public void setPoleName(String poleName) {
        this.poleName = poleName;
    }

    public String getStationName() {
        return stationName;
    }

    public void setStationName(String stationName) {
        this.stationName = stationName;
    }

    public String getStationAddress() {
        return stationAddress;
    }

    public void setStationAddress(String stationAddress) {
        this.stationAddress = stationAddress;
    }

    public String getVehicleBrand() {
        return vehicleBrand;
    }

    public void setVehicleBrand(String vehicleBrand) {
        this.vehicleBrand = vehicleBrand;
    }

    public String getVehicleModel() {
        return vehicleModel;
    }

    public void setVehicleModel(String vehicleModel) {
        this.vehicleModel = vehicleModel;
    }

    // Utility methods
    public boolean isChargePayment() {
        return "CHARGE_PAYMENT".equals(this.transactionType);
    }

    public boolean isWalletTopup() {
        return "WALLET_TOPUP".equals(this.transactionType);
    }

    public boolean isRefund() {
        return "REFUND".equals(this.transactionType);
    }

    public boolean isUserTransaction() {
        return this.userInvoiceId != null;
    }

    public Double getWalletBalanceBefore() {
        return walletBalanceBefore;
    }

    public void setWalletBalanceBefore(Double walletBalanceBefore) {
        this.walletBalanceBefore = walletBalanceBefore;
    }

    public List<ChargingSessionDTO> getChargingSessions() {
        return chargingSessions;
    }

    public void setChargingSessions(List<ChargingSessionDTO> chargingSessions) {
        this.chargingSessions = chargingSessions;
    }

}
