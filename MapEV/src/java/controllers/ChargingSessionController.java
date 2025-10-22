package controllers;

import dao.BookingDAO;
import dao.ChargingSessionDAO;
import dao.TransactionDAO;
import dao.VehicleDAO;
import dto.BookingDTO;
import dto.ChargingSessionDTO;
import dto.User;
import dto.Vehicle;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ChargingSessionController", urlPatterns = {"/ChargingSessionController"})
public class ChargingSessionController extends HttpServlet {

    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String action = request.getParameter("action");
    HttpSession session = request.getSession();
    User loginUser = (User) session.getAttribute("user");

    System.out.println("===== [DEBUG] ChargingSessionController START =====");
    System.out.println("Action: " + action);

    if (loginUser == null) {
        System.out.println("[DEBUG] User not logged in");
        showErrorAndRedirect(response, "Please login to continue", "http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
        return;
    }

    System.out.println("[DEBUG] Logged-in UserId: " + loginUser.getUserId());

    if ("startQRSession".equals(action)) {
        handleStartQRSession(request, response, loginUser);
    } else if ("stopSession".equals(action)) {
        handleStopSession(request, response, loginUser);
    } else if ("history".equals(action)) {
        handleSessionHistory(request, response, loginUser);
    } else if ("dashboard".equals(action)) {
        // THÊM ACTION DASHBOARD
        handleDashboard(request, response, loginUser);
    } else {
        showErrorAndRedirect(response, "Invalid action", "map.jsp");
    }
}

// THÊM METHOD handleDashboard
private void handleDashboard(HttpServletRequest request, HttpServletResponse response, User loginUser)
        throws ServletException, IOException {
    
    System.out.println("[DEBUG] Redirecting to dashboard for user: " + loginUser.getUserId());
    
    // Forward đến trang dashboard
    request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp")
           .forward(request, response);
}

