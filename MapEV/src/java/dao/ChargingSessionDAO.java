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
                    System.out.println("Found vehicle: " + vehicleId + " with supported connectors: " + supportedConnectors);
                } else {
                    System.out.println("No vehicle found for user: " + userId);

                    // Debug: Check if user has any vehicles at all
                    String debugSQL = "SELECT COUNT(*) as VehicleCount FROM Vehicles WHERE UserId = ?";
                    try ( PreparedStatement debugStmt = conn.prepareStatement(debugSQL)) {
                        debugStmt.setString(1, userId);
                        ResultSet debugRs = debugStmt.executeQuery();
                        if (debugRs.next()) {
                            System.out.println("Total vehicles for user: " + debugRs.getInt("VehicleCount"));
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

                System.out.println("Searching connectors for supported types: " + cleanConnectors);
                System.out.println("Executing query: " + findConnectorSQL);

                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    connectorId = rs.getInt("ConnectorId");
                    poleId = rs.getString("PoleId");
                    basePricePerKWH = rs.getDouble("BasePricePerKWH");
                    System.out.println("Found connector: " + connectorId + " at pole: " + poleId);
                } else {
                    System.out.println("No available connector found for supported types: " + cleanConnectors);

                    // Debug: Check available connectors
                    String debugConnectorSQL = "SELECT ChargingType, Status, COUNT(*) as Count "
                            + "FROM Connectors GROUP BY ChargingType, Status";
                    try ( PreparedStatement debugStmt = conn.prepareStatement(debugConnectorSQL)) {
                        ResultSet debugRs = debugStmt.executeQuery();
                        System.out.println("Connector status summary:");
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
            System.out.println("Calling startChargingSession...");
            return startChargingSession(userId, vehicleId, connectorId, poleId);

        } catch (Exception e) {
            System.out.println("Error in startRandomChargingSession: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // ... existing methods unchanged ...
    public List<ChargingSession> getActiveSessionsByUser(String userId) {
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
            System.out.println("Error getting active sessions: " + e.getMessage());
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
                System.out.println("Started charging session: " + sessionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("Error starting charging session: " + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("Database connection error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean stopChargingSession(String sessionId) {
        String updateSessionSQL = "UPDATE ChargingSessions SET "
                + "EndTime = GETDATE(), "
                + "Status = 'Completed', "
                + "TotalCost = EnergyDeliveredKWH * AppliedPricePerKWH "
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
                System.out.println("Stopped charging session: " + sessionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("Error stopping charging session: " + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("Database connection error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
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
            System.out.println("Error getting user vehicles: " + e.getMessage());
            e.printStackTrace();
        }

        return vehicles;
    }
}
