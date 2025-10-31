package dao;

import dto.StationDTO;
import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import utils.DBUtils;

public class StationDAO {

    private ConnectorDAO connectorDao = new ConnectorDAO();

    public List<StationDTO> getAllStations() throws Exception {
        return searchStations(null, null, null, null, null, null, null);
    }

    public List<StationDTO> searchStations(String searchText, String location, String connectorType,
            String stationStatusFilter, String chargingSpeed, Double minPrice, Double maxPrice) throws Exception {
        List<StationDTO> stations = new ArrayList<>();

        // ✅ THÊM BookingFee vào SELECT
        StringBuilder sql = new StringBuilder(
                "SELECT DISTINCT s.StationId, s.StationName AS Name, s.Address, s.Latitude, s.Longitude, "
                + "s.ServiceHours, s.Status, s.BookingFee "
                + "FROM ChargingStations s "
                + "LEFT JOIN ChargingPoles p ON s.StationId = p.StationId "
                + "LEFT JOIN Connectors c ON p.PoleId = c.PoleId "
                + "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();

        if (stationStatusFilter != null && !stationStatusFilter.trim().isEmpty() && !"all".equalsIgnoreCase(stationStatusFilter)) {
            sql.append(" AND s.Status = ?");
            params.add(stationStatusFilter.trim());
        }

        if (searchText != null && !searchText.trim().isEmpty()) {
            sql.append(" AND (s.StationName LIKE ? OR s.Address LIKE ?)");
            String searchPattern = "%" + searchText.trim() + "%";
            params.add(searchPattern);
            params.add(searchPattern);
        }

        if (connectorType != null && !connectorType.trim().isEmpty() && !connectorType.equals("all")) {
            sql.append(" AND c.ChargingType = ? AND c.ConnectorId IS NOT NULL");
            params.add(connectorType);
        }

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

        if (minPrice != null) {
            sql.append(" AND c.BasePricePerKWH >= ? AND c.ConnectorId IS NOT NULL");
            params.add(minPrice);
        }
        if (maxPrice != null) {
            sql.append(" AND c.BasePricePerKWH <= ? AND c.ConnectorId IS NOT NULL");
            params.add(maxPrice);
        }

        sql.append(" ORDER BY s.StationName");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String stationId = rs.getString("StationId");
                // Check if station already added (to avoid duplicates from connector joins)
                boolean alreadyAdded = false;
                for (StationDTO existing : stations) {
                    if (existing.getStationId().equals(stationId)) {
                        alreadyAdded = true;
                        break;
                    }
                }
                if (alreadyAdded) {
                    continue;
                }

                String name = rs.getString("Name");
                String address = rs.getString("Address");
                double latitude = rs.getDouble("Latitude");
                double longitude = rs.getDouble("Longitude");
                String serviceHours = rs.getString("ServiceHours");
                String stationStatus = rs.getString("Status"); // Station status
                Double bookingfee = rs.getDouble("BookingFee");
            

                // Fetch connectors separately for accuracy after filtering stations
                List<ConnectorDTO> connectors = connectorDao.getConnectorsByStation(stationId);

                long totalConnectors = 0;
                long availableConnectors = 0;
                if (connectors != null) {
                    totalConnectors = connectors.size();
                    availableConnectors = connectors.stream()
                            .filter(cn -> "Available".equalsIgnoreCase(cn.getStatus()))
                            .count();
                }

                String summary = availableConnectors + "/" + totalConnectors;

                StationDTO station = new StationDTO(
                        stationId, name, address, latitude, longitude, serviceHours, connectors
                );
                station.setStatus(stationStatus); // Set the station's status
                station.setBookingFee(bookingfee);
                System.out.println("[DEBUG] StationDAO - Station: " + station.getName() + ", BookingFee: " + bookingfee);
                station.setConnectorSummary(summary);

                stations.add(station);
            }
        } catch (SQLException e) {
            System.err.println("Error in searchStations: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error searching stations", e);
        }
        return stations;
    }

    public String getStationIdByName(String stationName) throws Exception {
        String sql = "SELECT StationId FROM ChargingStations WHERE StationName = ?";
        String stationId = null;

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setNString(1, stationName); // Dùng setNString cho NVARCHAR

            try ( ResultSet rs = ps.executeQuery()) {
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

    public Map<String, Integer> getStationStatistics() throws Exception {
        Map<String, Integer> stats = new HashMap<>();

        // Initialize default values
        stats.put("totalStations", 0);
        stats.put("activeStations", 0);
        stats.put("inactiveStations", 0); // Includes Inactive and Maintenance

        // SQL to calculate counts
        String sql = "SELECT "
                + "    COUNT(*) AS TotalCount, "
                + "    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveCount, "
                + "    SUM(CASE WHEN Status <> 'Active' THEN 1 ELSE 0 END) AS InactiveCount " // Count anything NOT Active
                + "FROM ChargingStations";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalStations", rs.getInt("TotalCount"));
                stats.put("activeStations", rs.getInt("ActiveCount"));
                stats.put("inactiveStations", rs.getInt("InactiveCount"));
            }
        } catch (SQLException e) {
            System.err.println("Error fetching station statistics: " + e.getMessage());
            e.printStackTrace();
            // Re-throw or handle as appropriate for your application
            throw new Exception("Error fetching station statistics: " + e.getMessage(), e);
        } catch (Exception e) { // Catch other potential errors like connection issues
            System.err.println("Error fetching station statistics: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error fetching station statistics: " + e.getMessage(), e);
        }

        return stats;
    }
}
