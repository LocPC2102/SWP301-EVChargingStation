package dao;

import dto.BookingDTO;
import dto.ChargingSessionDTO;
import dto.Vehicle;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public class ChargingSessionDAO {

    public Map<String, Object> getTotalStatsByUserAndDateRange(String userId, String startDate, String endDate) {
        Map<String, Object> stats = new HashMap<>();

        StringBuilder sql = new StringBuilder(
                "SELECT "
                + "COUNT(*) as TotalSessions, "
                + "SUM(EnergyDeliveredKWH) as TotalEnergy, "
                + "SUM(TotalCost) as TotalCost, "
                + "SUM(DATEDIFF(SECOND, StartTime, EndTime)) AS TotalSeconds "
                + "FROM ChargingSessions "
                + "WHERE UserId = ? AND Status = 'Completed'"
        );

        if (startDate != null && !startDate.isEmpty()) {
            sql.append(" AND CAST(StartTime AS DATE) >= ?");
        }
        if (endDate != null && !endDate.isEmpty()) {
            sql.append(" AND CAST(StartTime AS DATE) <= ?");
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;
            ps.setString(paramIndex++, userId);

            if (startDate != null && !startDate.isEmpty()) {
                ps.setString(paramIndex++, startDate);
            }
            if (endDate != null && !endDate.isEmpty()) {
                ps.setString(paramIndex++, endDate);
            }

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                stats.put("totalSessions", rs.getInt("TotalSessions"));
                stats.put("totalEnergy", rs.getDouble("TotalEnergy"));
                stats.put("totalCost", rs.getDouble("TotalCost"));

                // Format charging time
                long totalSeconds = rs.getLong("TotalSeconds");
                long hours = totalSeconds / 3600;
                long minutes = (totalSeconds % 3600) / 60;
                stats.put("totalChargingTime", hours + "h " + minutes + "m");
            } else {
                // Default values if no data
                stats.put("totalSessions", 0);
                stats.put("totalEnergy", 0.0);
                stats.put("totalCost", 0.0);
                stats.put("totalChargingTime", "0h 0m");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting total stats: " + e.getMessage());
            e.printStackTrace();
            // Return default values on error
            stats.put("totalSessions", 0);
            stats.put("totalEnergy", 0.0);
            stats.put("totalCost", 0.0);
            stats.put("totalChargingTime", "0h 0m");
        }

        return stats;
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
            System.out.println("[ERROR] Error getting this month's total cost: - ChargingSessionDAO.java:79" + e.getMessage());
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
            System.out.println("[ERROR] Error getting today's total cost: - ChargingSessionDAO.java:116" + e.getMessage());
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
            System.out.println("[ERROR] Error getting today's charging count: - ChargingSessionDAO.java:133" + e.getMessage());
            e.printStackTrace();
        }
        return 0;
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
                + "END "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE cs.SessionId = ? AND cs.Status = 'Active'";

        String getCurrentStatusSQL
                = "SELECT p.Status as PoleStatus, s.Status as StationStatus, cs.ConnectorId "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations s ON p.StationId = s.StationId "
                + "WHERE cs.SessionId = ?";

        String updateConnectorSQL = "UPDATE Connectors SET Status = ? WHERE ConnectorId = ?";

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

        String updateSubscriptionUsedKWhSQL = "UPDATE UserSubscriptions SET UsedFreeKWH = UsedFreeKWH + ? "
                + "WHERE UserId = ? AND Status = 'Active' AND EndDate > GETDATE()";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                double totalCost = 0;
                double originalCost = 0;
                double energyDelivered = 0;
                String userId = null;
                String connectorId = null;
                double walletBalanceBefore = 0;
                double appliedPricePerKWH = 0;
                String sessionStatus = null;

                String poleStatus = null;
                String stationStatus = null;

                // Subscription info
                String planName = "No Plan";
                double freeKWhRemaining = 0;
                double discountPercent = 0;
                double freeKWhUsedInSession = 0;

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
                            System.out.println("[INFO] Session already stopped or not active: - ChargingSessionDAO.java:281" + sessionId);
                            return false;
                        }
                    } else {
                        conn.rollback();
                        System.out.println("[ERROR] Session not found: - ChargingSessionDAO.java:286" + sessionId);
                        return false;
                    }
                }

                // STEP 1: Update session energy
                try ( PreparedStatement stmt = conn.prepareStatement(updateSessionSQL)) {
                    stmt.setString(1, sessionId);
                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.out.println("❌ No active session found with ID: - ChargingSessionDAO.java:297" + sessionId);
                        return false;
                    }
                    System.out.println("✅ Updated - ChargingSessionDAO.java:300" + result + " charging session record");
                }

                // STEP 2: Get session info
                String getSessionSQL = "SELECT cs.EnergyDeliveredKWH, cs.UserId, cs.BasePricePerKWH, cs.AppliedPricePerKWH "
                        + "FROM ChargingSessions cs WHERE cs.SessionId = ?";
                try ( PreparedStatement stmt = conn.prepareStatement(getSessionSQL)) {
                    stmt.setString(1, sessionId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        energyDelivered = rs.getDouble("EnergyDeliveredKWH");
                        userId = rs.getString("UserId");
                        double basePricePerKWH = rs.getDouble("BasePricePerKWH");
                        appliedPricePerKWH = rs.getDouble("AppliedPricePerKWH");
                        originalCost = energyDelivered * basePricePerKWH;
                        System.out.println("📊 Session info  Energy: - ChargingSessionDAO.java:313" + energyDelivered + " kWh, UserId: " + userId);
                    }
                }

                // ✅ STEP 2.5: QUERY REAL-TIME STATION/POLE STATUS
                try ( PreparedStatement stmt = conn.prepareStatement(getCurrentStatusSQL)) {
                    stmt.setString(1, sessionId);
                    ResultSet rs = stmt.executeQuery();

                    if (rs.next()) {
                        poleStatus = rs.getString("PoleStatus");
                        stationStatus = rs.getString("StationStatus");
                        connectorId = rs.getString("ConnectorId");
                        System.out.println("🔍 Real-time status - Station: " + stationStatus + ", Pole: " + poleStatus);
                    }
                }

                // STEP 3: CHECK ACTIVE SUBSCRIPTION
                String getSubscriptionSQL = "SELECT us.UserSubscriptionId, sp.PlanName, sp.MonthlyFreeKWH, "
                        + "sp.PriceDiscountPercent, us.UsedFreeKWH, us.FreeKWhResetDate "
                        + "FROM UserSubscriptions us "
                        + "INNER JOIN SubscriptionPlans sp ON us.PlanId = sp.PlanId "
                        + "WHERE us.UserId = ? AND us.Status = 'Active' AND us.EndDate > GETDATE()";

                try ( PreparedStatement stmt = conn.prepareStatement(getSubscriptionSQL)) {
                    stmt.setString(1, userId);
                    ResultSet rs = stmt.executeQuery();

                    if (rs.next()) {
                        planName = rs.getString("PlanName");
                        double monthlyFreeKWH = rs.getDouble("MonthlyFreeKWH");
                        discountPercent = rs.getDouble("PriceDiscountPercent");
                        double usedFreeKWH = rs.getDouble("UsedFreeKWH");

                        freeKWhRemaining = Math.max(0, monthlyFreeKWH - usedFreeKWH);

                        System.out.println("Active subscription: - ChargingSessionDAO.java:336" + planName);
                        System.out.println("Monthly Free kWh: - ChargingSessionDAO.java:337" + monthlyFreeKWH);
                        System.out.println("Used Free kWh: - ChargingSessionDAO.java:338" + usedFreeKWH);
                        System.out.println("Remaining Free kWh: - ChargingSessionDAO.java:339" + freeKWhRemaining);
                        System.out.println("Discount: - ChargingSessionDAO.java:340" + discountPercent + "%");
                    } else {
                        System.out.println("⚠️ No active subscription found for user - ChargingSessionDAO.java:342");
                    }
                }

                // STEP 4: CALCULATE COST WITH SUBSCRIPTION
                double chargableKWh = energyDelivered;

                // Trừ Free kWh trước
                if (freeKWhRemaining > 0) {
                    if (energyDelivered <= freeKWhRemaining) {
                        freeKWhUsedInSession = energyDelivered;
                        chargableKWh = 0;
                        System.out.println("Entire session covered by Free kWh ( - ChargingSessionDAO.java:354" + freeKWhUsedInSession + " kWh)");
                    } else {
                        freeKWhUsedInSession = freeKWhRemaining;
                        chargableKWh = energyDelivered - freeKWhRemaining;
                        System.out.println("Used - ChargingSessionDAO.java:358" + freeKWhUsedInSession + " Free kWh, charging " + chargableKWh + " kWh");
                    }
                }

                // Áp dụng discount cho phần còn lại
                if (chargableKWh > 0 && discountPercent > 0) {
                    double discountMultiplier = (100 - discountPercent) / 100.0;
                    totalCost = chargableKWh * appliedPricePerKWH * discountMultiplier;
                    System.out.println("Cost after - ChargingSessionDAO.java:366" + discountPercent + "% discount: " + totalCost + " VND");
                } else if (chargableKWh > 0) {
                    totalCost = chargableKWh * appliedPricePerKWH;
                    System.out.println("Cost (no discount): - ChargingSessionDAO.java:369" + totalCost + " VND");
                } else {
                    totalCost = 0;
                    System.out.println("Total cost: 0 VND (covered by Free kWh) - ChargingSessionDAO.java:372");
                }

                // STEP 5: UPDATE ChargingSession với TotalCost đã tính
                String updateCostSQL = "UPDATE ChargingSessions SET TotalCost = ? WHERE SessionId = ?";
                try ( PreparedStatement stmt = conn.prepareStatement(updateCostSQL)) {
                    stmt.setDouble(1, totalCost);
                    stmt.setString(2, sessionId);
                    stmt.executeUpdate();
                    System.out.println("✅ Updated session cost: - ChargingSessionDAO.java:381" + totalCost);
                }

                // STEP 6: UPDATE UserSubscriptions UsedFreeKWH
                if (freeKWhUsedInSession > 0) {
                    try ( PreparedStatement stmt = conn.prepareStatement(updateSubscriptionUsedKWhSQL)) {
                        stmt.setDouble(1, freeKWhUsedInSession);
                        stmt.setString(2, userId);
                        int updated = stmt.executeUpdate();
                        if (updated > 0) {
                            System.out.println("✅ Updated subscription UsedFreeKWH: + - ChargingSessionDAO.java:391" + freeKWhUsedInSession + " kWh");
                        }
                    }
                }

                // STEP 7: Check wallet balance
                String checkBalanceSQL = "SELECT WalletBalance FROM Users WHERE UserId = ?";
                try ( PreparedStatement stmt = conn.prepareStatement(checkBalanceSQL)) {
                    stmt.setString(1, userId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        walletBalanceBefore = rs.getDouble("WalletBalance");

                        // Adjust totalCost if it exceeds wallet balance
                        if (totalCost > walletBalanceBefore) {
                            System.out.println("[WARN] totalCost exceeds wallet balance. Adjusting... - ChargingSessionDAO.java:406");
                            totalCost = walletBalanceBefore;

                            // Update TotalCost in ChargingSessions if adjusted
                            String adjustSessionCostSQL = "UPDATE ChargingSessions SET TotalCost = ? WHERE SessionId = ?";
                            try ( PreparedStatement stmt2 = conn.prepareStatement(adjustSessionCostSQL)) {
                                stmt2.setDouble(1, totalCost);
                                stmt2.setString(2, sessionId);
                                int updated = stmt2.executeUpdate();
                                if (updated > 0) {
                                    System.out.println("[INFO] Adjusted TotalCost in ChargingSessions to match wallet balance: - ChargingSessionDAO.java:416" + totalCost);
                                }
                            }
                        }
                    }
                }

                // STEP 8: Deduct wallet balance
                if (totalCost > 0) {
                    try ( PreparedStatement stmt = conn.prepareStatement(deductWalletSQL)) {
                        stmt.setDouble(1, totalCost);
                        stmt.setDouble(2, totalCost);
                        stmt.setDouble(3, energyDelivered);
                        stmt.setString(4, userId);

                        int updated = stmt.executeUpdate();
                        if (updated > 0) {
                            System.out.println("✅ Wallet deducted: - ChargingSessionDAO.java:433" + totalCost + " VND");
                        } else {
                            conn.rollback();
                            System.out.println("❌ Failed to deduct wallet balance - ChargingSessionDAO.java:436");
                            return false;
                        }
                    }
                } else {
                    // Vẫn cập nhật TotalKWhConsumed nhưng không trừ tiền
                    String updateKWhOnlySQL = "UPDATE Users SET TotalKWhConsumed = TotalKWhConsumed + ? WHERE UserId = ?";
                    try ( PreparedStatement stmt = conn.prepareStatement(updateKWhOnlySQL)) {
                        stmt.setDouble(1, energyDelivered);
                        stmt.setString(2, userId);
                        stmt.executeUpdate();
                        System.out.println("✅ Updated TotalKWhConsumed (no payment required) - ChargingSessionDAO.java:447");
                    }
                }

                // STEP 9: Create invoice
                String userInvoiceId = UUID.randomUUID().toString();
                String invoiceNumber = generateInvoiceNumber();
                String content = String.format("Charging session: %.2f kWh (Plan: %s, Free kWh used: %.2f, Discount: %.0f%%)",
                        energyDelivered, planName, freeKWhUsedInSession, discountPercent);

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
                        System.out.println("❌ Failed to create invoice - ChargingSessionDAO.java:468");
                        return false;
                    }
                    System.out.println("✅ Invoice created: - ChargingSessionDAO.java:471" + invoiceNumber);
                }

                // STEP 10: Create transaction
                String transactionId = UUID.randomUUID().toString();
                double walletBalanceAfter = walletBalanceBefore - totalCost;
                String paymentDetails = String.format(
                        "{\"method\": \"wallet\", \"provider\": \"system\", \"sessionId\": \"%s\", "
                        + "\"plan\": \"%s\", \"freeKWhUsed\": %.2f, \"discount\": %.0f}",
                        sessionId, planName, freeKWhUsedInSession, discountPercent);

                try ( PreparedStatement stmt = conn.prepareStatement(createTransactionSQL)) {
                    stmt.setString(1, transactionId);
                    stmt.setString(2, userInvoiceId);
                    stmt.setString(3, userId);
                    stmt.setDouble(4, totalCost);
                    stmt.setString(5, paymentDetails);
                    stmt.setDouble(6, walletBalanceBefore);
                    stmt.setDouble(7, walletBalanceAfter);

                    int result = stmt.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.out.println("❌ Failed to create transaction - ChargingSessionDAO.java:494");
                        return false;
                    }
                    System.out.println("✅ Transaction created: - ChargingSessionDAO.java:497" + transactionId);
                    System.out.println("[DEBUG] Wallet Balance Before: - ChargingSessionDAO.java:498" + walletBalanceBefore);
                    System.out.println("[DEBUG] Wallet Balance After: - ChargingSessionDAO.java:499" + walletBalanceAfter);
                }

                // ✅ STEP 11: SMART UPDATE CONNECTOR STATUS
                String newConnectorStatus = "Available"; // Default

                if ("Maintenance".equals(poleStatus) || "Maintenance".equals(stationStatus)) {
                    newConnectorStatus = "Maintenance";
                } else if ("Inactive".equals(poleStatus) || "Inactive".equals(stationStatus)) {
                    newConnectorStatus = "Unavailable";
                } else if ("Active".equals(poleStatus) && "Active".equals(stationStatus)) {
                    newConnectorStatus = "Available";
                }

                try ( PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setString(1, newConnectorStatus);
                    stmt.setString(2, connectorId);
                    stmt.executeUpdate();
                    System.out.println("✅ Connector " + connectorId + " → " + newConnectorStatus);
                }

                conn.commit();
                System.out.println("======================================== - ChargingSessionDAO.java:510");
                System.out.println("✅ SESSION COMPLETED SUCCESSFULLY - ChargingSessionDAO.java:511");
                System.out.println("Session ID: - ChargingSessionDAO.java:512" + sessionId);
                System.out.println("Plan: - ChargingSessionDAO.java:513" + planName);
                System.out.println("Energy: - ChargingSessionDAO.java:514" + energyDelivered + " kWh");
                System.out.println("Free kWh used: - ChargingSessionDAO.java:515" + freeKWhUsedInSession + " kWh");
                System.out.println("Discount: - ChargingSessionDAO.java:516" + discountPercent + "%");
                System.out.println("Total cost: - ChargingSessionDAO.java:517" + totalCost + " VND");
                System.out.println("Invoice: - ChargingSessionDAO.java:518" + invoiceNumber);
                System.out.println("======================================== - ChargingSessionDAO.java:519");
                return true;

            } catch (SQLException e) {
                conn.rollback();
                System.out.println("❌ Error stopping charging session: - ChargingSessionDAO.java:524" + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("❌ Database connection error: - ChargingSessionDAO.java:530" + e.getMessage());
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

                System.out.println("[DEBUG] Session loaded  Connector: - ChargingSessionDAO.java:617" + chargingType
                        + " (" + chargingLevel + ")"
                        + ", Connector Max: " + connectorMaxPower + "kW"
                        + ", Vehicle AC: " + vehicleMaxPowerAC + "kW"
                        + ", Vehicle DC: " + vehicleMaxPowerDC + "kW"
                        + " → Effective: " + effectiveMaxPower + "kW");

                sessions.add(session);
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting active sessions: - ChargingSessionDAO.java:628" + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    //Dùng khi hệ thống (ví dụ ChargingSessionMonitorJob) cần quét toàn bộ các phiên đang hoạt động — bất kể của ai.
    public List<ChargingSessionDTO> getActiveSessions() {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        // ✅ QUERY ĐẦY ĐỦ THÔNG TIN (giống getActiveSessionsByUser)
        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, "
                + "cs.StartTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "v.BatteryCapacityKWH, v.MaxChargingPowerKW_AC, v.MaxChargingPowerKW_DC, "
                + "c.ChargingType, c.ChargingLevel, c.MaxPowerKW "
                + "FROM ChargingSessions cs "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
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

                // ✅ SET BATTERY CAPACITY (cần cho tính SOC)
                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 75.0);

                // ✅ SET MAX CHARGING POWER (để log debug)
                String chargingLevel = rs.getString("ChargingLevel");
                double connectorMaxPower = rs.getDouble("MaxPowerKW");

                Double vehicleMaxPowerAC = rs.getObject("MaxChargingPowerKW_AC") != null
                        ? rs.getDouble("MaxChargingPowerKW_AC") : null;
                Double vehicleMaxPowerDC = rs.getObject("MaxChargingPowerKW_DC") != null
                        ? rs.getDouble("MaxChargingPowerKW_DC") : null;

                double effectiveMaxPower;
                if (chargingLevel != null && chargingLevel.equalsIgnoreCase("DC")) {
                    effectiveMaxPower = vehicleMaxPowerDC != null
                            ? Math.min(connectorMaxPower, vehicleMaxPowerDC)
                            : connectorMaxPower;
                } else {
                    effectiveMaxPower = vehicleMaxPowerAC != null
                            ? Math.min(connectorMaxPower, vehicleMaxPowerAC)
                            : connectorMaxPower;
                }

                session.setMaxChargingPowerKW(effectiveMaxPower);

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

                System.out.println("[DEBUG] Today session  Type: - ChargingSessionDAO.java:756" + chargingType
                        + " (" + chargingLevel + "), Connector Max: " + connectorMaxPower + "kW"
                        + ", Vehicle AC: " + vehicleMaxPowerAC + "kW"
                        + ", Vehicle DC: " + vehicleMaxPowerDC + "kW"
                        + " Effective: " + effectiveMaxPower + "kW");

                sessions.add(session);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting today's charging sessions: - ChargingSessionDAO.java:765" + e.getMessage());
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

            System.out.println("[DEBUG] Found - ChargingSessionDAO.java:818" + sessions.size() + " sessions for booking: " + bookingId);

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting sessions by bookingId: - ChargingSessionDAO.java:821" + e.getMessage());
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
            System.out.println("[ERROR] Error getting user vehicles: - ChargingSessionDAO.java:855" + e.getMessage());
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
                System.out.println("[DEBUG] [DEMO MODE 5X] Autoupdated energy for - ChargingSessionDAO.java:883" + updated + " active sessions");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error updating session energy: - ChargingSessionDAO.java:886" + e.getMessage());
            e.printStackTrace();
        }
    }

    public boolean startQRChargingSession(String userId, String stationId, String poleId, String connectorId) {
        BookingDAO bookingDAO = new BookingDAO();
        String bookingIdToUse = null;
        String sessionId = UUID.randomUUID().toString();
        boolean shouldRefundBookingLimit = false; // ✅ FLAG để tracking

        String getPriceSQL = "SELECT BasePricePerKWH FROM Connectors WHERE ConnectorId = ?";

        String insertSessionSQL = "INSERT INTO ChargingSessions "
                + "(SessionId, UserId, VehicleId, ConnectorId, BookingId, "
                + "BasePricePerKWH, AppliedPricePerKWH, StartTime, Status, EnergyDeliveredKWH, TotalCost) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE(), 'Active', 0, 0)";
        String updateConnectorSQL = "UPDATE Connectors SET Status = 'Charging' WHERE ConnectorId = ?";

        // Get user's vehicle
        String getUserVehicleSQL = "SELECT TOP 1 VehicleId, SupportedConnectors FROM Vehicles "
                + "WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";

        String verifyConnectorSQL = "SELECT c.ConnectorId, c.ChargingType, c.BasePricePerKWH, c.Status "
                + "FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE cs.StationId = ? AND cp.PoleId = ? AND c.ConnectorId = ? "
                + "AND c.Status IN ('Available', 'Booking') AND cs.Status IN ('Active')"
                + "AND cp.Status IN ('Active')";
        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                // ✅ STEP 1: Expire old bookings first
                System.out.println("[DEBUG] ===== STARTING CHARGING SESSION =====");
                bookingDAO.expireOldBookings();

                // ✅ STEP 2: Check if user has valid booking
                BookingDTO userBooking = bookingDAO.getValidBookingForConnector(userId, connectorId);

                if (userBooking != null) {
                    System.out.println("[INFO] ✓ User has valid booking: " + userBooking.getBookingId());
                    System.out.println("[INFO] Booking status: " + userBooking.getStatus());
                    bookingIdToUse = userBooking.getBookingId();

                    // ✅ Chỉ hoàn trả khi booking đang Active (chưa được refund)
                    if ("Active".equals(userBooking.getStatus())) {
                        shouldRefundBookingLimit = true;
                        System.out.println("[INFO] ✓ User arrived on time! Will refund booking limit.");
                    } else {
                        System.out.println("[INFO] Booking already confirmed/used, no refund needed.");
                    }

                } else if (bookingDAO.isConnectorBookedByOtherUser(connectorId, userId)) {
                    System.out.println("[ERROR] ✗ Connector booked by another user");
                    conn.rollback();
                    return false;
                } else {
                    System.out.println("[INFO] No active booking - allowing walk-in charging");
                }

                String vehicleId = null;
                String connectorType = null;

                // Get user's vehicle
                try ( PreparedStatement stmt = conn.prepareStatement(getUserVehicleSQL)) {
                    stmt.setString(1, userId);
                    ResultSet rs = stmt.executeQuery();

                    if (!rs.next()) {
                        System.out.println("[ERROR] No vehicle found for user");
                        conn.rollback();
                        return false;
                    }

                    vehicleId = rs.getString("VehicleId");
                    String supportedConnectors = rs.getString("SupportedConnectors");

                    // Verify connector availability and compatibility
                    try ( PreparedStatement stmt2 = conn.prepareStatement(verifyConnectorSQL)) {
                        stmt2.setString(1, stationId);
                        stmt2.setString(2, poleId);
                        stmt2.setString(3, connectorId);
                        ResultSet rs2 = stmt2.executeQuery();

                        if (!rs2.next()) {
                            System.out.println("[ERROR] Connector not available");
                            conn.rollback();
                            return false;
                        }

                        connectorType = rs2.getString("ChargingType");

                        // Check compatibility
                        if (supportedConnectors != null) {
                            String cleanConnectors = supportedConnectors.replace("[", "").replace("]", "").replace("\"", "");
                            if (!cleanConnectors.contains(connectorType)) {
                                System.out.println("[ERROR] Vehicle doesn't support connector type: " + connectorType);
                                conn.rollback();
                                return false;
                            }
                        }
                    }
                }

                // Get base price
                double basePrice = 0.0;
                try ( PreparedStatement stmt = conn.prepareStatement(getPriceSQL)) {
                    stmt.setString(1, connectorId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        basePrice = rs.getDouble("BasePricePerKWH");
                    }
                }

                // ✅ STEP 3: Insert charging session
                try ( PreparedStatement stmt = conn.prepareStatement(insertSessionSQL)) {
                    stmt.setString(1, sessionId);
                    stmt.setString(2, userId);
                    stmt.setString(3, vehicleId);
                    stmt.setString(4, connectorId);
                    stmt.setString(5, bookingIdToUse);
                    stmt.setDouble(6, basePrice);
                    stmt.setDouble(7, basePrice);

                    if (stmt.executeUpdate() <= 0) {
                        conn.rollback();
                        return false;
                    }
                    System.out.println("[DEBUG] ✓ Charging session created: " + sessionId);
                }

                // ✅ STEP 4: Update connector status
                try ( PreparedStatement stmt = conn.prepareStatement(updateConnectorSQL)) {
                    stmt.setString(1, connectorId);
                    stmt.executeUpdate();
                    System.out.println("[DEBUG] ✓ Connector status updated to Charging");
                }

                // ✅ STEP 5: Update booking status to Confirmed & HOÀN TRẢ BOOKING LIMIT
                if (bookingIdToUse != null) {
                    try {
                        // Update booking status
                        bookingDAO.updateBookingStatus(bookingIdToUse, "Confirmed");
                        System.out.println("[DEBUG] ✓ Booking status updated to Confirmed: " + bookingIdToUse);

                        // ✅ HOÀN TRẢ BOOKING LIMIT (chỉ khi user đến đúng giờ)
                        if (shouldRefundBookingLimit) {
                            boolean refunded = bookingDAO.refundBookingLimitWhenUsed(bookingIdToUse, userId);
                            if (refunded) {
                                System.out.println("[SUCCESS] ✓✓✓ BOOKING LIMIT REFUNDED! User arrived on time.");
                            } else {
                                System.out.println("[WARN] Booking limit refund failed (may already be refunded)");
                            }
                        }

                    } catch (Exception e) {
                        System.out.println("[WARN] Failed to update booking: " + e.getMessage());
                        // Don't rollback - charging session is more important
                    }
                }

                conn.commit();
                System.out.println("[SUCCESS] ===== CHARGING SESSION STARTED SUCCESSFULLY =====");
                System.out.println("[DEBUG] SessionId: " + sessionId);
                System.out.println("[DEBUG] BookingId: " + bookingIdToUse);
                System.out.println("[DEBUG] Refunded: " + shouldRefundBookingLimit);
                return true;

            } catch (Exception e) {
                conn.rollback();
                System.out.println("[ERROR] Error in startQRChargingSession: " + e.getMessage());
                e.printStackTrace();
                return false;
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Database connection error: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public String checkConnectorCompatibility(String userId, String stationId, String poleId, String connectorId) {
        String getVehicleSQL = "SELECT TOP 1 VehicleId, SupportedConnectors, BrandName, ModelName FROM Vehicles "
                + "WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";

        String getConnectorSQL = "SELECT c.ChargingType FROM Connectors c "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE cs.StationId = ? AND cp.PoleId = ? AND c.ConnectorId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            String vehicleName = "your vehicle";
            String supportedConnectors = null;

            // Get vehicle info
            try ( PreparedStatement stmt = conn.prepareStatement(getVehicleSQL)) {
                stmt.setString(1, userId);
                ResultSet rs = stmt.executeQuery();

                if (!rs.next()) {
                    return "No vehicle found for your account.";
                }

                supportedConnectors = rs.getString("SupportedConnectors");
                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");

                if (brandName != null && modelName != null) {
                    vehicleName = brandName + " " + modelName;
                }
            }

            // Get connector type
            String connectorType = null;
            try ( PreparedStatement stmt = conn.prepareStatement(getConnectorSQL)) {
                stmt.setString(1, stationId);
                stmt.setString(2, poleId);
                stmt.setString(3, connectorId);
                ResultSet rs = stmt.executeQuery();

                if (!rs.next()) {
                    return "Connector not found.";
                }

                connectorType = rs.getString("ChargingType");
            }

            // Check compatibility
            if (supportedConnectors != null && connectorType != null) {
                String cleanConnectors = supportedConnectors.replace("[", "").replace("]", "").replace("\"", "").trim();

                if (!cleanConnectors.contains(connectorType)) {
                    System.out.println("[DEBUG] Vehicle connectors: " + cleanConnectors);
                    System.out.println("[DEBUG] Station connector: " + connectorType);
                    return String.format("This %s connector is not compatible with %s. Your vehicle supports: %s",
                            connectorType, vehicleName, cleanConnectors);
                }
            }

            System.out.println("[DEBUG] Connector compatibility check passed: " + connectorType);
            return null; // Compatible

        } catch (Exception e) {
            System.out.println("[ERROR] Error checking connector compatibility: " + e.getMessage());
            e.printStackTrace();
            return "System error checking compatibility. Please try again.";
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

                double energyDelivered = rs.getDouble("EnergyDeliveredKWH");
                double basePricePerKWH = rs.getDouble("BasePricePerKWH");
//                double appliedPricePerKWH = rs.getDouble("AppliedPricePerKWH");
//                double totalCost = rs.getDouble("TotalCost");

                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                session.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                session.setAppliedPricePerKWH(rs.getDouble("AppliedPricePerKWH"));

                double originalCost = energyDelivered * basePricePerKWH;
                session.setOriginalCost(originalCost);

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

                System.out.println("[DEBUG] Session retrieved  Vehicle: - ChargingSessionDAO.java:1072" + session.getVehicleName()
                        + ", License: " + session.getLicensePlate()
                        + ", Station: " + session.getStationName()
                        + ", Cost: " + session.getTotalCost());

                return session;
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error getting session by ID: - ChargingSessionDAO.java:1080" + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public int getTotalSessionCount(String userId) {
        String sql = "SELECT COUNT(*) FROM ChargingSessions WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error counting sessions: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Thêm method đếm sessions theo date range
    public int getTotalSessionCountByDateRange(String userId, String startDate, String endDate) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM ChargingSessions WHERE UserId = ?");

        if (startDate != null && !startDate.isEmpty()) {
            sql.append(" AND CAST(StartTime AS DATE) >= ?");
        }
        if (endDate != null && !endDate.isEmpty()) {
            sql.append(" AND CAST(StartTime AS DATE) <= ?");
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;
            ps.setString(paramIndex++, userId);

            if (startDate != null && !startDate.isEmpty()) {
                ps.setString(paramIndex++, startDate);
            }
            if (endDate != null && !endDate.isEmpty()) {
                ps.setString(paramIndex++, endDate);
            }

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error counting sessions by date: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    public List<ChargingSessionDTO> getAllSessionsByUser(String userId, int page, int pageSize) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        int offset = (page - 1) * pageSize;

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
                + "ORDER BY cs.StartTime DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            stmt.setInt(2, offset);
            stmt.setInt(3, pageSize);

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

                // Vehicle info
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

            System.out.println("[DEBUG] Retrieved " + sessions.size() + " sessions (page " + page + ") for user: " + userId);

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting sessions by user: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    // Giữ lại method cũ để tương thích
    public List<ChargingSessionDTO> getAllSessionsByUser(String userId) {
        return getAllSessionsByUser(userId, 1, 20);
    }

    public List<ChargingSessionDTO> getAllSessionsByUserAndDateRange(String userId, String startDate, String endDate, int page, int pageSize) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        int offset = (page - 1) * pageSize;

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

        if (startDate != null && !startDate.isEmpty()) {
            sql.append(" AND CAST(cs.StartTime AS DATE) >= ?");
        }
        if (endDate != null && !endDate.isEmpty()) {
            sql.append(" AND CAST(cs.StartTime AS DATE) <= ?");
        }

        sql.append(" ORDER BY cs.StartTime DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;
            stmt.setString(paramIndex++, userId);

            if (startDate != null && !startDate.isEmpty()) {
                stmt.setString(paramIndex++, startDate);
            }
            if (endDate != null && !endDate.isEmpty()) {
                stmt.setString(paramIndex++, endDate);
            }

            stmt.setInt(paramIndex++, offset);
            stmt.setInt(paramIndex++, pageSize);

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

                // Vehicle info
                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                } else {
                    session.setVehicleName("Unknown Vehicle");
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 75.0);

                Object maxPower = rs.getObject("MaxChargingPowerKW_DC");
                session.setMaxChargingPowerKW(maxPower != null ? rs.getDouble("MaxChargingPowerKW_DC") : 50.0);

                String stationName = rs.getString("StationName");
                session.setStationName(stationName != null ? stationName : "Unknown Station");

                String poleName = rs.getString("PoleName");
                session.setPoleName(poleName != null ? poleName : "Unknown Pole");

                String connectorType = rs.getString("ChargingType");
                session.setConnectorType(connectorType != null ? connectorType : "Unknown Type");

                sessions.add(session);
            }

            System.out.println("[DEBUG] Retrieved " + sessions.size() + " sessions (page " + page + ", from: " + startDate + " to: " + endDate + ")");

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting sessions by date range: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    // Giữ lại method cũ
    public List<ChargingSessionDTO> getAllSessionsByUserAndDateRange(String userId, String startDate, String endDate) {
        return getAllSessionsByUserAndDateRange(userId, startDate, endDate, 1, 20);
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
                System.out.println("[DEBUG] Expired - ChargingSessionDAO.java:1287" + expiredCount + " old bookings");
            }

            // Release connectors
            if (expiredCount > 0) {
                try ( PreparedStatement ps = conn.prepareStatement(releaseConnectorsSql)) {
                    int releasedCount = ps.executeUpdate();
                    System.out.println("[DEBUG] Released - ChargingSessionDAO.java:1294" + releasedCount + " connectors from expired bookings");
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
                + "s.StationName, p.PoleName, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH, s.BookingFee "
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
                booking.setBookingFee(rs.getDouble("BookingFee"));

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
            System.out.println("[ERROR] Error checking connector usage: - ChargingSessionDAO.java:1359" + e.getMessage());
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
            System.out.println("[ERROR] Error checking connector validity: - ChargingSessionDAO.java:1379" + e.getMessage());
            e.printStackTrace();
        }
        return false; // Mặc định trả về false nếu có lỗi
    }

    public List<ChargingSessionDTO> getActiveSessionsByStation(String stationId) throws Exception {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, "
                + "cs.Status,cs.StartTime,cs.EndTime, cs.EnergyDeliveredKWH, cs.TotalCost "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "WHERE cp.StationId = ? AND cs.Status = 'Active'"
                + "AND cs.EndTime IS NULL";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setStatus(rs.getString("Status"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                sessions.add(session);
            }
        }

        return sessions;
    }

    /**
     * ✅ Get active sessions by pole
     */
    public List<ChargingSessionDTO> getActiveSessionsByPole(String poleId) throws Exception {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        String sql = "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, "
                + "cs.StartTime, cs.EnergyDeliveredKWH, cs.TotalCost "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "WHERE c.PoleId = ? AND cs.Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, poleId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                sessions.add(session);
            }
        }

        return sessions;
    }

    public ChargingSessionDTO getActiveSessionByConnector(String connectorId) throws Exception {
        String sql = "SELECT SessionId, UserId, VehicleId, ConnectorId, "
                + "StartTime, EnergyDeliveredKWH, TotalCost "
                + "FROM ChargingSessions "
                + "WHERE ConnectorId = ? AND Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, connectorId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();
                session.setSessionId(rs.getString("SessionId"));
                session.setUserId(rs.getString("UserId"));
                session.setVehicleId(rs.getString("VehicleId"));
                session.setConnectorId(rs.getString("ConnectorId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEnergyDeliveredKWH(rs.getDouble("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getDouble("TotalCost"));
                return session;
            }
        }

        return null;
    }

    public String getSessionStatus(String sessionId) throws Exception {
        String sql = "SELECT Status FROM ChargingSessions WHERE SessionId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sessionId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getString("Status");
            }

            return null;

        } catch (SQLException e) {
            System.out.println("[DAO ERROR] getSessionStatus: " + e.getMessage());
            throw e;
        }
    }

    /**
     * ✅ Get charging session statistics for staff station
     */
    public Map<String, Object> getChargingStatsForStaffStation(String stationId) throws Exception {
        Map<String, Object> stats = new HashMap<>();

        String sql = "SELECT "
                + "COUNT(*) as TotalSessions, "
                + "SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) as ActiveSessions, "
                + "SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) as CompletedSessions, "
                + "SUM(CASE WHEN Status = 'Completed' AND CAST(EndTime AS DATE) = CAST(GETDATE() AS DATE) THEN 1 ELSE 0 END) as CompletedToday, "
                + "SUM(CASE WHEN Status = 'Completed' THEN TotalCost ELSE 0 END) as TotalRevenue, "
                + "SUM(CASE WHEN Status = 'Completed' THEN EnergyDeliveredKWH ELSE 0 END) as TotalEnergy "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "INNER JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "WHERE station.StationId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, stationId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                stats.put("totalSessions", rs.getInt("TotalSessions"));
                stats.put("activeSessions", rs.getInt("ActiveSessions"));
                stats.put("completedSessions", rs.getInt("CompletedSessions"));
                stats.put("completedToday", rs.getInt("CompletedToday"));
                stats.put("totalRevenue", rs.getDouble("TotalRevenue"));
                stats.put("totalEnergy", rs.getDouble("TotalEnergy"));
            }

        } catch (SQLException e) {
            System.out.println("[ERROR] Error getting charging stats: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error getting charging stats: " + e.getMessage());
        }

        return stats;

    }

    /**
     * ✅ Get charging sessions by station for staff
     */
    public List<ChargingSessionDTO> getChargingSessionsByStationForStaff(String stationId, String statusFilter, String dateFilter, String searchDriver, String searchVehicle) throws Exception {

        List<ChargingSessionDTO> sessions = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT cs.SessionId, cs.UserId, cs.VehicleId, cs.ConnectorId, cs.BookingId, "
                + "cs.StartTime, cs.EndTime, cs.Status, cs.EnergyDeliveredKWH, cs.TotalCost, "
                + "cs.BasePricePerKWH, cs.AppliedPricePerKWH, "
                + "u.FullName as UserFullName, u.PhoneNumber as UserPhone, u.CCCD as UserCCCD, u.Email as UserEmail, "
                + "v.BrandName, v.ModelName, v.LicensePlate, v.BatteryCapacityKWH, "
                + "v.MaxChargingPowerKW_AC, v.MaxChargingPowerKW_DC, "
                + "station.StationName, pole.PoleName, c.ChargingType, c.ChargingLevel, c.MaxPowerKW, c.Position "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles pole ON c.PoleId = pole.PoleId "
                + "INNER JOIN ChargingStations station ON pole.StationId = station.StationId "
                + "INNER JOIN Users u ON cs.UserId = u.UserId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "WHERE station.StationId = ? "
        );

        // Status filter
        if (statusFilter != null && !statusFilter.isEmpty() && !"all".equals(statusFilter)) {
            sql.append("AND cs.Status = ? ");
        }

        // ✅ Date filter
        if (dateFilter != null && !dateFilter.isEmpty() && !"all".equals(dateFilter)) {
            if (dateFilter.contains(",")) {
                // Custom date range: "2025-01-01,2025-01-31"
                sql.append("AND CAST(cs.StartTime AS DATE) BETWEEN ? AND ? ");
            } else if ("today".equals(dateFilter)) {
                sql.append("AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE) ");
            } else if ("yesterday".equals(dateFilter)) {
                sql.append("AND CAST(cs.StartTime AS DATE) = CAST(DATEADD(DAY, -1, GETDATE()) AS DATE) ");
            } else if ("week".equals(dateFilter)) {
                sql.append("AND cs.StartTime >= DATEADD(DAY, -7, GETDATE()) ");
            } else if ("month".equals(dateFilter)) {
                sql.append("AND cs.StartTime >= DATEADD(DAY, -30, GETDATE()) ");
            }
        }

        // Search driver name
        if (searchDriver != null && !searchDriver.isEmpty()) {
            sql.append("AND u.FullName LIKE ? ");
        }

        // Search vehicle
        if (searchVehicle != null && !searchVehicle.isEmpty()) {
            sql.append("AND (v.LicensePlate LIKE ? OR v.BrandName LIKE ? OR v.ModelName LIKE ?) ");
        }

        sql.append("ORDER BY cs.StartTime DESC");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;

            // Param 1: StationId
            stmt.setString(paramIndex++, stationId);

            // Param 2: Status filter
            if (statusFilter != null && !statusFilter.isEmpty() && !"all".equals(statusFilter)) {
                stmt.setString(paramIndex++, statusFilter);
            }

            // ✅ Param 3-4: Date filter (MOVED HERE - BEFORE executeQuery!)
            if (dateFilter != null && !dateFilter.isEmpty() && !"all".equals(dateFilter)) {
                if (dateFilter.contains(",")) {
                    String[] dates = dateFilter.split(",");
                    stmt.setString(paramIndex++, dates[0]); // fromDate
                    stmt.setString(paramIndex++, dates[1]); // toDate
                }
            }

            // Param 5: Search driver
            if (searchDriver != null && !searchDriver.isEmpty()) {
                stmt.setString(paramIndex++, "%" + searchDriver + "%");
            }

            // Param 6-8: Search vehicle
            if (searchVehicle != null && !searchVehicle.isEmpty()) {
                String searchPattern = "%" + searchVehicle + "%";
                stmt.setString(paramIndex++, searchPattern);
                stmt.setString(paramIndex++, searchPattern);
                stmt.setString(paramIndex++, searchPattern);
            }

            // ✅ NOW EXECUTE QUERY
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

                // Calculate original cost
                double originalCost = rs.getDouble("EnergyDeliveredKWH") * rs.getDouble("BasePricePerKWH");
                session.setOriginalCost(originalCost);

                // Calculate free kWh used
                double totalCost = rs.getDouble("TotalCost");
                double appliedPrice = rs.getDouble("AppliedPricePerKWH");
                double energyDelivered = rs.getDouble("EnergyDeliveredKWH");

                double freeKWhUsed = 0;
                if (appliedPrice < rs.getDouble("BasePricePerKWH") && energyDelivered > 0) {
                    double priceReduction = rs.getDouble("BasePricePerKWH") - appliedPrice;
                    freeKWhUsed = (originalCost - totalCost) / rs.getDouble("BasePricePerKWH");
                }
                session.setFreeKWhUsed(freeKWhUsed);

                // User info
                session.setUserFullName(rs.getString("UserFullName"));
                session.setUserPhone(rs.getString("UserPhone"));
                session.setUserCCCD(rs.getString("UserCCCD"));
                session.setUserEmail(rs.getString("UserEmail"));

                // Vehicle info
                String brandName = rs.getString("BrandName");
                String modelName = rs.getString("ModelName");
                if (brandName != null && modelName != null) {
                    session.setVehicleName(brandName + " " + modelName);
                } else {
                    session.setVehicleName("Unknown Vehicle");
                }
                session.setLicensePlate(rs.getString("LicensePlate"));

                Object batteryCapacity = rs.getObject("BatteryCapacityKWH");
                session.setBatteryCapacityKWH(batteryCapacity != null ? rs.getDouble("BatteryCapacityKWH") : 0.0);

                // Max charging power based on charging level
                String chargingLevel = rs.getString("ChargingLevel");
                double maxPower = 0;
                if ("DC".equalsIgnoreCase(chargingLevel)) {
                    Object dcPower = rs.getObject("MaxChargingPowerKW_DC");
                    maxPower = dcPower != null ? rs.getDouble("MaxChargingPowerKW_DC") : 0.0;
                } else {
                    Object acPower = rs.getObject("MaxChargingPowerKW_AC");
                    maxPower = acPower != null ? rs.getDouble("MaxChargingPowerKW_AC") : 0.0;
                }
                double connectorMaxPower = rs.getDouble("MaxPowerKW");
                session.setMaxChargingPowerKW(Math.min(connectorMaxPower, maxPower > 0 ? maxPower : connectorMaxPower));

                // Station & connector info
                session.setStationName(rs.getString("StationName"));
                session.setPoleName(rs.getString("PoleName"));
                session.setConnectorType(rs.getString("ChargingType"));
                session.setConnectorPosition(rs.getString("Position"));

                sessions.add(session);
            }

            System.out.println("[DEBUG] Loaded " + sessions.size() + " charging sessions for station: " + stationId);

        } catch (SQLException e) {
            System.out.println("[ERROR] Error loading charging sessions: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error loading charging sessions: " + e.getMessage());
        }

        return sessions;
    }

    private static java.util.concurrent.ConcurrentHashMap<String, String> pendingSummaryDisplays;

    public void markSessionForSummaryDisplay(String sessionId) {
        // Lưu sessionId vào một cache đơn giản (có thể dùng static Map)
        if (pendingSummaryDisplays == null) {
            pendingSummaryDisplays = new java.util.concurrent.ConcurrentHashMap<>();
        }

        try {
            ChargingSessionDTO session = getSessionByIdAfterStop(sessionId);
            if (session != null) {
                pendingSummaryDisplays.put(session.getUserId(), sessionId);
                System.out.println("[SUMMARY] Marked session " + sessionId
                        + " for user " + session.getUserId() + " to display summary");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Failed to mark session for summary: " + e.getMessage());
        }
    }

    public String getPendingSummarySession(String userId) {
        if (pendingSummaryDisplays != null) {
            return pendingSummaryDisplays.remove(userId);
        }
        return null;
    }

}
