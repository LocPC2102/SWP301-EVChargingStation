package dao;

import dto.ChargingSession;
import dto.Vehicle;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class ChargingSessionDAO {

    public boolean startRandomChargingSession(String userId) {
        // 1. Lấy xe mặc định của user 
        String getUserVehicleSQL = "SELECT TOP 1 VehicleId, SupportedConnectors FROM Vehicles "
                + "WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";

        // 2. Tìm connector phù hợp và available  
        String findConnectorSQL = "SELECT TOP 1 c.ConnectorId, c.PoleId, c.BasePricePerKWH "
                + "FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE c.Status = 'Available' "
                + "AND c.ChargingType IN "
                + "(SELECT value FROM STRING_SPLIT(REPLACE(REPLACE(?, '[', ''), ']', ''), ',')) "
                + "ORDER BY NEWID()";

        try ( Connection conn = DBUtils.getConnection()) {
            String vehicleId = null;
            String supportedConnectors = null;

            try ( PreparedStatement stmt = conn.prepareStatement(getUserVehicleSQL)) {
                stmt.setString(1, userId);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    vehicleId = rs.getString("VehicleId");
                    supportedConnectors = rs.getString("SupportedConnectors");
                    System.out.println("Found vehicle: - ChargingSessionDAO.java:39" + vehicleId + " with supported connectors: " + supportedConnectors);
                } else {
                    System.out.println("No vehicle found for user: - ChargingSessionDAO.java:41" + userId);

                    // Debug: Check if user has any vehicles at all
                    String debugSQL = "SELECT COUNT(*) as VehicleCount FROM Vehicles WHERE UserId = ?";
                    try ( PreparedStatement debugStmt = conn.prepareStatement(debugSQL)) {
                        debugStmt.setString(1, userId);
                        ResultSet debugRs = debugStmt.executeQuery();
                        if (debugRs.next()) {
                            System.out.println("Total vehicles for user: - ChargingSessionDAO.java:49" + debugRs.getInt("VehicleCount"));
                        }
                    }

                    return false;
                }
            }

            // Step 2: Find compatible connector
            int connectorId = 0;
            String poleId = null;
            double basePricePerKWH = 0;

            // Clean up supported connectors string để phù hợp với SQL Server
            String cleanConnectors = supportedConnectors != null
                    ? supportedConnectors.replace("[", "").replace("]", "").replace("\"", "")
                    : "CCS2,Type2";

            try ( PreparedStatement stmt = conn.prepareStatement(findConnectorSQL)) {
                stmt.setString(1, cleanConnectors);

                System.out.println("Searching connectors for supported types: - ChargingSessionDAO.java:70" + cleanConnectors);
                System.out.println("Executing query: - ChargingSessionDAO.java:71" + findConnectorSQL);

                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    connectorId = rs.getInt("ConnectorId");
                    poleId = rs.getString("PoleId");
                    basePricePerKWH = rs.getDouble("BasePricePerKWH");
                    System.out.println("Found connector: - ChargingSessionDAO.java:79" + connectorId + " at pole: " + poleId);
                } else {
                    System.out.println("No available connector found for supported types: - ChargingSessionDAO.java:81" + cleanConnectors);

                    // Debug: Check available connectors
                    String debugConnectorSQL = "SELECT ChargingType, Status, COUNT(*) as Count "
                            + "FROM Connectors GROUP BY ChargingType, Status";
                    try ( PreparedStatement debugStmt = conn.prepareStatement(debugConnectorSQL)) {
                        ResultSet debugRs = debugStmt.executeQuery();
                        System.out.println("Connector status summary: - ChargingSessionDAO.java:88");
                        while (debugRs.next()) {
                            System.out.println("   " + debugRs.getString("ChargingType")
                                    + " - " + debugRs.getString("Status")
                                    + ": " + debugRs.getInt("Count"));
                        }
                    }

                    return false;
                }
            }

            // Step 3: Start charging session using existing method
            System.out.println("Calling startChargingSession... - ChargingSessionDAO.java:101");
            return startChargingSession(userId, vehicleId, connectorId, poleId);

        } catch (Exception e) {
            System.out.println("Error in startRandomChargingSession: - ChargingSessionDAO.java:105" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // ... existing methods unchanged ...
    public List<ChargingSession> getActiveSessionsByUser(String userId) {
        // First update all active sessions energy
        updateActiveSessionsEnergy();

        List<ChargingSession> sessions = new ArrayList<>();
        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.PoleId, "
                + "cs.StartTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC, v.BrandName, v.ModelName, v.LicensePlate "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE cs.UserId = ? AND cs.Status = 'Active' "
                + "ORDER BY cs.StartTime DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSession session = new ChargingSession();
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

                sessions.add(session);
            }
        } catch (Exception e) {
            System.out.println("Error getting active sessions: - ChargingSessionDAO.java:163" + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public boolean startChargingSession(String userId, String vehicleId, int connectorId, String poleId) {
        String sessionId = UUID.randomUUID().toString();

        String insertSessionSQL = "INSERT INTO ChargingSessions "
                + "(SessionId, UserId, VehicleId, ConnectorId, PoleId, "
                + "BasePricePerKWH, AppliedPricePerKWH, StartTime, Status, EnergyDeliveredKWH, TotalCost) "
                + "VALUES (?, ?, ?, ?, ?, 5000, 5000, GETDATE(), 'Active', 0, 0)";

        String updateConnectorSQL = "UPDATE Connectors SET Status = 'Charging' "
                + "WHERE ConnectorId = ? AND PoleId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                // Insert session
                try ( PreparedStatement stmt = conn.prepareStatement(insertSessionSQL)) {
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

                // Update connector status
                try ( PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setInt(1, connectorId);
                    stmt.setString(2, poleId);
                    stmt.executeUpdate();
                }

                conn.commit();
                System.out.println("Started charging session: - ChargingSessionDAO.java:208" + sessionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("Error starting charging session: - ChargingSessionDAO.java:213" + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("Database connection error: - ChargingSessionDAO.java:219" + e.getMessage());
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
                + "    ELSE CAST(DATEDIFF(MINUTE, StartTime, GETDATE()) AS FLOAT) * 0.5 " // 0.5 kWh per minute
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

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                // Update session
                try ( PreparedStatement stmt = conn.prepareStatement(updateSessionSQL)) {
                    stmt.setString(1, sessionId);
                    int result = stmt.executeUpdate();

                    if (result <= 0) {
                        conn.rollback();
                        return false;
                    }
                }

                // Update connector status
                try ( PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setString(1, sessionId);
                    stmt.executeUpdate();
                }

                conn.commit();
                System.out.println("Stopped charging session: - ChargingSessionDAO.java:266" + sessionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("Error stopping charging session: - ChargingSessionDAO.java:271" + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("Database connection error: - ChargingSessionDAO.java:277" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public int getTodayChargingCount(String userId) {
        String sql = "SELECT COUNT(*) as SessionCount FROM ChargingSessions "
                + "WHERE UserId = ? AND CAST(StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("SessionCount");
            }
        } catch (Exception e) {
            System.out.println("Error getting today's charging count: - ChargingSessionDAO.java:296" + e.getMessage());
            e.printStackTrace();
        }

        return 0;
    }
    
    public List<ChargingSession> getTodayChargingSessions(String userId) {
        List<ChargingSession> sessions = new ArrayList<>();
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
                ChargingSession session = new ChargingSession();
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
                
                // Station name from existing database structure
                session.setStationName(rs.getString("StationName"));

                sessions.add(session);
            }
        } catch (Exception e) {
            System.out.println("Error getting today's charging sessions: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public void updateActiveSessionsEnergy() {
        String sql = "UPDATE ChargingSessions SET "
                + "EnergyDeliveredKWH = CASE "
                + "    WHEN DATEDIFF(MINUTE, StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(MINUTE, StartTime, GETDATE()) AS FLOAT) * 0.5 " // 0.5 kWh per minute
                + "END "
                + "WHERE Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            int updated = stmt.executeUpdate();
            if (updated > 0) {
                System.out.println("Updated energy for - ChargingSessionDAO.java:315" + updated + " active sessions");
            }
        } catch (Exception e) {
            System.out.println("Error updating session energy: - ChargingSessionDAO.java:318" + e.getMessage());
            e.printStackTrace();
        }
    }

    public void updateSessionEnergyAndCost(String sessionId, float energyDelivered) {
        String sql = "UPDATE ChargingSessions SET "
                + "EnergyDeliveredKWH = ?, "
                + "TotalCost = ? * AppliedPricePerKWH "
                + "WHERE SessionId = ? AND Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setFloat(1, energyDelivered);
            stmt.setFloat(2, energyDelivered);
            stmt.setString(3, sessionId);

            int result = stmt.executeUpdate();
            if (result > 0) {
                System.out.println("Updated session - ChargingSessionDAO.java:337" + sessionId + " with energy: " + energyDelivered + " kWh");
            }
        } catch (Exception e) {
            System.out.println("Error updating session energy and cost: - ChargingSessionDAO.java:340" + e.getMessage());
            e.printStackTrace();
        }
    }

    public double getThisMonthTotalCost(String userId) {
        String sql = "SELECT ISNULL(SUM(TotalCost), 0) as TotalCost FROM ChargingSessions "
                + "WHERE UserId = ? AND YEAR(StartTime) = YEAR(GETDATE()) "
                + "AND MONTH(StartTime) = MONTH(GETDATE()) AND Status = 'Completed'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getDouble("TotalCost");
            }
        } catch (Exception e) {
            System.out.println("Error getting this month's total cost: - ChargingSessionDAO.java:359" + e.getMessage());
            e.printStackTrace();
        }

        return 0.0;
    }

    public List<Vehicle> getUserVehicles(String userId) {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT VehicleId, LicensePlate, BrandName, ModelName, BatteryCapacityKWH, "
                + "MaxChargingPowerKW_AC, MaxChargingPowerKW_DC "
                + "FROM Vehicles WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setVehicleId(rs.getString("VehicleId"));
                vehicle.setLicensePlate(rs.getString("LicensePlate"));
                vehicle.setBrandName(rs.getString("BrandName"));
                vehicle.setModelName(rs.getString("ModelName"));
                vehicle.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));

                // Handle nullable fields
                Object acPowerObj = rs.getObject("MaxChargingPowerKW_AC");
                vehicle.setMaxChargingPowerKW_AC(acPowerObj != null ? rs.getDouble("MaxChargingPowerKW_AC") : null);

                Object dcPowerObj = rs.getObject("MaxChargingPowerKW_DC");
                vehicle.setMaxChargingPowerKW_DC(dcPowerObj != null ? rs.getDouble("MaxChargingPowerKW_DC") : null);

                vehicles.add(vehicle);
            }
        } catch (Exception e) {
            System.out.println("Error getting user vehicles: - ChargingSessionDAO.java:395" + e.getMessage());
            e.printStackTrace();
        }

        return vehicles;
    }
}
