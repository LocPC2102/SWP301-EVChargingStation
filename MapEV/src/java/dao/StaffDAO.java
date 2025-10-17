package dao;

import dto.StaffDTO;
import dto.User;
import utils.DBUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class StaffDAO {


    public List<StaffDTO> getAllStaff() throws Exception {
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.Salary, s.CashHandledToday, s.Status, u.FullName "
                + "FROM dbo.Staff s LEFT JOIN dbo.Users u ON s.UserId = u.UserId";
        List<StaffDTO> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                double sal = rs.getDouble("Salary");
                if (!rs.wasNull()) sd.setSalary(sal);
                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) sd.setCashHandledToday(cash);
                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                list.add(sd);
            }
            return list;
        }
    }

    public StaffDTO getByStaffId(String staffId) throws Exception {
        String sql = "SELECT s.StaffId, s.UserId, s.StationId, s.Salary, s.CashHandledToday, s.Status, u.FullName "
                + "FROM dbo.Staff s LEFT JOIN dbo.Users u ON s.UserId = u.UserId WHERE s.StaffId = ?";
        try (java.sql.Connection conn = DBUtils.getConnection(); java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            java.sql.ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                StaffDTO sd = new StaffDTO();
                sd.setStaffId(rs.getString("StaffId"));
                sd.setUserId(rs.getString("UserId"));
                sd.setStationId(rs.getString("StationId"));
                double sal = rs.getDouble("Salary");
                if (!rs.wasNull()) sd.setSalary(sal);
                double cash = rs.getDouble("CashHandledToday");
                if (!rs.wasNull()) sd.setCashHandledToday(cash);
                sd.setStatus(rs.getString("Status"));
                sd.setFullName(rs.getNString("FullName"));
                return sd;
            }
            return null;
        }
    }

    public boolean updateStaff(String staffId, String stationId, Double salary, String status) throws Exception {
        String sql = "UPDATE dbo.Staff SET StationId = ?, Salary = ?, Status = ?, UpdatedAt = GETDATE() WHERE StaffId = ?";
        try (java.sql.Connection conn = DBUtils.getConnection(); java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
            // Treat empty or invalid GUIDs as NULL to avoid SQLServer uniqueidentifier conversion errors
            if (stationId == null || stationId.trim().isEmpty()) {
                ps.setNull(1, java.sql.Types.VARCHAR);
            } else {
                try {
                    java.util.UUID.fromString(stationId.trim());
                    ps.setString(1, stationId.trim());
                } catch (IllegalArgumentException ex) {
                    // invalid GUID -> set NULL
                    ps.setNull(1, java.sql.Types.VARCHAR);
                }
            }
            if (salary == null) ps.setNull(2, java.sql.Types.DECIMAL); else ps.setDouble(2, salary);
            ps.setString(3, status);
            ps.setString(4, staffId);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteStaff(String staffId) throws Exception {
        String sql = "DELETE FROM dbo.Staff WHERE StaffId = ?";
        try (java.sql.Connection conn = DBUtils.getConnection(); java.sql.PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            return ps.executeUpdate() > 0;
        }
    }
}
