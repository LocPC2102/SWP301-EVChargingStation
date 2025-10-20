package dao;

import dto.ChargingSessionDTO;
import dto.TransactionHistoryDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class TransactionHistoryDAO {

    public List<TransactionHistoryDTO> getTransactionsByUserId(String userId) {
        List<TransactionHistoryDTO> list = new ArrayList<>();

        String sql = "SELECT "
                + "t.TransactionId, "
                + "t.TransactionType, "
                + "t.Amount, "
                + "t.PaymentDetails, "
                + "t.WalletBalanceAfter, "
                + "t.Status, "
                + "t.ProcessedByStaffId, "
                + "t.CreatedAt, "
                + "t.UpdatedAt, "
                + "t.UserInvoiceId, "
                + "t.CompanyInvoiceId, "
                + "COALESCE(ui.InvoiceNumber, ci.InvoiceNumber) AS InvoiceNumber, "
                + "COALESCE(ui.BillingPeriodStartDate, ci.BillingPeriodStartDate) AS BillingPeriodStartDate, "
                + "COALESCE(ui.BillingPeriodEndDate, ci.BillingPeriodEndDate) AS BillingPeriodEndDate, "
                + "COALESCE(ui.UserId, csu.UserId, t.UserId) AS UserId, " // Ưu tiên từ invoice, fallback đến direct
                + "COALESCE(ci.CompanyId, csc.CompanyId, t.CompanyId) AS CompanyId, " // COALESCE bao gồm cả t.CompanyId
                + "u.FullName AS UserFullName, "
                + "comp.CompanyName "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN CompanyInvoices ci ON t.CompanyInvoiceId = ci.CompanyInvoiceId "
                + "LEFT JOIN Users u ON COALESCE(ui.UserId, t.UserId) = u.UserId " // Join với cả direct UserId
                + "LEFT JOIN Companies comp ON COALESCE(ci.CompanyId, t.CompanyId) = comp.CompanyId "
                + "LEFT JOIN (SELECT DISTINCT UserId, UserInvoiceId FROM ChargingSessions) csu ON csu.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN (SELECT DISTINCT CompanyId, CompanyInvoiceId FROM ChargingSessions) csc ON csc.CompanyInvoiceId = ci.CompanyInvoiceId "
                + "WHERE t.UserId = ? OR ui.UserId = ? "
                + "ORDER BY t.CreatedAt DESC";

        System.out.println("[DAO DEBUG] SQL: " + sql);
        System.out.println("[DAO DEBUG] userId = " + userId);

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB!");
                return list;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userId);
            ps.setString(2, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                TransactionHistoryDTO dto = new TransactionHistoryDTO();

                // Transaction info
                dto.setTransactionId(rs.getString("TransactionId"));
                dto.setTransactionType(rs.getString("TransactionType"));
                dto.setAmount(rs.getDouble("Amount"));
                dto.setPaymentDetails(rs.getString("PaymentDetails"));
                dto.setStatus(rs.getString("Status"));
                dto.setProcessedByStaffId(rs.getString("ProcessedByStaffId"));
                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
                dto.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

                // Handle wallet balance after
                double walletBalanceAfterVal = rs.getDouble("WalletBalanceAfter");
                dto.setWalletBalanceAfter(rs.wasNull() ? null : walletBalanceAfterVal);

                // Calculate wallet balance before based on transaction type
                if (!rs.wasNull()) {
                    double amount = rs.getDouble("Amount");
                    String transactionType = rs.getString("TransactionType");
                    Double walletBalanceBefore = calculateWalletBalanceBefore(walletBalanceAfterVal, amount, transactionType);
                    dto.setWalletBalanceBefore(walletBalanceBefore);
                } else {
                    dto.setWalletBalanceBefore(null);
                }

                // Invoice info
                dto.setUserInvoiceId(rs.getString("UserInvoiceId"));
                dto.setInvoiceNumber(rs.getString("InvoiceNumber"));

                // Billing period info
                dto.setBillingPeriodStartDate(rs.getTimestamp("BillingPeriodStartDate"));
                dto.setBillingPeriodEndDate(rs.getTimestamp("BillingPeriodEndDate"));

                // User/Company info - sử dụng kết quả từ COALESCE
                dto.setUserId(rs.getString("UserId"));
                dto.setCompanyId(rs.getString("CompanyId"));
                dto.setUserFullName(rs.getString("UserFullName"));
                dto.setCompanyName(rs.getString("CompanyName"));

                // Session info không còn ở query này — bỏ đi
                dto.setSessionId(null);
                dto.setEnergyDeliveredKWH(null);
                dto.setLicensePlate(null);
                dto.setVehicleBrand(null);
                dto.setVehicleModel(null);
                dto.setChargingType(null);
                dto.setPoleName(null);
                dto.setStationName(null);
                dto.setStationAddress(null);

                list.add(dto);

                System.out.println("[DAO DEBUG] Giao dịch load: ID=" + dto.getTransactionId()
                        + ", Type=" + dto.getTransactionType()
                        + ", Amount=" + dto.getAmount()
                        + ", BalanceAfter=" + dto.getWalletBalanceAfter()
                        + ", BalanceBefore=" + dto.getWalletBalanceBefore()
                        + ", Invoice=" + dto.getInvoiceNumber()
                        + ", Status=" + dto.getStatus());
            }

            System.out.println("[DAO DEBUG] Tổng giao dịch load được: " + list.size());
        } catch (Exception e) {
            System.out.println("[DAO ERROR] " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

// Helper method to calculate wallet balance before transaction
    private Double calculateWalletBalanceBefore(double walletBalanceAfter, double amount, String transactionType) {
        if (transactionType == null) {
            return null;
        }

        switch (transactionType.toUpperCase()) {
            case "WALLET_TOPUP":
                // Nạp tiền: Balance Before = Balance After - Amount
                return walletBalanceAfter - amount;

            case "CHARGE_PAYMENT":
                // Thanh toán sạc: Balance Before = Balance After + Amount
                return walletBalanceAfter + amount;

            case "REFUND":
                // Hoàn tiền: Balance Before = Balance After - Amount
                return walletBalanceAfter - amount;

            default:
                // Không xác định được loại giao dịch
                return null;
        }
    }

    public List<TransactionHistoryDTO> getTransactionsByDateRange(String userId, String fromDate, String toDate) {
        List<TransactionHistoryDTO> list = new ArrayList<>();

        String sql = "SELECT "
                + "t.TransactionId, t.TransactionType, t.Amount, t.PaymentDetails, "
                + "t.WalletBalanceAfter, t.Status, t.ProcessedByStaffId, "
                + "t.CreatedAt, t.UpdatedAt, t.UserInvoiceId, t.CompanyInvoiceId, "
                + "t.UserId AS DirectUserId, t.CompanyId AS DirectCompanyId, " // Thêm
                + "COALESCE(ui.InvoiceNumber, ci.InvoiceNumber) AS InvoiceNumber, "
                + "COALESCE(ui.BillingPeriodStartDate, ci.BillingPeriodStartDate) AS BillingPeriodStartDate, "
                + "COALESCE(ui.BillingPeriodEndDate, ci.BillingPeriodEndDate) AS BillingPeriodEndDate, "
                + "COALESCE(ui.UserId, csu.UserId) AS UserId, "
                + "COALESCE(ci.CompanyId, csc.CompanyId) AS CompanyId, "
                + "u.FullName AS UserFullName, comp.CompanyName "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN CompanyInvoices ci ON t.CompanyInvoiceId = ci.CompanyInvoiceId "
                + "LEFT JOIN Users u ON ui.UserId = u.UserId "
                + "LEFT JOIN Companies comp ON ci.CompanyId = comp.CompanyId "
                + "LEFT JOIN (SELECT DISTINCT UserId, UserInvoiceId FROM ChargingSessions) csu ON csu.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN (SELECT DISTINCT CompanyId, CompanyInvoiceId FROM ChargingSessions) csc ON csc.CompanyInvoiceId = ci.CompanyInvoiceId "
                + "WHERE (t.UserId = ? OR ui.UserId = ?) ";
        // Chỉ thêm điều kiện filter ngày nếu có input
        if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
            sql += " AND CAST(t.CreatedAt AS DATE) BETWEEN ? AND ?";
        }

        sql += " ORDER BY t.CreatedAt DESC";

        System.out.println("[DAO DEBUG] SQL (Date Filter): " + sql);
        System.out.println("[DAO DEBUG] userId = " + userId + ", from = " + fromDate + ", to = " + toDate);

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB!");
                return list;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userId);
            ps.setString(2, userId);

            // Nếu có ngày thì set thêm 2 param
            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                ps.setString(3, fromDate);
                ps.setString(4, toDate);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TransactionHistoryDTO dto = new TransactionHistoryDTO();
                dto.setTransactionId(rs.getString("TransactionId"));
                dto.setTransactionType(rs.getString("TransactionType"));
                dto.setAmount(rs.getDouble("Amount"));
                dto.setPaymentDetails(rs.getString("PaymentDetails"));

                // Handle wallet balance after
                double walletBalanceAfterVal = rs.getDouble("WalletBalanceAfter");
                dto.setWalletBalanceAfter(rs.wasNull() ? null : walletBalanceAfterVal);

                // Calculate wallet balance before
                if (!rs.wasNull()) {
                    double amount = rs.getDouble("Amount");
                    String transactionType = rs.getString("TransactionType");
                    Double walletBalanceBefore = calculateWalletBalanceBefore(walletBalanceAfterVal, amount, transactionType);
                    dto.setWalletBalanceBefore(walletBalanceBefore);
                } else {
                    dto.setWalletBalanceBefore(null);
                }

                dto.setStatus(rs.getString("Status"));
                dto.setProcessedByStaffId(rs.getString("ProcessedByStaffId"));
                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
                dto.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                dto.setUserInvoiceId(rs.getString("UserInvoiceId"));
                dto.setInvoiceNumber(rs.getString("InvoiceNumber"));
                dto.setBillingPeriodStartDate(rs.getTimestamp("BillingPeriodStartDate"));
                dto.setBillingPeriodEndDate(rs.getTimestamp("BillingPeriodEndDate"));
                dto.setUserId(rs.getString("UserId"));
                dto.setCompanyId(rs.getString("CompanyId"));
                dto.setUserFullName(rs.getString("UserFullName"));
                dto.setCompanyName(rs.getString("CompanyName"));

                list.add(dto);
            }

            System.out.println("[DAO DEBUG] Tổng giao dịch (filter) load được: " + list.size());

        } catch (Exception e) {
            System.out.println("[DAO ERROR] " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

    public List<ChargingSessionDTO> getChargingSessionsByTransactionId(String transactionId) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();

        // Simplified SQL - chỉ lấy các field cần thiết
        String sql = "SELECT DISTINCT "
                + "cs.SessionId, "
                + "cs.StartTime, "
                + "cs.EndTime, "
                + "cs.EnergyDeliveredKWH, "
                + "cs.TotalCost, "
                + "cs.Status, "
                + "cs.CreatedAt, "
                + "st.StationName, "
                + "v.LicensePlate, "
                + "v.BrandName AS VehicleBrand, "
                + "v.ModelName AS VehicleModel "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN CompanyInvoices ci ON t.CompanyInvoiceId = ci.CompanyInvoiceId "
                + "LEFT JOIN ChargingSessions cs ON (cs.UserInvoiceId = ui.UserInvoiceId OR cs.CompanyInvoiceId = ci.CompanyInvoiceId) "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors conn ON cs.ConnectorId = conn.ConnectorId "
                + "LEFT JOIN ChargingPoles cp ON conn.PoleId = cp.PoleId "
                + "LEFT JOIN ChargingStations st ON cp.StationId = st.StationId "
                + "WHERE t.TransactionId = ? "
                + "AND cs.SessionId IS NOT NULL "
                + "ORDER BY cs.StartTime DESC";

        System.out.println("[DAO DEBUG] getChargingSessionsByTransactionId SQL: " + sql);
        System.out.println("[DAO DEBUG] transactionId = " + transactionId);

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB!");
                return sessions;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, transactionId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();

                // Core session info
                session.setSessionId(rs.getString("SessionId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setEnergyDeliveredkWh(rs.getFloat("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getFloat("TotalCost"));
                session.setStatus(rs.getString("Status"));
                session.setCreatedAt(rs.getTimestamp("CreatedAt"));

                // Station info
                session.setStationName(rs.getString("StationName"));

                // Vehicle info
                session.setLicensePlate(rs.getString("LicensePlate"));
                String vehicleBrand = rs.getString("VehicleBrand");
                String vehicleModel = rs.getString("VehicleModel");
                if (vehicleBrand != null && vehicleModel != null) {
                    session.setVehicleName(vehicleBrand + " " + vehicleModel);
                } else if (vehicleBrand != null) {
                    session.setVehicleName(vehicleBrand);
                } else if (vehicleModel != null) {
                    session.setVehicleName(vehicleModel);
                }

                sessions.add(session);

                System.out.println("[DAO DEBUG] Session loaded: ID=" + session.getSessionId()
                        + ", Station=" + session.getStationName()
                        + ", Energy=" + session.getEnergyDeliveredkWh() + "kWh"
                        + ", Cost=" + session.getTotalCost());
            }

            System.out.println("[DAO DEBUG] Total sessions loaded: " + sessions.size());

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getChargingSessionsByTransactionId: " + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

//public boolean processChargingPayment(String userId, String sessionId, double amount, double currentWalletBalance) {
//    String insertTransactionSQL = "INSERT INTO Transactions " +
//                                 "(TransactionId, UserId, SessionId, TransactionType, Amount, " +
//                                 "PaymentMethod, WalletBalanceBefore, WalletBalanceAfter, " +
//                                 "Status, Description, CreatedAt, UpdatedAt) " +
//                                 "VALUES (?, ?, ?, 'CHARGE_PAYMENT', ?, 'WALLET', ?, ?, 'Completed', ?, GETDATE(), GETDATE())";
//
//    String updateWalletSQL = "UPDATE Users SET WalletBalance = ?, UpdatedAt = GETDATE() WHERE UserId = ?";
//
//    try (Connection conn = DBUtils.getConnection()) {
//        conn.setAutoCommit(false);
//
//        String transactionId = java.util.UUID.randomUUID().toString();
//        double newWalletBalance = currentWalletBalance - amount;
//        String description = "Payment for charging session " + sessionId;
//
//        // Insert transaction record
//        try (PreparedStatement ps = conn.prepareStatement(insertTransactionSQL)) {
//            ps.setString(1, transactionId);
//            ps.setString(2, userId);
//            ps.setString(3, sessionId);
//            ps.setDouble(4, amount);
//            ps.setDouble(5, currentWalletBalance);
//            ps.setDouble(6, newWalletBalance);
//            ps.setString(7, description);
//
//            int result = ps.executeUpdate();
//            if (result <= 0) {
//                conn.rollback();
//                System.out.println("[ERROR] Failed to insert transaction record");
//                return false;
//            }
//            PreparedStatement ps = conn.prepareStatement(sql);
//            ps.setString(1, companyId);
//            ps.setString(2, companyId);
//
//            ResultSet rs = ps.executeQuery();
//
//            while (rs.next()) {
//                TransactionHistoryDTO dto = new TransactionHistoryDTO();
//
//                // Transaction info
//                dto.setTransactionId(rs.getString("TransactionId"));
//                dto.setTransactionType(rs.getString("TransactionType"));
//                dto.setAmount(rs.getDouble("Amount"));
//                dto.setPaymentDetails(rs.getString("PaymentDetails"));
//                dto.setStatus(rs.getString("Status"));
//                dto.setProcessedByStaffId(rs.getString("ProcessedByStaffId"));
//                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
//                dto.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
//
//                // Handle wallet balance after
//                double walletBalanceAfterVal = rs.getDouble("WalletBalanceAfter");
//                dto.setWalletBalanceAfter(rs.wasNull() ? null : walletBalanceAfterVal);
//
//                // Calculate wallet balance before
//                if (!rs.wasNull()) {
//                    double amount = rs.getDouble("Amount");
//                    String transactionType = rs.getString("TransactionType");
//                    Double walletBalanceBefore = calculateWalletBalanceBefore(walletBalanceAfterVal, amount, transactionType);
//                    dto.setWalletBalanceBefore(walletBalanceBefore);
//                } else {
//                    dto.setWalletBalanceBefore(null);
//                }
//
//                // Invoice info
//                dto.setUserInvoiceId(null); // Company transaction không có UserInvoiceId
//                dto.setInvoiceNumber(rs.getString("InvoiceNumber"));
//
//                // Billing period info
//                dto.setBillingPeriodStartDate(rs.getTimestamp("BillingPeriodStartDate"));
//                dto.setBillingPeriodEndDate(rs.getTimestamp("BillingPeriodEndDate"));
//
//                // Company/User info - sử dụng kết quả từ COALESCE
//                dto.setUserId(rs.getString("UserId"));
//                dto.setCompanyId(rs.getString("CompanyId"));
//                dto.setUserFullName(rs.getString("UserFullName"));
//                dto.setCompanyName(rs.getString("CompanyName"));
//
//                // Session info (có thể null cho WALLET_TOPUP/REFUND)
//                dto.setSessionId(rs.getString("SessionId"));
//
//                // Energy info
//                double energyVal = rs.getDouble("EnergyDeliveredKWH");
//                dto.setEnergyDeliveredKWH(rs.wasNull() ? null : energyVal);
//
//                // Vehicle info
//                dto.setLicensePlate(rs.getString("LicensePlate"));
//                dto.setVehicleBrand(rs.getString("VehicleBrand"));
//                dto.setVehicleModel(rs.getString("VehicleModel"));
//
//                // Station/Connector info
//                dto.setChargingType(rs.getString("ChargingType"));
//                dto.setPoleName(rs.getString("PoleName"));
//                dto.setStationName(rs.getString("StationName"));
//                dto.setStationAddress(rs.getString("StationAddress"));
//
//                list.add(dto);
//
//                System.out.println("[DAO DEBUG] Company Transaction loaded: ID=" + dto.getTransactionId()
//                        + ", Type=" + dto.getTransactionType()
//                        + ", Amount=" + dto.getAmount()
//                        + ", Company=" + dto.getCompanyName()
//                        + ", User=" + dto.getUserFullName()
//                        + ", Invoice=" + dto.getInvoiceNumber()
//                        + ", Status=" + dto.getStatus());
//            }
//
//            System.out.println("[DAO DEBUG] Tổng giao dịch company load được: " + list.size());
//
//        } catch (Exception e) {
//            System.out.println("[DAO ERROR] getTransactionsByCompanyId: " + e.getMessage());
//            e.printStackTrace();
//        }
//
//        // Update user wallet balance
//        try (PreparedStatement ps = conn.prepareStatement(updateWalletSQL)) {
//            ps.setDouble(1, newWalletBalance);
//            ps.setString(2, userId);
//
//            int result = ps.executeUpdate();
//            if (result <= 0) {
//                conn.rollback();
//                System.out.println("[ERROR] Failed to update wallet balance");
//                return false;
//            }
//            
//            System.out.println("[DEBUG] Wallet balance updated: " + newWalletBalance);
//        }
//
//        conn.commit();
//        System.out.println("[DEBUG] Charging payment processed successfully");
//        System.out.println("[DEBUG] Transaction ID: " + transactionId);
//        System.out.println("[DEBUG] Amount: " + amount);
//        System.out.println("[DEBUG] New wallet balance: " + newWalletBalance);
//        
//        return true;
//
//    } catch (Exception e) {
//        System.out.println("[ERROR] Error processing charging payment: " + e.getMessage());
//        e.printStackTrace();
//        return false;
//    }
//}

}
