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
    
    /**
     * Get staff information by UserId
     * @param userId the user ID to search for
     * @return StaffDTO object if found, null otherwise
     * @throws Exception if database error occurs
     */
    public StaffDTO getByUserId(String userId) throws Exception {
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes, u.Email "
                + "FROM dbo.Staff s "
                + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId "
                + "WHERE s.UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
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
            System.err.println("Error in getByUserId: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error getting staff by UserId: " + e.getMessage(), e);
        }

        System.out.println("[WARN] No staff found with UserId: " + userId);
        return null;
    }

    public boolean updateStaff(String staffId, String stationId, String status, String notes) throws Exception {
        String sql = "UPDATE dbo.Staff SET StationId = ?, Status = ?, Notes = ?, UpdatedAt = GETDATE() WHERE StaffId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            if (stationId == null || stationId.trim().isEmpty() || stationId.equalsIgnoreCase("null")) {
                ps.setNull(1, Types.VARCHAR);
            } else {
                try {
                    java.util.UUID.fromString(stationId.trim());
                    ps.setString(1, stationId.trim());
                } catch (IllegalArgumentException ex) {
                    System.err.println("Invalid StationId format provided for staff update: " + stationId);
                    ps.setNull(1, Types.VARCHAR); 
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

    // =========================================================================
    // THAY ĐỔI 1: CẬP NHẬT HÀM getFilteredStaff
    // Thêm 2 tham số: int limit, int offset
    // Thêm SQL: OFFSET ? ROWS FETCH NEXT ? ROWS ONLY (Cú pháp của SQL Server)
    // =========================================================================
    public List<StaffDTO> getFilteredStaff(String status, String cashOption, String searchStaffName, String searchStationName, int limit, int offset) throws Exception {
        String baseSql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes, u.Email "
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

        // Thêm logic phân trang
        sql.append(" ORDER BY u.FullName OFFSET ? ROWS FETCH NEXT ? ROWS ONLY ");
        params.add(offset);
        params.add(limit);

        List<StaffDTO> list = new ArrayList<>();
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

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
                sd.setEmail(rs.getString("Email"));
                list.add(sd);
            }
            return list;
        } catch (SQLException e) {
            System.err.println("StaffDAO Error in getFilteredStaff: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error retrieving filtered staff", e);
        }
    }

    // =========================================================================
    // THAY ĐỔI 2: THÊM HÀM MỚI getTotalStaffCount
    // Dùng để đếm tổng số nhân viên (đã lọc) cho việc tính toán số trang
    // =========================================================================
    public int getTotalStaffCount(String status, String cashOption, String searchStaffName, String searchStationName) throws Exception {
        // Câu SQL cơ sở để ĐẾM
        String baseSql = "SELECT COUNT(*) "
                + "FROM dbo.Staff s "
                + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId ";

        StringBuilder sql = new StringBuilder(baseSql);
        sql.append(" WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        // *** SAO CHÉP Y HỆT LOGIC LỌC (WHERE) TỪ HÀM getFilteredStaff ***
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
        // *** KẾT THÚC SAO CHÉP ***

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1); // Trả về tổng số lượng
                }
            }
        } catch (SQLException e) {
            System.err.println("StaffDAO Error in getTotalStaffCount: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error retrieving staff count", e);
        }
        return 0; // Trả về 0 nếu có lỗi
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