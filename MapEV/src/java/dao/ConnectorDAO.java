package dao;

import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;


public class ConnectorDAO {
    public List<ConnectorDTO> getConnectorsByStation(String stationId) throws Exception {
        List<ConnectorDTO> connectors = new ArrayList<>();
        String sql = "SELECT ConnectorId, StationId, TypeName, TypeDescription, " +
             "ChargingCapabilities, Position, Status, LastHeartbeat " +
             "FROM Connectors WHERE StationId = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ConnectorDTO connector = new ConnectorDTO(
                        rs.getInt("ConnectorId"),
                        rs.getString("StationId"),
                        rs.getString("TypeName"),
                        rs.getString("TypeDescription"),
                        rs.getString("ChargingCapabilities"),
                        rs.getString("Position"),
                        rs.getString("Status"),
                        rs.getTimestamp("LastHeartbeat").toLocalDateTime()
                );
                connector.setChargingCapabilities(rs.getString("ChargingCapabilities"));
                connectors.add(connector);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connectors;
    }
}
