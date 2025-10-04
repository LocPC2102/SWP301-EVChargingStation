package dto;

import java.time.LocalDateTime;

public class ConnectorDTO {
    private int connectorId;
    private String poleId;
    private String chargingType;        // Đổi từ typeName thành chargingType
    private String typeDescription;
    private String chargingCapabilities;
    private String position;
    private String status;
    private LocalDateTime lastHeartbeat;
    private String poleName;

    // Constructor
    public ConnectorDTO(int connectorId, String poleId, String chargingType, 
                       String typeDescription, String chargingCapabilities, 
                       String position, String status, LocalDateTime lastHeartbeat) {
        this.connectorId = connectorId;
        this.poleId = poleId;
        this.chargingType = chargingType;    // Đổi tên field
        this.typeDescription = typeDescription;
        this.chargingCapabilities = chargingCapabilities;
        this.position = position;
        this.status = status;
        this.lastHeartbeat = lastHeartbeat;
    }

    // Getters & Setters
    public int getConnectorId() { return connectorId; }
    public void setConnectorId(int connectorId) { this.connectorId = connectorId; }
    
    public String getPoleId() { return poleId; }
    public void setPoleId(String poleId) { this.poleId = poleId; }
    
    public String getChargingType() { return chargingType; }
    public void setChargingType(String chargingType) { this.chargingType = chargingType; }
    
    // Thêm getter cho typeName để tương thích với JSP
    public String getTypeName() { return chargingType; }
    public void setTypeName(String typeName) { this.chargingType = typeName; }
    
    public String getTypeDescription() { return typeDescription; }
    public void setTypeDescription(String typeDescription) { this.typeDescription = typeDescription; }
    
    public String getChargingCapabilities() { return chargingCapabilities; }
    public void setChargingCapabilities(String chargingCapabilities) { this.chargingCapabilities = chargingCapabilities; }
    
    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public LocalDateTime getLastHeartbeat() { return lastHeartbeat; }
    public void setLastHeartbeat(LocalDateTime lastHeartbeat) { this.lastHeartbeat = lastHeartbeat; }
    
    public String getPoleName() { return poleName; }
    public void setPoleName(String poleName) { this.poleName = poleName; }
}