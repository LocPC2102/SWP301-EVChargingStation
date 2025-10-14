package dao;

import dto.User;
import utils.DBUtils;
import java.sql.*;

public class AdminDAO {

    public boolean updateUserStatus(String userId, String status) throws Exception {
        String sql = "UPDATE Users SET Status = ?, UpdatedAt = GETDATE() WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, userId);

            int result = ps.executeUpdate();

            System.out.println("AdminDAO: Updated user " + userId
                    + " status to: " + status
                    + " - Rows affected: " + result);

            return result > 0;

        } catch (SQLException e) {
            System.err.println("AdminDAO Error updating user status: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error updating user status", e);
        }
    }
    
    public boolean updateUser(String userId, String fullName, String email, String phone,String status) throws Exception {
        String sql = "UPDATE Users SET FullName = ?, Email = ?, PhoneNumber = ?, Status = ? WHERE UserId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, status);
            ps.setString(5, userId);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error updating user", e);
        }
    }

    // Thêm vào AdminDAO.java
    public boolean deleteUserByAdmin(String userId) throws Exception {
        // First delete related records
        String deleteVehiclesSql = "DELETE FROM Vehicles WHERE UserId = ?";
        String deleteUserSql = "DELETE FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false); // Start transaction

            try {
                // Delete vehicles first
                try ( PreparedStatement ps1 = conn.prepareStatement(deleteVehiclesSql)) {
                    ps1.setString(1, userId);
                    ps1.executeUpdate();
                }

                // Delete user
                try ( PreparedStatement ps2 = conn.prepareStatement(deleteUserSql)) {
                    ps2.setString(1, userId);
                    int result = ps2.executeUpdate();

                    if (result > 0) {
                        conn.commit();
                        System.out.println("✅ AdminDAO: Successfully deleted user " + userId);
                        return true;
                    } else {
                        conn.rollback();
                        return false;
                    }
                }

            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }

        } catch (SQLException e) {
            System.err.println("❌ AdminDAO Error deleting user: " + e.getMessage());
            throw new Exception("Error deleting user", e);
        }
    }

    public User getUserById(String userId) throws Exception {
        String sql = "SELECT UserId, FullName, Email, PhoneNumber, Status FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setUserId(rs.getString("UserId"));
                    user.setFullName(rs.getString("FullName"));
                    user.setEmail(rs.getString("Email"));
                    user.setPhoneNumber(rs.getString("PhoneNumber"));
                    user.setStatus(rs.getString("Status"));

                    System.out.println("AdminDAO: Retrieved user: " + userId);
                    return user;
                }
            }

        } catch (SQLException e) {
            System.err.println("AdminDAO Error getting user: " + e.getMessage());
            throw new Exception("Error retrieving user", e);
        }

        return null;
    }
}
