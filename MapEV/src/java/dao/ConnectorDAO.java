package dao;

import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class ConnectorDAO {
    public List<ConnectorDTO> getConnectorsByStation(String stationId) throws Exception {
        List<ConnectorDTO> connectors = new ArrayList<>();
        
        // ✅ Sửa SQL để phù hợp với database schema mới
        String sql = "SELECT c.ConnectorId, c.PoleId, c.ChargingType, c.TypeDescription, " +
                    "c.ChargingCapabilities, c.Position, c.Status, c.LastHeartbeat, " +
                    "p.PoleName " +
                    "FROM Connectors c " +
                    "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId " +
                    "WHERE p.StationId = ?";
                    
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                ConnectorDTO connector = new ConnectorDTO(
                        rs.getInt("ConnectorId"),
                        rs.getString("PoleId"),
                        rs.getString("ChargingType"),        // Đổi từ TypeName thành ChargingType
                        rs.getString("TypeDescription"),
                        rs.getString("ChargingCapabilities"),
                        rs.getString("Position"),
                        rs.getString("Status"),
                        rs.getTimestamp("LastHeartbeat").toLocalDateTime()
                );
                
                connector.setPoleName(rs.getString("PoleName"));
                connectors.add(connector);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connectors;
    }
}