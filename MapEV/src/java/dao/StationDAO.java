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
    
    public List<StationDTO> searchStations(String searchText, String location, String connectorType, 
                                         String status, String chargingSpeed, Double minPrice, Double maxPrice) throws Exception {
        List<StationDTO> stations = new ArrayList<>();
        
        StringBuilder sql = new StringBuilder(
            "SELECT DISTINCT s.StationId, s.StationName AS Name, s.Address, s.Latitude, s.Longitude, s.ServiceHours, s.Status " +
            "FROM ChargingStations s " +
            "LEFT JOIN ChargingPoles p ON s.StationId = p.StationId " +
            "LEFT JOIN Connectors c ON p.PoleId = c.PoleId " +
            "WHERE s.Status = 'Active'"
        );
        
        List<Object> params = new ArrayList<>();
        
        // Search by name or address
        if (searchText != null && !searchText.trim().isEmpty()) {
            sql.append(" AND (s.StationName LIKE ? OR s.Address LIKE ?)");
            String searchPattern = "%" + searchText.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }
        
        // Filter by connector type
        if (connectorType != null && !connectorType.trim().isEmpty() && !connectorType.equals("all")) {
            sql.append(" AND c.ChargingType = ? AND c.ConnectorId IS NOT NULL");
            params.add(connectorType);
        }
        
        // Filter by connector status
        if (status != null && !status.trim().isEmpty() && !status.equals("all")) {
            if (status.equalsIgnoreCase("available")) {
                sql.append(" AND c.Status IN ('Available') AND c.ConnectorId IS NOT NULL");
            } else if (status.equalsIgnoreCase("charging")) {
                sql.append(" AND c.Status IN ('Inuse','Charging') AND c.ConnectorId IS NOT NULL");
            } else if (status.equalsIgnoreCase("outoforder")) {
                sql.append(" AND c.Status IN ('Unavailable','OutOfOrder','Maintenance') AND c.ConnectorId IS NOT NULL");
            }
        }
        
        // Filter by charging speed
        if (chargingSpeed != null && !chargingSpeed.trim().isEmpty() && !chargingSpeed.equals("all")) {
            if (chargingSpeed.equalsIgnoreCase("slow")) {
                sql.append(" AND c.MaxPowerKW <= 11 AND c.ConnectorId IS NOT NULL");
            } else if (chargingSpeed.equalsIgnoreCase("medium")) {
                sql.append(" AND c.MaxPowerKW BETWEEN 12 AND 49 AND c.ConnectorId IS NOT NULL");
            } else if (chargingSpeed.equalsIgnoreCase("fast")) {
                sql.append(" AND c.MaxPowerKW BETWEEN 50 AND 99 AND c.ConnectorId IS NOT NULL");
            } else if (chargingSpeed.equalsIgnoreCase("ultrafast")) {
                sql.append(" AND c.MaxPowerKW >= 100 AND c.ConnectorId IS NOT NULL");
            }
        }
        
        // Filter by price range
        if (minPrice != null) {
            sql.append(" AND c.BasePricePerKWH >= ? AND c.ConnectorId IS NOT NULL");
            params.add(minPrice);
        }
        if (maxPrice != null) {
            sql.append(" AND c.BasePricePerKWH <= ? AND c.ConnectorId IS NOT NULL");
            params.add(maxPrice);
        }
        
    sql.append(" ORDER BY s.StationName");
        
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
            .filter(cn -> "Charging".equalsIgnoreCase(cn.getStatus()) || "Inuse".equalsIgnoreCase(cn.getStatus()))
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
    
    public String getStationIdByName(String stationName) throws Exception {
        String sql = "SELECT StationId FROM ChargingStations WHERE StationName = ?";
        String stationId = null;
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setNString(1, stationName); // Dùng setNString cho NVARCHAR
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stationId = rs.getString("StationId");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new Exception("Lỗi khi tra cứu ID trạm sạc: " + e.getMessage());
        }
        return stationId;
    }
}