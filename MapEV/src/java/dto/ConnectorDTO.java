package dto;

public class ConnectorDTO {

    private String connectorId;
    private String poleId;
    private String chargingType;
    private String chargingLevel;
    private double maxPowerKW;
    private double basePricePerKWH;
    private String typeDescription;
    private String position;
    private String status;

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
}
