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

    
    public List<User> getFilteredUsers(String statusFilter, String searchName, String searchEmail, String searchPhone) throws Exception {
        
        List<User> userList = new ArrayList<>();
        // Chỉ lấy user DRIVER
        String baseSql = "SELECT * FROM Users WHERE Role = 'DRIVER' ";
        
        StringBuilder sql = new StringBuilder(baseSql);
        List<Object> params = new ArrayList<>(); // Dùng để chứa các tham số an toàn

        // 1. Lọc theo Status
        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            sql.append(" AND Status = ? ");
            params.add(statusFilter.trim());
        }

        // 2. Lọc theo Tên (FullName)
        if (searchName != null && !searchName.trim().isEmpty()) {
            sql.append(" AND FullName LIKE ? ");
            params.add("%" + searchName.trim() + "%");
        }
        
        // 3. Lọc theo Email
        if (searchEmail != null && !searchEmail.trim().isEmpty()) {
            sql.append(" AND Email LIKE ? ");
            params.add("%" + searchEmail.trim() + "%");
        }
        
        // 4. Lọc theo SĐT (PhoneNumber)
        if (searchPhone != null && !searchPhone.trim().isEmpty()) {
            sql.append(" AND PhoneNumber LIKE ? ");
            params.add("%" + searchPhone.trim() + "%");
        }

        // Sắp xếp
        sql.append(" ORDER BY CreatedAt DESC");

        // --- Thực thi truy vấn ---
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // Đặt tham số vào PreparedStatement
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            System.out.println("Executing SQL (AdminDAO): " + ps.toString()); // Debugging

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    // Gọi hàm helper để map data
                    userList.add(mapResultSetToUser(rs)); 
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching filtered users: " + e.getMessage(), e);
        }
        
        return userList;
    }


    public User getUserById(String userId) throws Exception {
        User user = null;
        // Lấy tất cả các cột cần thiết cho trang chi tiết
        String sql = "SELECT * FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // Dùng hàm map helper
                    user = mapResultSetToUser(rs);
                    System.out.println("AdminDAO: Retrieved user details for: " + userId);
                }
            }
        } catch (SQLException e) {
            System.err.println("AdminDAO Error getting user by ID: " + e.getMessage());
            throw new Exception("Error retrieving user details", e);
        }
        return user; // Return user (hoặc null nếu không tìm thấy)
    }
    
    
    /**
     * === MỚI: HÀM HELPER ===
     * (Đã sao chép từ UserDAO.java của bạn để dùng chung)
     */
    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setUserId(rs.getString("UserId"));
        user.setFullName(rs.getNString("FullName"));
        user.setEmail(rs.getString("Email"));
        user.setPhoneNumber(rs.getString("PhoneNumber"));
        user.setPasswordHash(rs.getString("PasswordHash"));
        user.setRole(rs.getString("Role"));
        user.setStatus(rs.getString("Status"));

        user.setTotalKWhConsumed(rs.getDouble("TotalKWhConsumed"));
        user.setLifetimeSpending(rs.getDouble("LifetimeSpending"));
        user.setWalletBalance(rs.getDouble("WalletBalance"));

        user.setGoogleId(rs.getString("GoogleId"));
        user.setAvatarUrl(rs.getNString("AvatarUrl"));

        user.setCccd(rs.getString("CCCD"));
        user.setCccdFront(rs.getBytes("CccdFront"));
        user.setCccdBack(rs.getBytes("CccdBack"));

        user.setCreatedAt(rs.getTimestamp("CreatedAt"));
        user.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

        return user;
    }
    
}
