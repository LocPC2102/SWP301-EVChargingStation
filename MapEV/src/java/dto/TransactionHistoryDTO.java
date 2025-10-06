package dto;

import java.util.Date;
//import java.util.String;

public class TransactionHistoryDTO {

    private String transactionId;
    private String userId;
    private String sessionId;
    private String companyInvoiceId;
    private String transactionType; // CHARGE_PAYMENT, WALLET_TOPUP, REFUND
    private double amount;
    private String paymentDetails; // JSON string
    private Double walletBalanceAfter; // nullable
    private String status; // Pending, Completed, Failed, etc.
    private String processedByStaffId; // nullable
    private Date createdAt;
    private Date updatedAt;

    private Double energyDeliveredKWH;
    private String licensePlate;
    private String chargingType;
    private String poleName;
    private String stationName;
    private String stationAddress;

    public TransactionHistoryDTO() {
    }

    public TransactionHistoryDTO(String transactionId, String userId, String sessionId, String companyInvoiceId, String transactionType, double amount, String paymentDetails, Double walletBalanceAfter, String status, String processedByStaffId, Date createdAt, Date updatedAt, Double energyDeliveredKWH, String licensePlate, String chargingType, String poleName, String stationName, String stationAddress) {
        this.transactionId = transactionId;
        this.userId = userId;
        this.sessionId = sessionId;
        this.companyInvoiceId = companyInvoiceId;
        this.transactionType = transactionType;
        this.amount = amount;
        this.paymentDetails = paymentDetails;
        this.walletBalanceAfter = walletBalanceAfter;
        this.status = status;
        this.processedByStaffId = processedByStaffId;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.energyDeliveredKWH = energyDeliveredKWH;
        this.licensePlate = licensePlate;
        this.chargingType = chargingType;
        this.poleName = poleName;
        this.stationName = stationName;
        this.stationAddress = stationAddress;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public String getCompanyInvoiceId() {
        return companyInvoiceId;
    }

    public void setCompanyInvoiceId(String companyInvoiceId) {
        this.companyInvoiceId = companyInvoiceId;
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

}
