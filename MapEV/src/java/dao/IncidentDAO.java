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
import java.util.List;
import java.util.UUID;

public class IncidentDAO {

    public String createIncident(Incident inc) throws Exception {
        String newId = inc.getIncidentId();
        if (newId == null || newId.trim().isEmpty()) {
            newId = UUID.randomUUID().toString();
        }

        String sql = "INSERT INTO Incidents (IncidentId, ConnectorId, PoleId, IncidentType, Description, Severity, Status, AssignedToUserId, StatusHistory, ReportedByStaffId, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newId);
            ps.setString(2, inc.getConnectorId());
            ps.setString(3, inc.getPoleId());
            ps.setString(4, inc.getIncidentType());
            ps.setNString(5, inc.getDescription());
            ps.setString(6, inc.getSeverity());
            ps.setString(7, inc.getStatus() == null ? "New" : inc.getStatus());
            if (inc.getAssignedToUserId() != null) {
                ps.setString(8, inc.getAssignedToUserId());
            } else {
                ps.setNull(8, Types.VARCHAR);
            }
            if (inc.getStatusHistory() != null) {
                ps.setNString(9, inc.getStatusHistory());
            } else {
                ps.setNull(9, Types.NVARCHAR);
            }
            ps.setString(10, inc.getReportedByStaffId());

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

    public List<Incident> getAllIncidents() throws Exception {
        String sql = "SELECT * FROM Incidents ORDER BY CreatedAt DESC";
        List<Incident> list = new ArrayList<>();
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Incident i = map(rs);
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
        if (c != null) i.setCreatedAt(new java.util.Date(c.getTime()));
        Timestamp u = rs.getTimestamp("UpdatedAt");
        if (u != null) i.setUpdatedAt(new java.util.Date(u.getTime()));
        return i;
    }
}
