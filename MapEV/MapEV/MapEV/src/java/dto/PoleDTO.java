package dto;

import java.util.ArrayList;
import java.util.List;

public class PoleDTO {
    private String poleId;
    private String poleName;
    private String status;
    private List<ConnectorWithUserDTO> connectors;
    
    public PoleDTO() {
        this.connectors = new ArrayList<>();
    }
    
    public String getPoleId() {
        return poleId;
    }
    
    public void setPoleId(String poleId) {
        this.poleId = poleId;
    }
    
    public String getPoleName() {
        return poleName;
    }
    
    public void setPoleName(String poleName) {
        this.poleName = poleName;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public List<ConnectorWithUserDTO> getConnectors() {
        return connectors;
    }
    
    public void setConnectors(List<ConnectorWithUserDTO> connectors) {
        this.connectors = connectors;
    }
    
    public void addConnector(ConnectorWithUserDTO connector) {
        this.connectors.add(connector);
    }
}