package dao;

import dto.Incident;
import utils.DBUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public class IncidentDAO {

    // ... (Phương thức createIncident, updateIncidentStatus, deleteIncident giữ nguyên) ...
    public String createIncident(Incident inc) throws Exception {
        String newId = inc.getIncidentId();
        if (newId == null || newId.trim().isEmpty()) {
            newId = UUID.randomUUID().toString();
        }

        String sql = "INSERT INTO Incidents (IncidentId, StationId, ConnectorId, PoleId, IncidentType, Description, Severity, Status, AssignedToUserId, StatusHistory, ReportedByStaffId, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            // Lấy StationId từ StaffId
            String stationId = getStationIdByStaffId(inc.getReportedByStaffId());

            ps.setString(1, newId);
            ps.setString(2, stationId); // Thêm StationId vào
            ps.setString(3, inc.getConnectorId());
            ps.setString(4, inc.getPoleId());
            ps.setString(5, inc.getIncidentType());
            ps.setNString(6, inc.getDescription());
            ps.setString(7, inc.getSeverity());
            ps.setString(8, inc.getStatus() == null ? "New" : inc.getStatus());
            if (inc.getAssignedToUserId() != null) {
                ps.setString(9, inc.getAssignedToUserId());
            } else {
                ps.setNull(9, Types.VARCHAR);
            }
            if (inc.getStatusHistory() != null) {
                ps.setNString(10, inc.getStatusHistory());
            } else {
                ps.setNull(10, Types.NVARCHAR);
            }
            ps.setString(11, inc.getReportedByStaffId());

            int r = ps.executeUpdate();
            if (r > 0) {
                return newId;
            }
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error inserting incident: " + e.getMessage(), e);
        }
    }

    // Phương thức helper để lấy StationId từ StaffId
    private String getStationIdByStaffId(String staffId) throws Exception {
        String sql = "SELECT StationId FROM Staff WHERE StaffId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, staffId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("StationId");
            }
            return null; // Hoặc ném lỗi nếu staffId không tìm thấy
        }
    }

    public List<Incident> getAllIncidents() throws Exception {
        // --- SỬA CÂU SQL ---
        // Nối bảng Incidents (i) với Staff (s)
        // Nối Staff (s) với Users (u) để lấy FullName
        // Nối Staff (s) với ChargingStations (cs) để lấy StationName
        String sql = "SELECT "
                + "    i.IncidentId, i.ConnectorId, i.PoleId, i.IncidentType, i.Description, "
                + "    i.Severity, i.Status, i.AssignedToUserId, i.ReportedByStaffId, "
                + "    i.CreatedAt, i.UpdatedAt, i.StatusHistory, "
                + "    u.FullName AS StaffName, " // Lấy FullName từ bảng Users
                + "    cs.StationName " // Lấy StationName từ bảng ChargingStations
                + "FROM Incidents i "
                + "LEFT JOIN Staff s ON i.ReportedByStaffId = s.StaffId "
                + "LEFT JOIN Users u ON s.UserId = u.UserId "
                + "LEFT JOIN ChargingStations cs ON i.StationId = cs.StationId " // JOIN qua StationId trong bảng Incidents
                + "ORDER BY i.CreatedAt DESC";
        // --- KẾT THÚC SỬA SQL ---

        List<Incident> list = new ArrayList<>();
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Incident i = map(rs); // Gọi hàm map đã được cập nhật
                list.add(i);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching incidents: " + e.getMessage(), e);
        }
        return list;
    }

    public boolean updateIncidentStatus(String incidentId, String newStatus) throws Exception {
        String sql = "UPDATE Incidents SET Status = ?, UpdatedAt = GETDATE() WHERE IncidentId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setString(2, incidentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error updating incident status: " + e.getMessage(), e);
        }
    }

    private Incident map(ResultSet rs) throws SQLException {
        Incident i = new Incident();
        i.setIncidentId(rs.getString("IncidentId"));
        i.setConnectorId(rs.getString("ConnectorId"));
        i.setPoleId(rs.getString("PoleId"));
        i.setIncidentType(rs.getString("IncidentType"));
        i.setDescription(rs.getNString("Description"));
        i.setSeverity(rs.getString("Severity"));
        i.setStatus(rs.getString("Status"));
        i.setAssignedToUserId(rs.getString("AssignedToUserId"));
        i.setReportedByStaffId(rs.getString("ReportedByStaffId"));
        i.setStatusHistory(rs.getNString("StatusHistory"));
        Timestamp c = rs.getTimestamp("CreatedAt");
        if (c != null) {
            i.setCreatedAt(new java.util.Date(c.getTime()));
        }
        Timestamp u = rs.getTimestamp("UpdatedAt");
        if (u != null) {
            i.setUpdatedAt(new java.util.Date(u.getTime()));
        }

        // --- THÊM MAPPING CHO TRƯỜNG MỚI ---
        try {
            i.setStaffName(rs.getNString("StaffName"));
            i.setStationName(rs.getNString("StationName"));
        } catch (SQLException e) {
            // Bỏ qua lỗi nếu cột không tồn tại (ví dụ: một truy vấn khác dùng chung hàm map)
            System.err.println("Warning: StaffName or StationName column not found in this query.");
        }
        // --- KẾT THÚC THÊM MAPPING ---

        return i;
    }

    public boolean deleteIncident(String incidentId) throws SQLException {
        String sql = "DELETE FROM Incidents WHERE IncidentId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, incidentId);
            int rowsAffected = ps.executeUpdate();
            System.out.println("IncidentDAO: Deleted incident " + incidentId + " - Rows affected: " + rowsAffected);
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("IncidentDAO Error deleting incident: " + e.getMessage());
            throw e; // Re-throw exception to be handled by controller
        } catch (Exception e) {
            System.err.println("IncidentDAO Error getting connection: " + e.getMessage());
            throw new SQLException("Database connection error", e); // Wrap non-SQL exception
        }
    }
    
    public List<Incident> getFilteredIncidents(String statusFilter, String severityFilter, String searchStation, String searchStaff) throws Exception {
        
        // Câu SQL gốc (giống getAllIncidents)
        String baseSql = "SELECT "
                + "    i.IncidentId, i.ConnectorId, i.PoleId, i.IncidentType, i.Description, "
                + "    i.Severity, i.Status, i.AssignedToUserId, i.ReportedByStaffId, "
                + "    i.CreatedAt, i.UpdatedAt, i.StatusHistory, "
                + "    u.FullName AS StaffName, "
                + "    cs.StationName "
                + "FROM Incidents i "
                + "LEFT JOIN Staff s ON i.ReportedByStaffId = s.StaffId "
                + "LEFT JOIN Users u ON s.UserId = u.UserId "
                + "LEFT JOIN ChargingStations cs ON i.StationId = cs.StationId "; // Đã sửa JOIN đúng

        StringBuilder sql = new StringBuilder(baseSql);
        sql.append(" WHERE 1=1 "); // Mẹo để dễ thêm AND

        List<Object> params = new ArrayList<>();

        // 1. Lọc theo Status
        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            sql.append(" AND i.Status = ? ");
            params.add(statusFilter.trim());
        }

        // 2. Lọc theo Severity
        if (severityFilter != null && !severityFilter.trim().isEmpty()) {
            sql.append(" AND i.Severity = ? ");
            params.add(severityFilter.trim());
        }

        // 3. Lọc theo Tên Trạm (StationName)
        if (searchStation != null && !searchStation.trim().isEmpty()) {
            sql.append(" AND cs.StationName LIKE ? ");
            params.add("%" + searchStation.trim() + "%");
        }

        // 4. Lọc theo Tên Staff (StaffName)
        if (searchStaff != null && !searchStaff.trim().isEmpty()) {
            sql.append(" AND u.FullName LIKE ? ");
            params.add("%" + searchStaff.trim() + "%");
        }

        // Sắp xếp (giữ nguyên)
        sql.append(" ORDER BY i.CreatedAt DESC");

        // --- Thực thi truy vấn ---
        List<Incident> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // Đặt tham số vào PreparedStatement
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Incident incident = map(rs); // Dùng lại hàm map cũ
                list.add(incident);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching filtered incidents: " + e.getMessage(), e);
        }
        return list;
    }
    public Map<String, Integer> getIncidentStatistics() throws Exception {
        Map<String, Integer> stats = new HashMap<>();
        
        // Khởi tạo giá trị mặc định
        stats.put("totalIncident", 0);
        stats.put("newIncident", 0);
        stats.put("resolvedIncident", 0);
        stats.put("todayIncident", 0);

        // Câu SQL này tính toán tất cả 4 giá trị trong 1 lần chạy
        String sql = "SELECT "
                   + "    COUNT(*) AS TotalCount, "
                   + "    SUM(CASE WHEN Status = 'New' THEN 1 ELSE 0 END) AS NewCount, "
                   + "    SUM(CASE WHEN Status = 'Resolved' THEN 1 ELSE 0 END) AS ResolvedCount, "
                   + "    SUM(CASE WHEN CONVERT(date, CreatedAt) = CONVERT(date, GETDATE()) THEN 1 ELSE 0 END) AS TodayCount "
                   + "FROM Incidents";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalIncident", rs.getInt("TotalCount"));
                stats.put("newIncident", rs.getInt("NewCount"));
                stats.put("resolvedIncident", rs.getInt("ResolvedCount"));
                stats.put("todayIncident", rs.getInt("TodayCount"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching incident statistics: " + e.getMessage(), e);
        }
        
        return stats;
    }
}
