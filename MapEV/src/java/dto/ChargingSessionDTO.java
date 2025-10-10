package dto;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.Random;
import java.util.UUID;
import java.util.Date;

public class ChargingSessionDTO {

    // Core session fields
    private String sessionId;
    private String userId;
    private String companyId;
    private String vehicleId;
    private int connectorId;
    private String poleID;
    private float basePricePerkWh;
    private float appliedPricePerkWh;
    private String subscriptionId;
    private Timestamp startTime;
    private Timestamp endTime;
    private float energyDeliveredkWh;
    private float totalCost;
    private String status;
    private String stationName;
    private Timestamp createdAt;

    // Vehicle info
    private String vehicleName;
    private String licensePlate;
    private float batteryCapacityKWH;
    private float maxChargingPowerKW;

    // Random initial SOC for each session
    private static final Random random = new Random();

    // Constructors
    public ChargingSessionDTO() {
    }

    // Constructor with all fields (từ ChargingSessionDTO)
    public ChargingSessionDTO(String sessionId, String userId, String companyId, String vehicleId,
            int connectorId, String poleId, float basePricePerKWH,
            float appliedPricePerKWH, String subscriptionId,
            Timestamp startTime, Timestamp endTime, float energyDeliveredKWH,
            float totalCost, String status, Timestamp createdAt) {
        this.sessionId = sessionId;
        this.userId = userId;
        this.companyId = companyId;
        this.vehicleId = vehicleId;
        this.connectorId = connectorId;
        this.poleID = poleId;
        this.basePricePerkWh = basePricePerKWH;
        this.appliedPricePerkWh = appliedPricePerKWH;
        this.subscriptionId = subscriptionId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.energyDeliveredkWh = energyDeliveredKWH;
        this.totalCost = totalCost;
        this.status = status;
        this.createdAt = createdAt;
    }

    // Business logic methods
    public double getChargedPercentage() {
        if (batteryCapacityKWH <= 0 || energyDeliveredkWh <= 0) {
            return 0;
        }
        return Math.min((energyDeliveredkWh / batteryCapacityKWH) * 100, 100.0);
    }

    public String getChargedPercentageFormatted() {
        return String.format("%.0f%%", getChargedPercentage());
    }

    // Calculate current SOC based on charging time
    public double getCurrentSOC() {
        if (startTime == null) {
            return 0;
        }

        LocalDateTime start = startTime.toLocalDateTime();
        LocalDateTime now = LocalDateTime.now();
        long minutesCharging = ChronoUnit.SECONDS.between(start, now);

        // Random starting SOC between 1-70%
        int sessionHash = Math.abs(sessionId != null ? sessionId.hashCode() : 0);
        double initialSOC = 1 + (sessionHash % 70); // 1-70%

        // Charge rate: about 1% per minute (can adjust based on power)
//        double chargeRate = maxChargingPowerKW > 0 ? (maxChargingPowerKW / batteryCapacityKWH) * 1.67 : 1.0; // 1.67 = 100/60 minutes
        double chargeRate = maxChargingPowerKW / batteryCapacityKWH * (100.0 / 3600.0); // %/giây

        double currentSOC = initialSOC + (minutesCharging * chargeRate);

        return Math.min(currentSOC, 100.0);
    }

    // Calculate estimated time remaining to full charge
    public String getEstimatedTimeRemaining() {
        if (startTime == null || batteryCapacityKWH <= 0 || maxChargingPowerKW <= 0) {
            return "-- phút";
        }

        double currentSOC = getCurrentSOC();
        double remainingCapacity = batteryCapacityKWH * (100 - currentSOC) / 100;
        double hoursRemaining = remainingCapacity / maxChargingPowerKW;
        int minutesRemaining = (int) (hoursRemaining * 60);

        if (minutesRemaining <= 0) {
            return "Hoàn thành";
        } else if (minutesRemaining < 60) {
            return minutesRemaining + " phút";
        } else {
            int hours = minutesRemaining / 60;
            int minutes = minutesRemaining % 60;
            return hours + " giờ " + minutes + " phút";
        }
    }

    // Get random initial SOC (1-70%) for display when no session
    public static double getRandomInitialSOC() {
        return 1 + random.nextInt(70); // 1-70%
    }

    // Getters and Setters
    public String getSessionId() {
        return sessionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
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

    public String getVehicleId() {
        return vehicleId;
    }

    public void setVehicleId(String vehicleId) {
        this.vehicleId = vehicleId;
    }

    public int getConnectorId() {
        return connectorId;
    }

    public void setConnectorId(int connectorId) {
        this.connectorId = connectorId;
    }

    public String getPoleID() {
        return poleID;
    }

    public void setPoleID(String poleID) {
        this.poleID = poleID;
    }

    public float getBasePricePerkWh() {
        return basePricePerkWh;
    }

    public void setBasePricePerkWh(float basePricePerkWh) {
        this.basePricePerkWh = basePricePerkWh;
    }

    public float getAppliedPricePerkWh() {
        return appliedPricePerkWh;
    }

    public void setAppliedPricePerkWh(float appliedPricePerkWh) {
        this.appliedPricePerkWh = appliedPricePerkWh;
    }

    public String getSubscriptionId() {
        return subscriptionId;
    }

    public void setSubscriptionId(String subscriptionId) {
        this.subscriptionId = subscriptionId;
    }

    public Timestamp getStartTime() {
        return startTime;
    }

    public void setStartTime(Timestamp startTime) {
        this.startTime = startTime;
    }

    public Timestamp getEndTime() {
        return endTime;
    }

    public void setEndTime(Timestamp endTime) {
        this.endTime = endTime;
    }

    public float getEnergyDeliveredkWh() {
        return energyDeliveredkWh;
    }

    public void setEnergyDeliveredkWh(float energyDeliveredkWh) {
        this.energyDeliveredkWh = energyDeliveredkWh;
    }

    public float getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(float totalCost) {
        this.totalCost = totalCost;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStationName() {
        return stationName != null ? stationName : "Station A";
    }

    public void setStationName(String stationName) {
        this.stationName = stationName;
    }

    public String getVehicleName() {
        return vehicleName;
    }

    public void setVehicleName(String vehicleName) {
        this.vehicleName = vehicleName;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public float getBatteryCapacityKWH() {
        return batteryCapacityKWH;
    }

    public void setBatteryCapacityKWH(float batteryCapacityKWH) {
        this.batteryCapacityKWH = batteryCapacityKWH;
    }

    public float getMaxChargingPowerKW() {
        return maxChargingPowerKW;
    }

    public void setMaxChargingPowerKW(float maxChargingPowerKW) {
        this.maxChargingPowerKW = maxChargingPowerKW;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    @Override
    public String toString() {
        return "ChargingSession{"
                + "sessionId='" + sessionId + '\''
                + ", userId='" + userId + '\''
                + ", vehicleId='" + vehicleId + '\''
                + ", connectorId=" + connectorId
                + ", status='" + status + '\''
                + ", energyDelivered=" + energyDeliveredkWh
                + ", totalCost=" + totalCost
                + '}';
    }
}
