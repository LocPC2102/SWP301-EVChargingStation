package dao;

import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import utils.DBUtils;

public class ConnectorDAO {

    public List<ConnectorDTO> getConnectorsByStation(String stationId) throws Exception {
        List<ConnectorDTO> connectors = new ArrayList<>();

        // ✅ THÊM JOIN với ChargingSessions và Bookings
        String sql = "SELECT "
                + "c.ConnectorId, c.PoleId, p.PoleName, c.ChargingType, c.ChargingLevel, "
                + "c.MaxPowerKW, c.BasePricePerKWH, c.TypeDescription, "
                + "c.Position, c.Status, "
                + // ✅ Thông tin charging session
                "cs.StartTime as ChargingStartTime, "
                + // ✅ Thông tin booking
                "b.StartTime as BookingStartTime, b.EndTime as BookingEndTime "
                + "FROM Connectors c "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + // LEFT JOIN để lấy thông tin nếu có
                "LEFT JOIN ChargingSessions cs ON c.ConnectorId = cs.ConnectorId AND cs.Status = 'Active' "
                + "LEFT JOIN Bookings b ON c.ConnectorId = b.ConnectorId "
                + "    AND b.Status IN ('Active', 'Booking') "
                + "    AND b.EndTime > GETDATE() "
                + "WHERE p.StationId = ? "
                + "AND c.Status != 'Deleted' "
                + "AND p.Status != 'Deleted' "
                + "ORDER BY p.PoleName, c.Position";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ConnectorDTO connector = new ConnectorDTO();
                connector.setConnectorId(rs.getString("ConnectorId"));
                connector.setPoleId(rs.getString("PoleId"));
                connector.setPoleName(rs.getString("PoleName"));
                connector.setChargingType(rs.getString("ChargingType"));
                connector.setChargingLevel(rs.getString("ChargingLevel"));
                connector.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                connector.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                connector.setTypeDescription(rs.getString("TypeDescription"));
                connector.setPosition(rs.getString("Position"));
                connector.setStatus(rs.getString("Status"));

                // ✅ SET THỜI GIAN
                connector.setStartTime(rs.getTimestamp("ChargingStartTime"));
                connector.setBookingStartTime(rs.getTimestamp("BookingStartTime"));
                connector.setBookingEndTime(rs.getTimestamp("BookingEndTime"));

                connectors.add(connector);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connectors;
    }

