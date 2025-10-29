package dto;

import java.util.Date;

public class VehicleTemplate {

    private String templateId;
    private String brandName;
    private String modelName;
    private double batteryCapacityKWH;
    private Double maxChargingPowerKW_AC;
    private Double maxChargingPowerKW_DC;
    private String supportedConnectors;
    private boolean isActive;
    private Date createdAt;

    // Constructor
    public VehicleTemplate() {
    }

    public VehicleTemplate(String templateId, String brandName, String modelName, double batteryCapacityKWH, Double maxChargingPowerKW_AC, Double maxChargingPowerKW_DC, String supportedConnectors, boolean isActive, Date createdAt) {
        this.templateId = templateId;
        this.brandName = brandName;
        this.modelName = modelName;
        this.batteryCapacityKWH = batteryCapacityKWH;
        this.maxChargingPowerKW_AC = maxChargingPowerKW_AC;
        this.maxChargingPowerKW_DC = maxChargingPowerKW_DC;
        this.supportedConnectors = supportedConnectors;
        this.isActive = isActive;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public String getTemplateId() {
        return templateId;
    }

    public void setTemplateId(String templateId) {
        this.templateId = templateId;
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

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }
}
