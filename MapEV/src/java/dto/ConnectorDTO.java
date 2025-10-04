package dto;

import java.time.LocalDateTime;

public class ConnectorDTO {
    private int connectorId;
    private String stationId; 
    private String typeName;
    private String typeDescription;
    private String chargingCapabilities;
    private String position;
    private String status;
    private LocalDateTime lastHeartbeat;

    public ConnectorDTO(int connectorId, String stationId, String typeName,
                        String typeDescription, String chargingCapabilities,
                        String position, String status, LocalDateTime lastHeartbeat) {
        this.connectorId = connectorId;
        this.stationId = stationId;
        this.typeName = typeName;
        this.typeDescription = typeDescription;
        this.chargingCapabilities = chargingCapabilities;
        this.position = position;
        this.status = status;
        this.lastHeartbeat = lastHeartbeat;
    }


    public int getConnectorId() {
        return connectorId;
    }

    public void setConnectorId(int connectorId) {
        this.connectorId = connectorId;
    }

    public String getStationId() {
        return stationId;
    }

    public void setStationId(String stationId) {
        this.stationId = stationId;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public String getTypeDescription() {
        return typeDescription;
    }

    public void setTypeDescription(String typeDescription) {
        this.typeDescription = typeDescription;
    }

    public String getChargingCapabilities() {
        return chargingCapabilities;
    }

    public void setChargingCapabilities(String chargingCapabilities) {
        this.chargingCapabilities = chargingCapabilities;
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

    public LocalDateTime getLastHeartbeat() {
        return lastHeartbeat;
    }

    public void setLastHeartbeat(LocalDateTime lastHeartbeat) {
        this.lastHeartbeat = lastHeartbeat;
    }
    
}