    public String createConnector(String poleId, String chargingType, String chargingLevel,
            double maxPowerKW, String position, double basePricePerKWH,
            String typeDescription, String status) throws SQLException {

        String sql = "INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, Position, "
                + "BasePricePerKWH, TypeDescription, Status) "
                + "OUTPUT INSERTED.ConnectorId "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, poleId);
            ps.setString(2, chargingType);
            ps.setString(3, chargingLevel);
            ps.setDouble(4, maxPowerKW);
            ps.setString(5, position);
            ps.setDouble(6, basePricePerKWH);
            ps.setString(7, typeDescription);
            ps.setString(8, status);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String connectorId = rs.getString(1);
                System.out.println("[DAO] Created connector: " + connectorId + " - " + chargingType);
                return connectorId;
            }

            return null;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] createConnector: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public boolean updateConnectorPrice(String connectorId, double newPrice) throws SQLException {
        String sql = "UPDATE Connectors SET BasePricePerKWH = ? WHERE ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, newPrice);
            ps.setString(2, connectorId);
            int rows = ps.executeUpdate();
            System.out.println("[DAO] Updated connector price: " + connectorId + " -> " + newPrice);
            return rows > 0;
        } catch (Exception e) {
            System.out.println("[DAO ERROR] updateConnectorPrice: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public boolean updateConnectorStatus(String connectorId, String status) throws SQLException {
        String sql = "UPDATE Connectors SET Status = ? WHERE ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, connectorId);

            int rows = ps.executeUpdate();
            System.out.println("[DAO] Updated connector " + connectorId + " -> " + status);

            return rows > 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] updateConnectorStatus: " + e.getMessage());
            throw new SQLException(e);
        }
    }

    public boolean deleteConnector(String connectorId) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            String checkSql
                    = "SELECT c.Status, "
                    + "       (SELECT COUNT(*) FROM ChargingSessions WHERE ConnectorId = c.ConnectorId AND Status = 'Active') AS ActiveSessions, "
                    + "       (SELECT COUNT(*) FROM Bookings WHERE ConnectorId = c.ConnectorId AND Status IN ('Active', 'Pending') AND EndTime > GETDATE()) AS ActiveBookings "
                    + "FROM Connectors c WHERE c.ConnectorId = ?";

            try ( PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setString(1, connectorId);
                ResultSet rs = ps.executeQuery();

                if (!rs.next()) {
                    throw new SQLException("Connector not found: " + connectorId);
                }

                String currentStatus = rs.getString("Status");
                int activeSessions = rs.getInt("ActiveSessions");
                int activeBookings = rs.getInt("ActiveBookings");

                if (activeSessions > 0) {
                    throw new SQLException("Cannot delete connector. Active charging session found. Please stop charging first.");
                }

                if (activeBookings > 0) {
                    throw new SQLException("Cannot delete connector. Active booking found. Please cancel booking first.");
                }

                if ("Available".equals(currentStatus) || "Charging".equals(currentStatus) || "Booking".equals(currentStatus)) {
                    throw new SQLException("Cannot delete connector. Please set status to 'Unavailable' or 'Maintenance' first. Current status: " + currentStatus);
                }
            }

            String updateSql = "UPDATE Connectors SET Status = 'Deleted' WHERE ConnectorId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updateSql)) {
                ps.setString(1, connectorId);
                int rows = ps.executeUpdate();

                if (rows == 0) {
                    throw new SQLException("Failed to delete connector");
                }
            }

            conn.commit();
            System.out.println("[DAO] Soft deleted connector: " + connectorId);
            return true;

        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            System.out.println("[DAO ERROR] deleteConnector: " + e.getMessage());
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

    public Map<String, Object> getConnectorForEdit(String connectorId) throws SQLException {
        String sql = "SELECT ConnectorId, PoleId, ChargingType, ChargingLevel, MaxPowerKW, "
                + "BasePricePerKWH, Position, Status, TypeDescription "
                + "FROM Connectors WHERE ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, connectorId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Map<String, Object> data = new HashMap<>();
                data.put("connectorId", rs.getString("ConnectorId"));
                data.put("poleId", rs.getString("PoleId"));
                data.put("chargingType", rs.getString("ChargingType"));
                data.put("chargingLevel", rs.getString("ChargingLevel"));
                data.put("maxPowerKW", rs.getDouble("MaxPowerKW"));
                data.put("basePricePerKWH", rs.getDouble("BasePricePerKWH"));
                data.put("position", rs.getString("Position"));
                data.put("status", rs.getString("Status"));
                data.put("typeDescription", rs.getString("TypeDescription"));

                return data;
            }

            return null;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getConnectorForEdit: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    /**
     * Update connector with all fields
     */
    public boolean updateConnectorFull(String connectorId, String chargingType, String chargingLevel,
            double maxPowerKW, double basePricePerKWH, String position,
            String status, String typeDescription) throws SQLException {

        String sql = "UPDATE Connectors SET "
                + "ChargingType = ?, ChargingLevel = ?, MaxPowerKW = ?, "
                + "BasePricePerKWH = ?, Position = ?, Status = ?, TypeDescription = ? "
                + "WHERE ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, chargingType);
            ps.setString(2, chargingLevel);
            ps.setDouble(3, maxPowerKW);
            ps.setDouble(4, basePricePerKWH);
            ps.setString(5, position);
            ps.setString(6, status);
            ps.setString(7, typeDescription);
            ps.setString(8, connectorId);

            int rows = ps.executeUpdate();
            System.out.println("[DAO] Updated connector full: " + connectorId + ", rows: " + rows);

            return rows > 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] updateConnectorFull: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public int getConnectorCountByPole(String poleId) throws SQLException, Exception {
        String sql = "SELECT COUNT(*) AS total FROM Connectors "
                 + "WHERE PoleId = ? AND Status != 'Deleted'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, poleId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

            return 0;

        } catch (SQLException e) {
            System.out.println("[DAO ERROR] getConnectorCountByPole: " + e.getMessage());
            throw e;
        }
    }

    public boolean isPositionOccupied(String poleId, String position) throws SQLException, Exception {
        String sql = "SELECT COUNT(*) AS total FROM Connectors "
                + "WHERE PoleId = ? AND Position = ? AND Status != 'Deleted'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, poleId);
            ps.setString(2, position);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total") > 0;
            }

            return false;

        } catch (SQLException e) {
            System.out.println("[DAO ERROR] isPositionOccupied: " + e.getMessage());
            throw e;
        }
    }

    public Map<String, String> getConnectorInfo(String connectorId) throws SQLException, Exception {
        String sql = "SELECT c.ChargingType, cp.PoleName, cs.StationName "
                + "FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE c.ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, connectorId);
            ResultSet rs = ps.executeQuery();

            Map<String, String> info = new HashMap<>();
            if (rs.next()) {
                info.put("chargingType", rs.getString("ChargingType"));
                info.put("poleName", rs.getString("PoleName"));
                info.put("stationName", rs.getString("StationName"));
            }
            return info;
        }
    }

    public boolean forceUpdateConnectorStatus(String connectorId, String status) throws Exception {
        String sql = "UPDATE Connectors SET Status = ? WHERE ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, connectorId);

            int updated = ps.executeUpdate();

            if (updated > 0) {
                System.out.println("[DAO] Force updated connector " + connectorId + " → " + status);
                return true;
            }

            return false;

        } catch (SQLException e) {
            System.out.println("[DAO ERROR] forceUpdateConnectorStatus: " + e.getMessage());
            throw new Exception("Error forcing connector status update: " + e.getMessage());
        }
    }
}
