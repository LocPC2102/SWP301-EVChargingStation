package dao;

import dto.SubscriptionDTO;
import dto.SubscriptionPlanDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class SubscriptionDAO {

    public SubscriptionDTO getActiveSubscriptionByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT TOP 1 "
                + "    us.UserSubscriptionId, "
                + "    us.UserId, "
                + "    sp.PlanName, "
                + "    sp.MonthlyFee, "
                + "    sp.MonthlyFreeKWH, "
                + "    sp.PriceDiscountPercent, "
                + "    sp.Description, "
                + "    us.StartDate, "
                + "    us.EndDate, "
                + "    us.Status, "
                + "    us.UsedFreeKWH, "
                + "    us.FreeKWhResetDate, "
                + "    us.CreatedAt, "
                + "    us.UpdatedAt "
                + "FROM UserSubscriptions us "
                + "INNER JOIN SubscriptionPlans sp ON us.PlanId = sp.PlanId "
                + "WHERE us.UserId = ? "
                + "  AND us.Status = 'Active' "
                + "  AND us.EndDate >= GETDATE() "
                + "ORDER BY us.StartDate DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                SubscriptionDTO s = new SubscriptionDTO();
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
        String sql = "SELECT COUNT(*) FROM UserSubscriptions us "
                + "INNER JOIN SubscriptionPlans sp ON us.PlanId = sp.PlanId "
                + "WHERE us.UserId = ? AND sp.PlanName = N'Free Plan'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int count = rs.getInt(1);
                System.out.println("User " + userId + " Free Plan history count: " + count);
                return count > 0;
            }
        }
        return false;
    }

    public boolean assignFreePlanToUser(String userId) throws SQLException, Exception {
        System.out.println("assignFreePlanToUser called for userId: " + userId);

        //  CHECK: User đã từng dùng Free Plan chưa?
        if (hasUsedFreePlan(userId)) {
            System.out.println("User has already used Free Plan before. Cannot assign again.");
            return false;
        }

        // 1. Lấy Free Plan ID
        String getFreePlanSql = "SELECT PlanId FROM SubscriptionPlans WHERE PlanName = N'Free Plan' AND IsActive = 1";
        String freePlanId = null;

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(getFreePlanSql);  ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                freePlanId = rs.getString("PlanId");
                System.out.println("Found Free Plan ID: " + freePlanId);
            } else {
                System.err.println("ERROR: Free Plan NOT FOUND in database!");
                return false;
            }
        }

        if (freePlanId == null) {
            System.err.println(">>> ERROR: freePlanId is NULL!");
            return false;
        }

        // 2. Check xem user đã có subscription active chưa
        String checkExistingSql = "SELECT COUNT(*) FROM UserSubscriptions "
                + "WHERE UserId = ? AND Status = 'Active' AND EndDate >= GETDATE()";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(checkExistingSql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int count = rs.getInt(1);
                System.out.println("User existing active subscriptions: " + count);

                if (count > 0) {
                    System.out.println("User already has an active subscription. Skipping.");
                    return false;
                }
            }
        }

        // 3. Insert UserSubscription mới
        String insertSql = "INSERT INTO UserSubscriptions "
                + "(UserSubscriptionId, UserId, PlanId, StartDate, EndDate, Status, UsedFreeKWH, FreeKWhResetDate) "
                + "VALUES (NEWID(), ?, ?, GETDATE(), DATEADD(MONTH, 1, GETDATE()), 'Active', 0, DATEADD(MONTH, 1, GETDATE()))";

        System.out.println(">>> Executing INSERT query...");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(insertSql)) {

            ps.setString(1, userId);
            ps.setString(2, freePlanId);

            int rowsAffected = ps.executeUpdate();

            System.out.println(">>> Rows affected: " + rowsAffected);

            if (rowsAffected > 0) {
                System.out.println(">>> FREE PLAN ASSIGNED SUCCESSFULLY to user: " + userId);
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

            try ( PreparedStatement ps = conn.prepareStatement(checkPlanSql)) {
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

            double walletBalanceBefore = 0.0;
            String userInvoiceId = null;

            if (planFee > 0) {
                // 3. Check wallet balance
                String checkBalanceSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";

                try ( PreparedStatement ps = conn.prepareStatement(checkBalanceSql)) {
                    ps.setString(1, userId);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        walletBalanceBefore = rs.getDouble("WalletBalance");
                    }
                }

                System.out.println("User wallet balance: " + walletBalanceBefore + ", Plan fee: " + planFee);

                if (walletBalanceBefore < planFee) {
                    System.err.println("INSUFFICIENT WALLET BALANCE");
                    conn.rollback();
                    return false;
                }

                // 4. TRỪ TIỀN TỪ VÍ
                String deductSql = "UPDATE Users SET "
                        + "WalletBalance = WalletBalance - ?, "
                        + "LifetimeSpending = LifetimeSpending + ?, "
                        + "UpdatedAt = GETDATE() "
                        + "WHERE UserId = ?";

                try ( PreparedStatement ps = conn.prepareStatement(deductSql)) {
                    ps.setDouble(1, planFee);
                    ps.setDouble(2, planFee);
                    ps.setString(3, userId);
                    int deducted = ps.executeUpdate();

                    if (deducted == 0) {
                        System.err.println("Failed to deduct wallet balance");
                        conn.rollback();
                        return false;
                    }

                    System.out.println(" Deducted " + planFee + " from wallet");
                }

                //  4.1 CREATE INVOICE for subscription upgrade
                userInvoiceId = java.util.UUID.randomUUID().toString();
                String invoiceNumber = "SUB-" + System.currentTimeMillis() + "-" + (int) (Math.random() * 1000);
                String content = String.format("Subscription upgrade to %s plan (Monthly fee)", newPlanName);

                String createInvoiceSQL = "INSERT INTO UserInvoices "
                        + "(UserInvoiceId, InvoiceNumber, UserId, SessionId, Amount, Status, IssueDate, PaidAt, PaymentMethod, Content) "
                        + "VALUES (?, ?, ?, NULL, ?, 'Paid', GETDATE(), GETDATE(), 'Wallet', ?)";

                try ( PreparedStatement ps = conn.prepareStatement(createInvoiceSQL)) {
                    ps.setString(1, userInvoiceId);
                    ps.setString(2, invoiceNumber);
                    ps.setString(3, userId);
                    ps.setDouble(4, planFee);
                    ps.setString(5, content);

                    int result = ps.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.err.println("❌ Failed to create invoice");
                        return false;
                    }
                    System.out.println(" Invoice created: " + invoiceNumber);
                }

                //  4.2 CREATE TRANSACTION for subscription upgrade
                String transactionId = java.util.UUID.randomUUID().toString();
                double walletBalanceAfter = walletBalanceBefore - planFee;
                String paymentDetails = String.format(
                        "{\"method\": \"wallet\", \"provider\": \"system\", \"type\": \"subscription_upgrade\", "
                        + "\"planName\": \"%s\", \"planFee\": %.2f}",
                        newPlanName, planFee
                );

                String createTransactionSQL = "INSERT INTO Transactions "
                        + "(TransactionId, UserInvoiceId, UserId, TransactionType, Amount, PaymentDetails, "
                        + "WalletBalanceBefore, WalletBalanceAfter, Status, CreatedAt, UpdatedAt) "
                        + "VALUES (?, ?, ?, 'Subscription Payment', ?, ?, ?, ?, 'Completed', GETDATE(), GETDATE())";

                try ( PreparedStatement ps = conn.prepareStatement(createTransactionSQL)) {
                    ps.setString(1, transactionId);
                    ps.setString(2, userInvoiceId);
                    ps.setString(3, userId);
                    ps.setDouble(4, planFee);
                    ps.setString(5, paymentDetails);
                    ps.setDouble(6, walletBalanceBefore);
                    ps.setDouble(7, walletBalanceAfter);

                    int result = ps.executeUpdate();
                    if (result <= 0) {
                        conn.rollback();
                        System.err.println("❌ Failed to create transaction");
                        return false;
                    }
                    System.out.println(" Transaction created: " + transactionId);
                    System.out.println("   Wallet Before: " + walletBalanceBefore + " → After: " + walletBalanceAfter);
                }
            }

            // 5. Deactivate current subscription
            String deactivateSql = "UPDATE UserSubscriptions "
                    + "SET Status = 'Expired', "
                    + "    EndDate = GETDATE(), "
                    + "    UpdatedAt = GETDATE() "
                    + "WHERE UserId = ? AND Status = 'Active'";

            try ( PreparedStatement ps = conn.prepareStatement(deactivateSql)) {
                ps.setString(1, userId);
                int deactivated = ps.executeUpdate();
                System.out.println(">>> Deactivated " + deactivated + " old subscriptions");
            }

            // 6. Insert new subscription
            String insertSql = "INSERT INTO UserSubscriptions "
                    + "(UserSubscriptionId, UserId, PlanId, StartDate, EndDate, Status, UsedFreeKWH, FreeKWhResetDate) "
                    + "VALUES (NEWID(), ?, ?, GETDATE(), DATEADD(MONTH, 1, GETDATE()), 'Active', 0, DATEADD(MONTH, 1, GETDATE()))";

            try ( PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setString(1, userId);
                ps.setString(2, newPlanId);

                int inserted = ps.executeUpdate();

                if (inserted > 0) {
                    conn.commit();

                    System.out.println("========================================");
                    System.out.println(" SUBSCRIPTION UPGRADED SUCCESSFULLY");
                    System.out.println("   User ID: " + userId);
                    System.out.println("   New Plan: " + newPlanName);
                    System.out.println("   Monthly Fee: " + planFee + " VND");
                    if (userInvoiceId != null) {
                        System.out.println("   Invoice ID: " + userInvoiceId);
                    }
                    System.out.println("========================================");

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

    /**
     * Get all subscription plans for admin (including inactive)
     */
    public List<SubscriptionPlanDTO> getAllPlansForAdmin() throws SQLException, Exception {
        String sql = "SELECT PlanId, PlanName, MonthlyFee, MonthlyFreeKWH, "
                + "PriceDiscountPercent, Description, Features, IsActive, "
                + "CreatedAt, UpdatedAt "
                + "FROM SubscriptionPlans "
                + "ORDER BY IsActive DESC,MonthlyFee ASC, CreatedAt DESC";

        List<SubscriptionPlanDTO> plans = new ArrayList<>();

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql);  ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                SubscriptionPlanDTO plan = new SubscriptionPlanDTO();
                plan.setPlanId(java.util.UUID.fromString(rs.getString("PlanId")));
                plan.setPlanName(rs.getString("PlanName"));
                plan.setMonthlyFee(rs.getBigDecimal("MonthlyFee"));
                plan.setMonthlyFreeKWH(rs.getBigDecimal("MonthlyFreeKWH"));
                plan.setPriceDiscountPercent(rs.getBigDecimal("PriceDiscountPercent"));
                plan.setDescription(rs.getString("Description"));
                plan.setFeatures(rs.getString("Features"));
                plan.setIsActive(rs.getBoolean("IsActive")); //  setIsActive
                plan.setCreatedAt(rs.getTimestamp("CreatedAt"));
                plan.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                plans.add(plan);
            }
        }

        return plans;
    }

    /**
     * Get plan by ID (for admin - no active check)
     */
    public SubscriptionPlanDTO getPlanByIdForAdmin(String planId) throws SQLException, Exception {
        String sql = "SELECT PlanId, PlanName, MonthlyFee, MonthlyFreeKWH, "
                + "PriceDiscountPercent, Description, Features, IsActive, "
                + "CreatedAt, UpdatedAt "
                + "FROM SubscriptionPlans "
                + "WHERE PlanId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, planId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                SubscriptionPlanDTO plan = new SubscriptionPlanDTO();
                plan.setPlanId(java.util.UUID.fromString(rs.getString("PlanId")));
                plan.setPlanName(rs.getString("PlanName"));
                plan.setMonthlyFee(rs.getBigDecimal("MonthlyFee"));
                plan.setMonthlyFreeKWH(rs.getBigDecimal("MonthlyFreeKWH"));
                plan.setPriceDiscountPercent(rs.getBigDecimal("PriceDiscountPercent"));
                plan.setDescription(rs.getString("Description"));
                plan.setFeatures(rs.getString("Features"));
                plan.setIsActive(rs.getBoolean("IsActive"));
                plan.setCreatedAt(rs.getTimestamp("CreatedAt"));
                plan.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                return plan;
            }
        }

        return null;
    }

    public boolean hasUserUsedFreePlan(String userId) throws SQLException {
        String sql = "SELECT COUNT(*) as total "
                + "FROM UserSubscriptions s "
                + "INNER JOIN SubscriptionPlans sp ON s.PlanId = sp.PlanId "
                + "WHERE s.UserId = ? AND sp.PlanName = 'Free Plan'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int count = rs.getInt("total");
                boolean hasUsed = count > 0;

                System.out.println("[DAO] User " + userId + " Free Plan history count: " + count);
                return hasUsed;
            }

            return false;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] hasUserUsedFreePlan: " + e.getMessage());
            e.printStackTrace();
            throw new SQLException(e);
        }
    }

    /**
     * Create new subscription plan
     */
    public boolean createPlan(SubscriptionPlanDTO plan) throws SQLException, Exception {
        String sql = "INSERT INTO SubscriptionPlans "
                + "(PlanName, MonthlyFee, MonthlyFreeKWH, PriceDiscountPercent, "
                + "Description, Features, IsActive) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, plan.getPlanName());
            ps.setBigDecimal(2, plan.getMonthlyFee());
            ps.setBigDecimal(3, plan.getMonthlyFreeKWH());
            ps.setBigDecimal(4, plan.getPriceDiscountPercent());
            ps.setString(5, plan.getDescription());
            ps.setString(6, plan.getFeatures());
            ps.setBoolean(7, plan.getIsActive()); //  getIsActive()

            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    /**
     * Update existing subscription plan
     */
    public boolean updatePlan(SubscriptionPlanDTO plan) throws SQLException, Exception {
        String sql = "UPDATE SubscriptionPlans SET "
                + "PlanName = ?, "
                + "MonthlyFee = ?, "
                + "MonthlyFreeKWH = ?, "
                + "PriceDiscountPercent = ?, "
                + "Description = ?, "
                + "Features = ?, "
                + "UpdatedAt = GETDATE() "
                + "WHERE PlanId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, plan.getPlanName());
            ps.setBigDecimal(2, plan.getMonthlyFee());
            ps.setBigDecimal(3, plan.getMonthlyFreeKWH());
            ps.setBigDecimal(4, plan.getPriceDiscountPercent());
            ps.setString(5, plan.getDescription());
            ps.setString(6, plan.getFeatures());
            ps.setString(7, plan.getPlanId().toString());

            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    /**
     * Toggle plan active status (hide/show)
     */
    public boolean togglePlanActive(String planId, boolean isActive) throws SQLException, Exception {
        String sql = "UPDATE SubscriptionPlans SET "
                + "IsActive = ?, "
                + "UpdatedAt = GETDATE() "
                + "WHERE PlanId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBoolean(1, isActive);
            ps.setString(2, planId);

            int rows = ps.executeUpdate();
            return rows > 0;
        }
    }

    /**
     * Check if plan is being used by any active subscription
     */
    public boolean isPlanInUse(String planId) throws SQLException, Exception {
        String sql = "SELECT COUNT(*) as count FROM UserSubscriptions "
                + "WHERE PlanId = ? AND Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, planId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("count") > 0;
            }
        }

        return false;
    }
}
