package dao;

import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class ConnectorDAO {
    public List<ConnectorDTO> getConnectorsByStation(String stationId) throws Exception {
        List<ConnectorDTO> connectors = new ArrayList<>();
        
        // Use the correct schema columns
        String sql = "SELECT c.ConnectorId, c.PoleId, c.ChargingType, c.ChargingLevel, " +
                    "c.MaxPowerKW, c.BasePricePerKWH, c.TypeDescription, " +
                    "c.Position, c.Status, c.IsBookingOnly, " +
                    "p.PoleName " +
                    "FROM Connectors c " +
                    "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId " +
                    "WHERE p.StationId = ? " +
                    "ORDER BY p.PoleName, c.Position";
                    
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                ConnectorDTO connector = new ConnectorDTO();
                connector.setConnectorId(rs.getString("ConnectorId"));
                connector.setPoleId(rs.getString("PoleId"));
                connector.setChargingType(rs.getString("ChargingType"));
                connector.setChargingLevel(rs.getString("ChargingLevel"));
                connector.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                connector.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                connector.setTypeDescription(rs.getString("TypeDescription"));
                connector.setPosition(rs.getString("Position"));
                connector.setStatus(rs.getString("Status"));
                connector.setPoleName(rs.getString("PoleName"));
                
                connectors.add(connector);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connectors;
    }
}