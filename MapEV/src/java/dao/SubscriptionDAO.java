package dao;

import dto.SubscriptionDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import utils.DBUtils;

public class SubscriptionDAO {

    public SubscriptionDTO getActiveSubscriptionByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT TOP 1 " +
                     "    us.UserSubscriptionId, " +
                     "    us.UserId, " +
                     "    sp.PlanName, " +
                     "    sp.MonthlyFee, " +
                     "    sp.MonthlyFreeKWH, " +
                     "    sp.PriceDiscountPercent, " +
                     "    sp.Description, " +
                     "    us.StartDate, " +
                     "    us.EndDate, " +
                     "    us.Status, " +
                     "    us.UsedFreeKWH, " +
                     "    us.FreeKWhResetDate, " +
                     "    us.CreatedAt, " +
                     "    us.UpdatedAt " +
                     "FROM UserSubscriptions us " +
                     "INNER JOIN SubscriptionPlans sp ON us.PlanId = sp.PlanId " +
                     "WHERE us.UserId = ? " +
                     "  AND us.Status = 'Active' " +
                     "  AND us.EndDate >= GETDATE() " +
                     "ORDER BY us.StartDate DESC";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                SubscriptionDTO s = new SubscriptionDTO();
                
                // Set data từ kết quả JOIN
                s.setSubscriptionId(java.util.UUID.fromString(rs.getString("UserSubscriptionId")));
                s.setUserId(java.util.UUID.fromString(rs.getString("UserId")));
                s.setPlanName(rs.getString("PlanName"));
                s.setMonthlyFee(rs.getBigDecimal("MonthlyFee"));
                s.setMonthlyFreeKWH(rs.getBigDecimal("MonthlyFreeKWH"));
                s.setPriceDiscountPercent(rs.getBigDecimal("PriceDiscountPercent"));
                s.setDescription(rs.getString("Description"));
                s.setStartDate(rs.getDate("StartDate"));
                s.setEndDate(rs.getDate("EndDate"));
                s.setStatus(rs.getString("Status"));
                s.setUsedFreeKWH(rs.getBigDecimal("UsedFreeKWH"));
                s.setFreeKWhResetDate(rs.getDate("FreeKWhResetDate"));
                s.setCreatedAt(rs.getTimestamp("CreatedAt"));
                s.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                
                return s;
            }
        }
        return null;
    }
    
    public boolean hasUsedFreePlan(String userId) throws SQLException, Exception {
        String sql = "SELECT COUNT(*) FROM UserSubscriptions us " +
                     "INNER JOIN SubscriptionPlans sp ON us.PlanId = sp.PlanId " +
                     "WHERE us.UserId = ? AND sp.PlanName = N'Free Plan'";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                int count = rs.getInt(1);
                System.out.println(">>> User " + userId + " Free Plan history count: " + count);
                return count > 0;
            }
        }
        return false;
    }
    
    public boolean assignFreePlanToUser(String userId) throws SQLException, Exception {
        System.out.println(">>> assignFreePlanToUser called for userId: " + userId);
        
        // ✅ CHECK: User đã từng dùng Free Plan chưa?
        if (hasUsedFreePlan(userId)) {
            System.out.println(">>> User has already used Free Plan before. Cannot assign again.");
            return false;
        }
        
        // 1. Lấy Free Plan ID
        String getFreePlanSql = "SELECT PlanId FROM SubscriptionPlans WHERE PlanName = N'Free Plan' AND IsActive = 1";
        String freePlanId = null;
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(getFreePlanSql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                freePlanId = rs.getString("PlanId");
                System.out.println(">>> Found Free Plan ID: " + freePlanId);
            } else {
                System.err.println(">>> ERROR: Free Plan NOT FOUND in database!");
                return false;
            }
        }
        
        if (freePlanId == null) {
            System.err.println(">>> ERROR: freePlanId is NULL!");
            return false;
        }
        
        // 2. Check xem user đã có subscription active chưa
        String checkExistingSql = "SELECT COUNT(*) FROM UserSubscriptions " +
                                  "WHERE UserId = ? AND Status = 'Active' AND EndDate >= GETDATE()";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(checkExistingSql)) {
            
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                int count = rs.getInt(1);
                System.out.println(">>> User existing active subscriptions: " + count);
                
                if (count > 0) {
                    System.out.println(">>> User already has an active subscription. Skipping.");
                    return false;
                }
            }
        }
        
        // 3. Insert UserSubscription mới
        String insertSql = "INSERT INTO UserSubscriptions " +
                          "(UserSubscriptionId, UserId, PlanId, StartDate, EndDate, Status, UsedFreeKWH, FreeKWhResetDate) " +
                          "VALUES (NEWID(), ?, ?, GETDATE(), DATEADD(YEAR, 100, GETDATE()), 'Active', 0, DATEADD(MONTH, 1, GETDATE()))";
        
        System.out.println(">>> Executing INSERT query...");
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(insertSql)) {
            
            ps.setString(1, userId);
            ps.setString(2, freePlanId);
            
            int rowsAffected = ps.executeUpdate();
            
            System.out.println(">>> Rows affected: " + rowsAffected);
            
            if (rowsAffected > 0) {
                System.out.println(">>> REE PLAN ASSIGNED SUCCESSFULLY to user: " + userId);
                return true;
            }
        } catch (SQLException e) {
            System.err.println(">>> SQL ERROR: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
        
        System.err.println(">>> INSERT FAILED - No rows affected");
        return false;
    }
    
    public boolean upgradeUserSubscription(String userId, String newPlanId) throws SQLException, Exception {
        Connection conn = null;
        
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);
            
            // 1. Lấy thông tin plan mới
            String checkPlanSql = "SELECT PlanName, MonthlyFee FROM SubscriptionPlans WHERE PlanId = ?";
            String newPlanName = null;
            double planFee = 0.0;
            
            try (PreparedStatement ps = conn.prepareStatement(checkPlanSql)) {
                ps.setString(1, newPlanId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    newPlanName = rs.getString("PlanName");
                    planFee = rs.getDouble("MonthlyFee");
                }
            }
            
            if (newPlanName == null) {
                System.err.println("Plan not found");
                conn.rollback();
                return false;
            }
            
            System.out.println("New plan: " + newPlanName + ", Fee: " + planFee);
            
            // 2. NGĂN CHẶN: Không cho downgrade về Free Plan
            if ("Free Plan".equals(newPlanName)) {
                boolean hasUsed = hasUsedFreePlan(userId);
                if (hasUsed) {
                    System.err.println("Cannot downgrade to Free Plan. User has already used it before.");
                    conn.rollback();
                    return false;
                }
            }
            
            if (planFee > 0) {
                String checkBalanceSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";
                double userBalance = 0.0;
                
                try (PreparedStatement ps = conn.prepareStatement(checkBalanceSql)) {
                    ps.setString(1, userId);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        userBalance = rs.getDouble("WalletBalance");
                    }
                }
                
                System.out.println("User wallet balance: " + userBalance + ", Plan fee: " + planFee);
                               
                if (userBalance < planFee) {
                    System.err.println("INSUFFICIENT WALLET BALANCE");
                    conn.rollback();
                    return false;
                }
                
                // 4. TRỪ TIỀN TỪ VÍ
                String deductSql = "UPDATE Users SET WalletBalance = WalletBalance - ?, UpdatedAt = GETDATE() WHERE UserId = ?";
                try (PreparedStatement ps = conn.prepareStatement(deductSql)) {
                    ps.setDouble(1, planFee);
                    ps.setString(2, userId);
                    int deducted = ps.executeUpdate();
                    
                    if (deducted == 0) {
                        System.err.println("Failed to deduct wallet balance");
                        conn.rollback();
                        return false;
                    }
                    
                    System.out.println("Deducted " + planFee + " from wallet");
                }
            }
            
            // 5. Deactivate current subscription
            String deactivateSql = "UPDATE UserSubscriptions " +
                                  "SET Status = 'Expired', " +
                                  "    EndDate = GETDATE(), " +
                                  "    UpdatedAt = GETDATE() " +
                                  "WHERE UserId = ? AND Status = 'Active'";
            
            try (PreparedStatement ps = conn.prepareStatement(deactivateSql)) {
                ps.setString(1, userId);
                int deactivated = ps.executeUpdate();
                System.out.println(">>> Deactivated " + deactivated + " old subscriptions");
            }
            
            // 6. Insert new subscription
            String insertSql = "INSERT INTO UserSubscriptions " +
                              "(UserSubscriptionId, UserId, PlanId, StartDate, EndDate, Status, UsedFreeKWH, FreeKWhResetDate) " +
                              "VALUES (NEWID(), ?, ?, GETDATE(), DATEADD(MONTH, 1, GETDATE()), 'Active', 0, DATEADD(MONTH, 1, GETDATE()))";
            
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, userId);
                ps.setString(2, newPlanId);
                
                int inserted = ps.executeUpdate();
                
                if (inserted > 0) {
                    conn.commit();
                    System.out.println("Subscription upgraded successfully to " + newPlanName);
                    return true;
                } else {
                    conn.rollback();
                    System.err.println("Failed to insert new subscription");
                    return false;
                }
            }
            
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            System.err.println("SQL ERROR: " + e.getMessage());
            e.printStackTrace();
            throw e;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
