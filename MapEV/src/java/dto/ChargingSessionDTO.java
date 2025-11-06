package dto;

import java.sql.Timestamp;
import java.util.Random;

public class ChargingSessionDTO {

    // Core fields
    private String sessionId;
    private String userId;
    private String vehicleId;
    private String connectorId;
    private String bookingId;

    // Pricing fields
    private double basePricePerKWH;
    private double appliedPricePerKWH;
    private String subscriptionId;

    // Session data
    private Timestamp startTime;
    private Timestamp endTime;
    private double energyDeliveredKWH;
    private double freeKWhUsed; //Neww them geter seter
    private double totalCost;
    private String status;

    // Invoice fields
    private String userInvoiceId;
    private Timestamp createdAt;

    // Display fields (for UI)
    private String stationName;
    private String poleName;
    private String connectorType;
    private String vehicleName;
    private String licensePlate;
    private double batteryCapacityKWH;
    private double maxChargingPowerKW;
    private double originalCost;
    
    //  User/Driver info fields
    private String userFullName;
    private String userPhone;
    private String userCCCD;
    private String userEmail;

    // Connector position
    private String connectorPosition;
    
    // Random generator for initial SOC
    private static final Random random = new Random();

    // ===== CONSTRUCTORS =====
    public ChargingSessionDTO() {
    }

    // Constructor with core fields (updated to use double)
    public ChargingSessionDTO(String sessionId, String userId, String vehicleId, String connectorId, String bookingId, double basePricePerKWH, double appliedPricePerKWH, String subscriptionId, Timestamp startTime, Timestamp endTime, double energyDeliveredKWH, double freeKWhUsed, double totalCost, String status, String userInvoiceId, Timestamp createdAt, String stationName, String poleName, String connectorType, String vehicleName, String licensePlate, double batteryCapacityKWH, double maxChargingPowerKW, double originalCost) {
        this.sessionId = sessionId;
        this.userId = userId;
        this.vehicleId = vehicleId;
        this.connectorId = connectorId;
        this.bookingId = bookingId;
        this.basePricePerKWH = basePricePerKWH;
        this.appliedPricePerKWH = appliedPricePerKWH;
        this.subscriptionId = subscriptionId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.energyDeliveredKWH = energyDeliveredKWH;
        this.freeKWhUsed = freeKWhUsed;
        this.totalCost = totalCost;
        this.status = status;
        this.userInvoiceId = userInvoiceId;
        this.createdAt = createdAt;
        this.stationName = stationName;
        this.poleName = poleName;
        this.connectorType = connectorType;
        this.vehicleName = vehicleName;
        this.licensePlate = licensePlate;
        this.batteryCapacityKWH = batteryCapacityKWH;
        this.maxChargingPowerKW = maxChargingPowerKW;
        this.originalCost = originalCost;
    }

    public double getOriginalCost() {
        return originalCost;
    }

    public void setOriginalCost(double originalCost) {
        this.originalCost = originalCost;
    }

    // ===== BUSINESS LOGIC METHODS =====
    /**
     * Calculate charged percentage based on energy delivered vs battery
     * capacity
     */
    public double getChargedPercentage() {
        if (batteryCapacityKWH <= 0 || energyDeliveredKWH <= 0) {
            return 0;
        }
        return Math.min((energyDeliveredKWH / batteryCapacityKWH) * 100, 100.0);
    }

    /**
     * Get formatted charged percentage string
     */
    public String getChargedPercentageFormatted() {
        return String.format("%.0f%%", getChargedPercentage());
    }

    /**
     * Calculate current State of Charge (SOC) SOC = Initial SOC + Charged
     * Percentage
     */
    public double getCurrentSOC() {
        if (batteryCapacityKWH <= 0) {
            return 0;
        }

        // Calculate SOC from delivered energy
        double socFromEnergy = (energyDeliveredKWH / batteryCapacityKWH) * 100.0;

        // Get consistent initial SOC for this session
        double initialSOC = getInitialSOCForSession();

        // Current SOC = Initial SOC + charged amount
        double currentSOC = initialSOC + socFromEnergy;

        return Math.min(currentSOC, 100.0);
    }

    public double getFreeKWhUsed() {
        return freeKWhUsed;
    }

    public void setFreeKWhUsed(double freeKWhUsed) {
        this.freeKWhUsed = freeKWhUsed;
    }

    /**
     * Get consistent initial SOC for each session (15-35%) Uses sessionId hash
     * to ensure same initial SOC for same session
     */
    private double getInitialSOCForSession() {
        if (sessionId == null) {
            return 20.0; // Default initial SOC
        }

        // Use hash of sessionId to generate consistent initial SOC (15-35%)
        int hash = Math.abs(sessionId.hashCode());
        return 10.0 + (hash % 21); // Range: 15-35%
//        return 50;
    }

