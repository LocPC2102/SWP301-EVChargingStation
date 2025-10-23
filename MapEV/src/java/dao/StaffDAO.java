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
        // SỬA SQL: Thêm s.Notes
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes " // <-- Thêm s.Notes
                   + "FROM dbo.Staff s "
                   + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                   + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId";
        
        List<StaffDTO> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                sd.setStationName(rs.getNString("StationName"));

                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) sd.setCashHandledToday(cash);
                
                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                sd.setNotes(rs.getNString("Notes")); // <-- THÊM DÒNG NÀY
                list.add(sd);
            }
            return list;
        }
    }

public StaffDTO getByStaffId(String staffId) throws Exception {
    String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, s.Notes, " +
                 "u.FullName, cs.StationName " +
                 "FROM Staff s " +
                 "INNER JOIN Users u ON s.UserId = u.UserId " +
                 "LEFT JOIN ChargingStations cs ON s.StationId = cs.StationId " +
                 "WHERE s.StaffId = ?";
    
    try (Connection conn = DBUtils.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, staffId);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            StaffDTO staff = new StaffDTO();
            staff.setStaffId(rs.getString("StaffId"));
            staff.setUserId(rs.getString("UserId"));
            staff.setStationId(rs.getString("StationId"));
            staff.setCashHandledToday(rs.getDouble("CashHandledToday"));
            staff.setStatus(rs.getString("Status"));
            staff.setNotes(rs.getString("Notes"));
            staff.setFullName(rs.getString("FullName"));
            staff.setStationName(rs.getString("StationName"));
            
            System.out.println("[DEBUG] Staff found: " + staff.getFullName() + 
                             " at station: " + staff.getStationName());
            return staff;
        }
        
        System.out.println("[WARN] No staff found with StaffId: " + staffId);
        return null;
    }
}

    public boolean updateStaff(String staffId, String stationId, String status, String notes) throws Exception {
        String sql = "UPDATE dbo.Staff SET StationId = ?, Status = ?, Notes = ?, UpdatedAt = GETDATE() WHERE StaffId = ?";
        
        try (Connection conn = DBUtils.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            
            if (stationId == null || stationId.trim().isEmpty()) {
                ps.setNull(1, Types.VARCHAR);
            } else {
                try {
                    java.util.UUID.fromString(stationId.trim());
                    ps.setString(1, stationId.trim());
                } catch (IllegalArgumentException ex) {
                    ps.setNull(1, Types.VARCHAR);
                }
            }
            
            ps.setString(2, status);
            
            if (notes == null || notes.trim().isEmpty()) {
                ps.setNull(3, Types.NVARCHAR); // Dùng NVARCHAR cho Notes
            } else {
                ps.setNString(3, notes.trim());
            }
            
            ps.setString(4, staffId);
            
            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteStaff(String staffId) throws Exception {
        String sql = "DELETE FROM dbo.Staff WHERE StaffId = ?";
        try (Connection conn = DBUtils.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            return ps.executeUpdate() > 0;
        }
    }
    public List<StaffDTO> getFilteredStaff(String status, String cashOption, String searchStaffName, String searchStationName) throws Exception {
        // Câu SQL cơ sở
        String baseSql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes "
                + "FROM dbo.Staff s "
                + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId ";

        // Sử dụng StringBuilder để xây dựng SQL động
        StringBuilder sql = new StringBuilder(baseSql);
        sql.append(" WHERE 1=1 "); // Mẹo để dễ dàng nối các điều kiện AND

        // Danh sách để giữ các tham số cho PreparedStatement
        List<Object> params = new ArrayList<>();

        // 1. Lọc theo Trạng thái (Status)
        if (status != null && !status.trim().isEmpty()) {
            sql.append(" AND s.Status = ? ");
            params.add(status.trim());
        }

        // 2. Lọc theo Tiền mặt (CashHandledToday)
        if (cashOption != null && !cashOption.trim().isEmpty()) {
            if ("hasCash".equals(cashOption)) {
                sql.append(" AND s.CashHandledToday > 0 ");
            } else if ("noCash".equals(cashOption)) {
                sql.append(" AND (s.CashHandledToday = 0 OR s.CashHandledToday IS NULL) ");
            }
        }

        // 3. Lọc theo Tên Nhân viên (FullName) - MỚI
        if (searchStaffName != null && !searchStaffName.trim().isEmpty()) {
            sql.append(" AND u.FullName LIKE ? ");
            params.add("%" + searchStaffName.trim() + "%");
        }
        
        // 4. Lọc theo Tên Trạm (StationName) - MỚI
        if (searchStationName != null && !searchStationName.trim().isEmpty()) {
            // Cần kiểm tra cs.StationName IS NOT NULL để tránh lỗi nếu staff chưa được gán trạm
            sql.append(" AND cs.StationName IS NOT NULL AND cs.StationName LIKE ? "); 
            params.add("%" + searchStationName.trim() + "%");
        }


        // Thêm sắp xếp nếu muốn, ví dụ: ORDER BY u.FullName
        sql.append(" ORDER BY u.FullName "); 

        // --- Thực thi truy vấn ---
        List<StaffDTO> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // Đặt các tham số vào PreparedStatement
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            System.out.println("Executing SQL (StaffDAO): " + ps.toString()); // Debugging

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                sd.setStationName(rs.getNString("StationName")); // Lấy StationName

                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) sd.setCashHandledToday(cash);
                
                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName")); // Lấy FullName
                sd.setNotes(rs.getNString("Notes")); // Lấy Notes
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
    String sql = "SELECT StaffId FROM Staff WHERE UserId = ?";
    
    try (Connection conn = DBUtils.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, userId);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            String staffId = rs.getString("StaffId");
            System.out.println("[DEBUG] Found StaffId: " + staffId + " for UserId: " + userId);
            return staffId;
        }
        
        System.out.println("[WARN] No staff found for UserId: " + userId);
        return null;
    }
}
    public Map<String, Object> getStaffStatistics() throws Exception {
        Map<String, Object> stats = new HashMap<>();
        
        // Khởi tạo giá trị mặc định
        stats.put("totalStaff", 0);
        stats.put("activeStaff", 0);
        stats.put("totalCashHandledToday", BigDecimal.ZERO); // Dùng BigDecimal cho tiền tệ
        stats.put("todayStaffAdded", 0);

        // Câu SQL tính toán các giá trị
        String sql = "SELECT "
                   + "    COUNT(*) AS TotalCount, "
                   + "    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveCount, "
                   + "    SUM(ISNULL(CashHandledToday, 0)) AS TotalCash, " // ISNULL để tránh lỗi nếu có giá trị NULL
                   + "    SUM(CASE WHEN CONVERT(date, CreatedAt) = CONVERT(date, GETDATE()) THEN 1 ELSE 0 END) AS TodayCount "
                   + "FROM Staff";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalStaff", rs.getInt("TotalCount"));
                stats.put("activeStaff", rs.getInt("ActiveCount"));
                // Lấy giá trị tiền tệ bằng getBigDecimal để đảm bảo độ chính xác
                stats.put("totalCashHandledToday", rs.getBigDecimal("TotalCash")); 
                stats.put("todayStaffAdded", rs.getInt("TodayCount"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching staff statistics: " + e.getMessage(), e);
        } catch (Exception e) { // Bắt các lỗi khác (ví dụ: kết nối)
             e.printStackTrace();
             throw new Exception("Error fetching staff statistics: " + e.getMessage(), e);
        }
        
        return stats;
    }
}