package dao;

import dto.BookingDTO;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Date;

public class BookingDAO {

    public boolean hasActiveBooking(String userId) throws Exception {
        String sql = "SELECT COUNT(*) as count FROM Bookings "
                + "WHERE UserId = ? "
                + "AND Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int count = rs.getInt("count");
                System.out.println("[DEBUG] User " + userId + " has " + count + " active bookings");
                return count > 0;
            }
            return false;
        }
    }

    public boolean createBooking(String userId, String connectorId, Date startTime, Date endTime) throws Exception {

        // KIỂM TRA 1: Giới hạn booking trong ngày
        if (!canUserBookToday(userId)) {
            int limit = getUserDailyBookingLimit(userId);
            int used = getTodayBookingCount(userId);
            throw new Exception("Bạn đã hết lượt đặt chỗ trong ngày!\n"
                    + "Giới hạn: " + limit + " lần/ngày\n"
                    + "Đã sử dụng: " + used + " lần\n\n"
                    + " Tip: Đến đúng giờ và sạc để được hoàn trả lượt booking!");
        }

        // ✅ KIỂM TRA 2: Chỉ cho phép 1 booking Active tại một thời điểm
        if (hasActiveBooking(userId)) {
            throw new Exception("You already have a booking waiting to be used!\n\n"
                    + "Please use or cancel the current booking before making a new one.");
        }

        String getBookingFeeSql = "SELECT cs.BookingFee "
                + "FROM ChargingStations cs "
                + "INNER JOIN ChargingPoles cp ON cs.StationId = cp.StationId "
                + "INNER JOIN Connectors c ON cp.PoleId = c.PoleId "
                + "WHERE c.ConnectorId = ?";

        String insertBookingSql = "INSERT INTO Bookings (UserId, ConnectorId, StartTime, EndTime, Status, BookingFee) "
                + "VALUES (?, ?, ?, ?, 'Active', ?)";
        String updateConnectorSql = "UPDATE Connectors SET Status = 'Booking' "
                + "WHERE ConnectorId = ? AND Status = 'Available'";
        String updateWalletSql = "UPDATE Users SET WalletBalance = WalletBalance - ? "
                + "WHERE UserId = ? AND WalletBalance >= ?";
        String checkWalletSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            // ✅ BƯỚC 1: LẤY BOOKING FEE CỦA STATION
            double bookingFee = 0; // Default fallback
            try ( PreparedStatement feePs = conn.prepareStatement(getBookingFeeSql)) {
                feePs.setString(1, connectorId);
                ResultSet feeRs = feePs.executeQuery();
                if (feeRs.next()) {
                    bookingFee = feeRs.getDouble("BookingFee");
                    System.out.println("[DEBUG] Booking fee for this station: " + bookingFee);
                }
            }
            // Check wallet balance
            try ( PreparedStatement checkPs = conn.prepareStatement(checkWalletSql)) {
                checkPs.setString(1, userId);
                ResultSet rs = checkPs.executeQuery();
                if (!rs.next() || rs.getDouble("WalletBalance") < bookingFee) {
                    conn.rollback();
                    throw new Exception("Insufficient wallet balance! Required: "
                            + String.format("%,d", (long) bookingFee) + " VND");
                }
            }

            // Check connector availability
            try ( PreparedStatement connectorPs = conn.prepareStatement(updateConnectorSql)) {
                connectorPs.setString(1, connectorId);
                int connectorUpdated = connectorPs.executeUpdate();
                if (connectorUpdated == 0) {
                    conn.rollback();
                    throw new Exception("Connector không còn available để booking");
                }
            }

            // get current balance
            double currentBalance = 0;
            String getBalanceSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";
            try ( PreparedStatement ps = conn.prepareStatement(getBalanceSql)) {
                ps.setString(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    currentBalance = rs.getDouble("WalletBalance");
                }
            }

            // Deduct booking fee
            try ( PreparedStatement walletPs = conn.prepareStatement(updateWalletSql)) {

                walletPs.setDouble(1, bookingFee);
                walletPs.setString(2, userId);
                walletPs.setDouble(3, bookingFee);
                int walletUpdated = walletPs.executeUpdate();
                if (walletUpdated == 0) {
                    conn.rollback();
                    throw new Exception("Không thể trừ phí booking từ ví");
                }
            }

            String insertTransactionSql
                    = "INSERT INTO Transactions (UserId, TransactionType, Amount, "
                    + "WalletBalanceBefore, WalletBalanceAfter, Status) "
                    + "VALUES (?, 'Booking', ?, ?, ?, 'Completed')";
            try ( PreparedStatement stmt = conn.prepareStatement(insertTransactionSql)) {
                stmt.setString(1, userId);
                stmt.setDouble(2, bookingFee);
                stmt.setDouble(3, currentBalance);
                stmt.setDouble(4, currentBalance - bookingFee);
                stmt.executeUpdate();
            }
            // Create booking
            try ( PreparedStatement bookingPs = conn.prepareStatement(insertBookingSql)) {
                bookingPs.setString(1, userId);
                bookingPs.setString(2, connectorId);
                bookingPs.setTimestamp(3, new Timestamp(startTime.getTime()));
                bookingPs.setTimestamp(4, new Timestamp(endTime.getTime()));
                bookingPs.setDouble(5, bookingFee);

                int bookingCreated = bookingPs.executeUpdate();
                if (bookingCreated == 0) {
                    conn.rollback();
                    throw new Exception("Không thể tạo booking");
                }
            }

            conn.commit();

            int remaining = getRemainingBookingsToday(userId);
            System.out.println("[SUCCESS] Booking created! Remaining bookings today: " + remaining);

            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Lỗi database: " + e.getMessage());
        }
    }

    public boolean cancelBooking(String bookingId, String userId) throws Exception {
        String updateBookingSql = "UPDATE Bookings SET Status = 'Cancelled' "
                + "WHERE BookingId = ? AND UserId = ? AND Status = 'Active'";
        String updateConnectorSql = "UPDATE Connectors SET Status = 'Available' "
                + "WHERE ConnectorId = (SELECT ConnectorId FROM Bookings WHERE BookingId = ?)";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            // Cancel booking
            try ( PreparedStatement bookingPs = conn.prepareStatement(updateBookingSql)) {
                bookingPs.setString(1, bookingId);
                bookingPs.setString(2, userId);
                int bookingUpdated = bookingPs.executeUpdate();
                if (bookingUpdated == 0) {
                    conn.rollback();
                    throw new Exception("Booking not found or cannot be cancelled");
                }
            }

            // Update connector status back to Available
            try ( PreparedStatement connectorPs = conn.prepareStatement(updateConnectorSql)) {
                connectorPs.setString(1, bookingId);
                connectorPs.executeUpdate();
            }

            conn.commit();

            System.out.println("[INFO] ✗ Booking cancelled - NO booking limit refund (policy)");

            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Database error during cancellation: " + e.getMessage());
        }
    }

    public boolean refundBookingLimitWhenUsed(String bookingId, String userId) throws Exception {
        // Kiểm tra booking có phải của user và đang ở trạng thái Active không
        String checkSql = "SELECT Status FROM Bookings WHERE BookingId = ? AND UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(checkSql)) {

            ps.setString(1, bookingId);
            ps.setString(2, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String status = rs.getString("Status");

                // ✅ Chỉ hoàn trả khi booking đang Active (user đến đúng giờ)
                if ("Active".equals(status)) {
                    System.out.println("[DEBUG] ✓ User arrived on time! Booking will be marked as Confirmed.");
                    System.out.println("[DEBUG] This booking will NOT count toward daily limit.");
                    return true;
                } else {
                    System.out.println("[DEBUG] ✗ Booking status is '" + status + "', no refund needed.");
                    return false;
                }
            } else {
                System.out.println("[ERROR] Booking not found or does not belong to user");
                return false;
            }
        }
    }

    public boolean updateBookingStatus(String bookingId, String newStatus) throws Exception {
        String sql = "UPDATE Bookings SET Status = ? WHERE BookingId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, newStatus);
            ps.setString(2, bookingId);

            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                System.out.println("[DEBUG] ✓ Updated booking " + bookingId + " to status: " + newStatus);
                return true;
            } else {
                System.out.println("[WARN] No booking found with id: " + bookingId);
                return false;
            }
        }
    }

    public List<BookingDTO> getUserBookings(String userId) throws Exception {
        List<BookingDTO> bookings = new ArrayList<>();

        String sql = "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, "
                + "b.CreatedAt, b.BookingFee, "
                + "s.StationName, p.PoleName, c.Position, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations s ON p.StationId = s.StationId "
                + "WHERE b.UserId = ? "
                + "ORDER BY b.CreatedAt DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                booking.setStationName(rs.getString("StationName"));
                booking.setPoleName(rs.getString("PoleName"));
                booking.setPosition(rs.getString("Position"));
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                booking.setBookingFee(rs.getDouble("BookingFee"));

                bookings.add(booking);
            }
        }

        return bookings;
    }

    public List<BookingDTO> getActiveBookingsForStation(String stationId) throws Exception {
        List<BookingDTO> bookings = new ArrayList<>();

        String sql = "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, b.CreatedAt, b.BookingFee, "
                + "cs.StationName, cs.Address as StationAddress, "
                + "p.PoleName, "
                + "c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH, "
                + "u.FullName, u.CCCD, u.PhoneNumber, u.Email "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations cs ON p.StationId = cs.StationId "
                + "INNER JOIN Users u ON b.UserId = u.UserId "
                + "WHERE cs.StationId = ? "
                + "ORDER BY b.CreatedAt DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();

                // Core fields
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                booking.setBookingFee(rs.getDouble("BookingFee"));

                // Station info
                booking.setStationName(rs.getString("StationName"));
                booking.setStationAddress(rs.getString("StationAddress"));
                booking.setPoleName(rs.getString("PoleName"));

                // Connector info
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));

                // User info
                booking.setUserFullName(rs.getString("FullName"));
                booking.setUserCCCD(rs.getString("CCCD"));
                booking.setUserPhone(rs.getString("PhoneNumber"));
                booking.setCustomerName(rs.getString("FullName"));
                booking.setCustomerEmail(rs.getString("Email"));

                bookings.add(booking);
            }

            System.out.println("[DEBUG] Found " + bookings.size() + " bookings for station " + stationId);
        }

        return bookings;
    }

    public BookingDTO getUserActiveBookingForConnector(String userId, String connectorId) throws Exception {
        String sql = "SELECT TOP 1 BookingId, UserId, ConnectorId, StartTime, EndTime, Status, BookingFee, CreatedAt "
                + "FROM Bookings "
                + "WHERE UserId = ? AND ConnectorId = ? AND Status = 'Active' "// ✅ CHỈ LẤY ACTIVE
                + "ORDER BY CreatedAt DESC"; // ✅ LẤY MỚI NHẤT 

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ps.setString(2, connectorId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(userId);
                booking.setConnectorId(connectorId);
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setBookingFee(rs.getDouble("BookingFee")); // ✅ SET BOOKING FEE
                return booking;
            }
        }

        return null;
    }

    public boolean confirmBookingAndUnlock(String bookingId, String staffUserId) throws Exception {
        String updateConnectorSql = "UPDATE Connectors SET Status = 'Charging' "
                + "WHERE ConnectorId = (SELECT ConnectorId FROM Bookings WHERE BookingId = ?)";
        String updateBookingSql = "UPDATE Bookings SET Status = 'Confirmed' WHERE BookingId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            // Update connector to Charging (unlocked for charging)
            try ( PreparedStatement connectorPs = conn.prepareStatement(updateConnectorSql)) {
                connectorPs.setString(1, bookingId);
                connectorPs.executeUpdate();
            }

            // Update booking status to Confirmed
            try ( PreparedStatement bookingPs = conn.prepareStatement(updateBookingSql)) {
                bookingPs.setString(1, bookingId);
                bookingPs.executeUpdate();
            }

            conn.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Database error during confirmation: " + e.getMessage());
        }
    }

    public boolean completeChargingSession(String connectorId) throws Exception {
        String updateConnectorSql = "UPDATE Connectors SET Status = 'Available' WHERE ConnectorId = ?";
        String updateBookingSql = "UPDATE Bookings SET Status = 'Completed' WHERE ConnectorId = ? AND Status IN ('Active', 'Confirmed')";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            // Update connector back to Available
            try ( PreparedStatement connectorPs = conn.prepareStatement(updateConnectorSql)) {
                connectorPs.setString(1, connectorId);
                connectorPs.executeUpdate();
            }

            // Complete any active bookings for this connector
            try ( PreparedStatement bookingPs = conn.prepareStatement(updateBookingSql)) {
                bookingPs.setString(1, connectorId);
                bookingPs.executeUpdate();
            }

            conn.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Database error during session completion: " + e.getMessage());
        }
    }

    public BookingDTO getValidBookingForConnector(String userId, String connectorId) throws Exception {
        String sql
                = "SELECT "
                + "  b.BookingId, b.UserId, b.ConnectorId, "
                + "  b.StartTime, b.EndTime, b.Status, b.BookingFee, b.CreatedAt, "
                + "  cs.StationName, cs.Address AS StationAddress, "
                + "  cp.PoleName, "
                + "  c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "WHERE b.UserId = ? "
                + "  AND b.ConnectorId = ? "
                + "  AND b.Status IN ('Active', 'Confirmed') "
                + "  AND GETDATE() BETWEEN b.StartTime AND b.EndTime "
                + "ORDER BY b.StartTime DESC";

        System.out.println("[DEBUG] ===== BOOKING VALIDATION =====");
        System.out.println("[DEBUG] Checking booking for userId: " + userId);
        System.out.println("[DEBUG] ConnectorId: " + connectorId);

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ps.setString(2, connectorId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    BookingDTO booking = new BookingDTO();
                    booking.setBookingId(rs.getString("BookingId"));
                    booking.setUserId(rs.getString("UserId"));
                    booking.setConnectorId(rs.getString("ConnectorId"));
                    booking.setStartTime(rs.getTimestamp("StartTime"));
                    booking.setEndTime(rs.getTimestamp("EndTime"));
                    booking.setStatus(rs.getString("Status"));
                    booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                    booking.setBookingFee(rs.getDouble("BookingFee"));

                    // Extra display fields
                    booking.setStationName(rs.getString("StationName"));
                    booking.setStationAddress(rs.getString("StationAddress"));
                    booking.setPoleName(rs.getString("PoleName"));
                    booking.setConnectorType(rs.getString("ChargingType"));
                    booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                    booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));

                    System.out.println("[DEBUG]  Valid booking found: " + booking.getBookingId());
                    System.out.println("[DEBUG] Status: " + booking.getStatus());
                    System.out.println("[DEBUG] Time window: " + booking.getStartTime() + " to " + booking.getEndTime());
                    System.out.println("[DEBUG] ===========================");

                    return booking;
                }
            }

            System.out.println("[DEBUG] ✗ No valid booking found");
            System.out.println("[DEBUG] ===========================");
        }

        return null;
    }

    public boolean isConnectorBookedByOtherUser(String connectorId, String currentUserId) throws Exception {
        String sql = "SELECT b.BookingId, b.UserId "
                + "FROM Bookings b "
                + "WHERE b.ConnectorId = ? "
                + "AND b.UserId != ? "
                + "AND b.Status IN ('Active', 'Confirmed') "
                + "AND GETDATE() >= b.StartTime "
                + "AND GETDATE() <= b.EndTime "
                + "AND NOT EXISTS ( "
                + "  SELECT 1 FROM ChargingSessions cs "
                + "  WHERE cs.BookingId = b.BookingId "
                + "  AND cs.Status = 'Completed' "
                + ")";

        System.out.println("[DEBUG] Checking if connector " + connectorId + " is booked by other users");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, connectorId);
            ps.setString(2, currentUserId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String bookingUserId = rs.getString("UserId");
                String bookingId = rs.getString("BookingId");
                System.out.println("[DEBUG] ✗ Connector actively booked by user: " + bookingUserId);
                System.out.println("[DEBUG]   BookingId: " + bookingId);
                return true;
            } else {
                System.out.println("[DEBUG] ✓ Connector available (no active bookings or booking completed)");
                return false;
            }
        }
    }

    public int expireOldBookings() throws Exception {
        String expireBookingsSql = "UPDATE Bookings "
                + "SET Status = 'Expired' "
                + "WHERE Status = 'Active' "
                + "AND GETDATE() > EndTime";

        String releaseConnectorsSql = "UPDATE Connectors "
                + "SET Status = 'Available' "
                + "WHERE ConnectorId IN ( "
                + "  SELECT ConnectorId FROM Bookings "
                + "  WHERE Status = 'Expired' "
                + "  AND ConnectorId IN ( "
                + "    SELECT ConnectorId FROM Connectors WHERE Status = 'Booking' "
                + "  ) "
                + ")";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            int expiredCount = 0;

            // Expire old bookings
            try ( PreparedStatement ps = conn.prepareStatement(expireBookingsSql)) {
                expiredCount = ps.executeUpdate();
                if (expiredCount > 0) {
                    System.out.println("[INFO] ✗ Expired " + expiredCount + " old bookings - NO refund (policy)");
                }
            }

            // Release connectors
            if (expiredCount > 0) {
                try ( PreparedStatement ps = conn.prepareStatement(releaseConnectorsSql)) {
                    int releasedCount = ps.executeUpdate();
                    System.out.println("[DEBUG] Released " + releasedCount + " connectors from expired bookings");
                }
            }

            conn.commit();
            return expiredCount;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error expiring old bookings: " + e.getMessage());
        }
    }

    public List<BookingDTO> getExpiredBookings(String userId) throws Exception {
        List<BookingDTO> bookings = new ArrayList<>();

        String sql = "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, b.CreatedAt, "
                + "s.StationName, p.PoleName, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH, s.BookingFee "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations s ON p.StationId = s.StationId "
                + "WHERE b.UserId = ? AND b.Status = 'Expired' "
                + "AND b.CreatedAt >= DATEADD(DAY, -7, GETDATE()) "
                + "ORDER BY b.EndTime DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                booking.setStationName(rs.getString("StationName"));
                booking.setPoleName(rs.getString("PoleName"));
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                booking.setBookingFee(rs.getDouble("BookingFee"));

                bookings.add(booking);
            }
        }

        return bookings;
    }

    public int getTodayBookingCount(String userId) throws Exception {
        String sql = "SELECT COUNT(*) as bookingCount "
                + "FROM Bookings "
                + "WHERE UserId = ? "
                + "AND CAST(CreatedAt AS DATE) = CAST(GETDATE() AS DATE) "
                + // ✅ Không tính các booking đã Confirmed (đã được hoàn trả) hoặc Completed
                "AND Status NOT IN ('Confirmed', 'Completed', 'System_Cancelled')";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int count = rs.getInt("bookingCount");
                System.out.println("[DEBUG] User " + userId + " has " + count + " bookings deducted today (excluding refunded)");
                return count;
            }

            return 0;
        }
    }

    public int getUserDailyBookingLimit(String userId) throws Exception {
        String sql = "SELECT DailyBookingLimit FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("DailyBookingLimit");
            }

            return 3; // Default limit
        }
    }

    public int getRemainingBookingsToday(String userId) throws Exception {
        int limit = getUserDailyBookingLimit(userId);
        int used = getTodayBookingCount(userId);
        int remaining = limit - used;

        System.out.println("[DEBUG] User " + userId + " - Limit: " + limit
                + ", Used: " + used + ", Remaining: " + remaining);

        return Math.max(0, remaining);
    }

    public boolean canUserBookToday(String userId) throws Exception {
        return getRemainingBookingsToday(userId) > 0;
    }

    public List<BookingDTO> getUserBookingsWithFilters(
            String userId,
            String statusFilter,
            String fromDate,
            String toDate,
            String searchStation) throws Exception {

        List<BookingDTO> bookings = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, "
                + "b.CreatedAt, b.BookingFee, "
                + "s.StationName, p.PoleName, c.Position, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations s ON p.StationId = s.StationId "
                + "WHERE b.UserId = ? "
        );

        // ✅ Status filter
        if (statusFilter != null && !statusFilter.isEmpty() && !"all".equals(statusFilter)) {
            sql.append("AND b.Status = ? ");
        }

        // ✅ NEW: Date range filter (From Date - To Date)
        if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
            sql.append("AND CAST(b.StartTime AS DATE) BETWEEN ? AND ? ");
        } else if (fromDate != null && !fromDate.isEmpty()) {
            // Only from date provided
            sql.append("AND CAST(b.StartTime AS DATE) >= ? ");
        } else if (toDate != null && !toDate.isEmpty()) {
            // Only to date provided
            sql.append("AND CAST(b.StartTime AS DATE) <= ? ");
        }

        // ✅ Search station name
        if (searchStation != null && !searchStation.isEmpty()) {
            sql.append("AND s.StationName LIKE ? ");
        }

        sql.append("ORDER BY b.CreatedAt DESC");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;

            // Param 1: UserId
            ps.setString(paramIndex++, userId);

            // Param 2: Status filter
            if (statusFilter != null && !statusFilter.isEmpty() && !"all".equals(statusFilter)) {
                ps.setString(paramIndex++, statusFilter);
            }

            // Param 3-4: Date range filter
            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                ps.setString(paramIndex++, fromDate);
                ps.setString(paramIndex++, toDate);
            } else if (fromDate != null && !fromDate.isEmpty()) {
                ps.setString(paramIndex++, fromDate);
            } else if (toDate != null && !toDate.isEmpty()) {
                ps.setString(paramIndex++, toDate);
            }

            // Param 5: Search station
            if (searchStation != null && !searchStation.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchStation + "%");
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                booking.setStationName(rs.getString("StationName"));
                booking.setPoleName(rs.getString("PoleName"));
                booking.setPosition(rs.getString("Position"));
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                booking.setBookingFee(rs.getDouble("BookingFee"));

                bookings.add(booking);
            }

            System.out.println("[DEBUG] Found " + bookings.size() + " bookings for user " + userId);
            System.out.println("[DEBUG] Date range: " + fromDate + " to " + toDate);
        }

        return bookings;
    }

    public BookingDTO getActiveBookingByConnector(String connectorId) throws Exception {
        String sql = "SELECT BookingId, UserId, ConnectorId, StartTime, EndTime, "
                + "Status, BookingFee, CreatedAt "
                + "FROM Bookings "
                + "WHERE ConnectorId = ? AND Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, connectorId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setBookingFee(rs.getDouble("BookingFee"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                return booking;
            }
        }

        return null;
    }

    public boolean cancelBookingWithRefund(String bookingId, String userId) throws Exception {
        String updateBookingSql = "UPDATE Bookings SET Status = 'System_Cancelled' "
                + "WHERE BookingId = ? AND UserId = ? AND Status = 'Active'";

        String getBookingInfoSql = "SELECT BookingFee, ConnectorId FROM Bookings WHERE BookingId = ?";

        String getWalletBalanceSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";

        String refundWalletSql = "UPDATE Users SET WalletBalance = WalletBalance + ? WHERE UserId = ?";

        // ✅ CONNECTOR LẤY STATUS TỪ POLE (hoặc Station nếu Pole Active)
        String updateConnectorSql = "UPDATE Connectors SET Status = "
                + "CASE "
                + "  WHEN EXISTS ("
                + "    SELECT 1 FROM ChargingPoles cp "
                + "    INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "    WHERE cp.PoleId = Connectors.PoleId "
                + "    AND cs.Status = 'Maintenance'"
                + "  ) THEN 'Maintenance' "
                + "  WHEN EXISTS ("
                + "    SELECT 1 FROM ChargingPoles cp "
                + "    INNER JOIN ChargingStations cs ON cp.StationId = cs.StationId "
                + "    WHERE cp.PoleId = Connectors.PoleId "
                + "    AND cs.Status = 'Inactive'"
                + "  ) THEN 'Unavailable' "
                + "  WHEN EXISTS ("
                + "    SELECT 1 FROM ChargingPoles cp "
                + "    WHERE cp.PoleId = Connectors.PoleId "
                + "    AND cp.Status = 'Maintenance'"
                + "  ) THEN 'Maintenance' "
                + "  WHEN EXISTS ("
                + "    SELECT 1 FROM ChargingPoles cp "
                + "    WHERE cp.PoleId = Connectors.PoleId "
                + "    AND cp.Status = 'Inactive'"
                + "  ) THEN 'Unavailable' "
                + "  ELSE 'Available' "
                + "END "
                + "WHERE ConnectorId = (SELECT ConnectorId FROM Bookings WHERE BookingId = ?)";

        String insertTransactionSql = "INSERT INTO Transactions (UserId, TransactionType, Amount, "
                + "WalletBalanceBefore, WalletBalanceAfter, Status, PaymentDetails) "
                + "VALUES (?, 'Booking Refund', ?, ?, ?, 'Completed', ?)";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            double bookingFee = 0;
            String connectorId = null;

            try ( PreparedStatement ps = conn.prepareStatement(getBookingInfoSql)) {
                ps.setString(1, bookingId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    bookingFee = rs.getDouble("BookingFee");
                    connectorId = rs.getString("ConnectorId");
                } else {
                    conn.rollback();
                    System.out.println("[DAO ERROR] Booking not found: " + bookingId);
                    return false;
                }
            }

            double walletBalanceBefore = 0;
            try ( PreparedStatement ps = conn.prepareStatement(getWalletBalanceSql)) {
                ps.setString(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    walletBalanceBefore = rs.getDouble("WalletBalance");
                }
            }

            try ( PreparedStatement ps = conn.prepareStatement(updateBookingSql)) {
                ps.setString(1, bookingId);
                ps.setString(2, userId);
                int updated = ps.executeUpdate();

                if (updated == 0) {
                    conn.rollback();
                    System.out.println("[DAO ERROR] Booking not found or already cancelled: " + bookingId);
                    return false;
                }
            }

            if (bookingFee > 0) {
                try ( PreparedStatement ps = conn.prepareStatement(refundWalletSql)) {
                    ps.setDouble(1, bookingFee);
                    ps.setString(2, userId);
                    ps.executeUpdate();
                }

                try ( PreparedStatement ps = conn.prepareStatement(insertTransactionSql)) {
                    ps.setString(1, userId);
                    ps.setDouble(2, bookingFee);
                    ps.setDouble(3, walletBalanceBefore);
                    ps.setDouble(4, walletBalanceBefore + bookingFee);
                    ps.setString(5, "Booking refund for booking ID: " + bookingId);
                    ps.executeUpdate();
                }
            }

            try ( PreparedStatement ps = conn.prepareStatement(updateConnectorSql)) {
                ps.setString(1, bookingId);
                int connectorUpdated = ps.executeUpdate();
                System.out.println("[DAO] ✓ Connector " + connectorId + " → status synced with Station/Pole (rows: " + connectorUpdated + ")");
            }

            conn.commit();
            System.out.println("[DAO] ✓ Booking cancelled with refund: " + bookingFee + " VND");
            return true;

        } catch (SQLException e) {
            System.out.println("[DAO ERROR] cancelBookingWithRefund: " + e.getMessage());
            e.printStackTrace();
            throw new Exception("Error cancelling booking with refund: " + e.getMessage());
        }
    }

    /**
     * ✅ NEW: Get bookings for station with filters (for staff)
     */
    public List<BookingDTO> getBookingsForStationWithFilters(
            String stationId,
            String statusFilter,
            String dateFilter,
            String searchCustomer,
            String searchPhone) throws Exception {

        List<BookingDTO> bookings = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, b.CreatedAt, b.BookingFee, "
                + "cs.StationName, cs.Address as StationAddress, "
                + "p.PoleName, "
                + "c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH, "
                + "u.FullName, u.CCCD, u.PhoneNumber, u.Email "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "INNER JOIN ChargingStations cs ON p.StationId = cs.StationId "
                + "INNER JOIN Users u ON b.UserId = u.UserId "
                + "WHERE cs.StationId = ? "
        );

        // ✅ Status filter
        if (statusFilter != null && !statusFilter.isEmpty() && !"all".equals(statusFilter)) {
            sql.append("AND b.Status = ? ");
        }

        // ✅ Date filter
        if (dateFilter != null && !dateFilter.isEmpty() && !"all".equals(dateFilter)) {
            if (dateFilter.contains(",")) {
                // Custom date range: "2025-01-01,2025-01-31"
                sql.append("AND CAST(b.StartTime AS DATE) BETWEEN ? AND ? ");
            } else if ("today".equals(dateFilter)) {
                sql.append("AND CAST(b.StartTime AS DATE) = CAST(GETDATE() AS DATE) ");
            } else if ("yesterday".equals(dateFilter)) {
                sql.append("AND CAST(b.StartTime AS DATE) = CAST(DATEADD(DAY, -1, GETDATE()) AS DATE) ");
            } else if ("week".equals(dateFilter)) {
                sql.append("AND b.StartTime >= DATEADD(DAY, -7, GETDATE()) ");
            } else if ("month".equals(dateFilter)) {
                sql.append("AND b.StartTime >= DATEADD(DAY, -30, GETDATE()) ");
            }
        }

        // ✅ Search customer name
        if (searchCustomer != null && !searchCustomer.isEmpty()) {
            sql.append("AND u.FullName LIKE ? ");
        }

        // ✅ Search phone
        if (searchPhone != null && !searchPhone.isEmpty()) {
            sql.append("AND u.PhoneNumber LIKE ? ");
        }

        sql.append("ORDER BY b.CreatedAt DESC");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;

            // Param 1: StationId
            ps.setString(paramIndex++, stationId);

            // Param 2: Status filter
            if (statusFilter != null && !statusFilter.isEmpty() && !"all".equals(statusFilter)) {
                ps.setString(paramIndex++, statusFilter);
            }

            // Param 3-4: Date filter
            if (dateFilter != null && !dateFilter.isEmpty() && !"all".equals(dateFilter)) {
                if (dateFilter.contains(",")) {
                    String[] dates = dateFilter.split(",");
                    ps.setString(paramIndex++, dates[0]); // fromDate
                    ps.setString(paramIndex++, dates[1]); // toDate
                }
            }

            // Param 5: Search customer
            if (searchCustomer != null && !searchCustomer.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchCustomer + "%");
            }

            // Param 6: Search phone
            if (searchPhone != null && !searchPhone.isEmpty()) {
                ps.setString(paramIndex++, "%" + searchPhone + "%");
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();

                // Core fields
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                booking.setBookingFee(rs.getDouble("BookingFee"));

                // Station info
                booking.setStationName(rs.getString("StationName"));
                booking.setStationAddress(rs.getString("StationAddress"));
                booking.setPoleName(rs.getString("PoleName"));

                // Connector info
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));

                // User info
                booking.setUserFullName(rs.getString("FullName"));
                booking.setUserCCCD(rs.getString("CCCD"));
                booking.setUserPhone(rs.getString("PhoneNumber"));
                booking.setCustomerName(rs.getString("FullName"));
                booking.setCustomerEmail(rs.getString("Email"));

                bookings.add(booking);
            }

            System.out.println("[DEBUG] Found " + bookings.size() + " bookings for station " + stationId);
        }

        return bookings;
    }

    public List<BookingDTO> getActiveBookingsForPole(String poleId) throws Exception {
        List<BookingDTO> bookings = new ArrayList<>();

        String sql = "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, "
                + "b.Status, b.BookingFee, b.CreatedAt "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "WHERE c.PoleId = ? AND b.Status = 'Active'";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, poleId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                BookingDTO booking = new BookingDTO();
                booking.setBookingId(rs.getString("BookingId"));
                booking.setUserId(rs.getString("UserId"));
                booking.setConnectorId(rs.getString("ConnectorId"));
                booking.setStartTime(rs.getTimestamp("StartTime"));
                booking.setEndTime(rs.getTimestamp("EndTime"));
                booking.setStatus(rs.getString("Status"));
                booking.setBookingFee(rs.getDouble("BookingFee"));
                booking.setCreatedAt(rs.getTimestamp("CreatedAt"));
                bookings.add(booking);
            }
        }

        return bookings;
    }
}