    private void handleStartQRSession(HttpServletRequest request, HttpServletResponse response, User loginUser)
            throws IOException {

        String stationId = request.getParameter("stationId");
        String poleId = request.getParameter("poleId");
        String connectorId = request.getParameter("connectorId");
        String selectedVehicleId = request.getParameter("vehicleId");

        System.out.println("[DEBUG] QR Session - Station: " + stationId + ", Pole: " + poleId + ", Connector: " + connectorId);

        // Validate parameters
        if (stationId == null || poleId == null || connectorId == null) {
            showErrorAndRedirect(response,
                    "Invalid QR Code",
                    "The QR code you scanned is invalid or corrupted. Please try scanning again.",
                    "map.jsp");
            return;
        }

        // If user chose a different vehicle, make it default first so DAO picks it
        if (selectedVehicleId != null && !selectedVehicleId.isEmpty()) {
            try {
                VehicleDAO vehicleDAO = new VehicleDAO();
                Vehicle v = vehicleDAO.getVehicleById(selectedVehicleId);
                if (v != null && loginUser.getUserId().equals(v.getUserId())) {
                    vehicleDAO.toggleVehicleDefault(loginUser.getUserId(), selectedVehicleId, true);
                    System.out.println("[INFO] Default vehicle switched to: " + selectedVehicleId);
                } else {
                    System.out.println("[WARN] Vehicle not found or not owned by user: " + selectedVehicleId);
                }
            } catch (Exception ex) {
                System.out.println("[WARN] Unable to toggle default vehicle: " + ex.getMessage());
            }
        }

        try {
            boolean success = sessionDAO.startQRChargingSession(loginUser.getUserId(), stationId, poleId, connectorId);
            System.out.println("[DEBUG] Session start result: " + success);

            if (success) {
                //  SUCCESS - Redirect with success message
                System.out.println("[INFO] Session started - redirecting to ViewChargingController");
                HttpSession session = request.getSession();
                session.setAttribute("SUCCESS", "Charging session started successfully!");
                response.sendRedirect("ViewChargingController");
            } else {
                //  FAILED - Determine specific error
                handleStartSessionError(response, loginUser.getUserId(), connectorId);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Exception in startQRSession: " + e.getMessage());
            e.printStackTrace();
            showErrorAndRedirect(response,
                    "System Error",
                    "An unexpected error occurred while starting your charging session. Please try again or contact support.",
                    "map.jsp");
        }
    }

    private void handleStartSessionError(HttpServletResponse response, String userId, String connectorId)
            throws IOException {

        BookingDAO bookingDAO = new BookingDAO();
        String errorTitle = "Cannot Start Charging";
        String errorMessage = "Failed to start charging session.";

        try {
            // Check if connector is booked by another user
            if (bookingDAO.isConnectorBookedByOtherUser(connectorId, userId)) {
                errorTitle = "Connector Reserved";
                errorMessage = "This connector is currently reserved by another user. Please choose another connector or wait until it becomes available.";
            } // Check if user has valid booking
            else {
                BookingDTO validBooking = bookingDAO.getValidBookingForConnector(userId, connectorId);
                if (validBooking == null) {
                    errorTitle = "No Valid Booking";
                    errorMessage = "You don't have a valid booking for this connector. Please book this connector first from the map page.";
                } else {
                    // Check if connector is in use
                    errorTitle = "Connector Unavailable";
                    errorMessage = "This connector is currently in use or unavailable. Please try another connector.";
                }
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error checking booking: " + e.getMessage());
            errorMessage = "Unable to verify booking status. Please try again.";
        }

        showErrorAndRedirect(response, errorTitle, errorMessage, "map.jsp");
    }

    private void handleStopSession(HttpServletRequest request, HttpServletResponse response, User loginUser)
            throws IOException {

        String sessionId = request.getParameter("sessionId");
        System.out.println("[DEBUG] Stopping sessionId: " + sessionId);

        if (sessionId == null || sessionId.isEmpty()) {
            showErrorAndRedirect(response,
                    "Invalid Session",
                    "Unable to identify the charging session. Please try again.",
                    "ViewChargingController");
            return;
        }

        try {
            boolean success = sessionDAO.stopChargingSession(sessionId);
            System.out.println("[DEBUG] Stop session result: " + success);

            if (success) {
                // Get updated session info after stopping
                ChargingSessionDTO updatedSessionInfo = sessionDAO.getSessionByIdAfterStop(sessionId);

                if (updatedSessionInfo != null) {
                    System.out.println("[DEBUG] SOC Summary: " + updatedSessionInfo.getSOCSummary());
                    System.out.println("[DEBUG] Energy Delivered: " + updatedSessionInfo.getEnergyDeliveredKWH() + " kWh");
                    System.out.println("[DEBUG] Battery Capacity: " + updatedSessionInfo.getBatteryCapacityKWH() + " kWh");
                    System.out.println("[DEBUG] Total Cost: " + updatedSessionInfo.getTotalCost() + " VND");

                }

                // NEW: Refresh user wallet balance in session
                try {
                    dao.UserDAO userDAO = new dao.UserDAO();
                    User refreshedUser = userDAO.getUserById(loginUser.getUserId());
                    if (refreshedUser != null) {
                        HttpSession session = request.getSession();
                        session.setAttribute("user", refreshedUser);
                        System.out.println("[DEBUG] User wallet balance refreshed: " + refreshedUser.getWalletBalance());
                    }
                } catch (Exception e) {
                    System.out.println("[WARN] Failed to refresh user wallet balance: " + e.getMessage());
                }

                HttpSession session = request.getSession();
                session.setAttribute("stoppedSessionInfo", updatedSessionInfo);
                session.setAttribute("pendingPayment", true);

                session.setAttribute("SUCCESS", "Charging session stopped successfully!");
                response.sendRedirect("ViewChargingController");
//                response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp");

            } else {
                // FAILED
                showErrorAndRedirect(response,
                        "Cannot Stop Charging",
                        "Unable to stop the charging session. The session may have already ended or does not exist.",
                        "ViewChargingController");
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Exception in stopSession: " + e.getMessage());
            e.printStackTrace();
            showErrorAndRedirect(response,
                    "System Error",
                    "An unexpected error occurred while stopping your charging session. Please try again.",
                    "ViewChargingController");
        }
    }

    private void handleSessionHistory(HttpServletRequest request, HttpServletResponse response, User loginUser)
            throws ServletException, IOException {

        try {
            System.out.println("[DEBUG] Getting session history for user: " + loginUser.getUserId());

            // Lấy tham số filter từ request
            String startDate = request.getParameter("startDate");
            String endDate = request.getParameter("endDate");

            System.out.println("[DEBUG] Date filter - Start: " + startDate + ", End: " + endDate);

            // Lấy sessions theo filter hoặc tất cả nếu không có filter
            java.util.List<ChargingSessionDTO> allSessions;

            if ((startDate != null && !startDate.isEmpty()) || (endDate != null && !endDate.isEmpty())) {
                allSessions = sessionDAO.getAllSessionsByUserAndDateRange(loginUser.getUserId(), startDate, endDate);
            } else {
                allSessions = sessionDAO.getAllSessionsByUser(loginUser.getUserId());
            }

            // Thống kê theo sessions đã filter
            double totalEnergyConsumed = 0;
            double totalAmountSpent = 0;

            for (ChargingSessionDTO session : allSessions) {
                // Tính tổng cho tất cả sessions (không chỉ completed)
                totalEnergyConsumed += session.getEnergyDeliveredKWH();
                totalAmountSpent += session.getTotalCost();
            }

            // Set attributes để hiển thị
            request.setAttribute("allSessions", allSessions);
            request.setAttribute("totalSessions", allSessions.size());
            request.setAttribute("totalEnergyConsumed", totalEnergyConsumed);
            request.setAttribute("totalAmountSpent", totalAmountSpent);

            System.out.println("[DEBUG] Found " + allSessions.size() + " sessions for user");
            System.out.println("[DEBUG] Total energy: " + totalEnergyConsumed + " kWh, Total cost: " + totalAmountSpent);

            // Forward đến session-history.jsp
            request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/session-history.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting session history: " + e.getMessage());
            e.printStackTrace();
            showErrorAndRedirect(response,
                    "Lỗi hệ thống",
                    "Không thể tải lịch sử charging. Vui lòng thử lại sau.",
                    "ViewChargingController");
        }
    }

    private void showErrorAndRedirect(HttpServletResponse response, String title, String message, String redirectUrl)
            throws IOException {

        response.setContentType("text/html; charset=UTF-8");
        response.getWriter().write(
                "<!DOCTYPE html>"
                + "<html>"
                + "<head>"
                + "  <meta charset='UTF-8'>"
                + "  <style>"
                + "    * { margin: 0; padding: 0; box-sizing: border-box; }"
                + "    body { font-family: 'Segoe UI', sans-serif; background: rgba(0,0,0,0.5); display: flex; align-items: center; justify-content: center; min-height: 100vh; }"
                + "    .modal { background: white; border-radius: 16px; padding: 32px; max-width: 450px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); }"
                + "    .icon { font-size: 64px; text-align: center; margin-bottom: 20px; }"
                + "    .title { font-size: 24px; font-weight: 700; color: #111827; text-align: center; margin-bottom: 12px; }"
                + "    .message { font-size: 16px; color: #6b7280; text-align: center; line-height: 1.6; margin-bottom: 24px; }"
                + "    .btn { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; padding: 14px 32px; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; width: 100%; transition: transform 0.2s; }"
                + "    .btn:hover { transform: scale(1.02); }"
                + "  </style>"
                + "</head>"
                + "<body>"
                + "  <div class='modal'>"
                + "    <div class='icon'>⚠️</div>"
                + "    <h2 class='title'>" + escapeHtml(title) + "</h2>"
                + "    <p class='message'>" + escapeHtml(message) + "</p>"
                + "    <button class='btn' onclick='redirect()'>OK</button>"
                + "  </div>"
                + "  <script>"
                + "    function redirect() { window.location.href='" + redirectUrl + "'; }"
                + "    setTimeout(redirect, 5000);"
                + // Auto-redirect after 5s
                "  </script>"
                + "</body>"
                + "</html>"
        );
    }

    private void showErrorAndRedirect(HttpServletResponse response, String message, String redirectUrl)
            throws IOException {
        showErrorAndRedirect(response, "Error", message, redirectUrl);
    }

    private String escapeHtml(String text) {
        if (text == null) {
            return "";
        }
        return text.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#x27;");
    }
}
