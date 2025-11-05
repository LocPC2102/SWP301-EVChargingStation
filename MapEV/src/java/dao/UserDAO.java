package dao;

import java.math.BigDecimal;
import java.sql.*;
import java.util.UUID;
import dto.User;
import utils.DBUtils;
import java.sql.*;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class UserDAO {

    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(password.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean registerUser(User user) throws Exception {
        String sql = "INSERT INTO Users (FullName, Email, PhoneNumber, PasswordHash) "
                + "VALUES (?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            // Hash the password before storing
            String hashedPassword = hashPassword(user.getPasswordHash());
            if (hashedPassword == null) {
                throw new Exception("Error hashing password");
            }

            ps.setNString(1, user.getFullName()); // Sử dụng setNString cho Unicode
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhoneNumber());
            ps.setString(4, hashedPassword);

            int result = ps.executeUpdate();
            if (result > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    user.setUserId(rs.getString(1));
                }
                return true;
            }
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            if (e.getMessage().contains("duplicate")) {
                if (e.getMessage().toLowerCase().contains("email")) {
                    throw new Exception("Email đã được sử dụng", e);
                } else if (e.getMessage().toLowerCase().contains("phone")) {
                    throw new Exception("Số điện thoại đã được sử dụng", e);
                }
            }
            throw new Exception("Error registering user: " + e.getMessage(), e);
        }
    }

    public User loginUser(String email, String password) throws Exception {
        String sql = "SELECT * FROM Users WHERE Email = ? AND PasswordHash = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            String hashedPassword = hashPassword(password);
            if (hashedPassword == null) {
                throw new Exception("Error hashing password");
            }

            ps.setString(1, email);
            ps.setString(2, hashedPassword);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = mapResultSetToUser(rs);

                // ✅ DEBUG: Check if passwordHash is mapped
                System.out.println("=== USERDAO LOGIN DEBUG ===");
                System.out.println("User found: " + user.getEmail());
                System.out.println("PasswordHash from DB: " + (rs.getString("PasswordHash") != null ? "EXISTS" : "NULL"));
                System.out.println("PasswordHash in User object: " + (user.getPasswordHash() != null ? "EXISTS" : "NULL"));
                System.out.println("Password via getPassword(): " + (user.getPassword() != null ? "EXISTS" : "NULL"));
                System.out.println("========================");

                return user;
            }

        } catch (SQLException e) {
            System.out.println("❌ Login error: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Database error during login", e);
        }

        return null;
    }

    public User findOrCreateSocialUser(String socialId, String email, String fullName, String avatarUrl) throws Exception {
        System.out.println("👤 Processing social login for user: - UserDAO.java:104" + fullName);
        System.out.println("[DEBUG] SocialId: - UserDAO.java:105" + socialId + ", Email: " + email + ", AvatarUrl: " + avatarUrl);
        System.out.println("[CHECK UNICODE] FullName from Google: - UserDAO.java:106" + fullName);
        // First, check if user exists by social ID
        String checkBySocialSql = "SELECT * FROM Users WHERE GoogleId = ?";

        // Then, check if email exists
        String checkByEmailSql = "SELECT * FROM Users WHERE Email = ?";

        // Insert new user
        String insertSql = "INSERT INTO Users (FullName, Email, PhoneNumber, GoogleId, AvatarUrl) "
                + "VALUES (?, ?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement checkBySocialPs = conn.prepareStatement(checkBySocialSql);  PreparedStatement checkByEmailPs = conn.prepareStatement(checkByEmailSql);  PreparedStatement insertPs = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {

            // Check if user exists by social ID
            checkBySocialPs.setString(1, socialId);
            ResultSet rs = checkBySocialPs.executeQuery();
            if (rs.next()) {
                // Update avatar URL if it has changed
                if (avatarUrl != null && !avatarUrl.equals(rs.getString("AvatarUrl"))) {
                    updateUserAvatar(rs.getString("UserId"), avatarUrl);
                }
                return mapResultSetToUser(rs);
            }

            // Check if email exists
            if (email != null) {
                checkByEmailPs.setString(1, email);
                rs = checkByEmailPs.executeQuery();
                if (rs.next()) {
                    User existingUser = mapResultSetToUser(rs);
                    // Nếu tài khoản đã có GoogleId khác
                    if (existingUser.getGoogleId() != null) {
                        throw new Exception("This email is already linked to another Google account");
                    }
                    // Cập nhật GoogleId hoặc FacebookId cho tài khoản hiện có
                    String updateSql = "UPDATE Users SET GoogleId = ?, AvatarUrl = COALESCE(?, AvatarUrl), UpdatedAt = GETDATE() WHERE Email = ?";

                    try ( PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                        updatePs.setString(1, socialId);
                        updatePs.setString(2, avatarUrl);
                        updatePs.setString(3, email);
                        updatePs.executeUpdate();
                        return getUserByEmail(email);
                    }
                }
            }

            // Insert new user (nếu chưa tồn tại Email)
//            String tempPhone = "SOCIAL" + System.currentTimeMillis();
            insertPs.setNString(1, fullName); // Sử dụng setNString cho Unicode
            insertPs.setString(2, email);
//            insertPs.setString(3, tempPhone);
            insertPs.setString(3, null);
            insertPs.setString(4, socialId);
            insertPs.setNString(5, avatarUrl);

            int result = insertPs.executeUpdate();
            if (result > 0) {
                ResultSet generatedKeys = insertPs.getGeneratedKeys();
                if (generatedKeys.next()) {
                    User insertedUser = getUserById(generatedKeys.getString(1));
                    if (insertedUser != null) {
                        System.out.println("[SUCCESS] Inserted user: - UserDAO.java:168" + insertedUser.getFullName());
                        return insertedUser;
                    } else {
                        System.out.println("[ERROR] Inserted user not found by ID! - UserDAO.java:171");
                        // fallback: try get by email
                        User fallbackUser = getUserByEmail(email);
                        if (fallbackUser != null) {
                            System.out.println("[FALLBACK] Found user by email: - UserDAO.java:175" + fallbackUser.getFullName());
                        }
                        return fallbackUser;
                    }
                } else {
                    System.out.println("[ERROR] No generated key after insert! - UserDAO.java:180");
                    User fallbackUser = getUserByEmail(email);
                    if (fallbackUser != null) {
                        System.out.println("[FALLBACK] Found user by email: - UserDAO.java:183" + fallbackUser.getFullName());
                    }
                    return fallbackUser;
                }
            } else {
                System.out.println("[ERROR] Failed to insert social user. FullName: - UserDAO.java:188" + fullName + ", Email: " + email + ", SocialId: " + socialId);
                return null;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error finding or creating social user: " + e.getMessage(), e);
        }
    }

    public boolean updateUserAvatar(String userId, String avatarUrl) throws Exception {
        String sql = "UPDATE Users SET AvatarUrl = ? , UpdatedAt = GETDATE() WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setNString(1, avatarUrl);
            ps.setNString(2, userId);

            int result = ps.executeUpdate();
            System.out.println("[DEBUG] UserDAO.updateUserAvatar: - UserDAO.java:292" + result + " rows affected");
            return result > 0;

        } catch (SQLException e) {
            System.err.println("[ERROR] UserDAO.updateUserAvatar: - UserDAO.java:296" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public User getUserByEmail(String email) throws Exception {
        String sql = "SELECT * FROM Users WHERE Email = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSetToUser(rs);
            }
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving user by email", e);
        }
    }

    public User getUserById(String userId) throws Exception {
        String sql = "SELECT UserId, Email, FullName, PhoneNumber, WalletBalance,DailyBookingLimit, CCCD, "
                + "CccdFront, CccdBack, Role, Status, AvatarUrl, CreatedAt, UpdatedAt "
                + "FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setUserId(rs.getString("UserId"));
                    user.setEmail(rs.getString("Email"));
                    user.setFullName(rs.getString("FullName"));
                    user.setPhoneNumber(rs.getString("PhoneNumber"));
                    user.setWalletBalance(rs.getDouble("WalletBalance"));
                    user.setDailyBookingLimit(rs.getInt("DailyBookingLimit"));
                    user.setCccd(rs.getString("CCCD"));
                    user.setRole(rs.getString("Role"));
                    user.setStatus(rs.getString("Status"));
                    user.setAvatarUrl(rs.getString("AvatarUrl"));
                    user.setCreatedAt(rs.getTimestamp("CreatedAt"));
                    user.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

                    // 🔥 LOAD CCCD IMAGES
                    byte[] cccdFront = rs.getBytes("CccdFront");
                    byte[] cccdBack = rs.getBytes("CccdBack");

                    if (cccdFront != null && cccdFront.length > 0) {
                        user.setCccdFront(cccdFront);
                        user.setBase64CccdFront(java.util.Base64.getEncoder().encodeToString(cccdFront));
                        System.out.println("✅ CCCD Front loaded: " + cccdFront.length + " bytes");
                    }

                    if (cccdBack != null && cccdBack.length > 0) {
                        user.setCccdBack(cccdBack);
                        user.setBase64CccdBack(java.util.Base64.getEncoder().encodeToString(cccdBack));
                        System.out.println("✅ CCCD Back loaded: " + cccdBack.length + " bytes");
                    }

                    return user;
                }
            }

        } catch (SQLException e) {
            System.err.println("❌ Error getting user by ID: " + e.getMessage());
            throw new Exception("Error getting user by ID", e);
        }

        return null;
    }

    public List<User> getAllDrivers() throws Exception {
        String sql = "SELECT UserId, FullName, Email, WalletBalance FROM Users WHERE Role = 'DRIVER' AND Status = 'Active'";
//        String sql = "SELECT UserId, FullName, Email, WalletBalance FROM Users WHERE Role = 'DRIVER'";

        List<User> drivers = new ArrayList<>();

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User driver = new User();
                driver.setUserId(rs.getString("UserId"));
                driver.setFullName(rs.getString("FullName"));
                driver.setEmail(rs.getString("Email"));
                driver.setWalletBalance(rs.getDouble("WalletBalance"));
                drivers.add(driver);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching drivers", e);
        }

        return drivers;
    }

    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setUserId(rs.getString("UserId"));
        user.setFullName(rs.getNString("FullName"));
        user.setEmail(rs.getString("Email"));
        user.setPhoneNumber(rs.getString("PhoneNumber"));
        String passwordHash = rs.getString("PasswordHash");
        user.setPasswordHash(rs.getString("PasswordHash"));
        System.out.println("[DEBUG] Mapping user - Email: " + user.getEmail() + ", PasswordHash: " + (passwordHash != null ? "EXISTS (" + passwordHash.substring(0, 10) + "...)" : "NULL"));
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

    public boolean emailExists(String email) throws Exception {
        String sql = "SELECT COUNT(*) FROM Users WHERE Email = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error checking if email exists", e);
        }
        return false;
    }

    public boolean phoneExists(String phone) throws Exception {
        String sql = "SELECT COUNT(*) FROM Users WHERE PhoneNumber = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error checking if phone number exists", e);
        }
        return false;
    }

    public boolean updatePassword(String email, String newPassword) throws Exception {
        String sql = "UPDATE Users SET PasswordHash = ?, UpdatedAt = GETDATE() WHERE Email = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, hashPassword(newPassword));
            ps.setString(2, email);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error updating password", e);
        }
    }

    public boolean updateUser(String userId, String fullName, String email, String phone) throws Exception {
        String sql = "UPDATE Users SET FullName = ?, Email = ?, PhoneNumber = ? WHERE UserId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, userId);

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error updating user", e);
        }
    }

    public java.util.List<User> getAllUsers() throws Exception {
        String sql = "SELECT * FROM Users";
        java.util.List<User> list = new java.util.ArrayList<>();
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToUser(rs));
            }
            return list;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving users", e);
        }
    }

    public boolean deleteUserById(String userId) throws Exception {
        String sql = "DELETE FROM Users WHERE UserId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error deleting user", e);
        }
    }

    public String createStaff(User user, String stationId, String note) throws Exception { // Tham số giờ là 'note'
        Connection conn = null;
        PreparedStatement ptmUser = null;
        PreparedStatement ptmStaff = null;
        ResultSet rs = null;
        String createdUserId = null;

        String sqlInsertUser = "INSERT INTO Users (FullName, Email, PhoneNumber, PasswordHash, Role, Status) "
                + "OUTPUT INSERTED.UserId "
                + "VALUES (?, ?, ?, ?, 'STAFF', 'Active');";

        String sqlInsertStaff = "INSERT INTO Staff (UserId, StationId, Status, Notes) VALUES (?, ?, 'Active', ?);"; // Thêm cột Notes

        try {
            conn = DBUtils.getConnection();
            if (conn == null) {
                throw new Exception("Không thể kết nối đến cơ sở dữ liệu.");
            }

            // Bắt đầu transaction
            conn.setAutoCommit(false);

            ptmUser = conn.prepareStatement(sqlInsertUser);
            ptmUser.setNString(1, user.getFullName()); // Dùng setNString cho NVARCHAR
            ptmUser.setString(2, user.getEmail());
            ptmUser.setString(3, user.getPhoneNumber());

            String rawPassword = user.getPasswordHash(); // Giả định getPasswordHash() trả về mật khẩu thô
            String hashedPassword = hashPassword(rawPassword); // Gọi hàm hash của bạn

            if (hashedPassword == null) {
                throw new Exception("Lỗi: Không thể hash mật khẩu.");
            }

            ptmUser.setString(4, hashedPassword); // Lưu mật khẩu ĐÃ HASH

            rs = ptmUser.executeQuery();
            if (rs.next()) {
                createdUserId = rs.getString(1); // Lấy UserId (UUID)
            } else {
                throw new SQLException("Tạo User thất bại, không nhận được UserId.");
            }

            ptmStaff = conn.prepareStatement(sqlInsertStaff);
            ptmStaff.setString(1, createdUserId);

            if (stationId == null || stationId.trim().isEmpty()) {
                ptmStaff.setNull(2, Types.VARCHAR); // Hoặc Types.UNIQUEIDENTIFIER nếu CSDL dùng kiểu đó
            } else {
                ptmStaff.setString(2, stationId.trim());
            }

            if (note == null || note.trim().isEmpty()) {
                ptmStaff.setNull(3, Types.NVARCHAR); // Dùng kiểu NVARCHAR cho Notes
            } else {
                ptmStaff.setNString(3, note.trim()); // Dùng setNString
            }
            // =====================================

            int staffRowsAffected = ptmStaff.executeUpdate();
            if (staffRowsAffected == 0) {
                throw new SQLException("Tạo Staff thất bại, không có hàng nào được chèn.");
            }

            // --- Commit Transaction ---
            conn.commit();
            return createdUserId;

        } catch (Exception e) {
            // Rollback nếu có lỗi
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    System.err.println("LỖI NGHIÊM TRỌNG: Không thể rollback giao dịch.");
                    ex.printStackTrace();
                }
            }
            // Ghi log và ném lỗi ra ngoài
            System.err.println("Lỗi tại createStaff:");
            e.printStackTrace();
            throw new Exception("Không thể tạo staff: " + e.getMessage()); // Ném lỗi để controller xử lý
        } finally {
            // Đóng tài nguyên
            if (rs != null) try {
                rs.close();
            } catch (SQLException e) {
                /* Bỏ qua */ }
            if (ptmUser != null) try {
                ptmUser.close();
            } catch (SQLException e) {
                /* Bỏ qua */ }
            if (ptmStaff != null) try {
                ptmStaff.close();
            } catch (SQLException e) {
                /* Bỏ qua */ }
            if (conn != null) {
                try {
                    conn.setAutoCommit(true); // Trả lại trạng thái auto-commit mặc định
                    conn.close();
                } catch (SQLException e) {
                    /* Bỏ qua */ }
            }
        }
    }

    // Thêm method này vào UserDAO.java
    public boolean updateUserCCCD(String userId, String cccd, byte[] frontImageData, byte[] backImageData) throws Exception {
        String sql = "UPDATE Users SET CCCD = ?, CccdFront = ?, CccdBack = ?, UpdatedAt = GETDATE() WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cccd);
            ps.setBytes(2, frontImageData);
            ps.setBytes(3, backImageData);
            ps.setString(4, userId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error updating CCCD: " + e.getMessage());
            throw new Exception("Error updating CCCD", e);
        }
    }
