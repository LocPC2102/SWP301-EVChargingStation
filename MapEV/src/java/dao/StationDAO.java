package dao;

import dto.StationDTO;
import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class StationDAO {
    private ConnectorDAO connectorDao = new ConnectorDAO();

    public List<StationDTO> getAllStations() throws Exception {
        return searchStations(null, null, null, null, null, null, null);
    }
    
    public StationDTO getStationById(String stationId) throws Exception {
        String sql = "SELECT StationId, Name, Address, Latitude, Longitude, ServiceHours, Status " +
                    "FROM ChargingStations WHERE StationId = ?";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                String name = rs.getString("Name");
                String address = rs.getString("Address");
                double latitude = rs.getDouble("Latitude");
                double longitude = rs.getDouble("Longitude");
                String serviceHours = rs.getString("ServiceHours");
                String stationStatus = rs.getString("Status");

                // Get connectors for this station
                List<ConnectorDTO> connectors = connectorDao.getConnectorsByStation(stationId);

                // Calculate connector summary
                long chargingCount = connectors.stream()
                        .filter(c -> "Charging".equalsIgnoreCase(c.getStatus()))
                        .count();
                long availableCount = connectors.stream()
                        .filter(c -> "Available".equalsIgnoreCase(c.getStatus()))
                        .count();

                String summary = chargingCount + "/" + connectors.size();

                StationDTO station = new StationDTO(
                        stationId, name, address, latitude, longitude, serviceHours, connectors
                );
                station.setStatus(stationStatus);
                station.setConnectorSummary(summary);

                return station;
            }
        }
        return null; // Station not found
    }
    
    public List<StationDTO> searchStations(String searchText, String location, String connectorType, 
                                         String status, String chargingSpeed, Double minPrice, Double maxPrice) throws Exception {
        List<StationDTO> stations = new ArrayList<>();
        
        StringBuilder sql = new StringBuilder(
            "SELECT DISTINCT s.StationId, s.Name, s.Address, s.Latitude, s.Longitude, s.ServiceHours, s.Status " +
            "FROM ChargingStations s " +
            "INNER JOIN ChargingPoles p ON s.StationId = p.StationId " +
            "INNER JOIN Connectors c ON p.PoleId = c.PoleId " +
            "WHERE s.Status = 'Active'"
        );
        
        List<Object> params = new ArrayList<>();
        
        // Search by name or address
        if (searchText != null && !searchText.trim().isEmpty()) {
            sql.append(" AND (s.Name LIKE ? OR s.Address LIKE ?)");
            String searchPattern = "%" + searchText.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        // Filter by connector type
        if (connectorType != null && !connectorType.trim().isEmpty() && !connectorType.equals("all")) {
            sql.append(" AND c.ChargingType = ?");
            params.add(connectorType);
        }
        
        // Filter by connector status
        if (status != null && !status.trim().isEmpty() && !status.equals("all")) {
            if (status.equals("available")) {
                sql.append(" AND c.Status = 'Available'");
            } else if (status.equals("charging")) {
                sql.append(" AND c.Status = 'Charging'");
            } else if (status.equals("outoforder")) {
                sql.append(" AND c.Status = 'OutOfOrder'");
            }
        }
        
        // Filter by charging speed
        if (chargingSpeed != null && !chargingSpeed.trim().isEmpty() && !chargingSpeed.equals("all")) {
            if (chargingSpeed.equals("slow")) {
                sql.append(" AND JSON_VALUE(c.ChargingCapabilities, '$.maxPowerKW') <= 11");
            } else if (chargingSpeed.equals("medium")) {
                sql.append(" AND JSON_VALUE(c.ChargingCapabilities, '$.maxPowerKW') BETWEEN 12 AND 49");
            } else if (chargingSpeed.equals("fast")) {
                sql.append(" AND JSON_VALUE(c.ChargingCapabilities, '$.maxPowerKW') BETWEEN 50 AND 99");
            } else if (chargingSpeed.equals("ultrafast")) {
                sql.append(" AND JSON_VALUE(c.ChargingCapabilities, '$.maxPowerKW') >= 100");
            }
        }
        
        // Filter by price range
        if (minPrice != null) {
            sql.append(" AND c.BasePricePerKWH >= ?");
            params.add(minPrice);
        }
        if (maxPrice != null) {
            sql.append(" AND c.BasePricePerKWH <= ?");
            params.add(maxPrice);
        }
        
        sql.append(" ORDER BY s.Name");
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String stationId = rs.getString("StationId");
                String name = rs.getString("Name");
                String address = rs.getString("Address");
                double latitude = rs.getDouble("Latitude");
                double longitude = rs.getDouble("Longitude");
                String serviceHours = rs.getString("ServiceHours");
                String stationStatus = rs.getString("Status");

                List<ConnectorDTO> connectors = connectorDao.getConnectorsByStation(stationId);

                long chargingCount = connectors.stream()
                        .filter(c -> "Charging".equalsIgnoreCase(c.getStatus()))
                        .count();
                long availableCount = connectors.stream()
                        .filter(c -> "Available".equalsIgnoreCase(c.getStatus()))
                        .count();

                String summary = chargingCount + "/" + connectors.size();

                StationDTO station = new StationDTO(
                        stationId, name, address, latitude, longitude, serviceHours, connectors
                );
                station.setStatus(stationStatus);
                station.setConnectorSummary(summary);

                stations.add(station);
            }
        }
        return stations;
    }
}