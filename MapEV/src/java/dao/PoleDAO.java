package dao;

import utils.DBUtils;
import java.sql.*;

public class PoleDAO {

    public String createPole(String stationId, String poleName, String status) throws SQLException {
        String sql = "INSERT INTO ChargingPoles (StationId, PoleName, Status) OUTPUT INSERTED.PoleId VALUES (?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ps.setString(2, poleName);
            ps.setString(3, status);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String poleId = rs.getString(1);
                System.out.println("[DAO] Created pole: " + poleId + " - " + poleName);
                return poleId;
            }

            return null;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] createPole: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    /**
     * Update pole status AND cascade to connectors
     */
    public boolean updatePoleStatus(String poleId, String status) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false); // Start transaction

            // 1. Update Pole Status
            String updatePole = "UPDATE ChargingPoles SET Status = ? WHERE PoleId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(updatePole)) {
                ps.setString(1, status);
                ps.setString(2, poleId);
                int rows = ps.executeUpdate();

                if (rows == 0) {
                    throw new SQLException("Pole not found: " + poleId);
                }
            }

            // 2. CASCADE: Update Connectors if Pole is Inactive/Maintenance
            if ("Inactive".equals(status)){
                String updateConnectors = "UPDATE Connectors SET Status = 'Unavailable' WHERE PoleId = ?";
                try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                    ps.setString(1, poleId);
                    int connRows = ps.executeUpdate();
                    System.out.println("[DAO] Cascaded to " + connRows + " connectors");
                }
            }else if ("Maintenance".equals(status)) {
                String updateConnectors = "UPDATE Connectors SET Status = 'Maintenance' WHERE PoleId = ?";
                try ( PreparedStatement ps = conn.prepareStatement(updateConnectors)) {
                    ps.setString(1, poleId);
                    int connRows = ps.executeUpdate();
                    System.out.println("[DAO] Cascaded to " + connRows + " connectors");
                }
            }
            // 3. If Pole back to Active, restore connectors to Available (optional)
            else if ("Active".equals(status)) {
                String restoreConnectors
                        = "UPDATE Connectors SET Status = 'Available' "
                        + "WHERE PoleId = ? AND (Status = 'Unavailable' OR Status = 'Maintenance')";
                try ( PreparedStatement ps = conn.prepareStatement(restoreConnectors)) {
                    ps.setString(1, poleId);
                    int connRows = ps.executeUpdate();
                    System.out.println("[DAO] Restored " + connRows + " connectors to Available");
                }
            }

            conn.commit();
            System.out.println("[DAO] Pole status updated with cascade: " + poleId + " -> " + status);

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
            System.out.println("[DAO ERROR] updatePoleStatus: " + e.getMessage());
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

    /**
     * Delete pole (and its connectors)
     */
    public boolean deletePole(String poleId) throws SQLException {
        String deleteConnectors = "DELETE FROM Connectors WHERE PoleId = ?";
        String deletePole = "DELETE FROM ChargingPoles WHERE PoleId = ?";

        Connection conn = null;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            // 1. Delete connectors first
            try ( PreparedStatement ps = conn.prepareStatement(deleteConnectors)) {
                ps.setString(1, poleId);
                ps.executeUpdate();
            }

            // 2. Delete pole
            try ( PreparedStatement ps = conn.prepareStatement(deletePole)) {
                ps.setString(1, poleId);
                int rows = ps.executeUpdate();

                conn.commit();
                System.out.println("[DAO] Deleted pole: " + poleId);

                return rows > 0;
            }

        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            System.out.println("[DAO ERROR] deletePole: " + e.getMessage());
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

    /**
     * Get poles by station ID
     */
    public int countPolesByStation(String stationId) throws SQLException {
        String sql = "SELECT COUNT(*) as total FROM ChargingPoles WHERE StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

            return 0;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] countPolesByStation: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }
}
