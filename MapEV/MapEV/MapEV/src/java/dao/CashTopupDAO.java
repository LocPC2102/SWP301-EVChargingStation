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
        String sql = "SELECT UserId, FullName, Email, PhoneNumber, WalletBalance, CCCD, AvatarUrl, Status " +
                     "FROM Users WHERE CCCD = ? AND Role = 'DRIVER'";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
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
     * Process cash topup transaction
     */
    public boolean processCashTopup(String userId, double amount, String staffId, String note) throws Exception {
        Connection conn = null;
        PreparedStatement psUpdateWallet = null;
        PreparedStatement psInsertTransaction = null;
        PreparedStatement psUpdateStaffCash = null;
        
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);
            
            // 1. Get current wallet balance
            double currentBalance = 0;
            String getBalanceSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";
            try (PreparedStatement ps = conn.prepareStatement(getBalanceSql)) {
                ps.setString(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    currentBalance = rs.getDouble("WalletBalance");
                }
            }
            
            double newBalance = currentBalance + amount;
            
            // 2. Update wallet balance
            String updateWalletSql = "UPDATE Users SET WalletBalance = ?, UpdatedAt = GETDATE() WHERE UserId = ?";
            psUpdateWallet = conn.prepareStatement(updateWalletSql);
            psUpdateWallet.setDouble(1, newBalance);
            psUpdateWallet.setString(2, userId);
            psUpdateWallet.executeUpdate();
            
            // 3. Insert transaction record
            String insertTransactionSql = 
                "INSERT INTO Transactions (UserId, TransactionType, Amount, PaymentDetails, " +
                "WalletBalanceBefore, WalletBalanceAfter, Status) " +
                "VALUES (?, 'Cash Topup', ?, ?, ?, ?, 'Completed')";
            
            psInsertTransaction = conn.prepareStatement(insertTransactionSql);
            psInsertTransaction.setString(1, userId);
            psInsertTransaction.setDouble(2, amount);
            
            // Create JSON payment details
            String paymentDetails = String.format(
                "{\"method\":\"cash\",\"staffId\":\"%s\",\"note\":\"%s\"}",
                staffId, note != null ? note : ""
            );
            psInsertTransaction.setString(3, paymentDetails);
            psInsertTransaction.setDouble(4, currentBalance);
            psInsertTransaction.setDouble(5, newBalance);
            psInsertTransaction.executeUpdate();
            
            // 4. Update staff's CashHandledToday
            String updateStaffCashSql = 
                "UPDATE Staff SET CashHandledToday = ISNULL(CashHandledToday, 0) + ?, UpdatedAt = GETDATE() " +
                "WHERE StaffId = ?";
            psUpdateStaffCash = conn.prepareStatement(updateStaffCashSql);
            psUpdateStaffCash.setDouble(1, amount);
            psUpdateStaffCash.setString(2, staffId);
            psUpdateStaffCash.executeUpdate();
            
            conn.commit();
            return true;
            
        } catch (Exception e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw new Exception("Error processing cash topup: " + e.getMessage(), e);
        } finally {
            if (psUpdateWallet != null) try { psUpdateWallet.close(); } catch (SQLException e) {}
            if (psInsertTransaction != null) try { psInsertTransaction.close(); } catch (SQLException e) {}
            if (psUpdateStaffCash != null) try { psUpdateStaffCash.close(); } catch (SQLException e) {}
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {}
            }
        }
    }
    
    /**
     * Get topup history for today (for specific staff)
     */
    public List<Map<String, Object>> getTodayTopupHistory(String staffId) throws Exception {
        String sql = 
            "SELECT t.TransactionId, t.Amount, t.CreatedAt, t.WalletBalanceBefore, t.WalletBalanceAfter, " +
            "u.FullName, u.CCCD, u.PhoneNumber " +
            "FROM Transactions t " +
            "INNER JOIN Users u ON t.UserId = u.UserId " +
            "WHERE t.TransactionType = 'Cash Topup' " +
            "AND CAST(t.CreatedAt AS DATE) = CAST(GETDATE() AS DATE) " +
            "AND JSON_VALUE(t.PaymentDetails, '$.staffId') = ? " +
            "ORDER BY t.CreatedAt DESC";
        
        List<Map<String, Object>> history = new ArrayList<>();
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, staffId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> record = new HashMap<>();
                record.put("transactionId", rs.getString("TransactionId"));
                record.put("amount", rs.getDouble("Amount"));
                record.put("createdAt", rs.getTimestamp("CreatedAt"));
                record.put("balanceBefore", rs.getDouble("WalletBalanceBefore"));
                record.put("balanceAfter", rs.getDouble("WalletBalanceAfter"));
                record.put("userFullName", rs.getString("FullName"));
                record.put("userCCCD", rs.getString("CCCD"));
                record.put("userPhone", rs.getString("PhoneNumber"));
                history.add(record);
            }
        }
        
        return history;
    }
    
    /**
     * Get statistics for staff dashboard
     */
    public Map<String, Object> getTopupStatistics(String staffId) throws Exception {
        Map<String, Object> stats = new HashMap<>();
        
        String sql = 
            "SELECT COUNT(*) as TotalCount, SUM(Amount) as TotalAmount " +
            "FROM Transactions " +
            "WHERE TransactionType = 'Cash Topup' " +
            "AND CAST(CreatedAt AS DATE) = CAST(GETDATE() AS DATE) " +
            "AND JSON_VALUE(PaymentDetails, '$.staffId') = ?";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, staffId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                stats.put("todayTopupCount", rs.getInt("TotalCount"));
                stats.put("todayTotalAmount", rs.getBigDecimal("TotalAmount"));
            } else {
                stats.put("todayTopupCount", 0);
                stats.put("todayTotalAmount", BigDecimal.ZERO);
            }
        }
        
        return stats;
    }
}