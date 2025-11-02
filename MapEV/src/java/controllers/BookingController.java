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
import java.sql.SQLException;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

@WebServlet("/BookingController")
public class BookingController extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();
    private Gson gson = new Gson();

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
                case "getExpiredBookings":
                    handleGetExpiredBookings(request, response, userId);
                    break;
                case "getRemainingBookings": // ✅ NEW
                    handleGetRemainingBookings(request, response, userId);
                    break;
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

    private void handleGetStationBookingsForStaff(HttpServletRequest request, HttpServletResponse response, String userId)
            throws Exception, IOException {

        // Lấy StaffId từ UserId
        StaffDAO staffDAO = new StaffDAO();
        String staffId = staffDAO.getStaffIdByUserId(userId);

        if (staffId == null) {
            writeErrorResponse(response, "Staff not found for this user");
            return;
        }

        // Lấy StationId từ StaffId
        StaffDTO staff = staffDAO.getByStaffId(staffId);
        String stationId = staff.getStationId();

        if (stationId == null || stationId.trim().isEmpty()) {
            writeErrorResponse(response, "Staff is not assigned to any station");
            return;
        }

        // Lấy danh sách booking của trạm
        List<BookingDTO> bookings = bookingDAO.getActiveBookingsForStation(stationId);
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
}
