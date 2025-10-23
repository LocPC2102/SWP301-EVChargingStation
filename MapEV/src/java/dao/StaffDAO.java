package dao;

import dto.StaffDTO;
import java.math.BigDecimal;
import utils.DBUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class StaffDAO {

    public List<StaffDTO> getAllStaff() throws Exception {
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes, u.Email "
                + "FROM dbo.Staff s "
                + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId";

        List<StaffDTO> list = new ArrayList<>();
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                sd.setStationName(rs.getNString("StationName"));

                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) {
                    sd.setCashHandledToday(cash);
                }

                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                sd.setNotes(rs.getNString("Notes"));
                sd.setEmail(rs.getString("Email")); // Mapping Email here - CORRECT
                list.add(sd);
            }
            return list;
        } catch (Exception e) {
            System.err.println("Error in getAllStaff: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error getting all staff: " + e.getMessage(), e);
        }
    }

    // Corrected getByStaffId
    public StaffDTO getByStaffId(String staffId) throws Exception {
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes, u.Email "
                + "FROM dbo.Staff s "
                + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId "
                + "WHERE s.StaffId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                sd.setStationName(rs.getNString("StationName"));

                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) {
                    sd.setCashHandledToday(cash);
                }

                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                sd.setNotes(rs.getNString("Notes"));
                sd.setEmail(rs.getString("Email"));
                return sd;
            }
        } catch (Exception e) {
            System.err.println("Error in getByStaffId: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error getting staff by ID: " + e.getMessage(), e);
        }

        System.out.println("[WARN] No staff found with StaffId: " + staffId);
        return null;
    }

    public boolean updateStaff(String staffId, String stationId, String status, String notes) throws Exception {
        String sql = "UPDATE dbo.Staff SET StationId = ?, Status = ?, Notes = ?, UpdatedAt = GETDATE() WHERE StaffId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            if (stationId == null || stationId.trim().isEmpty() || stationId.equalsIgnoreCase("null")) { // Added "null" check
                ps.setNull(1, Types.VARCHAR);
            } else {
                try {
                    // Check if it's a valid UUID before setting
                    java.util.UUID.fromString(stationId.trim());
                    ps.setString(1, stationId.trim());
                } catch (IllegalArgumentException ex) {
                    System.err.println("Invalid StationId format provided for staff update: " + stationId);
                    ps.setNull(1, Types.VARCHAR); // Set to NULL if invalid format
                }
            }

            ps.setString(2, status);

            if (notes == null || notes.trim().isEmpty()) {
                ps.setNull(3, Types.NVARCHAR);
            } else {
                ps.setNString(3, notes.trim());
            }

            ps.setString(4, staffId);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error in updateStaff: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error updating staff: " + e.getMessage(), e);
        }
    }

    public boolean deleteStaff(String staffId) throws Exception {
        // This method should ideally be handled within a transaction,
        // likely deleting the associated User record first (if ON DELETE CASCADE is set)
        // or explicitly deleting the User record.
        // For now, just deleting the staff record.
        String sql = "DELETE FROM dbo.Staff WHERE StaffId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error in deleteStaff: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error deleting staff: " + e.getMessage(), e);
        }
    }

    // Corrected getFilteredStaff
    public List<StaffDTO> getFilteredStaff(String status, String cashOption, String searchStaffName, String searchStationName) throws Exception {
        String baseSql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes, u.Email " // Email included
                + "FROM dbo.Staff s "
                + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId ";

        StringBuilder sql = new StringBuilder(baseSql);
        sql.append(" WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (status != null && !status.trim().isEmpty()) {
            sql.append(" AND s.Status = ? ");
            params.add(status.trim());
        }

        if (cashOption != null && !cashOption.trim().isEmpty()) {
            if ("hasCash".equals(cashOption)) {
                sql.append(" AND s.CashHandledToday > 0 ");
            } else if ("noCash".equals(cashOption)) {
                sql.append(" AND (s.CashHandledToday = 0 OR s.CashHandledToday IS NULL) ");
            }
        }

        if (searchStaffName != null && !searchStaffName.trim().isEmpty()) {
            sql.append(" AND u.FullName LIKE ? ");
            params.add("%" + searchStaffName.trim() + "%");
        }

        if (searchStationName != null && !searchStationName.trim().isEmpty()) {
            sql.append(" AND cs.StationName IS NOT NULL AND cs.StationName LIKE ? ");
            params.add("%" + searchStationName.trim() + "%");
        }

        sql.append(" ORDER BY u.FullName ");

        List<StaffDTO> list = new ArrayList<>();
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            // System.out.println("Executing SQL (StaffDAO - Filtered): " + ps.toString()); // Uncomment for deep debugging if needed
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                sd.setStationName(rs.getNString("StationName"));

                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) {
                    sd.setCashHandledToday(cash);
                }

                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                sd.setNotes(rs.getNString("Notes"));
                sd.setEmail(rs.getString("Email")); // <-- *** FIXED: Added missing mapping ***
                list.add(sd);
            }
            return list;
        } catch (SQLException e) {
            System.err.println("StaffDAO Error in getFilteredStaff: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error retrieving filtered staff", e);
        }
    }

    public String getStaffIdByUserId(String userId) throws Exception {
        String sql = "SELECT StaffId FROM dbo.Staff WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String staffId = rs.getString("StaffId");
                System.out.println("[DEBUG] Found StaffId: " + staffId + " for UserId: " + userId);
                return staffId;
            }

            System.out.println("[WARN] No staff found for UserId: " + userId);
            return null;
        } catch (Exception e) {
            System.err.println("Error in getStaffIdByUserId: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error looking up StaffId from UserId: " + e.getMessage(), e);
        }
    }

    public Map<String, Object> getStaffStatistics() throws Exception {
        Map<String, Object> stats = new HashMap<>();

        stats.put("totalStaff", 0);
        stats.put("activeStaff", 0);
        stats.put("totalCashHandledToday", BigDecimal.ZERO);
        stats.put("todayStaffAdded", 0);

        String sql = "SELECT "
                + "    COUNT(*) AS TotalCount, "
                + "    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveCount, "
                + "    SUM(ISNULL(CashHandledToday, 0)) AS TotalCash, "
                + "    SUM(CASE WHEN CONVERT(date, CreatedAt) = CONVERT(date, GETDATE()) THEN 1 ELSE 0 END) AS TodayCount "
                + "FROM Staff";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalStaff", rs.getInt("TotalCount"));
                stats.put("activeStaff", rs.getInt("ActiveCount"));
                stats.put("totalCashHandledToday", rs.getBigDecimal("TotalCash"));
                stats.put("todayStaffAdded", rs.getInt("TodayCount"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching staff statistics: " + e.getMessage(), e);
        } catch (Exception e) {
            e.printStackTrace();
            throw new Exception("Error fetching staff statistics: " + e.getMessage(), e);
        }

        return stats;
    }
}
