package dao;

import utils.DBUtils;
import java.sql.*;

public class PoleDAO {

    public String createPole(String stationId, String poleName, String status) throws SQLException {
        String sql = "INSERT INTO ChargingPoles (StationId, PoleName, Status) OUTPUT INSERTED.PoleId VALUES (?, ?, ?)";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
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
     * Update pole status
     */
    public boolean updatePoleStatus(String poleId, String status) throws SQLException {
        String sql = "UPDATE ChargingPoles SET Status = ? WHERE PoleId = ?";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setString(2, poleId);
            
            int rows = ps.executeUpdate();
            System.out.println("[DAO] Updated pole status: " + poleId + " -> " + status);
            
            return rows > 0;
            
        } catch (Exception e) {
            System.out.println("[DAO ERROR] updatePoleStatus: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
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
            try (PreparedStatement ps = conn.prepareStatement(deleteConnectors)) {
                ps.setString(1, poleId);
                ps.executeUpdate();
            }
            
            // 2. Delete pole
            try (PreparedStatement ps = conn.prepareStatement(deletePole)) {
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
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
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