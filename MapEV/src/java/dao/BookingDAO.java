package dao;

import dto.BookingDTO;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Date;

public class BookingDAO {

    public static final double BOOKING_FEE = 15000.0;

    /**
     * âœ… UPDATED: Kiá»ƒm tra user cÃ³ booking ACTIVE khÃ´ng (Ä‘Æ¡n giáº£n hÆ¡n)
     */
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

    /**
     * âœ… UPDATED: Create booking - CHá»ˆ KIá»‚M TRA ACTIVE BOOKING
     */
    public boolean createBooking(String userId, String connectorId, Date startTime, Date endTime) throws Exception {

        // âœ… KIá»‚M TRA 1: Giá»›i háº¡n booking trong ngÃ y
        if (!canUserBookToday(userId)) {
            int limit = getUserDailyBookingLimit(userId);
            int used = getTodayBookingCount(userId);
            throw new Exception("Báº¡n Ä‘Ã£ háº¿t lÆ°á»£t Ä‘áº·t chá»— trong ngÃ y!\n"
                    + "Giá»›i háº¡n: " + limit + " láº§n/ngÃ y\n"
                    + "Ä�Ã£ sá»­ dá»¥ng: " + used + " láº§n\n\n"
                    + "ðŸ’¡ Tip: Ä�áº¿n Ä‘Ãºng giá»� vÃ  sáº¡c Ä‘á»ƒ Ä‘Æ°á»£c hoÃ n tráº£ lÆ°á»£t booking!");
        }

        // âœ… KIá»‚M TRA 2: Chá»‰ cho phÃ©p 1 booking Active táº¡i má»™t thá»�i Ä‘iá»ƒm
        if (hasActiveBooking(userId)) {
            throw new Exception("Báº¡n Ä‘Ã£ cÃ³ booking Ä‘ang chá»� sá»­ dá»¥ng!\n\n"
                    + "Vui lÃ²ng sá»­ dá»¥ng hoáº·c há»§y booking hiá»‡n táº¡i trÆ°á»›c khi Ä‘áº·t booking má»›i.");
        }

        String insertBookingSql = "INSERT INTO Bookings (UserId, ConnectorId, StartTime, EndTime, Status, BookingFee) "
                + "VALUES (?, ?, ?, ?, 'Active', ?)";
        String updateConnectorSql = "UPDATE Connectors SET Status = 'Booking' "
                + "WHERE ConnectorId = ? AND Status = 'Available'";
        String updateWalletSql = "UPDATE Users SET WalletBalance = WalletBalance - ? "
                + "WHERE UserId = ? AND WalletBalance >= ?";
        String checkWalletSql = "SELECT WalletBalance FROM Users WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            // Check wallet balance
            try ( PreparedStatement checkPs = conn.prepareStatement(checkWalletSql)) {
                checkPs.setString(1, userId);
                ResultSet rs = checkPs.executeQuery();
                if (!rs.next() || rs.getDouble("WalletBalance") < BOOKING_FEE) {
                    conn.rollback();
                    throw new Exception("Insufficient wallet balance! Required: " + String.format("%,d", (long) BOOKING_FEE) + " VND");
                }
            }

            // Check connector availability
            try ( PreparedStatement connectorPs = conn.prepareStatement(updateConnectorSql)) {
                connectorPs.setString(1, connectorId);
                int connectorUpdated = connectorPs.executeUpdate();
                if (connectorUpdated == 0) {
                    conn.rollback();
                    throw new Exception("Connector khÃ´ng cÃ²n available Ä‘á»ƒ booking");
                }
            }

            // Deduct booking fee
            try ( PreparedStatement walletPs = conn.prepareStatement(updateWalletSql)) {
                walletPs.setDouble(1, BOOKING_FEE);
                walletPs.setString(2, userId);
                walletPs.setDouble(3, BOOKING_FEE);
                int walletUpdated = walletPs.executeUpdate();
                if (walletUpdated == 0) {
                    conn.rollback();
                    throw new Exception("KhÃ´ng thá»ƒ trá»« phÃ­ booking tá»« vÃ­");
                }
            }

            // Create booking
            try ( PreparedStatement bookingPs = conn.prepareStatement(insertBookingSql)) {
                bookingPs.setString(1, userId);
                bookingPs.setString(2, connectorId);
                bookingPs.setTimestamp(3, new Timestamp(startTime.getTime()));
                bookingPs.setTimestamp(4, new Timestamp(endTime.getTime()));
                bookingPs.setDouble(5, BOOKING_FEE);

                int bookingCreated = bookingPs.executeUpdate();
                if (bookingCreated == 0) {
                    conn.rollback();
                    throw new Exception("KhÃ´ng thá»ƒ táº¡o booking");
                }
            }

            conn.commit();

            int remaining = getRemainingBookingsToday(userId);
            System.out.println("[SUCCESS] Booking created! Remaining bookings today: " + remaining);

            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Lá»—i database: " + e.getMessage());
        }
    }

    /**
     * âœ… UPDATED: Cancel booking - KHÃ”NG hoÃ n tráº£ booking limit
     */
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

            System.out.println("[INFO] âœ— Booking cancelled - NO booking limit refund (policy)");

            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Database error during cancellation: " + e.getMessage());
        }
    }

    /**
     * âœ… HOÃ€N TRáº¢ BOOKING LIMIT khi user Ä‘áº¿n Ä‘Ãºng giá»� vÃ  sáº¡c Logic: Chuyá»ƒn
     * booking tá»« Active â†’ Confirmed Ä‘á»ƒ khÃ´ng tÃ­nh vÃ o used count
     */
    public boolean refundBookingLimitWhenUsed(String bookingId, String userId) throws Exception {
        // Kiá»ƒm tra booking cÃ³ pháº£i cá»§a user vÃ  Ä‘ang á»Ÿ tráº¡ng thÃ¡i Active khÃ´ng
        String checkSql = "SELECT Status FROM Bookings WHERE BookingId = ? AND UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(checkSql)) {

            ps.setString(1, bookingId);
            ps.setString(2, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String status = rs.getString("Status");

                // âœ… Chá»‰ hoÃ n tráº£ khi booking Ä‘ang Active (user Ä‘áº¿n Ä‘Ãºng giá»�)
                if ("Active".equals(status)) {
                    System.out.println("[DEBUG] âœ“ User arrived on time! Booking will be marked as Confirmed.");
                    System.out.println("[DEBUG] This booking will NOT count toward daily limit.");
                    return true;
                } else {
                    System.out.println("[DEBUG] âœ— Booking status is '" + status + "', no refund needed.");
                    return false;
                }
            } else {
                System.out.println("[ERROR] Booking not found or does not belong to user");
                return false;
            }
        }
    }

    /**
     * âœ… Update booking status
     */
    public boolean updateBookingStatus(String bookingId, String newStatus) throws Exception {
        String sql = "UPDATE Bookings SET Status = ? WHERE BookingId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, newStatus);
            ps.setString(2, bookingId);

            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {
                System.out.println("[DEBUG] âœ“ Updated booking " + bookingId + " to status: " + newStatus);
                return true;
            } else {
                System.out.println("[WARN] No booking found with id: " + bookingId);
                return false;
            }
        }
    }

    /**
     * Get user's booking history
     */
    public List<BookingDTO> getUserBookings(String userId) throws Exception {
        List<BookingDTO> bookings = new ArrayList<>();

        String sql = "SELECT b.BookingId, b.UserId, b.ConnectorId, b.StartTime, b.EndTime, b.Status, b.CreatedAt, "
                + "s.StationName, p.PoleName, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH "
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
                booking.setConnectorType(rs.getString("ChargingType"));
                booking.setMaxPowerKW(rs.getDouble("MaxPowerKW"));
                booking.setBasePricePerKWH(rs.getDouble("BasePricePerKWH"));
                booking.setBookingFee(BOOKING_FEE);

                bookings.add(booking);
            }
        }

        return bookings;
    }

    /**
     * âœ… Get ALL bookings for station (including cancelled, expired, completed)
     */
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

    /**
     * Check if user has an active booking for a specific connector
     */
    public BookingDTO getUserActiveBookingForConnector(String userId, String connectorId) throws Exception {
        String sql = "SELECT BookingId, StartTime, EndTime, Status FROM Bookings "
                + "WHERE UserId = ? AND ConnectorId = ? AND Status IN ('Active', 'Confirmed')";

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
                return booking;
            }
        }

        return null;
    }

    /**
     * Staff confirms booking and unlocks connector for charging
     */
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

    /**
     * Complete charging session and make connector available
     */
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

    /**
     * âœ… Get valid booking for connector (within time window)
     */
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

                    System.out.println("[DEBUG] âœ“ Valid booking found: " + booking.getBookingId());
                    System.out.println("[DEBUG] Status: " + booking.getStatus());
                    System.out.println("[DEBUG] Time window: " + booking.getStartTime() + " to " + booking.getEndTime());
                    System.out.println("[DEBUG] ===========================");

                    return booking;
                }
            }

            System.out.println("[DEBUG] âœ— No valid booking found");
            System.out.println("[DEBUG] ===========================");
        }

        return null;
    }

    /**
     * Check if connector is ACTIVELY booked by another user
     */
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
                System.out.println("[DEBUG] âœ— Connector actively booked by user: " + bookingUserId);
                System.out.println("[DEBUG]   BookingId: " + bookingId);
                return true;
            } else {
                System.out.println("[DEBUG] âœ“ Connector available (no active bookings or booking completed)");
                return false;
            }
        }
    }

    /**
     * âœ… UPDATED: Expire old bookings - KHÃ”NG hoÃ n tráº£ booking limit
     */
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
                    System.out.println("[INFO] âœ— Expired " + expiredCount + " old bookings - NO refund (policy)");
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
                + "s.StationName, p.PoleName, c.ChargingType, c.MaxPowerKW, c.BasePricePerKWH "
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
                booking.setBookingFee(BOOKING_FEE);

                bookings.add(booking);
            }
        }

        return bookings;
    }

    /**
     * âœ… UPDATED: Ä�áº¿m sá»‘ láº§n booking Bá»Š TRá»ª trong ngÃ y (khÃ´ng tÃ­nh
     * Confirmed/Completed)
     */
    public int getTodayBookingCount(String userId) throws Exception {
        String sql = "SELECT COUNT(*) as bookingCount "
                + "FROM Bookings "
                + "WHERE UserId = ? "
                + "AND CAST(CreatedAt AS DATE) = CAST(GETDATE() AS DATE) "
                + // âœ… KhÃ´ng tÃ­nh cÃ¡c booking Ä‘Ã£ Confirmed (Ä‘Ã£ Ä‘Æ°á»£c hoÃ n tráº£) hoáº·c Completed
                "AND Status NOT IN ('Confirmed', 'Completed')";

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

    /**
     * âœ… Láº¥y sá»‘ láº§n booking cÃ²n láº¡i trong ngÃ y
     */
    public int getRemainingBookingsToday(String userId) throws Exception {
        int limit = getUserDailyBookingLimit(userId);
        int used = getTodayBookingCount(userId);
        int remaining = limit - used;

        System.out.println("[DEBUG] User " + userId + " - Limit: " + limit
                + ", Used: " + used + ", Remaining: " + remaining);

        return Math.max(0, remaining);
    }

    /**
     * âœ… Kiá»ƒm tra xem user cÃ²n Ä‘Æ°á»£c phÃ©p booking khÃ´ng
     */
    public boolean canUserBookToday(String userId) throws Exception {
        return getRemainingBookingsToday(userId) > 0;
    }
}
