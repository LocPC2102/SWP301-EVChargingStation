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
        String sql = "SELECT TOP 1 * FROM Subscriptions WHERE UserId=? AND Status='Active' ORDER BY StartDate DESC";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                SubscriptionDTO s = new SubscriptionDTO();
                s.setPlanName(rs.getString("PlanName"));
                s.setMonthlyFee(rs.getBigDecimal("MonthlyFee"));
                s.setMonthlyFreeKWH(rs.getBigDecimal("MonthlyFreeKWH"));
                s.setPriceDiscountPercent(rs.getBigDecimal("PriceDiscountPercent"));
                s.setStartDate(rs.getDate("StartDate"));
                s.setEndDate(rs.getDate("EndDate"));
                s.setUsedFreeKWH(rs.getBigDecimal("UsedFreeKWH"));
                s.setStatus(rs.getString("Status"));
                s.setDescription(rs.getString("Description"));
                return s;
            }
        }
        return null;
    }

}
