package dao;

import dto.SubscriptionDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import utils.DBUtils;

/**
 *
 * @author Dep Bo
 */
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
                
                // Set data tá»« káº¿t quáº£ JOIN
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
    
}