    /**
     * Calculate estimated time remaining to full charge
     */
    public String getEstimatedTimeRemaining() {
        if (startTime == null || batteryCapacityKWH <= 0 || maxChargingPowerKW <= 0) {
            return "-- minutes";
        }

        double currentSOC = getCurrentSOC();
//        if (currentSOC >= 100.0) {
//            return "Completed";
//        }

        // Calculate remaining battery capacity to charge
        double remainingCapacity = batteryCapacityKWH * (100 - currentSOC) / 100;

        // Calculate remaining time based on charging power
        double hoursRemaining = remainingCapacity / maxChargingPowerKW;
        double minutesRemainingExact = hoursRemaining * 60;

        int minutesDisplay = (int) minutesRemainingExact;
        // ===== DEBUG LOG =====
        System.out.println("=== DEBUG ESTIMATED TIME REMAINING ===");
        System.out.println("Session ID: " + sessionId);
        System.out.println("Battery Capacity: " + batteryCapacityKWH + " kWh");
        System.out.println("Max Charging Power: " + maxChargingPowerKW + " kW");
        System.out.println("Energy Delivered: " + energyDeliveredKWH + " kWh");
        System.out.println("Initial SOC: " + getInitialSOCForSession() + " %");
        System.out.println("Current SOC: " + currentSOC + " %");
        System.out.println("Remaining Capacity: " + remainingCapacity + " kWh");
        System.out.println("Hours Remaining: " + hoursRemaining);
        System.out.println("Minutes Remaining: " + minutesRemainingExact + ", " + minutesDisplay);
        System.out.println("=======================================");
        if (minutesRemainingExact <= 0) {
            return "Completed";
        } else if (minutesDisplay == 0) {
            return "<1 minute";
        } else if (minutesDisplay < 60) {
            return minutesDisplay + " minutes";
        } else {
            int hours = minutesDisplay / 60;
            int minutes = minutesDisplay % 60;
            return hours + "h " + minutes + "m";
        }
    }

    public String getSOCSummary() {
        double initialSOC = getInitialSOCForSession();
        double finalSOC = getCurrentSOC();

        // LÃ m trÃ²n gá»�n gÃ ng
        int start = (int) Math.round(initialSOC);
        int end = (int) Math.round(finalSOC);

        return start + " - " + end + "%";
    }

    /**
     * Get charging duration in human-readable format
     */
    public String getChargingDuration() {
        if (startTime == null) {
            return "0 minutes";
        }

        Timestamp currentTime = endTime != null ? endTime : new Timestamp(System.currentTimeMillis());
        long durationMillis = currentTime.getTime() - startTime.getTime();
        long durationMinutes = durationMillis / (1000 * 60);

        if (durationMinutes < 60) {
            return durationMinutes + " minutes";
        } else {
            long hours = durationMinutes / 60;
            long minutes = durationMinutes % 60;
            return hours + "h " + minutes + "m";
        }
    }

    // ===== GETTERS & SETTERS =====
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

    public String getVehicleId() {
        return vehicleId;
    }

    public void setVehicleId(String vehicleId) {
        this.vehicleId = vehicleId;
    }

    public String getConnectorId() {
        return connectorId;
    }

    public void setConnectorId(String connectorId) {
        this.connectorId = connectorId;
    }

    public String getBookingId() {
        return bookingId;
    }

    public void setBookingId(String bookingId) {
        this.bookingId = bookingId;
    }

    public double getBasePricePerKWH() {
        return basePricePerKWH;
    }

    public void setBasePricePerKWH(double basePricePerKWH) {
        this.basePricePerKWH = basePricePerKWH;
    }

    public double getAppliedPricePerKWH() {
        return appliedPricePerKWH;
    }

    public void setAppliedPricePerKWH(double appliedPricePerKWH) {
        this.appliedPricePerKWH = appliedPricePerKWH;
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

    public double getEnergyDeliveredKWH() {
        return energyDeliveredKWH;
    }

    public void setEnergyDeliveredKWH(double energyDeliveredKWH) {
        this.energyDeliveredKWH = energyDeliveredKWH;
    }

    // âœ… Backward compatibility (old naming convention)
    public double getEnergyDeliveredkWh() {
        return energyDeliveredKWH;
    }

    public void setEnergyDeliveredkWh(double energyDeliveredkWh) {
        this.energyDeliveredKWH = energyDeliveredkWh;
    }

    public double getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(double totalCost) {
        this.totalCost = totalCost;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getUserInvoiceId() {
        return userInvoiceId;
    }

    public void setUserInvoiceId(String userInvoiceId) {
        this.userInvoiceId = userInvoiceId;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public String getStationName() {
        return stationName;
    }

    public void setStationName(String stationName) {
        this.stationName = stationName;
    }

    public String getPoleName() {
        return poleName;
    }

    public void setPoleName(String poleName) {
        this.poleName = poleName;
    }

    public String getConnectorType() {
        return connectorType;
    }

    public void setConnectorType(String connectorType) {
        this.connectorType = connectorType;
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

    public double getBatteryCapacityKWH() {
        return batteryCapacityKWH;
    }

    public void setBatteryCapacityKWH(double batteryCapacityKWH) {
        this.batteryCapacityKWH = batteryCapacityKWH;
    }

    public double getMaxChargingPowerKW() {
        return maxChargingPowerKW;
    }

    public void setMaxChargingPowerKW(double maxChargingPowerKW) {
        this.maxChargingPowerKW = maxChargingPowerKW;
    }
    
    public String getUserFullName() {
        return userFullName;
    }

    public void setUserFullName(String userFullName) {
        this.userFullName = userFullName;
    }

    public String getUserPhone() {
        return userPhone;
    }

    public void setUserPhone(String userPhone) {
        this.userPhone = userPhone;
    }

    public String getUserCCCD() {
        return userCCCD;
    }

    public void setUserCCCD(String userCCCD) {
        this.userCCCD = userCCCD;
    }

    public String getUserEmail() {
        return userEmail;
    }

    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }

    public String getConnectorPosition() {
        return connectorPosition;
    }

    public void setConnectorPosition(String connectorPosition) {
        this.connectorPosition = connectorPosition;
    }
}
