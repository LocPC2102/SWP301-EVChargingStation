package dto;

import java.util.Date;
import java.util.UUID;

public class ChargingSessionDTO {
    private UUID sessionId;
    private UUID userId;
    private UUID companyId;
    private UUID vehicleId;
    private int connectorId;
    private UUID poleId;

    private double basePricePerKWH;
    private double appliedPricePerKWH;
    private UUID subscriptionId;

    private Date startTime;
    private Date endTime;
    private double energyDeliveredKWH;
    private double totalCost;
    private String status;

    private Date createdAt;

    public ChargingSessionDTO() {
    }

    // Constructor đầy đủ
    public ChargingSessionDTO(UUID sessionId, UUID userId, UUID companyId, UUID vehicleId,
                              int connectorId, UUID poleId, double basePricePerKWH,
                              double appliedPricePerKWH, UUID subscriptionId,
                              Date startTime, Date endTime, double energyDeliveredKWH,
                              double totalCost, String status, Date createdAt) {
        this.sessionId = sessionId;
        this.userId = userId;
        this.companyId = companyId;
        this.vehicleId = vehicleId;
        this.connectorId = connectorId;
        this.poleId = poleId;
        this.basePricePerKWH = basePricePerKWH;
        this.appliedPricePerKWH = appliedPricePerKWH;
        this.subscriptionId = subscriptionId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.energyDeliveredKWH = energyDeliveredKWH;
        this.totalCost = totalCost;
        this.status = status;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public UUID getSessionId() { return sessionId; }
    public void setSessionId(UUID sessionId) { this.sessionId = sessionId; }

    public UUID getUserId() { return userId; }
    public void setUserId(UUID userId) { this.userId = userId; }

    public UUID getCompanyId() { return companyId; }
    public void setCompanyId(UUID companyId) { this.companyId = companyId; }

    public UUID getVehicleId() { return vehicleId; }
    public void setVehicleId(UUID vehicleId) { this.vehicleId = vehicleId; }

    public int getConnectorId() { return connectorId; }
    public void setConnectorId(int connectorId) { this.connectorId = connectorId; }

    public UUID getPoleId() { return poleId; }
    public void setPoleId(UUID poleId) { this.poleId = poleId; }

    public double getBasePricePerKWH() { return basePricePerKWH; }
    public void setBasePricePerKWH(double basePricePerKWH) { this.basePricePerKWH = basePricePerKWH; }

    public double getAppliedPricePerKWH() { return appliedPricePerKWH; }
    public void setAppliedPricePerKWH(double appliedPricePerKWH) { this.appliedPricePerKWH = appliedPricePerKWH; }

    public UUID getSubscriptionId() { return subscriptionId; }
    public void setSubscriptionId(UUID subscriptionId) { this.subscriptionId = subscriptionId; }

    public Date getStartTime() { return startTime; }
    public void setStartTime(Date startTime) { this.startTime = startTime; }

    public Date getEndTime() { return endTime; }
    public void setEndTime(Date endTime) { this.endTime = endTime; }

    public double getEnergyDeliveredKWH() { return energyDeliveredKWH; }
    public void setEnergyDeliveredKWH(double energyDeliveredKWH) { this.energyDeliveredKWH = energyDeliveredKWH; }

    public double getTotalCost() { return totalCost; }
    public void setTotalCost(double totalCost) { this.totalCost = totalCost; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "ChargingSessionDTO{" +
                "sessionId=" + sessionId +
                ", userId=" + userId +
                ", companyId=" + companyId +
                ", vehicleId=" + vehicleId +
                ", connectorId=" + connectorId +
                ", poleId=" + poleId +
                ", basePricePerKWH=" + basePricePerKWH +
                ", appliedPricePerKWH=" + appliedPricePerKWH +
                ", subscriptionId=" + subscriptionId +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", energyDeliveredKWH=" + energyDeliveredKWH +
                ", totalCost=" + totalCost +
                ", status='" + status + '\'' +
                ", createdAt=" + createdAt +
                '}';
    }
}
