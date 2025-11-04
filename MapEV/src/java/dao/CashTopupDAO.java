package dao;

import dto.User;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.math.BigDecimal;

public class CashTopupDAO {

    /**
     * Find user by CCCD
     */
    public User findUserByCCCD(String cccd) throws Exception {
        String sql = "SELECT UserId, FullName, Email, PhoneNumber, WalletBalance, CCCD, AvatarUrl, Status "
                + "FROM Users WHERE CCCD = ? AND Role = 'DRIVER'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cccd);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setUserId(rs.getString("UserId"));
                user.setFullName(rs.getString("FullName"));
                user.setEmail(rs.getString("Email"));
                user.setPhoneNumber(rs.getString("PhoneNumber"));
                user.setWalletBalance(rs.getDouble("WalletBalance"));
                user.setCccd(rs.getString("CCCD"));
                user.setAvatarUrl(rs.getString("AvatarUrl"));
                user.setStatus(rs.getString("Status"));
                return user;
            }
            return null;
        }
    }

    /**
     * ✅ Process cash topup (insert into Transactions)
     */
    public boolean processCashTopup(String userId, double amount, String staffId, String note) throws Exception {

        Connection conn = null;
        PreparedStatement psTransaction = null;
        PreparedStatement psUpdateWallet = null;

        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);

            System.out.println("[DEBUG] Processing cash topup for user: " + userId + ", amount: " + amount);

            // Get current wallet balance
            String getBalanceSQL = "SELECT WalletBalance FROM Users WHERE UserId = ?";
            double currentBalance = 0;

            try ( PreparedStatement psBalance = conn.prepareStatement(getBalanceSQL)) {
                psBalance.setString(1, userId);
                ResultSet rs = psBalance.executeQuery();
                if (rs.next()) {
                    currentBalance = rs.getDouble("WalletBalance");
                    System.out.println("[DEBUG] Current balance: " + currentBalance);
                }
            }

            double newBalance = currentBalance + amount;
            System.out.println("[DEBUG] New balance: " + newBalance);

            // ✅ FIXED: Consistent PaymentDetails format
            String paymentDetails = note != null && !note.trim().isEmpty()
                    ? note + " | Processed by staff: " + staffId
                    : "Cash topup | Processed by staff: " + staffId;

            // Insert transaction
            String insertSQL = "INSERT INTO Transactions "
                    + "(TransactionId, UserId, TransactionType, Amount, "
                    + "WalletBalanceBefore, WalletBalanceAfter, Status, PaymentDetails, CreatedAt) "
                    + "VALUES (NEWID(), ?, 'Cash Topup', ?, ?, ?, 'Completed', ?, GETDATE())";

            psTransaction = conn.prepareStatement(insertSQL);
            psTransaction.setString(1, userId);
            psTransaction.setDouble(2, amount);
            psTransaction.setDouble(3, currentBalance);
            psTransaction.setDouble(4, newBalance);
            psTransaction.setString(5, paymentDetails); // ✅ FIXED

            int transactionRows = psTransaction.executeUpdate();
            System.out.println("[DEBUG] Transaction inserted: " + (transactionRows > 0));

            // Update user wallet balance
            String updateWalletSQL = "UPDATE Users SET WalletBalance = ?, UpdatedAt = GETDATE() WHERE UserId = ?";
            psUpdateWallet = conn.prepareStatement(updateWalletSQL);
            psUpdateWallet.setDouble(1, newBalance);
            psUpdateWallet.setString(2, userId);

            int walletRows = psUpdateWallet.executeUpdate();
            System.out.println("[DEBUG] Wallet updated: " + (walletRows > 0));

            // Update staff's CashHandledToday
            String updateStaffSQL = "UPDATE Staff SET CashHandledToday = CashHandledToday + ?, UpdatedAt = GETDATE() WHERE StaffId = ?";
            try ( PreparedStatement psStaff = conn.prepareStatement(updateStaffSQL)) {
                psStaff.setDouble(1, amount);
                psStaff.setString(2, staffId);
                int staffRows = psStaff.executeUpdate();
                System.out.println("[DEBUG] Staff CashHandledToday updated: " + (staffRows > 0));
            }

            conn.commit();
            System.out.println("[DEBUG] ✅ Cash topup processed successfully!");
            System.out.println("[DEBUG] PaymentDetails: " + paymentDetails); // ✅ ADDED

            return transactionRows > 0 && walletRows > 0;

        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
                System.out.println("[DEBUG] ❌ Transaction rolled back");
            }
            System.out.println("[ERROR] Failed to process cash topup: " + e.getMessage());
            e.printStackTrace();
            throw e;
        } finally {
            if (psTransaction != null) {
                psTransaction.close();
            }
            if (psUpdateWallet != null) {
                psUpdateWallet.close();
            }
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    /**
     * ✅ Get today's topup history BY STAFF (using PaymentDetails)
     */
    public List<Map<String, Object>> getTodayTopupHistory(String staffId) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();

        String sql = "SELECT "
                + "t.TransactionId, "
                + "t.Amount, "
                + "t.WalletBalanceBefore AS BalanceBefore, "
                + "t.WalletBalanceAfter AS BalanceAfter, "
                + "t.CreatedAt, "
                + "t.PaymentDetails AS Note, "
                + "u.FullName AS UserFullName, "
                + "u.CCCD AS UserCCCD, "
                + "u.Email AS UserEmail "
                + "FROM Transactions t "
                + "INNER JOIN Users u ON t.UserId = u.UserId "
                + "WHERE t.TransactionType = 'Cash Topup' "
                + "AND t.Status = 'Completed' "
                + "AND CAST(t.CreatedAt AS DATE) = CAST(GETDATE() AS DATE) "
                + "AND t.PaymentDetails LIKE ? " // Filter by staff
                + "ORDER BY t.CreatedAt DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%staff: " + staffId + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> record = new HashMap<>();
                record.put("transactionId", rs.getString("TransactionId"));
                record.put("amount", rs.getDouble("Amount"));
                record.put("balanceBefore", rs.getDouble("BalanceBefore"));
                record.put("balanceAfter", rs.getDouble("BalanceAfter"));
                record.put("createdAt", rs.getTimestamp("CreatedAt"));
                record.put("note", rs.getString("Note"));
                record.put("userFullName", rs.getString("UserFullName"));
                record.put("userCCCD", rs.getString("UserCCCD"));
                record.put("userEmail", rs.getString("UserEmail"));
                list.add(record);
            }

            System.out.println("[DEBUG] Loaded " + list.size() + " today topup records for staff " + staffId);
        }

        return list;
    }

    /**
     * ✅ Get today's topup statistics BY STAFF (using PaymentDetails)
     */
    public Map<String, Object> getTopupStatistics(String staffId) throws Exception {
        Map<String, Object> stats = new HashMap<>();

        String sql = "SELECT "
                + "COUNT(*) AS todayTopupCount, "
                + "ISNULL(SUM(Amount), 0) AS todayTotalAmount "
                + "FROM Transactions t "
                + "WHERE t.TransactionType = 'Cash Topup' "
                + "AND t.Status = 'Completed' "
                + "AND CAST(t.CreatedAt AS DATE) = CAST(GETDATE() AS DATE) "
                + "AND t.PaymentDetails LIKE ?"; // Filter by staff in PaymentDetails

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%staff: " + staffId + "%"); // Match "Cash topup processed by staff: {staffId}"
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("todayTopupCount", rs.getInt("todayTopupCount"));
                stats.put("todayTotalAmount", rs.getDouble("todayTotalAmount"));
            } else {
                stats.put("todayTopupCount", 0);
                stats.put("todayTotalAmount", 0.0);
            }

            System.out.println("[DEBUG] Today topup stats for staff " + staffId + ": "
                    + stats.get("todayTopupCount") + " transactions, "
                    + stats.get("todayTotalAmount") + " VND");
        }

        return stats;
    }

    /**
     * ✅ Get filtered topup history BY STAFF (using PaymentDetails)
     */
    public List<Map<String, Object>> getFilteredTopupHistory(
            String staffId,
            String fromDate,
            String toDate,
            String searchCustomer,
            String searchCCCD) throws Exception {

        List<Map<String, Object>> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT "
                + "t.TransactionId, "
                + "t.Amount, "
                + "t.WalletBalanceBefore AS BalanceBefore, "
                + "t.WalletBalanceAfter AS BalanceAfter, "
                + "t.CreatedAt, "
                + "t.PaymentDetails AS Note, "
                + "u.FullName AS UserFullName, "
                + "u.CCCD AS UserCCCD, "
                + "u.Email AS UserEmail "
                + "FROM Transactions t "
                + "INNER JOIN Users u ON t.UserId = u.UserId "
                + "WHERE t.TransactionType = 'Cash Topup' "
                + "AND t.Status = 'Completed' "
                + "AND t.PaymentDetails LIKE ? " // Filter by staff
        );

        // Date filter
        if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
            sql.append("AND CAST(t.CreatedAt AS DATE) BETWEEN ? AND ? ");
        }

        // Search customer name
        if (searchCustomer != null && !searchCustomer.isEmpty()) {
            sql.append("AND u.FullName LIKE ? ");
        }

        // Search CCCD
        if (searchCCCD != null && !searchCCCD.isEmpty()) {
            sql.append("AND u.CCCD LIKE ? ");
        }

        sql.append("ORDER BY t.CreatedAt DESC");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;

            // Param 1: Staff filter via PaymentDetails
            ps.setString(paramIndex++, "%staff: " + staffId + "%");

            // Param 2-3: Date range
            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                ps.setString(paramIndex++, fromDate);
                ps.setString(paramIndex++, toDate);
            }

            // Param 4: Customer name
            if (searchCustomer != null && !searchCustomer.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchCustomer + "%");
            }

            // Param 5: CCCD
            if (searchCCCD != null && !searchCCCD.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchCCCD + "%");
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> record = new HashMap<>();
                record.put("transactionId", rs.getString("TransactionId"));
                record.put("amount", rs.getDouble("Amount"));
                record.put("balanceBefore", rs.getDouble("BalanceBefore"));
                record.put("balanceAfter", rs.getDouble("BalanceAfter"));
                record.put("createdAt", rs.getTimestamp("CreatedAt"));
                record.put("note", rs.getString("Note"));
                record.put("userFullName", rs.getString("UserFullName"));
                record.put("userCCCD", rs.getString("UserCCCD"));
                record.put("userEmail", rs.getString("UserEmail"));
                list.add(record);
            }

            System.out.println("[DEBUG] Loaded " + list.size() + " filtered topup records for staff " + staffId);
        }

        return list;
    }

}