// Thêm vào UserDAO.java

    /**
     * Update CCCD with automatic status change detection
     */
    public boolean updateUserCCCDWithStatusCheck(String userId, String cccd, byte[] frontImageData, byte[] backImageData) throws Exception {

        // Get current CCCD to check for changes
        boolean cccdChanged = detectCCCDChanges(userId, cccd, frontImageData, backImageData);

        // Update CCCD and set status if changed
        String sql;
        if (cccdChanged) {
            sql = "UPDATE Users SET CCCD = ?, CccdFront = ?, CccdBack = ?, Status = 'Pending', UpdatedAt = GETDATE() WHERE UserId = ?";
            System.out.println("CCCD changed detected - setting status to Pending for user: " + userId);
        } else {
            sql = "UPDATE Users SET CCCD = ?, CccdFront = ?, CccdBack = ?, UpdatedAt = GETDATE() WHERE UserId = ?";
            System.out.println("No CCCD changes detected for user: " + userId);
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cccd);
            ps.setBytes(2, frontImageData);
            ps.setBytes(3, backImageData);
            ps.setString(4, userId);

            int result = ps.executeUpdate();

            if (result > 0 && cccdChanged) {
                System.out.println("User " + userId + " CCCD updated and status set to Pending");
            }

            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error updating CCCD: " + e.getMessage());
            throw new Exception("Error updating CCCD", e);
        }
    }

    /**
     * Check if CCCD data has changed
     */
    private boolean detectCCCDChanges(String userId, String newCccd, byte[] newFrontImage, byte[] newBackImage) throws Exception {
        String sql = "SELECT CCCD, CccdFront, CccdBack FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String currentCccd = rs.getString("CCCD");
                    byte[] currentFront = rs.getBytes("CccdFront");
                    byte[] currentBack = rs.getBytes("CccdBack");

                    // Check CCCD number change
                    boolean numberChanged = false;
                    if (currentCccd == null && newCccd != null && !newCccd.trim().isEmpty()) {
                        numberChanged = true;
                        System.out.println("🔄 CCCD number added: null → " + newCccd);
                    } else if (currentCccd != null && !currentCccd.equals(newCccd)) {
                        numberChanged = true;
                        System.out.println("🔄 CCCD number changed: " + currentCccd + " → " + newCccd);
                    }

                    // Check image changes
                    boolean frontImageChanged = false;
                    boolean backImageChanged = false;

                    if (newFrontImage != null && newFrontImage.length > 0) {
                        if (currentFront == null || !java.util.Arrays.equals(currentFront, newFrontImage)) {
                            frontImageChanged = true;
                            System.out.println("🔄 CCCD front image changed");
                        }
                    }

                    if (newBackImage != null && newBackImage.length > 0) {
                        if (currentBack == null || !java.util.Arrays.equals(currentBack, newBackImage)) {
                            backImageChanged = true;
                            System.out.println("🔄 CCCD back image changed");
                        }
                    }

                    boolean changed = numberChanged || frontImageChanged || backImageChanged;
                    System.out.println("🔍 CCCD change detection result: " + changed);
                    return changed;
                }
            }

        } catch (SQLException e) {
            System.err.println("❌ Error checking CCCD changes: " + e.getMessage());
            throw new Exception("Error checking CCCD changes", e);
        }

        return false; // If user not found, assume no change
    }

    /**
     * Get CCCD status message for UI
     */
    public String getCCCDStatusMessage(String userId) throws Exception {
        String sql = "SELECT Status, UpdatedAt FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String status = rs.getString("Status");

                    switch (status) {
                        case "Pending":
                            return "CCCD is being reviewed by admin.";
                        case "Active":
                            return "CCCD has been verified.";
                        case "Rejected":
                            return "CCCD was rejected. Please upload again.";
                        default:
                            return "";
                    }
                }
            }

        } catch (SQLException e) {
            System.err.println("❌ Error getting CCCD status: " + e.getMessage());
        }

        return "";
    }

    public boolean updateWalletBalance(String userId, double amount, boolean isTopup) throws Exception {
        String sql = "UPDATE Users SET WalletBalance = WalletBalance + ?, UpdatedAt = GETDATE() WHERE UserId = ?";

        System.out.println("[DAO DEBUG] Updating wallet balance: UserId=" + userId
                + ", Amount=" + amount
                + ", IsTopup=" + isTopup);

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            // If isTopup = true, add amount. If false, subtract amount
            double adjustedAmount = isTopup ? amount : -amount;

            ps.setDouble(1, adjustedAmount);
            ps.setString(2, userId);

            int result = ps.executeUpdate();

            if (result > 0) {
                System.out.println("[DAO DEBUG] Wallet balance updated successfully");
                return true;
            }

            System.out.println("[DAO DEBUG] Failed to update wallet balance - no rows affected");
            return false;

        } catch (SQLException e) {
            System.err.println("[DAO ERROR] updateWalletBalance: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error updating wallet balance: " + e.getMessage(), e);
        }
    }

    /**
     * Get current wallet balance
     *
     * @param userId User ID
     * @return Current wallet balance or 0 if not found
     */
    public double getWalletBalance(String userId) throws Exception {
        String sql = "SELECT WalletBalance FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("WalletBalance");
                }
            }

            return 0.0;

        } catch (SQLException e) {
            System.err.println("[DAO ERROR] getWalletBalance: " + e.getMessage());
            throw new Exception("Error getting wallet balance", e);
        }
    }

    public boolean deductWalletBalance(String userId, double amount) throws Exception {
        String sql = "UPDATE Users SET WalletBalance = WalletBalance - ?, UpdatedAt = GETDATE() "
                + "WHERE UserId = ? AND WalletBalance >= ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, amount);
            ps.setString(2, userId);
            ps.setDouble(3, amount);

            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                System.out.println("Deducted " + amount + " from user " + userId + " wallet");
                return true;
            } else {
                System.err.println("Insufficient wallet balance for user " + userId);
                return false;
            }

        } catch (SQLException e) {
            System.err.println("[DAO ERROR] deductWalletBalance: " + e.getMessage());
            throw new Exception("Error deducting wallet balance", e);
        }
    }

    public Map<String, Integer> getUserStatistics() throws Exception {
        Map<String, Integer> stats = new HashMap<>();

        // Khởi tạo giá trị mặc định
        stats.put("totalDrivers", 0);
        stats.put("pendingDrivers", 0);
        stats.put("activeDrivers", 0);
        stats.put("todaySignups", 0);

        // Câu SQL này tính toán tất cả 4 giá trị cho user có Role = 'DRIVER'
        String sql = "SELECT "
                + "    COUNT(*) AS TotalCount, "
                + "    SUM(CASE WHEN Status = 'Pending' THEN 1 ELSE 0 END) AS PendingCount, "
                + "    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) AS ActiveCount, "
                + "    SUM(CASE WHEN CONVERT(date, CreatedAt) = CONVERT(date, GETDATE()) THEN 1 ELSE 0 END) AS TodayCount "
                + "FROM Users "
                + "WHERE Role = 'DRIVER'"; // Chỉ đếm DRIVER

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalDrivers", rs.getInt("TotalCount"));
                stats.put("pendingDrivers", rs.getInt("PendingCount"));
                stats.put("activeDrivers", rs.getInt("ActiveCount"));
                stats.put("todaySignups", rs.getInt("TodayCount"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error fetching user statistics: " + e.getMessage(), e);
        }

        return stats;
    }

    public boolean cccdExists(String cccd, String userId) throws Exception {
        String sql = "SELECT COUNT(*) FROM Users WHERE CCCD = ? AND UserId != ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, cccd);
            ps.setString(2, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0; // Return true if CCCD exists
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error checking if CCCD exists", e);
        }
        return false;
    }
}
