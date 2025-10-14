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
import java.util.List;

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
                // Allow password login even if the account is also linked with social providers
                System.out.println("✅ Login successful: - UserDAO.java:88" + email);
                return mapResultSetToUser(rs);
            } else {
                System.out.println("❌ Login failed: - UserDAO.java:91" + email);
            }

        } catch (SQLException e) {
            System.out.println("❌ Login error: - UserDAO.java:95" + e.getMessage());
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

//    public User findOrCreateSocialUser(String socialId, String email, String fullName, String avatarUrl) throws Exception {
//        System.out.println("👤 Processing social login for user: " + fullName);
//        System.out.println("[DEBUG] SocialId: " + socialId + ", Email: " + email + ", AvatarUrl: " + avatarUrl);
//
//        // SQL check user by GoogleId
//        String checkBySocialSql = "SELECT * FROM Users WHERE GoogleId = ?";
//        // SQL check user by Email
//        String checkByEmailSql = "SELECT * FROM Users WHERE Email = ?";
//        // SQL insert new user
//        String insertSql = "INSERT INTO Users (FullName, Email, PhoneNumber, GoogleId, AvatarUrl) VALUES (?, ?, ?, ?, ?)";
//
//        try ( Connection conn = DBUtils.getConnection();  PreparedStatement checkBySocialPs = conn.prepareStatement(checkBySocialSql);  PreparedStatement checkByEmailPs = conn.prepareStatement(checkByEmailSql);  PreparedStatement insertPs = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
//
//            checkBySocialPs.setString(1, socialId);
//            ResultSet rs = checkBySocialPs.executeQuery();
//            if (rs.next()) {
//                if (avatarUrl != null && !avatarUrl.equals(rs.getString("AvatarUrl"))) {
//                    updateUserAvatar(rs.getString("UserId"), avatarUrl);
//                }
//                return mapResultSetToUser(rs);
//            }
//
//            // 2️⃣ Check by Email
//            if (email != null) {
//                checkByEmailPs.setString(1, email);
//                rs = checkByEmailPs.executeQuery();
//                if (rs.next()) {
//                    User existingUser = mapResultSetToUser(rs);
//
//                    // Nếu tài khoản đã có GoogleId khác
//                    if (existingUser.getGoogleId() != null) {
//                        throw new Exception("This email is already linked to another Google account");
//                    }
//
//                    // Cập nhật GoogleId và AvatarUrl
//                    String updateSql = "UPDATE Users SET GoogleId = ?, AvatarUrl = COALESCE(?, AvatarUrl), UpdatedAt = GETDATE() WHERE Email = ?";
//                    try ( PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
//                        updatePs.setString(1, socialId);
//                        updatePs.setString(2, avatarUrl);
//                        updatePs.setString(3, email);
//                        updatePs.executeUpdate();
//                        return getUserByEmail(email);
//                    }
//                }
//            }
//
//            // 3️⃣ Insert new user
//            insertPs.setNString(1, fullName); // FullName
//            insertPs.setString(2, email);     // Email
//            String tempPhone = "SOCIAL" + System.currentTimeMillis();
//            insertPs.setString(3, tempPhone); // PhoneNumber
//            insertPs.setString(4, socialId);  // GoogleId
//            insertPs.setNString(5, avatarUrl); // AvatarUrl
//
//            int result = insertPs.executeUpdate();
//            if (result > 0) {
//                ResultSet generatedKeys = insertPs.getGeneratedKeys();
//                if (generatedKeys.next()) {
//                    User insertedUser = getUserById(generatedKeys.getString(1));
//                    if (insertedUser != null) {
//                        System.out.println("[SUCCESS] Inserted user: " + insertedUser.getFullName());
//                        return insertedUser;
//                    } else {
//                        User fallbackUser = getUserByEmail(email);
//                        if (fallbackUser != null) {
//                            System.out.println("[FALLBACK] Found user by email: " + fallbackUser.getFullName());
//                        }
//                        return fallbackUser;
//                    }
//                } else {
//                    User fallbackUser = getUserByEmail(email);
//                    if (fallbackUser != null) {
//                        System.out.println("[FALLBACK] Found user by email: " + fallbackUser.getFullName());
//                    }
//                    return fallbackUser;
//                }
//            } else {
//                System.out.println("[ERROR] Failed to insert social user. FullName: " + fullName + ", Email: " + email + ", SocialId: " + socialId);
//                return null;
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//            throw new Exception("Error finding or creating social user: " + e.getMessage(), e);
//        }
//    }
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
        String sql = "SELECT * FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSetToUser(rs);
            }
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving user by ID", e);
        }
    }

    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setUserId(rs.getString("UserId"));
        user.setFullName(rs.getNString("FullName"));
        user.setEmail(rs.getString("Email"));
        user.setPhoneNumber(rs.getString("PhoneNumber"));
        user.setPasswordHash(rs.getString("PasswordHash"));
        user.setRole(rs.getString("Role"));
        user.setStatus(rs.getString("Status"));

        user.setCompanyId(rs.getString("CompanyId"));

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

    public String createStaff(User user, BigDecimal salary, String stationId) throws Exception {
        String insertUserSql = "INSERT INTO dbo.Users (UserId, FullName, Email, PhoneNumber, PasswordHash, Role, Status, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, ?, ?, 'STAFF', 'Active', GETDATE(), GETDATE())";
        String insertStaffSql = "INSERT INTO dbo.Staff (UserId, StationId, Salary, Status, Notes, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, 'Active', ?, GETDATE(), GETDATE())";

        String newUserId = UUID.randomUUID().toString();

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement userPs = conn.prepareStatement(insertUserSql);  PreparedStatement staffPs = conn.prepareStatement(insertStaffSql)) {

            conn.setAutoCommit(false); // start transaction

            // Hash password
            String hashed = hashPassword(user.getPasswordHash());
            if (hashed == null) {
                throw new Exception("Error hashing password");
            }

            // Insert Users
            userPs.setString(1, newUserId);
            userPs.setNString(2, user.getFullName());
            userPs.setString(3, user.getEmail());
            userPs.setString(4, user.getPhoneNumber());
            userPs.setString(5, hashed);

            int r1 = userPs.executeUpdate();
            if (r1 == 0) {
                conn.rollback();
                throw new Exception("Failed to insert user");
            }

            // Insert Staff
            staffPs.setString(1, newUserId);

            // Kiểm tra stationId theo cách tương thích Java 8
            if (stationId == null || stationId.trim().isEmpty()) {
                staffPs.setNull(2, Types.VARCHAR);
            } else {
                staffPs.setString(2, stationId.trim());
            }

            if (salary != null) {
                staffPs.setBigDecimal(3, salary);
            } else {
                staffPs.setNull(3, Types.DECIMAL);
            }

            staffPs.setNString(4, ""); // Notes, leave empty

            int r2 = staffPs.executeUpdate();
            if (r2 == 0) {
                conn.rollback();
                throw new Exception("Failed to insert staff row");
            }

            conn.commit();
            return newUserId;
        } catch (SQLException e) {
            // try to give helpful messages on unique constraint
            String msg = e.getMessage();
            if (msg != null && msg.toLowerCase().contains("duplicate")) {
                if (msg.toLowerCase().contains("email")) {
                    throw new Exception("Email đã được sử dụng", e);
                } else if (msg.toLowerCase().contains("phonenumber") || msg.toLowerCase().contains("phone")) {
                    throw new Exception("Số điện thoại đã được sử dụng", e);
                }
            }
            throw new Exception("Error creating staff: " + e.getMessage(), e);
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
            sql = "UPDATE Users SET CCCD = ?, CccdFront = ?, CccdBack = ?, Status = 'PENDING', UpdatedAt = GETDATE() WHERE UserId = ?";
            System.out.println("🔄 CCCD changed detected - setting status to PENDING for user: " + userId);
        } else {
            sql = "UPDATE Users SET CCCD = ?, CccdFront = ?, CccdBack = ?, UpdatedAt = GETDATE() WHERE UserId = ?";
            System.out.println("ℹ️ No CCCD changes detected for user: " + userId);
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cccd);
            ps.setBytes(2, frontImageData);
            ps.setBytes(3, backImageData);
            ps.setString(4, userId);

            int result = ps.executeUpdate();

            if (result > 0 && cccdChanged) {
                System.out.println("✅ User " + userId + " CCCD updated and status set to PENDING");
            }

            return result > 0;

        } catch (SQLException e) {
            System.err.println("❌ Error updating CCCD: " + e.getMessage());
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
                        case "PENDING":
                            return "CCCD is being reviewed by admin.";
                        case "ACTIVE":
                            return "CCCD has been verified.";
                        case "REJECTED":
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
}
