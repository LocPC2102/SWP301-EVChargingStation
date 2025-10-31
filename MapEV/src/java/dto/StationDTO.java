package dto;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import utils.DBUtils;

public class StationDTO {

    private String stationId;
    private String name;
    private String address;
    private double latitude;
    private double longitude;
    private String serviceHours;
    private String status;
    private String connectorSummary;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private List<ConnectorDTO> connectors;
    private double bookingFee;

    public StationDTO() {
    }

    public StationDTO(String stationId, String name, String address,
            double latitude, double longitude, String serviceHours, List<ConnectorDTO> connectors) {
        this.stationId = stationId;
        this.name = name;
        this.address = address;
        this.latitude = latitude;
        this.longitude = longitude;
        this.serviceHours = serviceHours;
        this.connectors = connectors;
        this.bookingFee = 0; // Default
    }

    public String getStationId() {
        return stationId;
    }

    public void setStationId(String stationId) {
        this.stationId = stationId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public double getLatitude() {
        return latitude;
    }

    public void setLatitude(double latitude) {
        this.latitude = latitude;
    }

    public double getLongitude() {
        return longitude;
    }

    public void setLongitude(double longitude) {
        this.longitude = longitude;
    }

    public String getServiceHours() {
        return serviceHours;
    }

    public void setServiceHours(String serviceHours) {
        this.serviceHours = serviceHours;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    public String getConnectorSummary() {
        return connectorSummary;
    }

    public void setConnectorSummary(String connectorSummary) {
        this.connectorSummary = connectorSummary;
    }

    public List<ConnectorDTO> getConnectors() {
        return connectors;
    }

    public void setConnectors(List<ConnectorDTO> connectors) {
        this.connectors = connectors;
    }
    
    public double getBookingFee() {
        return bookingFee;
    }

    public void setBookingFee(double bookingFee) {
        this.bookingFee = bookingFee;
    }

    @Override
    public String toString() {
        return "StationDTO{"
                + "stationId='" + stationId + '\''
                + ", name='" + name + '\''
                + ", address='" + address + '\''
                + ", latitude=" + latitude
                + ", longitude=" + longitude
                + ", serviceHours='" + serviceHours + '\''
                + ", status='" + status + '\''
                + ", connectorSummary='" + connectorSummary + '\''
                + ", connectors=" + connectors
                + ", createdAt=" + createdAt
                + ", updatedAt=" + updatedAt
                + '}';
    }

}
