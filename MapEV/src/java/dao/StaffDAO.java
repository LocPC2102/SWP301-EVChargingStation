package dao;

import dto.StaffDTO;
import utils.DBUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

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
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.CashHandledToday, s.Status, u.FullName, cs.StationName, s.Notes " // <-- Thêm s.Notes
                   + "FROM dbo.Staff s "
                   + "LEFT JOIN dbo.Users u ON s.UserId = u.UserId "
                   + "LEFT JOIN dbo.ChargingStations cs ON s.StationId = cs.StationId "
                   + "WHERE s.StaffId = ?";
                   
        try (Connection conn = DBUtils.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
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
                return sd;
            }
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
    public List<StaffDTO> getFilteredStaff(String status, String cashOption, String searchName) throws Exception {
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
                // Lọc những người có CashHandledToday > 0
                sql.append(" AND s.CashHandledToday > 0 ");
            } else if ("noCash".equals(cashOption)) {
                // Lọc những người có CashHandledToday là 0 hoặc NULL
                sql.append(" AND (s.CashHandledToday = 0 OR s.CashHandledToday IS NULL) ");
            }
        }

        // 3. Lọc theo Tên (FullName)
        if (searchName != null && !searchName.trim().isEmpty()) {
            // Sử dụng LIKE để tìm kiếm gần đúng
            sql.append(" AND u.FullName LIKE ? ");
            params.add("%" + searchName.trim() + "%");
        }

        // --- Thực thi truy vấn ---
        List<StaffDTO> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // Đặt các tham số vào PreparedStatement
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
                if (!rs.wasNull()) sd.setCashHandledToday(cash);
                
                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                sd.setNotes(rs.getNString("Notes"));
                list.add(sd);
            }
            return list;
        }
    }
    public String getStaffIdByUserId(String userId) throws Exception {
        String sql = "SELECT StaffId FROM dbo.Staff WHERE UserId = ?";
        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("StaffId");
                }
            }
            return null; // Không tìm thấy
        } catch (Exception e) {
            e.printStackTrace();
            throw new Exception("Lỗi khi tra cứu StaffId từ UserId: " + e.getMessage());
        }
    }
}