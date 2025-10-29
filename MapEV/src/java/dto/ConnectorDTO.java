package dto;

import java.util.Date;

public class ConnectorDTO {

    private String connectorId;
    private String poleId;
    private String poleName;
    private String chargingType;
    private String chargingLevel;
    private double maxPowerKW;
    private double basePricePerKWH;
    private String typeDescription;
    private String position;
    private String status;
    private Date startTime;          // For charging session
    private Date bookingStartTime;   // For booking
    private Date bookingEndTime;

    // Default constructor
    public ConnectorDTO() {
    }

    // Constructor for compatibility
    public ConnectorDTO(String connectorId, String poleId, String chargingType,
            String typeDescription, String position, String status) {
        this.connectorId = connectorId;
        this.poleId = poleId;
        this.chargingType = chargingType;
        this.typeDescription = typeDescription;
        this.position = position;
        this.status = status;
    }

    // Getters & Setters
    public String getConnectorId() {
        return connectorId;
    }

    public void setConnectorId(String connectorId) {
        this.connectorId = connectorId;
    }

    public String getPoleId() {
        return poleId;
    }

    public void setPoleId(String poleId) {
        this.poleId = poleId;
    }

    public String getChargingType() {
        return chargingType;
    }

    public void setChargingType(String chargingType) {
        this.chargingType = chargingType;
    }

    public String getChargingLevel() {
        return chargingLevel;
    }

    public void setChargingLevel(String chargingLevel) {
        this.chargingLevel = chargingLevel;
    }

    public double getMaxPowerKW() {
        return maxPowerKW;
    }

    public void setMaxPowerKW(double maxPowerKW) {
        this.maxPowerKW = maxPowerKW;
    }

    public double getBasePricePerKWH() {
        return basePricePerKWH;
    }

    public void setBasePricePerKWH(double basePricePerKWH) {
        this.basePricePerKWH = basePricePerKWH;
    }

    // Compatibility getter for typeName (for existing JSP code)
    public String getTypeName() {
        return chargingType;
    }

    public void setTypeName(String typeName) {
        this.chargingType = typeName;
    }

    public String getTypeDescription() {
        return typeDescription;
    }

    public void setTypeDescription(String typeDescription) {
        this.typeDescription = typeDescription;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPoleName() {
        return poleName;
    }

    public void setPoleName(String poleName) {
        this.poleName = poleName;
    }
    
    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getBookingStartTime() {
        return bookingStartTime;
    }

    public void setBookingStartTime(Date bookingStartTime) {
        this.bookingStartTime = bookingStartTime;
    }

    public Date getBookingEndTime() {
        return bookingEndTime;
    }

    public void setBookingEndTime(Date bookingEndTime) {
        this.bookingEndTime = bookingEndTime;
    }
    
    
}
