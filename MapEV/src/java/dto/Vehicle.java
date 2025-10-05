package dto;

import java.sql.Timestamp;

public class Vehicle {
    private String vehicleId;  // UNIQUEIDENTIFIER
    private String userId;     // UNIQUEIDENTIFIER
    private String companyId;  // UNIQUEIDENTIFIER
    private String licensePlate;
    private String brandName;
    private String modelName;
    private double batteryCapacityKWH;
    private Double maxChargingPowerKW_AC;
    private Double maxChargingPowerKW_DC;
    private String supportedConnectors;
    private boolean isDefault;
    private Timestamp createdAt;

    // Constructors
    public Vehicle() {}

    public Vehicle(String userId, String licensePlate, String brandName, String modelName, double batteryCapacityKWH, String supportedConnectors) {
        this.userId = userId;
        this.licensePlate = licensePlate;
        this.brandName = brandName;
        this.modelName = modelName;
        this.batteryCapacityKWH = batteryCapacityKWH;
        this.supportedConnectors = supportedConnectors;
        this.isDefault = false;
    }

    // Getters and Setters
    public String getVehicleId() {
        return vehicleId;
    }

    public void setVehicleId(String vehicleId) {
        this.vehicleId = vehicleId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getCompanyId() {
        return companyId;
    }

    public void setCompanyId(String companyId) {
        this.companyId = companyId;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public String getBrandName() {
        return brandName;
    }

    public void setBrandName(String brandName) {
        this.brandName = brandName;
    }

    public String getModelName() {
        return modelName;
    }

    public void setModelName(String modelName) {
        this.modelName = modelName;
    }

    public double getBatteryCapacityKWH() {
        return batteryCapacityKWH;
    }

    public void setBatteryCapacityKWH(double batteryCapacityKWH) {
        this.batteryCapacityKWH = batteryCapacityKWH;
    }

    public Double getMaxChargingPowerKW_AC() {
        return maxChargingPowerKW_AC;
    }

    public void setMaxChargingPowerKW_AC(Double maxChargingPowerKW_AC) {
        this.maxChargingPowerKW_AC = maxChargingPowerKW_AC;
    }

    public Double getMaxChargingPowerKW_DC() {
        return maxChargingPowerKW_DC;
    }

    public void setMaxChargingPowerKW_DC(Double maxChargingPowerKW_DC) {
        this.maxChargingPowerKW_DC = maxChargingPowerKW_DC;
    }

    public String getSupportedConnectors() {
        return supportedConnectors;
    }

    public void setSupportedConnectors(String supportedConnectors) {
        this.supportedConnectors = supportedConnectors;
    }

    public boolean isIsDefault() {
        return isDefault;
    }

    public void setIsDefault(boolean isDefault) {
        this.isDefault = isDefault;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}