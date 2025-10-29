package dao;

import dto.ConnectorDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class ConnectorDAO {
    public List<ConnectorDTO> getConnectorsByStation(String stationId) throws Exception {
        List<ConnectorDTO> connectors = new ArrayList<>();
        
        // âœ… THÃŠM JOIN vá»›i ChargingSessions vÃ  Bookings
        String sql = "SELECT " +
                    "c.ConnectorId, c.PoleId, p.PoleName, c.ChargingType, c.ChargingLevel, " +
                    "c.MaxPowerKW, c.BasePricePerKWH, c.TypeDescription, " +
                    "c.Position, c.Status, " +
                    // âœ… ThÃ´ng tin charging session
                    "cs.StartTime as ChargingStartTime, " +
                    // âœ… ThÃ´ng tin booking
                    "b.StartTime as BookingStartTime, b.EndTime as BookingEndTime " +
                    "FROM Connectors c " +
                    "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId " +
                    // LEFT JOIN Ä‘á»ƒ láº¥y thÃ´ng tin náº¿u cÃ³
                    "LEFT JOIN ChargingSessions cs ON c.ConnectorId = cs.ConnectorId AND cs.Status = 'Active' " +
                    "LEFT JOIN Bookings b ON c.ConnectorId = b.ConnectorId " +
                    "    AND b.Status IN ('Active', 'Booking') " +
                    "    AND b.EndTime > GETDATE() " +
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
                connector.setPoleName(rs.getString("PoleName"));
                connector.setChargingType(rs.getString("ChargingType"));
                connector.setChargingLevel(rs.getString("ChargingLevel"));
                connector.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                connector.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                connector.setTypeDescription(rs.getString("TypeDescription"));
                connector.setPosition(rs.getString("Position"));
                connector.setStatus(rs.getString("Status"));
                
                // âœ… SET THá»œI GIAN
                connector.setStartTime(rs.getTimestamp("ChargingStartTime"));
                connector.setBookingStartTime(rs.getTimestamp("BookingStartTime"));
                connector.setBookingEndTime(rs.getTimestamp("BookingEndTime"));
                
                connectors.add(connector);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return connectors;
    }
}
