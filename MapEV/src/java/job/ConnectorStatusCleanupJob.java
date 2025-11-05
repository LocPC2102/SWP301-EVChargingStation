package job;

import utils.DBUtils;
import java.sql.*;

public class ConnectorStatusCleanupJob {
    public int cleanupStaleConnectorStatus() throws Exception {
        String sql = 
            "UPDATE Connectors SET Status = 'Available' " +
            "WHERE Status IN ('Charging', 'Booking') " +
            // Connector không có session/booking active nào
            "AND ConnectorId NOT IN (" +
            "    SELECT DISTINCT ConnectorId FROM ChargingSessions " +
            "    WHERE Status = 'Active' AND EndTime IS NULL " +
            "    UNION " +
            "    SELECT DISTINCT ConnectorId FROM Bookings " +
            "    WHERE Status IN ('Pending', 'Active') AND EndTime > GETDATE()" +
            ")";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            int cleaned = ps.executeUpdate();
            
            if (cleaned > 0) {
                System.out.println("[CLEANUP JOB] ✓ Cleaned " + cleaned + " stale connectors");
            }

            return cleaned;

        } catch (Exception e) {
            System.out.println("[CLEANUP JOB ERROR] " + e.getMessage());
            throw e;
        }
    }
}