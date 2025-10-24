package dao;

import dto.BookingDTO;
import dto.ChargingSessionDTO;
import dto.Vehicle;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class ChargingSessionDAO {

    public static final double BOOKING_FEE = 15000.0;

    // Statistics methods
    public double getTotalKWhByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT SUM(EnergyDeliveredKWH) AS TotalKWh FROM ChargingSessions "
                + "WHERE UserId = ? AND Status = 'Completed'";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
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

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("TotalChargingSessions");
                }
            }
        }
        return 0;
    }

    public String getTotalChargingTimeByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT SUM(DATEDIFF(SECOND, StartTime, EndTime)) AS TotalSeconds "
                + "FROM ChargingSessions "
                + "WHERE UserId = ? "
                + "AND EndTime IS NOT NULL "
                + "AND Status IN ('Active', 'Completed')";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try ( ResultSet rs = ps.executeQuery()) {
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

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble("TotalCost");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting this month's total cost: " + e.getMessage());
            e.printStackTrace();
        }
        return 0.0;
    }

    public double getTotalChargingCost(String userId) {
        String sql = "SELECT ISNULL(SUM(TotalCost), 0) AS TotalCost "
                + "FROM ChargingSessions "
                + "WHERE UserId = ? AND Status = 'Completed'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble("TotalCost");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting total charging cost: " + e.getMessage());
            e.printStackTrace();
        }
        return 0.0;
    }

    public double getTodayTotalCost(String userId) {
        String sql = "SELECT ISNULL(SUM(TotalCost), 0) AS TotalCost "
                + "FROM ChargingSessions "
                + "WHERE UserId = ? AND Status = 'Completed' "
                + "AND CAST(StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble("TotalCost");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting today's total cost: " + e.getMessage());
            e.printStackTrace();
        }
        return 0.0;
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
            System.out.println("[ERROR] Error getting today's charging count: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    public boolean startChargingSession(String userId, String vehicleId, String connectorId, String bookingId) {
        System.out.println("===== [DEBUG] Starting Charging Session =====");
        System.out.println("UserId: " + userId);
        System.out.println("VehicleId: " + vehicleId);
        System.out.println("ConnectorId: " + connectorId);
        System.out.println("BookingId: " + bookingId);

        String sessionId = UUID.randomUUID().toString();

        String getPriceSQL = "SELECT BasePricePerKWH FROM Connectors WHERE ConnectorId = ?";

        String insertSessionSQL = "INSERT INTO ChargingSessions "
                + "(SessionId, UserId, VehicleId, ConnectorId, BookingId, "
                + "BasePricePerKWH, AppliedPricePerKWH, StartTime, Status, EnergyDeliveredKWH, TotalCost) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE(), 'Active', 0, 0)";

        String updateConnectorSQL = "UPDATE Connectors SET Status = 'Charging' WHERE ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            double basePrice = 5000.0;

            try ( PreparedStatement stmt = conn.prepareStatement(getPriceSQL)) {
                stmt.setString(1, connectorId);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    basePrice = rs.getDouble("BasePricePerKWH");
                    System.out.println("[DEBUG] Base price: " + basePrice);
                } else {
                    System.out.println("[ERROR] Connector not found: " + connectorId);
                    conn.rollback();
                    return false;
                }
            }

            try ( PreparedStatement stmt = conn.prepareStatement(insertSessionSQL)) {
                stmt.setString(1, sessionId);
                stmt.setString(2, userId);
                stmt.setString(3, vehicleId);
                stmt.setString(4, connectorId);
                stmt.setString(5, bookingId);
                stmt.setDouble(6, basePrice);
                stmt.setDouble(7, basePrice);

                int result = stmt.executeUpdate();
                System.out.println("[DEBUG] Session inserted: " + result + " rows");

                if (result <= 0) {
                    conn.rollback();
                    return false;
                }
            }

            try ( PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                stmt.setString(1, connectorId);
                stmt.executeUpdate();
                System.out.println("[DEBUG] Connector status updated to Charging");
            }

            conn.commit();
            System.out.println("[DEBUG] ✓ Charging session started successfully");
            System.out.println("[DEBUG] SessionId: " + sessionId);
            System.out.println("===========================================");
            return true;

        } catch (Exception e) {
            System.out.println("[ERROR] Error in startChargingSession: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean stopChargingSession(String sessionId) {
        String updateSessionSQL = "UPDATE cs SET "
                + "cs.EndTime = GETDATE(), "
                + "cs.Status = 'Completed', "
                + "cs.EnergyDeliveredKWH = CASE "
                + "    WHEN DATEDIFF(SECOND, cs.StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(SECOND, cs.StartTime, GETDATE()) AS FLOAT) / 3600.0 * "
                + "         CASE "
                + "             WHEN c.ChargingLevel = 'DC' THEN LEAST(c.MaxPowerKW, ISNULL(v.MaxChargingPowerKW_DC, c.MaxPowerKW)) "
                + "             ELSE LEAST(c.MaxPowerKW, ISNULL(v.MaxChargingPowerKW_AC, c.MaxPowerKW)) "
                + "         END "
                + "END, "
                + "cs.TotalCost = (CASE "
                + "    WHEN DATEDIFF(SECOND, cs.StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(SECOND, cs.StartTime, GETDATE()) AS FLOAT) / 3600.0 * "
                + "         CASE "
                + "             WHEN c.ChargingLevel = 'DC' THEN LEAST(c.MaxPowerKW, ISNULL(v.MaxChargingPowerKW_DC, c.MaxPowerKW)) "
                + "             ELSE LEAST(c.MaxPowerKW, ISNULL(v.MaxChargingPowerKW_AC, c.MaxPowerKW)) "
                + "         END "
                + "END) * cs.AppliedPricePerKWH "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE cs.SessionId = ? AND cs.Status = 'Active'";

        String updateConnectorSQL = "UPDATE Connectors SET Status = 'Available' "
                + "WHERE ConnectorId IN ("
                + "    SELECT ConnectorId FROM ChargingSessions "
                + "    WHERE SessionId = ?"
                + ")";

        String deductWalletSQL = "UPDATE Users SET "
                + "WalletBalance = WalletBalance - ?, "
                + "LifetimeSpending = LifetimeSpending + ?, "
                + "TotalKWhConsumed = TotalKWhConsumed + ? "
                + "WHERE UserId = ?";

        String createInvoiceSQL = "INSERT INTO UserInvoices "
                + "(UserInvoiceId, InvoiceNumber, UserId, SessionId, Amount, Status, IssueDate, PaidAt, PaymentMethod, Content) "
                + "VALUES (?, ?, ?, ?, ?, 'Paid', GETDATE(), GETDATE(), 'Wallet', ?)";

        String createTransactionSQL = "INSERT INTO Transactions "
                + "(TransactionId, UserInvoiceId, UserId, TransactionType, Amount, PaymentDetails, "
                + "WalletBalanceBefore, WalletBalanceAfter, Status, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, 'Charge Payment', ?, ?, ?, ?, 'Completed', GETDATE(), GETDATE())";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                double totalCost = 0;
                double energyDelivered = 0;
                String userId = null;
                double currentWalletBalance = 0;
                String sessionStatus = null;

                // STEP 0: Check if session is still active
                String checkSessionSQL = "SELECT Status, UserId FROM ChargingSessions WHERE SessionId = ?";
                try ( PreparedStatement stmt = conn.prepareStatement(checkSessionSQL)) {
                    stmt.setString(1, sessionId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        sessionStatus = rs.getString("Status");
                        userId = rs.getString("UserId");

                        if (!"Active".equals(sessionStatus)) {
                            conn.rollback();
                            System.out.println("[INFO] Session already stopped or not active: " + sessionId);
                            return false;
                        }
                    } else {
                        conn.rollback();
                        System.out.println("[ERROR] Session not found: " + sessionId);
                        return false;
                    }
                }

                // STEP 1: Update session and get cost + energy
                try ( PreparedStatement stmt = conn.prepareStatement(updateSessionSQL)) {
                    stmt.setString(1, sessionId);
                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.out.println("No active session found with ID: " + sessionId);
                        return false;
                    }
                    System.out.println("Updated " + result + " charging session record");
                }

                // STEP 2: Get session info (cost, energy, userId)
                String getSessionSQL = "SELECT TotalCost, EnergyDeliveredKWH, UserId FROM ChargingSessions WHERE SessionId = ?";
                try ( PreparedStatement stmt = conn.prepareStatement(getSessionSQL)) {
                    stmt.setString(1, sessionId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        totalCost = rs.getDouble("TotalCost");
                        energyDelivered = rs.getDouble("EnergyDeliveredKWH");
                        userId = rs.getString("UserId");
                        System.out.println("[DEBUG] Session cost: " + totalCost + ", Energy: " + energyDelivered + ", UserId: " + userId);
                    }
                }

                // STEP 3: Get current wallet balance
                String getWalletSQL = "SELECT WalletBalance FROM Users WHERE UserId = ?";
                try ( PreparedStatement stmt = conn.prepareStatement(getWalletSQL)) {
                    stmt.setString(1, userId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        currentWalletBalance = rs.getDouble("WalletBalance");
                        System.out.println("[DEBUG] Current wallet: " + currentWalletBalance);

                        //CHỈ VALIDATE - KHÔNG ĐIỀU CHỈNH
//                        if (currentWalletBalance + 1e-6 < totalCost) {
//                            conn.rollback();
//                            System.out.println("[ERROR] Insufficient balance. Required: " + totalCost
//                                    + ", Available: " + currentWalletBalance);
//                            return false; // ← Trả về false để trigger error handling
//                        }
                    }
                }

                // STEP 3.5: Adjust totalCost if it exceeds wallet balance
                if (totalCost > currentWalletBalance) {
                    System.out.println("[WARN] totalCost exceeds wallet balance. Adjusting...");
                    totalCost = currentWalletBalance; // chỉ trừ tối đa số tiền hiện có
                    // STEP 3.6: Update TotalCost in ChargingSessions if adjusted
                    String adjustSessionCostSQL = "UPDATE ChargingSessions SET TotalCost = ? WHERE SessionId = ?";
                    try ( PreparedStatement stmt = conn.prepareStatement(adjustSessionCostSQL)) {
                        stmt.setDouble(1, totalCost);
                        stmt.setString(2, sessionId);
                        int updated = stmt.executeUpdate();
                        if (updated > 0) {
                            System.out.println("[INFO] Adjusted TotalCost in ChargingSessions to match wallet balance: " + totalCost);
                        }
                    }
                }

                // STEP 4: Deduct wallet balance
                try ( PreparedStatement stmt = conn.prepareStatement(deductWalletSQL)) {
                    stmt.setDouble(1, totalCost); // Deduct from wallet
                    stmt.setDouble(2, totalCost); // Add to lifetime spending
                    stmt.setDouble(3, energyDelivered); // Add to total kWh consumed
                    stmt.setString(4, userId);

                    int updated = stmt.executeUpdate();
                    if (updated > 0) {
                        System.out.println("[DEBUG] Wallet deducted: " + totalCost + " VND for user: " + userId);
                    } else {
                        conn.rollback();
                        System.out.println("[ERROR] Failed to deduct wallet balance");
                        return false;
                    }
                }

                // STEP 5: Tạo UserInvoice
                String userInvoiceId = UUID.randomUUID().toString();
                String invoiceNumber = generateInvoiceNumber();
                String content = "Charging session payment - Session ID: " + sessionId.substring(0, 8);

                try ( PreparedStatement stmt = conn.prepareStatement(createInvoiceSQL)) {
                    stmt.setString(1, userInvoiceId);
                    stmt.setString(2, invoiceNumber);
                    stmt.setString(3, userId);
                    stmt.setString(4, sessionId);
                    stmt.setDouble(5, totalCost);
                    stmt.setString(6, content);

                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.out.println("[ERROR] Failed to create invoice");
                        return false;
                    }
                    System.out.println("[DEBUG] Invoice created: " + invoiceNumber);
                }

                // STEP 6: Tạo Transaction với WalletBalanceBefore và WalletBalanceAfter
                String transactionId = UUID.randomUUID().toString();
                double walletBalanceAfter = currentWalletBalance - totalCost;
                String paymentDetails = "Charged " + String.format("%.2f", energyDelivered)
                        + " kWh - Cost: " + String.format("%.0f", totalCost) + " VND";

                try ( PreparedStatement stmt = conn.prepareStatement(createTransactionSQL)) {
                    stmt.setString(1, transactionId);
                    stmt.setString(2, userInvoiceId);
                    stmt.setString(3, userId);
                    stmt.setDouble(4, totalCost);
                    stmt.setString(5, paymentDetails);
                    stmt.setDouble(6, currentWalletBalance); // ✅ Lấy từ database
                    stmt.setDouble(7, walletBalanceAfter);   // ✅ Tính toán: before - cost

                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.out.println("[ERROR] Failed to create transaction");
                        return false;
                    }
                    System.out.println("[DEBUG] Transaction created: " + transactionId);
                    System.out.println("[DEBUG] Wallet Balance Before: " + currentWalletBalance);
                    System.out.println("[DEBUG] Wallet Balance After: " + walletBalanceAfter);
                }

                // STEP 7: Update connector status
                try ( PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setString(1, sessionId);
                    stmt.executeUpdate();
                    System.out.println("Connector status updated to Available");
                }

                conn.commit();
                System.out.println("[SUCCESS] Stopped charging session: " + sessionId);
                System.out.println("[SUCCESS] Invoice: " + invoiceNumber + ", Transaction: " + transactionId);
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("[ERROR] Error stopping charging session: " + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Database connection error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    private String generateInvoiceNumber() {
        return "INV-" + System.currentTimeMillis() + "-" + (int) (Math.random() * 1000);
    }

    //Dùng khi driver đang đăng nhập, và bạn cần hiển thị cho họ các phiên sạc đang diễn ra của chính họ.
    public List<ChargingSessionDTO> getActiveSessionsByUser(String userId) {
        updateActiveSessionsEnergy();

        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_AC, v.MaxChargingPowerKW_DC, "
                + "v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationId, station.StationName, pole.PoleName, "
                + "c.ChargingType, c.ChargingLevel, c.MaxPowerKW "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.UserId = ? AND cs.Status = 'Active' "
                + "ORDER BY cs.StartTime DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setBookingId(rs.getString("BookingId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));

                // Vehicle battery capacity
                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 75.0);

                String chargingType = rs.getString("ChargingType");
                String chargingLevel = rs.getString("ChargingLevel");
                double connectorMaxPower = rs.getDouble("MaxPowerKW");

                Double vehicleMaxPowerAC = rs.getObject("MaxChargingPowerKW_AC") != null
                        ? rs.getDouble("MaxChargingPowerKW_AC") : null;
                Double vehicleMaxPowerDC = rs.getObject("MaxChargingPowerKW_DC") != null
                        ? rs.getDouble("MaxChargingPowerKW_DC") : null;

                double effectiveMaxPower;

                if (chargingLevel != null && chargingLevel.equalsIgnoreCase("DC")) {
                    // DC charging - use DC power limit
                    effectiveMaxPower = (vehicleMaxPowerDC != null)
                            ? Math.min(connectorMaxPower, vehicleMaxPowerDC)
                            : connectorMaxPower;
                } else {
                    // AC charging - use AC power limit
                    effectiveMaxPower = (vehicleMaxPowerAC != null)
                            ? Math.min(connectorMaxPower, vehicleMaxPowerAC)
                            : connectorMaxPower;
                }

                session.setMaxChargingPowerKW(effectiveMaxPower);

                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                }

                session.setLicensePlate(rs.getString("LicensePlate"));
                session.setStationName(rs.getString("StationName"));
                session.setPoleName(rs.getString("PoleName"));
                session.setConnectorType(rs.getString("ChargingType"));

                System.out.println("[DEBUG] Session loaded - Connector: " + chargingType
                        + " (" + chargingLevel + ")"
                        + ", Connector Max: " + connectorMaxPower + "kW"
                        + ", Vehicle AC: " + vehicleMaxPowerAC + "kW"
                        + ", Vehicle DC: " + vehicleMaxPowerDC + "kW"
                        + " → Effective: " + effectiveMaxPower + "kW");

                sessions.add(session);
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting active sessions: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    //Dùng khi hệ thống (ví dụ ChargingSessionMonitorJob) cần quét toàn bộ các phiên đang hoạt động — bất kể của ai.
    public List<ChargingSessionDTO> getActiveSessions() {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, "
                + "cs.StartTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE cs.Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));

                // Vehicle info
                session.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));
                session.setMaxChargingPowerKW(rs.getDouble("MaxChargingPowerKW_DC"));

                sessions.add(session);
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting active sessions: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public List<ChargingSessionDTO> getTodayChargingSessions(String userId) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_AC, v.MaxChargingPowerKW_DC, "
                + "v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationId, station.StationName, pole.PoleName, "
                + "c.ChargingType, c.ChargingLevel, c.MaxPowerKW "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.UserId = ? AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE) "
                + "ORDER BY cs.StartTime DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setBookingId(rs.getString("BookingId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));

                // Station & Vehicle info
                session.setStationName(rs.getString("StationName"));
                session.setPoleName(rs.getString("PoleName"));
                String chargingType = rs.getString("ChargingType");
                session.setConnectorType(chargingType);

                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                if (batteryCapacity != null) {
                    session.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));
                }

                Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
                if (maxPower != null) {
                    session.setMaxChargingPowerKW(rs.getDouble("MaxChargingPowerKW_DC"));
                }

                double connectorMaxPower = rs.getDouble("MaxPowerKW");
                Double vehicleMaxPowerAC = rs.getObject("MaxChargingPowerKW_AC") != null
                        ? rs.getDouble("MaxChargingPowerKW_AC") : null;
                Double vehicleMaxPowerDC = rs.getObject("MaxChargingPowerKW_DC") != null
                        ? rs.getDouble("MaxChargingPowerKW_DC") : null;

                double effectiveMaxPower;

                String chargingLevel = rs.getString("ChargingLevel");

                if (chargingLevel != null && chargingLevel.equalsIgnoreCase("DC")) {
                    // DC fast charging
                    effectiveMaxPower = (vehicleMaxPowerDC != null)
                            ? Math.min(connectorMaxPower, vehicleMaxPowerDC)
                            : connectorMaxPower;
                } else {
                    // AC slow charging
                    effectiveMaxPower = (vehicleMaxPowerAC != null)
                            ? Math.min(connectorMaxPower, vehicleMaxPowerAC)
                            : connectorMaxPower;
                }
                session.setMaxChargingPowerKW(effectiveMaxPower);

                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                System.out.println("[DEBUG] Today session - Type: " + chargingType
                        + " (" + chargingLevel + "), Connector Max: " + connectorMaxPower + "kW"
                        + ", Vehicle AC: " + vehicleMaxPowerAC + "kW"
                        + ", Vehicle DC: " + vehicleMaxPowerDC + "kW"
                        + " Effective: " + effectiveMaxPower + "kW");

                sessions.add(session);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting today's charging sessions: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public List<ChargingSessionDTO> getSessionsByBookingId(String bookingId) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationName, pole.PoleName, c.ChargingType "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.BookingId = ? "
                + "ORDER BY cs.StartTime DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, bookingId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setBookingId(rs.getString("BookingId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                session.setStationName(rs.getString("StationName"));
                session.setPoleName(rs.getString("PoleName"));
                session.setConnectorType(rs.getString("ChargingType"));

                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                sessions.add(session);
            }

            System.out.println("[DEBUG] Found " + sessions.size() + " sessions for booking: " + bookingId);

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting sessions by bookingId: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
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
                Object acPowerObj = rs.getObject("MaxChargingPowerKW_AC");
                vehicle.setMaxChargingPowerKW_AC(acPowerObj != null ? rs.getDouble("MaxChargingPowerKW_AC") : null);

                Object dcPowerObj = rs.getObject("MaxChargingPowerKW_DC");
                vehicle.setMaxChargingPowerKW_DC(dcPowerObj != null ? rs.getDouble("MaxChargingPowerKW_DC") : null);

                vehicles.add(vehicle);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting user vehicles: " + e.getMessage());
            e.printStackTrace();
        }

        return vehicles;
    }

    // Utility methods
    public void updateActiveSessionsEnergy() {
        String updateSQL = "UPDATE cs SET "
                + "cs.EnergyDeliveredKWH = CASE "
                + "    WHEN DATEDIFF(SECOND, cs.StartTime, GETDATE()) <= 0 THEN 0 "
                + "    ELSE CAST(DATEDIFF(SECOND, cs.StartTime, GETDATE()) AS FLOAT) / 3600.0 * "
                + "         CASE "
                + "             WHEN c.ChargingLevel = 'DC' THEN LEAST(c.MaxPowerKW, ISNULL(v.MaxChargingPowerKW_DC, c.MaxPowerKW)) "
                + "             ELSE LEAST(c.MaxPowerKW, ISNULL(v.MaxChargingPowerKW_AC, c.MaxPowerKW))"
                + "         END "
                + "END, "
                + "cs.TotalCost = cs.EnergyDeliveredKWH * cs.AppliedPricePerKWH "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE cs.Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(updateSQL)) {

            int updated = stmt.executeUpdate();
            if (updated > 0) {
                System.out.println("[DEBUG] [DEMO MODE 5X] Auto-updated energy for " + updated + " active sessions");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error updating session energy: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public boolean startQRChargingSession(String userId, String stationId, String poleId, String connectorId) {
        BookingDAO bookingDAO = new BookingDAO();
        String bookingIdToUse = null;

        try {

            // ✅ STEP 0: Auto-expire old bookings first
            System.out.println("[INFO] Checking for expired bookings...");
            bookingDAO.expireOldBookings();

            // STEP 1: Check if current user has valid booking for this connector
            BookingDTO userBooking = bookingDAO.getValidBookingForConnector(userId, connectorId);

            if (userBooking != null) {
                System.out.println("[INFO] User has valid booking: " + userBooking.getBookingId());
                bookingIdToUse = userBooking.getBookingId();
            } else {
                // No booking - check if someone else has ACTIVE booking
                boolean isBookedByOther = bookingDAO.isConnectorBookedByOtherUser(connectorId, userId);

                if (isBookedByOther) {
                    System.out.println("[ERROR] Connector is actively booked by another user");
                    return false;
                } else {
                    System.out.println("[INFO] No active booking - allowing walk-in charging");
                    bookingIdToUse = null;
                }
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Booking validation failed: " + e.getMessage());
            e.printStackTrace();
            return false;
        }

        // Get user's vehicle
        String getUserVehicleSQL = "SELECT TOP 1 VehicleId, SupportedConnectors FROM Vehicles "
                + "WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";

        String verifyConnectorSQL = "SELECT c.ConnectorId, c.ChargingType, c.BasePricePerKWH, c.Status "
                + "FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE cs.StationId = ? AND cp.PoleId = ? AND c.ConnectorId = ? "
                + "AND c.Status IN ('Available', 'Booking')";

        try ( Connection conn = DBUtils.getConnection()) {
            String vehicleId = null;
            String supportedConnectors = null;

            // Get user's vehicle
            try ( PreparedStatement stmt = conn.prepareStatement(getUserVehicleSQL)) {
                stmt.setString(1, userId);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    vehicleId = rs.getString("VehicleId");
                    supportedConnectors = rs.getString("SupportedConnectors");
                    System.out.println("[INFO] Found vehicle: " + vehicleId);
                } else {
                    System.out.println("[ERROR] No vehicle found for user: " + userId);
                    return false;
                }
            }

            // Verify connector availability and compatibility
            String connectorType = null;
            try ( PreparedStatement stmt = conn.prepareStatement(verifyConnectorSQL)) {
                stmt.setString(1, stationId);
                stmt.setString(2, poleId);
                stmt.setString(3, connectorId);
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    connectorType = rs.getString("ChargingType");
                    String status = rs.getString("Status");

                    System.out.println("[INFO] Connector type: " + connectorType + ", Status: " + status);

                    // Check vehicle compatibility
                    if (supportedConnectors != null) {
                        String cleanConnectors = supportedConnectors.replace("[", "").replace("]", "").replace("\"", "");
                        if (!cleanConnectors.contains(connectorType)) {
                            System.out.println("[ERROR] Vehicle doesn't support connector type: " + connectorType);
                            return false;
                        }
                    }
                } else {
                    System.out.println("[ERROR] Connector not available or not found");
                    return false;
                }
            }

            // Start charging session WITH BookingId
            boolean sessionStarted = startChargingSession(userId, vehicleId, connectorId, bookingIdToUse);

            if (sessionStarted && bookingIdToUse != null) {
                // Mark booking as used/confirmed
                try {
                    bookingDAO.updateBookingStatus(bookingIdToUse, "Confirmed");
                    System.out.println("[INFO] Booking marked as confirmed: " + bookingIdToUse);
                } catch (Exception e) {
                    System.out.println("[WARN] Failed to update booking status: " + e.getMessage());
                }
            }

            return sessionStarted;

        } catch (Exception e) {
            System.out.println("[ERROR] Error in startQRChargingSession: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public ChargingSessionDTO getSessionByIdAfterStop(String sessionId) {
        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "cs.BasePricePerKWH, cs.AppliedPricePerKWH, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC, v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationId, station.StationName, pole.PoleName, c.ChargingType "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.SessionId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, sessionId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();

                // Basic session info
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setBookingId(rs.getString("BookingId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                session.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                session.setAppliedPricePerKWH(rs.getDouble("AppliedPricePerKWH"));

                // Vehicle info với null check
                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
//            String licensePlate = rs.getString("LicensePlate");

                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                } else {
                    session.setVehicleName("Unknown Vehicle");
                }

                session.setLicensePlate(rs.getString("LicensePlate"));

                // Battery capacity
                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 75.0);

                // Max charging power
                Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
                session.setMaxChargingPowerKW(maxPower != null ? rs.getDouble("MaxChargingPowerKW_DC") : 50.0);

                // Station info
                String stationName = rs.getString("StationName");
                session.setStationName(stationName != null ? stationName : "Unknown Station");

                String poleName = rs.getString("PoleName");
                session.setPoleName(poleName != null ? poleName : "Unknown Pole");

                String connectorType = rs.getString("ChargingType");
                session.setConnectorType(connectorType != null ? connectorType : "Unknown Type");

                System.out.println("[DEBUG] Session retrieved - Vehicle: " + session.getVehicleName()
                        + ", License: " + session.getLicensePlate()
                        + ", Station: " + session.getStationName()
                        + ", Cost: " + session.getTotalCost());

                return session;
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting session by ID: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public List<ChargingSessionDTO> getAllSessionsByUser(String userId) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "cs.BasePricePerKWH, cs.AppliedPricePerKWH, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC, v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationId, station.StationName, pole.PoleName, c.ChargingType "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.UserId = ? "
                + "ORDER BY cs.StartTime DESC"; // Mới nhất trước

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();

                // Basic session info
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setBookingId(rs.getString("BookingId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                session.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                session.setAppliedPricePerKWH(rs.getDouble("AppliedPricePerKWH"));

                // Vehicle info với null check
                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                } else {
                    session.setVehicleName("Unknown Vehicle");
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                // Battery capacity
                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 75.0);

                // Max charging power
                Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
                session.setMaxChargingPowerKW(maxPower != null ? rs.getDouble("MaxChargingPowerKW_DC") : 50.0);

                // Station info
                String stationName = rs.getString("StationName");
                session.setStationName(stationName != null ? stationName : "Unknown Station");

                String poleName = rs.getString("PoleName");
                session.setPoleName(poleName != null ? poleName : "Unknown Pole");

                String connectorType = rs.getString("ChargingType");
                session.setConnectorType(connectorType != null ? connectorType : "Unknown Type");

                sessions.add(session);
            }

            System.out.println("[DEBUG] Retrieved " + sessions.size() + " sessions for user: " + userId);

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting all sessions by user: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public List<ChargingSessionDTO> getAllSessionsByUserAndDateRange(String userId, String startDate, String endDate) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        StringBuilder sql = new StringBuilder("SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "cs.BasePricePerKWH, cs.AppliedPricePerKWH, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_DC, v.BrandName, v.ModelName, v.LicensePlate, "
                + "station.StationId, station.StationName, pole.PoleName, c.ChargingType "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "LEFT JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE cs.UserId = ?");

        // Add date filters if provided
        if (startDate != null && !startDate.isEmpty()) {
            sql.append(" AND CAST(cs.StartTime AS DATE) >= ?");
        }
        if (endDate != null && !endDate.isEmpty()) {
            sql.append(" AND CAST(cs.StartTime AS DATE) <= ?");
        }

        sql.append(" ORDER BY cs.StartTime DESC");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;
            stmt.setString(paramIndex++, userId);

            if (startDate != null && !startDate.isEmpty()) {
                stmt.setString(paramIndex++, startDate);
            }
            if (endDate != null && !endDate.isEmpty()) {
                stmt.setString(paramIndex++, endDate);
            }

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();

                // Basic session info
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setBookingId(rs.getString("BookingId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                session.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                session.setAppliedPricePerKWH(rs.getDouble("AppliedPricePerKWH"));

                // Vehicle info với null check
                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                } else {
                    session.setVehicleName("Unknown Vehicle");
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                // Battery capacity
                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 75.0);

                // Max charging power
                Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
                session.setMaxChargingPowerKW(maxPower != null ? rs.getDouble("MaxChargingPowerKW_DC") : 50.0);

                // Station info
                String stationName = rs.getString("StationName");
                session.setStationName(stationName != null ? stationName : "Unknown Station");

                String poleName = rs.getString("PoleName");
                session.setPoleName(poleName != null ? poleName : "Unknown Pole");

                String connectorType = rs.getString("ChargingType");
                session.setConnectorType(connectorType != null ? connectorType : "Unknown Type");

                sessions.add(session);
            }

            System.out.println("[DEBUG] Retrieved " + sessions.size() + " sessions for user: " + userId
                    + " (from: " + startDate + " to: " + endDate + ")");

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting sessions by user and date range: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public int expireOldBookings() throws Exception {
        String expireBookingsSql = "UPDATE Bookings "
                + "SET Status = 'Expired' "
                + "WHERE Status = 'Active' "
                + "AND GETDATE() > EndTime";

        String releaseConnectorsSql = "UPDATE Connectors "
                + "SET Status = 'Available' "
                + "WHERE ConnectorId IN ( "
                + "  SELECT ConnectorId FROM Bookings "
                + "  WHERE Status = 'Expired' "
                + "  AND ConnectorId IN ( "
                + "    SELECT ConnectorId FROM Connectors WHERE Status = 'Booking' "
                + "  ) "
                + ")";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            int expiredCount = 0;

            // Expire old bookings
            try ( PreparedStatement ps = conn.prepareStatement(expireBookingsSql)) {
                expiredCount = ps.executeUpdate();
                System.out.println("[DEBUG] Expired " + expiredCount + " old bookings");
            }

            // Release connectors
            if (expiredCount > 0) {
                try ( PreparedStatement ps = conn.prepareStatement(releaseConnectorsSql)) {
                    int releasedCount = ps.executeUpdate();
                    System.out.println("[DEBUG] Released " + releasedCount + " connectors from expired bookings");
                }
            }

            conn.commit();
            return expiredCount;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error expiring old bookings: " + e.getMessage());
        }
    }

    public List<BookingDTO> getExpiredBookings(String userId) throws Exception {
        List<BookingDTO> bookings = new ArrayList<>();

        String sql = "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, b.CreatedAt, "
                + "s.StationName, p.PoleName, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations s ON p.StationId = s.StationId "
                + "WHERE b.UserId = ? AND b.Status = 'Expired' "
                + "AND b.CreatedAt >= DATEADD(DAY, -7, GETDATE()) "
                + // Last 7 days only
                "ORDER BY b.EndTime DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                booking.setStationName(rs.getString("StationName"));
                booking.setPoleName(rs.getString("PoleName"));
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                booking.setBookingFee(BOOKING_FEE);

                bookings.add(booking);
            }
        }

        return bookings;
    }

    public boolean isConnectorInUse(String connectorId) {
        String sql = "SELECT COUNT(*) AS InUseCount FROM ChargingSessions "
                + "WHERE ConnectorId = ? AND Status = 'Active'";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, connectorId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("InUseCount") > 0; // Nếu có phiên sạc đang active, trả về true
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error checking connector usage: " + e.getMessage());
            e.printStackTrace();
        }
        return false; // Mặc định trả về false nếu có lỗi
    }

    public boolean isConnectorExist(String stationId, String poleId, String connectorId) {
        String sql = "SELECT COUNT(*) AS Count FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE cs.StationId = ? AND cp.PoleId = ? AND c.ConnectorId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, stationId);
            stmt.setString(2, poleId);
            stmt.setString(3, connectorId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("Count") > 0; // Nếu tồn tại, trả về true
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error checking connector validity: " + e.getMessage());
            e.printStackTrace();
        }
        return false; // Mặc định trả về false nếu có lỗi
    }
}
