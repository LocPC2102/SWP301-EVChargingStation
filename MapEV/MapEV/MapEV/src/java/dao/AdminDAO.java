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

    public boolean updateUser(String userId, String fullName, String email, String phone, String status) throws Exception {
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

    // =========================================================================
    // THAY ĐỔI 1: CẬP NHẬT HÀM NÀY
    // Thêm 2 tham số: int limit, int offset
    // Thêm SQL: OFFSET ? ROWS FETCH NEXT ? ROWS ONLY (Cú pháp của SQL Server)
    // =========================================================================
    public List<User> getFilteredUsers(String statusFilter, String searchName, String searchEmail, String searchPhone, int limit, int offset) throws Exception {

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

        // Sắp xếp VÀ Phân trang (Cú pháp SQL Server 2012+)
        sql.append(" ORDER BY CreatedAt DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");

        // --- Thực thi truy vấn ---
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // Đặt tham số filter vào PreparedStatement
            int paramIndex = 1;
            for (Object param : params) {
                ps.setObject(paramIndex++, param);
            }
            
            // Đặt tham số phân trang
            ps.setInt(paramIndex++, offset); // Ví dụ: 0
            ps.setInt(paramIndex++, limit);  // Ví dụ: 5

            System.out.println("Executing SQL (AdminDAO): " + ps.toString()); // Debugging

            try ( ResultSet rs = ps.executeQuery()) {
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

    // =========================================================================
    // THAY ĐỔI 2: THÊM HÀM MỚI NÀY
    // Dùng để đếm tổng số DRIVER (đã lọc) cho việc tính toán số trang
    // =========================================================================
    public int getTotalDriverCount(String statusFilter, String searchName, String searchEmail, String searchPhone) throws Exception {
        
        // Câu SQL cơ sở để ĐẾM
        String baseSql = "SELECT COUNT(*) FROM Users WHERE Role = 'DRIVER' ";
        
        StringBuilder sql = new StringBuilder(baseSql);
        List<Object> params = new ArrayList<>();

        // *** SAO CHÉP Y HỆT LOGIC LỌC (WHERE) TỪ HÀM getFilteredUsers ***
        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            sql.append(" AND Status = ? ");
            params.add(statusFilter.trim());
        }
        if (searchName != null && !searchName.trim().isEmpty()) {
            sql.append(" AND FullName LIKE ? ");
            params.add("%" + searchName.trim() + "%");
        }
        if (searchEmail != null && !searchEmail.trim().isEmpty()) {
            sql.append(" AND Email LIKE ? ");
            params.add("%" + searchEmail.trim() + "%");
        }
        if (searchPhone != null && !searchPhone.trim().isEmpty()) {
            sql.append(" AND PhoneNumber LIKE ? ");
            params.add("%" + searchPhone.trim() + "%");
        }
        // *** KẾT THÚC SAO CHÉP ***

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1); // Trả về tổng số lượng
                }
            }
        } catch (SQLException e) {
            System.err.println("AdminDAO Error in getTotalDriverCount: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error retrieving driver count", e);
        }
        return 0; // Trả về 0 nếu có lỗi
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
     * === HÀM HELPER ===
     * (Giữ nguyên)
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