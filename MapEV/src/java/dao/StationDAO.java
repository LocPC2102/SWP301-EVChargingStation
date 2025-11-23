package dao;

import dto.StationDTO;
import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import utils.DBUtils;

public class StationDAO {

    private ConnectorDAO connectorDao = new ConnectorDAO();

    public List<StationDTO> getAllStations() throws Exception {
        return searchStations(null, null, null, null, null, null, null);
    }

    public List<StationDTO> searchStations(String searchText, String location, String connectorType,
            String stationStatusFilter, // Renamed for clarity
            String chargingSpeed, Double minPrice, Double maxPrice) throws Exception {
        List<StationDTO> stations = new ArrayList<>();

        // ✅ THÊM BookingFee vào SELECT
        StringBuilder sql = new StringBuilder(
                "SELECT DISTINCT s.StationId, s.StationName AS Name, s.Address, s.Latitude, s.Longitude, "
                + "s.ServiceHours, s.Status, s.BookingFee "
                + "FROM ChargingStations s "
                + "LEFT JOIN ChargingPoles p ON s.StationId = p.StationId "
                + "LEFT JOIN Connectors c ON p.PoleId = c.PoleId "
                + "WHERE 1=1 "
                + "AND s.Status IN ('Active', 'Inactive', 'Maintenance') AND s.Status != 'Deleted' "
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
                System.out.println("[DEBUG] StationDAO  Station: - StationDAO.java:126" + station.getName() + ", BookingFee: " + bookingfee);
                station.setConnectorSummary(summary);

                stations.add(station);
            }
        } catch (SQLException e) {
            System.err.println("Error in searchStations: - StationDAO.java:132" + e.getMessage());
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

    public String getStationNameById(String stationId) throws SQLException, Exception {
        String sql = "SELECT StationName FROM ChargingStations WHERE StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getString("StationName");
            }
        }

