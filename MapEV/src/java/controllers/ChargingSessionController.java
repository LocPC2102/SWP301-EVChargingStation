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
            response.sendRedirect("http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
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
            request.setAttribute("ERROR", "Invalid action");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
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
            throws IOException, ServletException {

        String stationId = request.getParameter("stationId");
        String poleId = request.getParameter("poleId");
        String connectorId = request.getParameter("connectorId");
        String selectedVehicleId = request.getParameter("vehicleId");

        System.out.println("[DEBUG] QR Session - Station: " + stationId + ", Pole: " + poleId + ", Connector: " + connectorId);

        // Validate parameters
        if (stationId == null || poleId == null || connectorId == null) {
            request.setAttribute("ERROR", "Invalid QR code. Please scan again.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
            return;
        }

        // kiem tra xe co ton tai khong
        VehicleDAO vehicleDAO = new VehicleDAO();
        try {
            java.util.List<Vehicle> userVehicles = vehicleDAO.getVehiclesByUserId(loginUser.getUserId());

            if (userVehicles == null || userVehicles.isEmpty()) {
                System.out.println("[WARN] User has no registered vehicles");
                HttpSession session = request.getSession();
                session.setAttribute("ERROR", "You don't have any registered vehicles. Please add a vehicle first to start charging.");
                session.setAttribute("CLOSE_MODAL", true);
                response.sendRedirect("ViewChargingController");
                return;
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error checking user vehicles: " + e.getMessage());
            e.printStackTrace();
            HttpSession session = request.getSession();
            request.setAttribute("ERROR", "System error. Failed to verify your vehicles. Please try again.");
            session.setAttribute("CLOSE_MODAL", true);
            response.sendRedirect("ViewChargingController");
            return;
        }

        // Kiểm tra sự tồn tại của StationId, PoleId, ConnectorId
        if (!sessionDAO.isConnectorExist(stationId, poleId, connectorId)) {
            System.out.println("[WARN] Connector not available.");
            request.setAttribute("ERROR", "Connector not available, please try again.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
            return;
        }

        // Kiểm tra xem cổng sạc có đang được sử dụng không
        if (sessionDAO.isConnectorInUse(connectorId)) {
            System.out.println("[WARN] Connector is currently in use by another user.");
            request.setAttribute("ERROR", "Connector in use. Please select another one.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
            return;
        }

        // If user chose a different vehicle, make it default first so DAO picks it
        if (selectedVehicleId != null && !selectedVehicleId.isEmpty()) {
            try {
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

        // check wallet balance >= 0
        if (loginUser.getWalletBalance() <= 0) {
            System.out.println("[WARN] User has insufficient wallet balance to start session.");
            request.setAttribute("ERROR", "Wallet balance is 0 VND. Please top up before starting a session.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
            return;
        }

        try {
            boolean success = sessionDAO.startQRChargingSession(loginUser.getUserId(), stationId, poleId, connectorId);
            System.out.println("[DEBUG] Session start result: " + success);

            if (success) {
                //  SUCCESS - Redirect with success message
                System.out.println("[INFO] Session started - redirecting to ViewChargingController");
                HttpSession session = request.getSession();
//                session.setAttribute("SUCCESS", "Charging session started successfully!");
                response.sendRedirect("ViewChargingController");
            } else {
                //  FAILED - Determine specific error
                handleStartSessionError(request, response, loginUser.getUserId(), connectorId);
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Exception in startQRSession: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("ERROR", "System error. Failed to start charging session. Please try again or contact support.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
        }
    }

    private void handleStartSessionError(HttpServletRequest request, HttpServletResponse response, String userId, String connectorId)
            throws ServletException, IOException {

        BookingDAO bookingDAO = new BookingDAO();
        String errorMessage = "Failed to start charging session.";

        try {
            // Check if connector is booked by another user
            if (bookingDAO.isConnectorBookedByOtherUser(connectorId, userId)) {
                errorMessage = "This connector is currently reserved by another user. Please choose another connector or wait until it becomes available.";
            } // Check if user has valid booking
            else {
                BookingDTO validBooking = bookingDAO.getValidBookingForConnector(userId, connectorId);
                if (validBooking == null) {
                    errorMessage = "You don't have a valid booking for this connector. Please book this connector first from the map page.";
                } else {
                    // Check if connector is in use
//                    System.out.println("error123 " + errorMessage);
                    errorMessage = "This connector is currently in use or unavailable. Please try another connector.";
                }
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Error checking booking: " + e.getMessage());
            errorMessage = "Unable to verify booking status. Please try again.";
        }

        request.setAttribute("ERROR", errorMessage);
        request.getRequestDispatcher("ViewChargingController").forward(request, response);
    }

    private void handleStopSession(HttpServletRequest request, HttpServletResponse response, User loginUser)
            throws IOException, ServletException {

        String sessionId = request.getParameter("sessionId");
        System.out.println("[DEBUG] Stopping sessionId: " + sessionId);

        if (sessionId == null || sessionId.isEmpty()) {
            HttpSession session = request.getSession();
            request.setAttribute("ERROR", "Invalid session ID");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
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

//                session.setAttribute("SUCCESS", "Charging session stopped successfully!");
                response.sendRedirect("ViewChargingController");
//                response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp");

            } else {
                HttpSession session = request.getSession();
                // FAILED - Session may already be stopped
                System.out.println("[WARN] Session stop failed - checking if already stopped");

                // Check if session exists and is already completed
                ChargingSessionDTO existingSession = sessionDAO.getSessionByIdAfterStop(sessionId);

                if (existingSession != null && "Completed".equals(existingSession.getStatus())) {
                    // Session already stopped - redirect to dashboard gracefully
                    System.out.println("[INFO] Session already stopped, redirecting to dashboard");
                    session.setAttribute("INFO", "This charging session has already ended.");
                    response.sendRedirect("ViewChargingController");
                } else if (existingSession != null && "Active".equals(existingSession.getStatus())) {
                    // Session vẫn active - có thể do insufficient balance
                    System.out.println("[WARN] Cannot stop - possibly insufficient balance");
                    session.setAttribute("ERROR", "Unable to complete payment. Please check your wallet balance and try again.");
                    response.sendRedirect("ViewChargingController");
                } else {
                    // Unknown error
                    System.out.println("[ERROR] Unknown error stopping session");
                    session.setAttribute("ERROR", "Unable to stop charging. Please contact support.");
                    response.sendRedirect("ViewChargingController");
                }
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Exception in stopSession: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("ERROR", "System error. Failed to stop charging session. Please try again.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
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
            request.setAttribute("ERROR", "System error. Cannot load charging history. Please try again later.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
        }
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
