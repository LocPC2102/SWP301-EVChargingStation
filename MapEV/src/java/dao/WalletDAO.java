package dao;

import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import static utils.DBUtils.getConnection;

public class WalletDAO {

    public double getWalletBalance(String userId) {
        String sql = "SELECT WalletBalance FROM Users WHERE UserId = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                        return rs.getDouble("WalletBalance");
                }
            }
        } catch (SQLException e) {
            System.err.println("[WalletDAO] Error getting wallet balance for user " + userId + ": " + e.getMessage());
            e.printStackTrace();
        } catch (Exception ex) {
            Logger.getLogger(WalletDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0.0;
    }
}