        return "Unknown Station";
    }

    public Map<String, Integer> getStationStatistics() throws Exception {
        Map<String, Integer> stats = new HashMap<>();

        // Initialize default values
        stats.put("totalStations", 0);
        stats.put("activeStations", 0);
        stats.put("inactiveStations", 0); // Includes Inactive and Maintenance

        // SQL to calculate counts
        // SQL to calculate counts - EXCLUDE DELETED STATIONS
        String sql = "SELECT "
                + "    COUNT(*) AS TotalCount, "
                + "    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveCount, "
                + "    SUM(CASE WHEN Status IN ('Inactive', 'Maintenance') THEN 1 ELSE 0 END) AS InactiveCount "
                + "FROM ChargingStations "
                + "WHERE Status != 'Deleted'";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalStations", rs.getInt("TotalCount"));
                stats.put("activeStations", rs.getInt("ActiveCount"));
                stats.put("inactiveStations", rs.getInt("InactiveCount"));
            }
        } catch (SQLException e) {
            System.err.println("Error fetching station statistics: - StationDAO.java:200" + e.getMessage());
            e.printStackTrace();
            // Re-throw or handle as appropriate for your application
            throw new Exception("Error fetching station statistics: " + e.getMessage(), e);
        } catch (Exception e) { // Catch other potential errors like connection issues
            System.err.println("Error fetching station statistics: - StationDAO.java:205" + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error fetching station statistics: " + e.getMessage(), e);
        }

        return stats;
    }

    public Map<String, Object> getStationStatistics(String stationId, String fromDate, String toDate) throws SQLException {
        Map<String, Object> stats = new HashMap<>();

        // Initialize default values
        stats.put("totalRevenue", 0.0);
        stats.put("totalSessions", 0);
        stats.put("totalKWh", 0.0);

        String sql
                = "SELECT "
                + "    COUNT(cs.SessionId) AS TotalSessions, "
                + "    ISNULL(SUM(cs.EnergyDeliveredKWH), 0) AS TotalKWh, "
                + "    ISNULL(SUM(cs.TotalCost), 0) AS TotalRevenue "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND cs.Status = 'Completed'"; // Only count completed sessions
        // Add date filter if provided
        if (fromDate != null && toDate != null && !fromDate.isEmpty() && !toDate.isEmpty()) {
            sql += " AND CAST(cs.StartTime AS DATE) BETWEEN ? AND ? ";
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            ps.setString(1, stationId);

            if (fromDate != null && toDate != null && !fromDate.isEmpty() && !toDate.isEmpty()) {
                ps.setString(2, fromDate);
                ps.setString(3, toDate);
            }

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalSessions", rs.getInt("TotalSessions"));
                stats.put("totalKWh", rs.getDouble("TotalKWh"));
                stats.put("totalRevenue", rs.getDouble("TotalRevenue"));
            }

            System.out.println("[DAO] Station statistics for " + stationId + ": " + stats);

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getStationStatistics: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }

        return stats;
    }

    public Map<String, Object> getAllStationsStatistics(String fromDate, String toDate) throws SQLException {
        return getAllStationsStatistics(fromDate, toDate, false); // Default: exclude deleted
    }

    public Map<String, Object> getAllStationsStatistics(String fromDate, String toDate, boolean includeDeleted) throws SQLException {
        Map<String, Object> stats = new HashMap<>();

        // Initialize default values
        stats.put("totalRevenue", 0.0);
        stats.put("totalSessions", 0);
        stats.put("totalKWh", 0.0);

        String sql
                = "SELECT "
                + "    COUNT(cs.SessionId) AS TotalSessions, "
                + "    ISNULL(SUM(cs.EnergyDeliveredKWH), 0) AS TotalKWh, "
                + "    ISNULL(SUM(cs.TotalCost), 0) AS TotalRevenue "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId ";

        // Add station filter if needed
        if (!includeDeleted) {
            sql += "INNER JOIN ChargingStations s ON p.StationId = s.StationId "
                    + "WHERE cs.Status = 'Completed' AND s.Status != 'Deleted' ";
        } else {
            sql += "WHERE cs.Status = 'Completed' ";
        }

        // Add date filter if provided
        if (fromDate != null && toDate != null && !fromDate.isEmpty() && !toDate.isEmpty()) {
            sql += "AND cs.CreatedAt BETWEEN ? AND DATEADD(day, 1, ?) ";
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            if (fromDate != null && toDate != null && !fromDate.isEmpty() && !toDate.isEmpty()) {
                ps.setString(1, fromDate);
                ps.setString(2, toDate);
            }

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalSessions", rs.getInt("TotalSessions"));
                stats.put("totalKWh", rs.getDouble("TotalKWh"));
                stats.put("totalRevenue", rs.getDouble("TotalRevenue"));
            }

            System.out.println("[DAO] All stations statistics: " + stats);

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getAllStationsStatistics: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }

        return stats;
    }

    public boolean createStation(String stationName, String address, double latitude,
            double longitude, String serviceHours, String status) throws SQLException {

        String sql = "INSERT INTO ChargingStations (StationName, Address, Latitude, Longitude, ServiceHours, Status) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationName);
            ps.setString(2, address);
            ps.setDouble(3, latitude);
            ps.setDouble(4, longitude);
            ps.setString(5, serviceHours);
            ps.setString(6, status);

            int rows = ps.executeUpdate();
            System.out.println("[DAO] Created station: - StationDAO.java:229" + stationName + ", rows affected: " + rows);

            return rows > 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] createStation: - StationDAO.java:234" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public StationDTO getStationById(String stationId) throws SQLException {
        String sql = "SELECT StationId, StationName, Address, Latitude, Longitude, ServiceHours, Status, CreatedAt, UpdatedAt "
                + "FROM ChargingStations WHERE StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                StationDTO station = new StationDTO();
                station.setStationId(rs.getString("StationId"));
                station.setName(rs.getString("StationName"));
                station.setAddress(rs.getString("Address"));
                station.setLatitude(rs.getDouble("Latitude"));
                station.setLongitude(rs.getDouble("Longitude"));
                station.setServiceHours(rs.getString("ServiceHours"));
                station.setStatus(rs.getString("Status"));
                station.setCreatedAt(rs.getTimestamp("CreatedAt"));
                station.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

                return station;
            }

            return null;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getStationById: - StationDAO.java:270" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public Map<String, Object> getStationWithPolesAndConnectors(String stationId) throws SQLException {
        Map<String, Object> result = new HashMap<>();

        // 1. Get station basic info with BookingFee
        StationDTO station = getStationByIdWithBookingFee(stationId); // ✅ CHANGE

        if (station == null) {
            throw new SQLException("Station not found: " + stationId);
        }

        result.put("stationId", station.getStationId());
        result.put("stationName", station.getName());
        result.put("address", station.getAddress());
        result.put("latitude", station.getLatitude());
        result.put("longitude", station.getLongitude());
        result.put("serviceHours", station.getServiceHours());
        result.put("status", station.getStatus());
        result.put("bookingFee", station.getBookingFee()); // ✅ ADD

        // 2. Get poles and connectors
        List<Map<String, Object>> poles = getPolesWithConnectors(stationId);
        result.put("poles", poles);

        return result;
    }

    private List<Map<String, Object>> getPolesWithConnectors(String stationId) throws SQLException {
        List<Map<String, Object>> poles = new ArrayList<>();

        String sql = "SELECT p.PoleId, p.PoleName, p.Status as PoleStatus, "
                + "c.ConnectorId, c.ChargingType, c.ChargingLevel, c.MaxPowerKW, "
                + "c.Position, c.Status as ConnectorStatus, c.BasePricePerKWH "
                + "FROM ChargingPoles p "
                + "LEFT JOIN Connectors c ON p.PoleId = c.PoleId "
                + "AND c.Status != 'Deleted' "
                + "WHERE p.StationId = ? AND p.Status != 'Deleted'"
                + "ORDER BY p.PoleName, c.Position";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            Map<String, Map<String, Object>> poleMap = new LinkedHashMap<>();

            while (rs.next()) {
                String poleId = rs.getString("PoleId");

                // Create pole if not exists
                if (!poleMap.containsKey(poleId)) {
                    Map<String, Object> pole = new HashMap<>();
                    pole.put("poleId", poleId);
                    pole.put("poleName", rs.getString("PoleName"));
                    pole.put("status", rs.getString("PoleStatus"));
                    pole.put("connectors", new ArrayList<Map<String, Object>>());
                    poleMap.put(poleId, pole);
                }

                // Add connector if exists
                String connectorId = rs.getString("ConnectorId");
                if (connectorId != null) {
                    Map<String, Object> connector = new HashMap<>();
                    connector.put("connectorId", connectorId);
                    connector.put("type", rs.getString("ChargingType"));
                    connector.put("level", rs.getString("ChargingLevel"));
                    connector.put("power", rs.getDouble("MaxPowerKW"));
                    connector.put("position", rs.getString("Position"));
                    connector.put("status", rs.getString("ConnectorStatus"));
                    connector.put("price", rs.getDouble("BasePricePerKWH"));

                    @SuppressWarnings("unchecked")
                    List<Map<String, Object>> connectors = (List<Map<String, Object>>) poleMap.get(poleId).get("connectors");
                    connectors.add(connector);
                }
            }

            poles.addAll(poleMap.values());

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getPolesWithConnectors: - StationDAO.java:357" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }

        return poles;
    }

    public boolean updateStation(String stationId, String stationName, String address,
            double latitude, double longitude, String serviceHours, String status) throws SQLException {

        String sql = "UPDATE ChargingStations SET "
                + "StationName = ?, Address = ?, Latitude = ?, Longitude = ?, "
                + "ServiceHours = ?, Status = ?, UpdatedAt = CURRENT_TIMESTAMP "
                + "WHERE StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationName);
            ps.setString(2, address);
            ps.setDouble(3, latitude);
            ps.setDouble(4, longitude);
            ps.setString(5, serviceHours);
            ps.setString(6, status);
            ps.setString(7, stationId);

            int rows = ps.executeUpdate();
            System.out.println("[DAO] Updated station: - StationDAO.java:387" + stationId + ", rows affected: " + rows);

            return rows > 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] updateStation: - StationDAO.java:392" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public boolean deleteStation(String stationId) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            String checkStatus = "SELECT Status FROM ChargingStations WHERE StationId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(checkStatus)) {
                ps.setString(1, stationId);
                ResultSet rs = ps.executeQuery();

                if (!rs.next()) {
                    throw new SQLException("Station not found: " + stationId);
                }

                String currentStatus = rs.getString("Status");
                if (!"Inactive".equals(currentStatus)) {
                    throw new SQLException("Cannot delete station. Please set status to 'Inactive' first. Current status: " + currentStatus);
                }
            }

            String updateStation = "UPDATE ChargingStations SET Status = 'Deleted', UpdatedAt = CURRENT_TIMESTAMP WHERE StationId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updateStation)) {
                ps.setString(1, stationId);
                int rows = ps.executeUpdate();
                if (rows == 0) {
                    throw new SQLException("Failed to delete station");
                }
            }

            String updatePoles = "UPDATE ChargingPoles SET Status = 'Deleted' WHERE StationId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updatePoles)) {
                ps.setString(1, stationId);
                int poleRows = ps.executeUpdate();
                System.out.println("[DAO] Soft deleted " + poleRows + " poles");
            }

            String updateConnectors
                    = "UPDATE Connectors SET Status = 'Deleted' "
                    + "WHERE PoleId IN (SELECT PoleId FROM ChargingPoles WHERE StationId = ?)";
            try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                ps.setString(1, stationId);
                int connRows = ps.executeUpdate();
                System.out.println("[DAO] Soft deleted " + connRows + " connectors");
            }

            conn.commit();
            System.out.println("[DAO] Soft deleted station (cascade): " + stationId);
            return true;

        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                    System.out.println("[DAO] Transaction rolled back");
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            System.out.println("[DAO ERROR] deleteStation: " + e.getMessage());
            throw new SQLException(e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public boolean updateStationStatus(String stationId, String status) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            // 1. Update Station Status
            String updateStation = "UPDATE ChargingStations SET Status = ?, UpdatedAt = CURRENT_TIMESTAMP WHERE StationId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updateStation)) {
                ps.setString(1, status);
                ps.setString(2, stationId);
                int rows = ps.executeUpdate();
                if (rows == 0) {
                    throw new SQLException("Station not found: " + stationId);
                }
            }

            // 2. CASCADE BASED ON STATUS
            if ("Inactive".equals(status) || "Maintenance".equals(status)) {
                // ========== SHUTDOWN MODE ==========

                // 2a. Update all Poles
                String updatePoles = "UPDATE ChargingPoles SET Status = ? WHERE StationId = ? AND Status != 'Deleted'";
                try ( PreparedStatement ps = conn.prepareStatement(updatePoles)) {
                    ps.setString(1, status);
                    ps.setString(2, stationId);
                    int poleRows = ps.executeUpdate();
                    System.out.println("[DAO] Cascaded to - StationDAO.java:504" + poleRows + " poles");
                }

                // 2b. Update all Connectors (INCLUDING active ones)
                String connectorStatus = "Maintenance".equals(status) ? "Maintenance" : "Unavailable";
                String updateConnectors
                        = "UPDATE Connectors SET Status = ? "
                        + "WHERE PoleId IN (SELECT PoleId FROM ChargingPoles WHERE StationId = ?) AND Status != 'Deleted'";

                try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                    ps.setString(1, connectorStatus);
                    ps.setString(2, stationId);
                    int connRows = ps.executeUpdate();
                    System.out.println("[DAO] Forced - StationDAO.java:517" + connRows + " connectors to " + connectorStatus);
                }

            } else if ("Active".equals(status)) {
                // ========== RESTORE MODE ==========

                // 2a. Restore Poles to Active
                String restorePoles
                        = "UPDATE ChargingPoles SET Status = 'Active' "
                        + "WHERE StationId = ? "
                        + "AND Status IN ('Inactive', 'Unavailable', 'Maintenance')";

                try ( PreparedStatement ps = conn.prepareStatement(restorePoles)) {
                    ps.setString(1, stationId);
                    int poleRows = ps.executeUpdate();
                    System.out.println("[DAO] Restored - StationDAO.java:532" + poleRows + " poles to Active");
                }

                // ✅ 2b. RESTORE CONNECTORS - CHỈ NHỮNG CÁI THỰC SỰ RẢNH
                String restoreConnectors
                        = "UPDATE Connectors SET Status = 'Available' "
                        + "WHERE PoleId IN (SELECT PoleId FROM ChargingPoles WHERE StationId = ?) "
                        + "AND Status IN ('Unavailable', 'Maintenance') "
                        + // ✅ THÊM: Kiểm tra KHÔNG có session/booking đang active
                        "AND ConnectorId NOT IN ("
                        + "    SELECT DISTINCT ConnectorId FROM ChargingSessions "
                        + "    WHERE Status = 'Active' AND EndTime IS NULL "
                        + "    UNION "
                        + "    SELECT DISTINCT ConnectorId FROM Bookings "
                        + "    WHERE Status IN ('Pending', 'Active') AND EndTime > GETDATE()"
                        + ")";

                try ( PreparedStatement ps = conn.prepareStatement(restoreConnectors)) {
                    ps.setString(1, stationId);
                    int connRows = ps.executeUpdate();
                    System.out.println("[DAO] Restored - StationDAO.java:552" + connRows + " connectors to Available (verified not in use)");
                }
            }

            conn.commit();
            System.out.println("[DAO] Station status updated with cascade: - StationDAO.java:557" + stationId + " -> " + status);
            return true;

        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                    System.out.println("[DAO] Transaction rolled back - StationDAO.java:564");
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            System.out.println("[DAO ERROR] updateStationStatus: - StationDAO.java:569" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public boolean updateStationWithBookingFee(String stationId, String stationName, String address,
            double latitude, double longitude, String serviceHours,
            String status, double bookingFee) throws SQLException {

        String sql = "UPDATE ChargingStations SET "
                + "StationName = ?, Address = ?, Latitude = ?, Longitude = ?, "
                + "ServiceHours = ?, Status = ?, BookingFee = ?, UpdatedAt = CURRENT_TIMESTAMP "
                + "WHERE StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationName);
            ps.setString(2, address);
            ps.setDouble(3, latitude);
            ps.setDouble(4, longitude);
            ps.setString(5, serviceHours);
            ps.setString(6, status);
            ps.setDouble(7, bookingFee);
            ps.setString(8, stationId);

            int rows = ps.executeUpdate();
            System.out.println("[DAO] Updated station with BookingFee: - StationDAO.java:605" + stationId + ", rows affected: " + rows);

            return rows > 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] updateStationWithBookingFee: - StationDAO.java:610" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public StationDTO getStationByIdWithBookingFee(String stationId) throws SQLException {
        String sql = "SELECT StationId, StationName, Address, Latitude, Longitude, ServiceHours, Status, BookingFee, CreatedAt, UpdatedAt "
                + "FROM ChargingStations WHERE StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                StationDTO station = new StationDTO();
                station.setStationId(rs.getString("StationId"));
                station.setName(rs.getString("StationName"));
                station.setAddress(rs.getString("Address"));
                station.setLatitude(rs.getDouble("Latitude"));
                station.setLongitude(rs.getDouble("Longitude"));
                station.setServiceHours(rs.getString("ServiceHours"));
                station.setStatus(rs.getString("Status"));
                station.setBookingFee(rs.getDouble("BookingFee"));
                station.setCreatedAt(rs.getTimestamp("CreatedAt"));
                station.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

                return station;
            }

            return null;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getStationByIdWithBookingFee: - StationDAO.java:644" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }
}
