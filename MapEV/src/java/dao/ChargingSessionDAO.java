package dao;

import dto.ChargingSessionDTO;
import dto.Vehicle;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class ChargingSessionDAO {

    // Statistics methods
    public double getTotalKWhByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT SUM(EnergyDeliveredKWH) AS TotalKWh FROM ChargingSessions "
                + "WHERE UserId = ? AND Status = 'Completed'";
        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble("TotalKWh");
            }
        }
        return 0;
    }

    public int getTotalChargingSessionsByUserId(String userId) throws SQLException, Exception {
        String sql = "SELECT COUNT(*) AS TotalChargingSessions "
                + "FROM ChargingSessions "
                + "WHERE UserId = ?";

        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("TotalChargingSessions");
                }
            }
        }
        return 0;
    }

    public String getTotalChargingTimeByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT SUM(DATEDIFF(SECOND, StartTime, EndTime)) AS TotalSeconds " +
                     "FROM ChargingSessions " +
                     "WHERE UserId = ? " +
                     "AND EndTime IS NOT NULL " +
                     "AND Status IN ('Active', 'Completed')";

        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    long totalSeconds = rs.getLong("TotalSeconds");
                    long hours = totalSeconds / 3600;
                    long minutes = (totalSeconds % 3600) / 60;
                    return hours + "h " + minutes + "m";
                }
            }
        }
        return "0h 0m";
    }

    public double getThisMonthTotalCost(String userId) {
        String sql = "SELECT ISNULL(SUM(TotalCost), 0) as TotalCost FROM ChargingSessions "
                + "WHERE UserId = ? AND YEAR(StartTime) = YEAR(GETDATE()) "
                + "AND MONTH(StartTime) = MONTH(GETDATE()) AND Status = 'Completed'";

        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble("TotalCost");
            }
        } catch (Exception e) {
            System.out.println("Error getting this month's total cost: - ChargingSessionDAO.java:80" + e.getMessage());
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getTodayChargingCount(String userId) {
        String sql = "SELECT COUNT(*) as SessionCount FROM ChargingSessions "
                + "WHERE UserId = ? AND CAST(StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("SessionCount");
            }
        } catch (Exception e) {
            System.out.println("Error getting today's charging count: - ChargingSessionDAO.java:98" + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Session management methods
    public boolean startRandomChargingSession(String userId) {
        String getUserVehicleSQL = "SELECT TOP 1 VehicleId, SupportedConnectors FROM Vehicles "
                + "WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";
        String findConnectorSQL = "SELECT TOP 1 c.ConnectorId, c.PoleId, c.BasePricePerKWH "
                + "FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE c.Status = 'Available' "
                + "AND c.ChargingType IN "
                + "(SELECT value FROM STRING_SPLIT(REPLACE(REPLACE(?, '[', ''), ']', ''), ',')) "
                + "ORDER BY NEWID()";

        try (Connection conn = DBUtils.getConnection()) {
            String vehicleId = null;
            String supportedConnectors = null;

            try (PreparedStatement stmt = conn.prepareStatement(getUserVehicleSQL)) {
                stmt.setString(1, userId);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    vehicleId = rs.getString("VehicleId");
                    supportedConnectors = rs.getString("SupportedConnectors");

                    System.out.println("Found vehicle: - ChargingSessionDAO.java:129" + vehicleId + " with supported connectors: " + supportedConnectors);
                } else {
                    System.out.println("No vehicle found for user: - ChargingSessionDAO.java:131" + userId);
                    return false;
                }
            }


            int connectorId = 0;
            String poleId = null;
            String cleanConnectors = supportedConnectors != null
                    ? supportedConnectors.replace("[", "").replace("]", "").replace("\"", "")
                    : "CCS2,Type2";

            try (PreparedStatement stmt = conn.prepareStatement(findConnectorSQL)) {
                stmt.setString(1, cleanConnectors);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    connectorId = rs.getInt("ConnectorId");
                    poleId = rs.getString("PoleId");

                    System.out.println("Found connector: - ChargingSessionDAO.java:151" + connectorId + " at pole: " + poleId);
                } else {
                    System.out.println("No available connector found for supported types: - ChargingSessionDAO.java:153" + cleanConnectors);
                    return false;
                }
            }

            return startChargingSession(userId, vehicleId, connectorId, poleId);

        } catch (Exception e) {
            System.out.println("Error in startRandomChargingSession: - ChargingSessionDAO.java:161" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean startChargingSession(String userId, String vehicleId, int connectorId, String poleId) {
        String sessionId = UUID.randomUUID().toString();

        String insertSessionSQL = "INSERT INTO ChargingSessions "
                + "(SessionId, UserId, VehicleId, ConnectorId, PoleId, "
                + "BasePricePerKWH, AppliedPricePerKWH, StartTime, Status, EnergyDeliveredKWH, TotalCost) "
                + "VALUES (?, ?, ?, ?, ?, 5000, 5000, GETDATE(), 'Active', 0, 0)";

        String updateConnectorSQL = "UPDATE Connectors SET Status = 'Charging' "
                + "WHERE ConnectorId = ? AND PoleId = ?";

        try (Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                try (PreparedStatement stmt = conn.prepareStatement(insertSessionSQL)) {
                    stmt.setString(1, sessionId);
                    stmt.setString(2, userId);
                    stmt.setString(3, vehicleId);
                    stmt.setInt(4, connectorId);
                    stmt.setString(5, poleId);

                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        return false;
                    }
                }

                try (PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setInt(1, connectorId);
                    stmt.setString(2, poleId);
                    stmt.executeUpdate();
                }

                conn.commit();
                System.out.println("Started charging session: - ChargingSessionDAO.java:203" + sessionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("Error starting charging session: - ChargingSessionDAO.java:208" + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("Database connection error: - ChargingSessionDAO.java:214" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean stopChargingSession(String sessionId) {
        String updateSessionSQL = "UPDATE ChargingSessions SET "
                + "EndTime = GETDATE(), "
                + "Status = 'Completed', "
                + "EnergyDeliveredKWH = CASE "
                + "    WHEN DATEDIFF(MINUTE, StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(MINUTE, StartTime, GETDATE()) AS FLOAT) * 0.5 "
                + "END, "
                + "TotalCost = (CASE "
                + "    WHEN DATEDIFF(MINUTE, StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(MINUTE, StartTime, GETDATE()) AS FLOAT) * 0.5 "
                + "END) * AppliedPricePerKWH "
                + "WHERE SessionId = ? AND Status = 'Active'";

        String updateConnectorSQL = "UPDATE c SET Status = 'Available' "
                + "FROM Connectors c "
                + "INNER JOIN ChargingSessions cs ON c.ConnectorId = cs.ConnectorId AND c.PoleId = cs.PoleId "
                + "WHERE cs.SessionId = ?";

        try (Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                try (PreparedStatement stmt = conn.prepareStatement(updateSessionSQL)) {
                    stmt.setString(1, sessionId);
                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        return false;
                    }
                }

                try (PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setString(1, sessionId);
                    stmt.executeUpdate();
                }

                conn.commit();
                System.out.println("Stopped charging session: - ChargingSessionDAO.java:258" + sessionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("Error stopping charging session: - ChargingSessionDAO.java:263" + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("Database connection error: - ChargingSessionDAO.java:269" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Data retrieval methods
    public List<ChargingSessionDTO> getActiveSessionsByUser(String userId) {
        updateActiveSessionsEnergy();

        List<ChargingSessionDTO> sessions = new ArrayList<>();
        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.PoleId, "
                + "cs.StartTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC, v.BrandName, v.ModelName, v.LicensePlate "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE cs.UserId = ? AND cs.Status = 'Active' "
                + "ORDER BY cs.StartTime DESC";


        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getInt("ConnectorId"));
                session.setPoleID(rs.getString("PoleId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredkWh(rs.getFloat("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getFloat("TotalCost"));

                // Vehicle info
Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
if (batteryCapacity != null) {
    session.setBatteryCapacityKWH(rs.getFloat("BatteryCapacityKWH"));
} else {
    session.setBatteryCapacityKWH(75.0f); // Default value
}

Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
if (maxPower != null) {
    session.setMaxChargingPowerKW(rs.getFloat("MaxChargingPowerKW_DC"));
} else {
    session.setMaxChargingPowerKW(50.0f); // Default value
}

                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                sessions.add(session);
            }
        } catch (Exception e) {

            System.out.println("Error getting active sessions: - ChargingSessionDAO.java:330" + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }


    public List<ChargingSessionDTO> getTodayChargingSessions(String userId) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();
        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.PoleId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC, v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationId, station.Name as StationName "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN ChargingPoles pole ON cs.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.UserId = ? AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE) "
                + "ORDER BY cs.StartTime DESC";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getInt("ConnectorId"));
                session.setPoleID(rs.getString("PoleId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredkWh(rs.getFloat("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getFloat("TotalCost"));

                // Vehicle info
                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                if (batteryCapacity != null) {
                    session.setBatteryCapacityKWH(rs.getFloat("BatteryCapacityKWH"));
                }

                Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
                if (maxPower != null) {
                    session.setMaxChargingPowerKW(rs.getFloat("MaxChargingPowerKW_DC"));
                }

                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                }
                session.setLicensePlate(rs.getString("LicensePlate"));
                session.setStationName(rs.getString("StationName"));

                sessions.add(session);
            }
        } catch (Exception e) {
            System.out.println("Error getting today's charging sessions: - ChargingSessionDAO.java:392" + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public List<Vehicle> getUserVehicles(String userId) {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT VehicleId, LicensePlate, BrandName, ModelName, BatteryCapacityKWH, "
                + "MaxChargingPowerKW_AC, MaxChargingPowerKW_DC "
                + "FROM Vehicles WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";


        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setVehicleId(rs.getString("VehicleId"));
                vehicle.setLicensePlate(rs.getString("LicensePlate"));
                vehicle.setBrandName(rs.getString("BrandName"));
                vehicle.setModelName(rs.getString("ModelName"));
                vehicle.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));
                Object acPowerObj = rs.getObject("MaxChargingPowerKW_AC");
                vehicle.setMaxChargingPowerKW_AC(acPowerObj != null ? rs.getDouble("MaxChargingPowerKW_AC") : null);

                Object dcPowerObj = rs.getObject("MaxChargingPowerKW_DC");
                vehicle.setMaxChargingPowerKW_DC(dcPowerObj != null ? rs.getDouble("MaxChargingPowerKW_DC") : null);

                vehicles.add(vehicle);
            }
        } catch (Exception e) {

            System.out.println("Error getting user vehicles: - ChargingSessionDAO.java:429" + e.getMessage());
            e.printStackTrace();
        }

        return vehicles;
    }

    // Utility methods
    public void updateActiveSessionsEnergy() {
        String sql = "UPDATE ChargingSessions SET "
                + "EnergyDeliveredKWH = CASE "
                + "    WHEN DATEDIFF(MINUTE, StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(MINUTE, StartTime, GETDATE()) AS FLOAT) * 0.5 "
                + "END "
                + "WHERE Status = 'Active'";

        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            int updated = stmt.executeUpdate();
            if (updated > 0) {
                System.out.println("Updated energy for - ChargingSessionDAO.java:450" + updated + " active sessions");
            }
        } catch (Exception e) {
            System.out.println("Error updating session energy: - ChargingSessionDAO.java:453" + e.getMessage());
            e.printStackTrace();
        }
    }

    public void updateSessionEnergyAndCost(String sessionId, float energyDelivered) {
        String sql = "UPDATE ChargingSessions SET "
                + "EnergyDeliveredKWH = ?, "
                + "TotalCost = ? * AppliedPricePerKWH "
                + "WHERE SessionId = ? AND Status = 'Active'";

        try (Connection conn = DBUtils.getConnection(); 
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setFloat(1, energyDelivered);
            stmt.setFloat(2, energyDelivered);
            stmt.setString(3, sessionId);

            int result = stmt.executeUpdate();
            if (result > 0) {
                System.out.println("Updated session - ChargingSessionDAO.java:473" + sessionId + " with energy: " + energyDelivered + " kWh");
            }
        } catch (Exception e) {
            System.out.println("Error updating session energy and cost: - ChargingSessionDAO.java:476" + e.getMessage());
            e.printStackTrace();
        }
    }
}
