package controllers;

import com.google.gson.Gson;
import dao.BookingDAO;
import dao.StaffDAO;
import dao.WalletDAO;
import dto.BookingDTO;
import dto.StaffDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import utils.DBUtils;

@WebServlet("/BookingController")
public class BookingController extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();
    private Gson gson = new Gson();
    private StaffDAO staffDAO = new StaffDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("userId");

        if (userId == null) {
            writeErrorResponse(response, "User not logged in");
            return;
        }

        try {
            switch (action) {
                case "create":
                    handleCreateBooking(request, response, userId);
                    break;
                case "cancel":
                    handleCancelBooking(request, response, userId);
                    break;
                case "confirm":
                    handleConfirmBooking(request, response, userId);
                    break;
                case "complete":
                    handleCompleteSession(request, response, userId);
                    break;
                case "expireOld":  // ✅ NEW: Manual trigger to expire old bookings
                    handleExpireOldBookings(request, response);
                    break;
                case "setTopupReferrer":
                    handleSetTopupReferrer(request, response);
                    break;
                // ✅ NEW: Clear topup message
                case "clearTopupMessage":
                    handleClearTopupMessage(request, response);
                    break;
                case "getTodayBookingStats": // ✅ NEW ACTION
                    handleGetTodayBookingStats(request, response, userId);
                    break;
                // ✅ NEW: Get wallet balance
                case "getWalletBalance":
                    handleGetWalletBalance(request, response, userId);
                    break;
                default:
                    writeErrorResponse(response, "Invalid action");
            }
        } catch (Exception e) {
            e.printStackTrace();
            writeErrorResponse(response, e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("userId");

        if (userId == null) {
            writeErrorResponse(response, "User not logged in");
            return;
        }

        try {
            switch (action) {
                case "getStationBookingsForStaff": // ✅ NEW
                    handleGetStationBookingsForStaff(request, response, userId);
                    break;
                case "getUserBookings":
                    handleGetUserBookings(request, response, userId);
                    break;
                case "getStationBookings":
                    handleGetStationBookings(request, response, userId);
                    break;
                case "checkUserBooking":
                    handleCheckUserBooking(request, response, userId);
                    break;
                case "getBookingStatsWithFilters":
                    handleGetBookingStatsWithFilters(request, response, userId);
                    break;
                case "getTodayBookingStats": // ✅ NEW ACTION
                    handleGetTodayBookingStats(request, response, userId);
                    break;
                case "getExpiredBookings":
                    handleGetExpiredBookings(request, response, userId);
                    break;
                case "getRemainingBookings": // ✅ NEW
                    handleGetRemainingBookings(request, response, userId);
                    break;
                case "getAllBookingStats":
                    handleGetAllBookingStats(request, response, userId);
                    ;
                default:
                    writeErrorResponse(response, "Invalid action");
            }
        } catch (Exception e) {
            e.printStackTrace();
            writeErrorResponse(response, e.getMessage());
        }
    }

    /**
     * ✅ NEW: Lấy số lần booking còn lại trong ngày
     */
    private void handleGetRemainingBookings(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        int remaining = bookingDAO.getRemainingBookingsToday(userId);
        int limit = bookingDAO.getUserDailyBookingLimit(userId);
        int used = bookingDAO.getTodayBookingCount(userId);

        String json = "{"
                + "\"success\": true, "
                + "\"remaining\": " + remaining + ", "
                + "\"limit\": " + limit + ", "
                + "\"used\": " + used
                + "}";

        response.getWriter().write(json);
    }

    private void handleCreateBooking(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {
        String connectorId = request.getParameter("connectorId");

        if (connectorId == null || connectorId.trim().isEmpty()) {
            writeErrorResponse(response, "Connector ID is required");
            return;
        }

        // Set booking time: now to 30 minutes later
        Date startTime = new Date();
        Calendar cal = Calendar.getInstance();
        cal.setTime(startTime);
        cal.add(Calendar.MINUTE, 30);
        Date endTime = cal.getTime();

        boolean success = bookingDAO.createBooking(userId, connectorId, startTime, endTime);

        if (success) {
            writeSuccessResponse(response, "Booking created successfully");
        } else {
            writeErrorResponse(response, "Failed to create booking");
        }
    }

    private void handleCancelBooking(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        String bookingId = request.getParameter("bookingId");

//        System.out.println("[DEBUG] ===== HANDLE CANCEL BOOKING =====");
//        System.out.println("[DEBUG] Received bookingId parameter: " + bookingId);
//        System.out.println("[DEBUG] bookingId type: " + (bookingId != null ? bookingId.getClass().getName() : "null"));
//        System.out.println("[DEBUG] bookingId length: " + (bookingId != null ? bookingId.length() : 0));
//        System.out.println("[DEBUG] userId: " + userId);
        if (bookingId == null || bookingId.trim().isEmpty()) {
            System.err.println("[ERROR] Booking ID is null or empty");
            writeErrorResponse(response, "Booking ID is required");
            return;
        }

        // ✅ TRIM WHITESPACE
        bookingId = bookingId.trim();
        System.out.println("[DEBUG] Trimmed bookingId: " + bookingId);

//        // ✅ VALIDATE UUID FORMAT
//        if (!bookingId.matches("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$")) {
//            System.err.println("[ERROR] Invalid UUID format: " + bookingId);
//            writeErrorResponse(response, "Invalid booking ID format");
//            return;
//        }
        System.out.println("[DEBUG] Calling bookingDAO.cancelBooking()");

        try {
            boolean success = bookingDAO.cancelBooking(bookingId, userId);
            System.out.println("[DEBUG] Cancel result: " + success);

            if (success) {
                writeSuccessResponse(response, "Booking cancelled successfully");
            } else {
                writeErrorResponse(response, "Failed to cancel booking. You may not own this booking or it may have already been cancelled.");
            }
        } catch (SQLException e) {
            System.err.println("[ERROR] SQLException during cancellation: " + e.getMessage());
            e.printStackTrace();
            writeErrorResponse(response, "Database error during cancellation: " + e.getMessage());
        }
    }

    private void handleConfirmBooking(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        String bookingId = request.getParameter("bookingId");

        if (bookingId == null || bookingId.trim().isEmpty()) {
            writeErrorResponse(response, "Booking ID is required");
            return;
        }

        boolean success = bookingDAO.confirmBookingAndUnlock(bookingId, userId);

        if (success) {
            writeSuccessResponse(response, "Booking confirmed and connector unlocked");
        } else {
            writeErrorResponse(response, "Failed to confirm booking");
        }
    }

    private void handleCompleteSession(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        String connectorId = request.getParameter("connectorId");

        if (connectorId == null || connectorId.trim().isEmpty()) {
            writeErrorResponse(response, "Connector ID is required");
            return;
        }

        boolean success = bookingDAO.completeChargingSession(connectorId);

        if (success) {
            writeSuccessResponse(response, "Charging session completed");
        } else {
            writeErrorResponse(response, "Failed to complete session");
        }
    }

    private void handleGetUserBookings(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        List<BookingDTO> bookings = bookingDAO.getUserBookings(userId);
        response.getWriter().write(gson.toJson(bookings));
    }

    private void handleGetStationBookings(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        String stationId = request.getParameter("stationId");

        if (stationId == null || stationId.trim().isEmpty()) {
            writeErrorResponse(response, "Station ID is required");
            return;
        }

        List<BookingDTO> bookings = bookingDAO.getActiveBookingsForStation(stationId);
        response.getWriter().write(gson.toJson(bookings));
    }

    private void handleCheckUserBooking(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        String connectorId = request.getParameter("connectorId");

        if (connectorId == null || connectorId.trim().isEmpty()) {
            writeErrorResponse(response, "Connector ID is required");
            return;
        }

        BookingDTO booking = bookingDAO.getUserActiveBookingForConnector(userId, connectorId);

        // ✅ THÊM: Tạo JSON response với bookingFee
        if (booking != null) {
            String json = "{"
                    + "\"bookingId\": \"" + booking.getBookingId() + "\", "
                    + "\"connectorId\": \"" + booking.getConnectorId() + "\", "
                    + "\"status\": \"" + booking.getStatus() + "\", "
                    + "\"bookingFee\": " + booking.getBookingFee()
                    + // ✅ THÊM BOOKING FEE
                    "}";
            response.getWriter().write(json);
        } else {
            response.getWriter().write("{}");
        }
    }

    private void writeSuccessResponse(HttpServletResponse response, String message) throws IOException {
        String json = "{\"success\": true, \"message\": \"" + escapeJson(message) + "\"}";
        response.getWriter().write(json);
    }

    private void writeErrorResponse(HttpServletResponse response, String message) throws IOException {
        String json = "{\"success\": false, \"message\": \"" + escapeJson(message) + "\"}";
        response.getWriter().write(json);
    }

    private String escapeJson(String text) {
        if (text == null) {
            return "";
        }
        return text.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }

    private void handleExpireOldBookings(HttpServletRequest request, HttpServletResponse response)
            throws Exception, IOException {

        int expiredCount = bookingDAO.expireOldBookings();
        writeSuccessResponse(response, "Expired " + expiredCount + " old bookings");
    }

    /**
     * ✅ NEW: Get user's expired bookings
     */
    private void handleGetExpiredBookings(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        List<BookingDTO> bookings = bookingDAO.getExpiredBookings(userId);
        response.getWriter().write(gson.toJson(bookings));
    }

    /**
     * ✅ NEW: Save topup referrer to session
     */
    private void handleSetTopupReferrer(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String referrer = request.getParameter("referrer");
        HttpSession session = request.getSession();

        System.out.println("[DEBUG] ===== SAVE TOPUP REFERRER =====");
        System.out.println("[DEBUG] Referrer URL: " + referrer);

        if (referrer != null && !referrer.isEmpty()) {
            session.setAttribute("topupReferrer", referrer);
            System.out.println("[DEBUG] Topup referrer saved to session");
        }

        response.setContentType("application/json");
        response.getWriter().write("{\"success\": true, \"message\": \"Referrer saved\"}");
    }

    /**
     * ✅ Clear topup message from session
     */
    private void handleClearTopupMessage(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession();
        session.removeAttribute("topupSuccess");

        response.setContentType("application/json");
        response.getWriter().write("{\"success\": true}");
    }

    /**
     * ✅ Get current wallet balance
     */
    private void handleGetWalletBalance(HttpServletRequest request, HttpServletResponse response, String userId) // ✅ FIXED: userid → userId
            throws Exception, IOException {

        WalletDAO walletDAO = new WalletDAO();
        double balance = walletDAO.getWalletBalance(userId); // ✅ FIXED: userid → userId

        response.setContentType("application/json");
        response.getWriter().write("{\"success\": true, \"balance\": " + balance + "}");
    }
    // ✅ METHOD 1: Get today's booking stats (for stats cards)

    private void handleGetTodayBookingStats(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception {

        System.out.println("[DEBUG] ===== GET TODAY BOOKING STATS FOR STAFF =====");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String staffId = staffDAO.getStaffIdByUserId(userId);

            if (staffId == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff record not found");
                out.print(gson.toJson(errorResponse));
                return;
            }

            StaffDTO staff = staffDAO.getByStaffId(staffId);

            if (staff == null || staff.getStationId() == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff not assigned to station");
                out.print(gson.toJson(errorResponse));
                return;
            }

            String stationId = staff.getStationId();

            // ✅ Get TODAY's bookings only
            List<BookingDTO> bookings = bookingDAO.getBookingsForStationWithFilters(
                    stationId, null, "today", null, null
            );

            // Calculate stats
            Map<String, Object> responseMap = new HashMap<>();
            Map<String, Object> stats = new HashMap<>();

            int totalBookings = bookings.size();
            int activeBookings = 0;
            int confirmedToday = 0;
            int cancelledBookings = 0;

            for (BookingDTO booking : bookings) {
                String status = booking.getStatus();
                if ("Active".equals(status) || "Booking".equals(status)) {
                    activeBookings++;
                } else if ("Confirmed".equals(status)) {
                    confirmedToday++;
                } else if ("Cancelled".equals(status) || "Expired".equals(status)) {
                    cancelledBookings++;
                }
            }

            stats.put("totalBookings", totalBookings);
            stats.put("activeBookings", activeBookings);
            stats.put("confirmedToday", confirmedToday);
            stats.put("cancelledBookings", cancelledBookings);

            responseMap.put("stats", stats);

            out.print(gson.toJson(responseMap));

            System.out.println("[DEBUG] Today booking stats sent successfully");

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in handleGetTodayBookingStats: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Error loading today stats: " + e.getMessage());
            out.print(gson.toJson(errorResponse));
        }
    }

// ✅ METHOD 2: Get station bookings WITH FILTERS (replace existing method)
    private void handleGetStationBookingsForStaff(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        System.out.println("[DEBUG] ===== GET STATION BOOKINGS FOR STAFF (WITH FILTERS) =====");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            // Get staff info
            String staffId = staffDAO.getStaffIdByUserId(userId);

            if (staffId == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff record not found");
                response.getWriter().write(gson.toJson(errorResponse));
                return;
            }

            StaffDTO staff = staffDAO.getByStaffId(staffId);

            if (staff == null || staff.getStationId() == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff not assigned to station");
                response.getWriter().write(gson.toJson(errorResponse));
                return;
            }

            String stationId = staff.getStationId();

            // ✅ Get filter parameters
            String statusFilter = request.getParameter("statusFilter");
            String fromDate = request.getParameter("fromDate");
            String toDate = request.getParameter("toDate");
            String searchCustomer = request.getParameter("searchCustomer");
            String searchPhone = request.getParameter("searchPhone");

            // ✅ Build date filter from fromDate/toDate
            String dateFilter = null;
            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                dateFilter = fromDate + "," + toDate;
            }

            System.out.println("[DEBUG] Status Filter: " + statusFilter);
            System.out.println("[DEBUG] From Date: " + fromDate);
            System.out.println("[DEBUG] To Date: " + toDate);
            System.out.println("[DEBUG] Search Customer: " + searchCustomer);
            System.out.println("[DEBUG] Search Phone: " + searchPhone);

            // ✅ Get bookings with filters
            List<BookingDTO> bookings = bookingDAO.getBookingsForStationWithFilters(
                    stationId, statusFilter, dateFilter, searchCustomer, searchPhone
            );

            System.out.println("[DEBUG] Found " + bookings.size() + " bookings");

            response.getWriter().write(gson.toJson(bookings));

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in handleGetStationBookingsForStaff: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Error loading bookings: " + e.getMessage());
            response.getWriter().write(gson.toJson(errorResponse));
        }
    }

    /**
     * ✅ NEW: Get booking statistics based on current filters
     */
    private void handleGetBookingStatsWithFilters(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception {

        System.out.println("[DEBUG] ===== GET BOOKING STATS WITH FILTERS =====");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Get staff info
            String staffId = staffDAO.getStaffIdByUserId(userId);

            if (staffId == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff record not found");
                out.print(gson.toJson(errorResponse));
                return;
            }

            StaffDTO staff = staffDAO.getByStaffId(staffId);

            if (staff == null || staff.getStationId() == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff not assigned to station");
                out.print(gson.toJson(errorResponse));
                return;
            }

            String stationId = staff.getStationId();

            // ✅ Get filter parameters (same as getStationBookingsForStaff)
            String statusFilter = request.getParameter("statusFilter");
            String fromDate = request.getParameter("fromDate");
            String toDate = request.getParameter("toDate");
            String searchCustomer = request.getParameter("searchCustomer");
            String searchPhone = request.getParameter("searchPhone");

            System.out.println("[DEBUG] Status Filter: " + statusFilter);
            System.out.println("[DEBUG] Date Range: " + fromDate + " to " + toDate);
            System.out.println("[DEBUG] Search Customer: " + searchCustomer);
            System.out.println("[DEBUG] Search Phone: " + searchPhone);

            // Build date filter
            String dateFilter = null;
            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                dateFilter = fromDate + "," + toDate;
            }

            // Get filtered bookings
            List<BookingDTO> bookings = bookingDAO.getBookingsForStationWithFilters(
                    stationId, statusFilter, dateFilter, searchCustomer, searchPhone
            );

            System.out.println("[DEBUG] Found " + bookings.size() + " bookings matching filters");

            // ✅ Calculate stats
            Map<String, Object> responseMap = new HashMap<>();
            Map<String, Object> stats = new HashMap<>();

            int totalBookings = bookings.size();
            int totalActive = 0;
            int totalConfirmed = 0;
            int totalCancelledExpired = 0;

            for (BookingDTO booking : bookings) {
                String status = booking.getStatus();
                System.out.println("[DEBUG] Booking " + booking.getBookingId() + " status: " + status);

                if ("Active".equals(status) || "Booking".equals(status)) {
                    totalActive++;
                } else if ("Confirmed".equals(status)) {
                    totalConfirmed++;
                } else if ("Cancelled".equals(status) || "Expired".equals(status)) {
                    totalCancelledExpired++;
                }
            }

            // ✅ FIXED: Use correct field names matching JSP
            stats.put("totalBookings", totalBookings);
            stats.put("totalActive", totalActive);  // ✅ Changed from activeBookings
            stats.put("totalConfirmed", totalConfirmed);  // ✅ Changed from confirmedBookings
            stats.put("totalCancelledExpired", totalCancelledExpired);  // ✅ Changed from cancelledExpiredBookings

            responseMap.put("success", true);
            responseMap.put("stats", stats);

            System.out.println("[DEBUG] Stats calculated:");
            System.out.println("[DEBUG]   Total Bookings: " + totalBookings);
            System.out.println("[DEBUG]   Total Active: " + totalActive);
            System.out.println("[DEBUG]   Total Confirmed: " + totalConfirmed);
            System.out.println("[DEBUG]   Total Cancelled/Expired: " + totalCancelledExpired);

            out.print(gson.toJson(responseMap));

            System.out.println("[DEBUG] Stats with filters sent successfully");

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in handleGetBookingStatsWithFilters: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Error loading stats: " + e.getMessage());
            out.print(gson.toJson(errorResponse));
        }
    }
    // ✅ Get ALL TIME booking stats (not just today)

    private void handleGetAllBookingStats(HttpServletRequest request, HttpServletResponse response, String userId)
            throws IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            // Get staff's station
            String staffId = staffDAO.getStaffIdByUserId(userId);

            if (staffId == null) {
                response.getWriter().write("{\"success\": false, \"message\": \"Staff not found\"}");
                return;
            }

            StaffDTO staff = staffDAO.getByStaffId(staffId);
            if (staff == null || staff.getStationId() == null) {
                response.getWriter().write("{\"success\": false, \"message\": \"Station not found\"}");
                return;
            }

            // Count ALL TIME bookings (remove date filter)
            String sql = "SELECT COUNT(*) as totalBookings "
                    + "FROM Bookings b "
                    + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                    + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                    + "WHERE p.StationId = ?";

            try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, staff.getStationId());
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    int totalBookings = rs.getInt("totalBookings");

                    String json = "{"
                            + "\"success\": true, "
                            + "\"stats\": {"
                            + "\"totalBookings\": " + totalBookings
                            + "}}";

                    response.getWriter().write(json);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
        }
    }
}
