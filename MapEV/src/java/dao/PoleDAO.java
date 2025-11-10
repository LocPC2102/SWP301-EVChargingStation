package dao;

import utils.DBUtils;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

public class PoleDAO {

    public Map<String, String> getPoleInfo(String poleId) throws SQLException, Exception {
        String sql = "SELECT cp.PoleName, cs.StationName "
                + "FROM ChargingPoles cp "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE cp.PoleId = ? AND cp.Status != 'Deleted'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, poleId);
            ResultSet rs = ps.executeQuery();

            Map<String, String> info = new HashMap<>();
            if (rs.next()) {
                info.put("poleName", rs.getString("PoleName"));
                info.put("stationName", rs.getString("StationName"));
            }
            return info;
        }
    }

    public String createPole(String stationId, String poleName, String status) throws SQLException {
        String sql = "INSERT INTO ChargingPoles (StationId, PoleName, Status) OUTPUT INSERTED.PoleId VALUES (?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ps.setString(2, poleName);
            ps.setString(3, status);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String poleId = rs.getString(1);
                System.out.println("[DAO] Created pole: - PoleDAO.java:42" + poleId + " - " + poleName);
                return poleId;
            }

            return null;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] createPole: - PoleDAO.java:49" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    public boolean updatePoleStatus(String poleId, String status) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            // 1. UPDATE POLE
            String updatePole = "UPDATE ChargingPoles SET Status = ? WHERE PoleId = ? AND Status != 'Deleted'";
            try ( PreparedStatement ps = conn.prepareStatement(updatePole)) {
                ps.setString(1, status);
                ps.setString(2, poleId);
                ps.executeUpdate();
            }

            // 2. CASCADE TO CONNECTORS
            if ("Inactive".equals(status) || "Maintenance".equals(status)) {
                String connectorStatus = "Maintenance".equals(status) ? "Maintenance" : "Unavailable";
                String updateConnectors = "UPDATE Connectors SET Status = ? WHERE PoleId = ? AND Status != 'Deleted'";
                try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                    ps.setString(1, connectorStatus);
                    ps.setString(2, poleId);
                    int rows = ps.executeUpdate();
                    System.out.println("[DAO] Set - PoleDAO.java:77" + rows + " connectors to " + connectorStatus);
                }

            } else if ("Active".equals(status)) {
                String updateConnectors
                        = "UPDATE Connectors SET Status = 'Available' "
                        + "WHERE PoleId = ? AND Status != 'Deleted'";
//                        + "AND Status NOT IN ('Charging', 'Booking')";

                try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                    ps.setString(1, poleId);
                    int rows = ps.executeUpdate();
                    System.out.println("[DAO] Restored - PoleDAO.java:89" + rows + " connectors to Available");
                }
            }

            conn.commit();
            return true;

        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
            }
            throw new SQLException(e);
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    /**
     * Delete pole (and its connectors)
     */
    public boolean deletePole(String poleId) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            String checkStatus = "SELECT Status FROM ChargingPoles WHERE PoleId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(checkStatus)) {
                ps.setString(1, poleId);
                ResultSet rs = ps.executeQuery();

                if (!rs.next()) {
                    throw new SQLException("Pole not found: " + poleId);
                }

                String currentStatus = rs.getString("Status");
                if (!"Inactive".equals(currentStatus)) {
                    throw new SQLException("Cannot delete pole. Please set status to 'Inactive' first. Current status: " + currentStatus);
                }
            }

            String updatePole = "UPDATE ChargingPoles SET Status = 'Deleted' WHERE PoleId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updatePole)) {
                ps.setString(1, poleId);
                int rows = ps.executeUpdate();
                if (rows == 0) {
                    throw new SQLException("Failed to delete pole");
                }
            }

            String updateConnectors = "UPDATE Connectors SET Status = 'Deleted' WHERE PoleId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                ps.setString(1, poleId);
                int connRows = ps.executeUpdate();
                System.out.println("[DAO] Soft deleted " + connRows + " connectors");
            }

            conn.commit();
            System.out.println("[DAO] Soft deleted pole (cascade): " + poleId);
            return true;

        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            System.out.println("[DAO ERROR] deletePole: " + e.getMessage());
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

    /**
     * Get poles by station ID
     */
    public int countPolesByStation(String stationId) throws SQLException {
        String sql = "SELECT COUNT(*) as total FROM ChargingPoles "
                 + "WHERE StationId = ? AND Status != 'Deleted'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

            return 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] countPolesByStation: - PoleDAO.java:179" + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }
}
