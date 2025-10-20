package dao;

import dto.User;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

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

    
    public List<User> getFilteredUsers(String statusFilter, String searchTerm) throws Exception {
        List<User> userList = new ArrayList<>();
        String baseSql = "SELECT UserId, FullName, Email, PhoneNumber, Role, Status FROM Users WHERE Role = 'DRIVER'";
        StringBuilder sqlBuilder = new StringBuilder(baseSql);
        List<Object> params = new ArrayList<>();

        // Append Status Filter
        if (statusFilter != null && !statusFilter.isEmpty() && !statusFilter.equalsIgnoreCase("ALL")) {
            sqlBuilder.append(" AND Status = ?");
            params.add(statusFilter);
        }

        // Append Search Term Filter
        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            sqlBuilder.append(" AND (FullName LIKE ? OR Email LIKE ?)");
            String likeTerm = "%" + searchTerm.trim() + "%";
            params.add(likeTerm);
            params.add(likeTerm);
        }

        sqlBuilder.append(" ORDER BY CreatedAt DESC"); // Optional ordering

        String finalSql = sqlBuilder.toString();
        System.out.println("Executing SQL (AdminDAO): " + finalSql); // Debugging

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(finalSql)) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
                System.out.println("Param " + (i + 1) + ": " + params.get(i)); // Debugging
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    User user = new User();
                    user.setUserId(rs.getString("UserId"));
                    user.setFullName(rs.getString("FullName"));
                    user.setEmail(rs.getString("Email"));
                    user.setPhoneNumber(rs.getString("PhoneNumber"));
                    user.setRole(rs.getString("Role"));
                    user.setStatus(rs.getString("Status"));
                    userList.add(user);
                }
            }
        } catch (SQLException e) {
            System.err.println("AdminDAO Error in getFilteredUsers: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error retrieving filtered users", e);
        }
        return userList;
    }

    // IMPORTANT: Make sure this getUserById ALSO fetches CCCD data if UserAdminController uses it
     public User getUserById(String userId) throws Exception {
        User user = null;
        // Ensure you select CccdFront and CccdBack if needed by the detail view
        String sql = "SELECT UserId, FullName, Email, PhoneNumber, Role, Status, CCCD, CccdFront, CccdBack FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setUserId(rs.getString("UserId"));
                    user.setFullName(rs.getString("FullName"));
                    user.setEmail(rs.getString("Email"));
                    user.setPhoneNumber(rs.getString("PhoneNumber"));
                    user.setRole(rs.getString("Role")); // You might want Role too
                    user.setStatus(rs.getString("Status"));
                    user.setCccd(rs.getString("CCCD")); // Add if needed
                    user.setCccdFront(rs.getBytes("CccdFront")); // Add if needed
                    user.setCccdBack(rs.getBytes("CccdBack"));   // Add if needed

                    System.out.println("AdminDAO: Retrieved user details for: " + userId);
                    return user;
                }
            }
        } catch (SQLException e) {
            System.err.println("AdminDAO Error getting user by ID: " + e.getMessage());
            throw new Exception("Error retrieving user details", e);
        }
        return null; // Return null if user not found
    }
    
}
