package controllers;

import dao.BookingDAO;
import dao.ChargingSessionDAO;
import dao.SubscriptionDAO;
import dao.TransactionDAO;
import dao.VehicleDAO;
import dto.BookingDTO;
import dto.ChargingSessionDTO;
import dto.SubscriptionDTO;
import dto.User;
import dto.Vehicle;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;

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

        System.out.println("===== [DEBUG] ChargingSessionController START ===== - ChargingSessionController.java:46");
        System.out.println("Action: - ChargingSessionController.java:47" + action);

        if (loginUser == null) {
            System.out.println("[DEBUG] User not logged in - ChargingSessionController.java:50");
            response.sendRedirect("http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
            return;
        }

        System.out.println("[DEBUG] Loggedin UserId: - ChargingSessionController.java:55" + loginUser.getUserId());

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

        System.out.println("[DEBUG] Redirecting to dashboard for user: - ChargingSessionController.java:76" + loginUser.getUserId());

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

        System.out.println("[DEBUG] QR Session  Station: - ChargingSessionController.java:91" + stationId + ", Pole: " + poleId + ", Connector: " + connectorId);

        // kiem tra xe co ton tai khong
        VehicleDAO vehicleDAO = new VehicleDAO();
        BookingDAO bookingDAO = new BookingDAO();
        SubscriptionDAO subscriptionDAO = new dao.SubscriptionDAO();
        HttpSession session = request.getSession();

        try {
            SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(loginUser.getUserId());
            double freeKWhRemaining = 0;

            if (activeSubscription != null) {
                double monthlyFreeKWH = activeSubscription.getMonthlyFreeKWH() != null
                        ? activeSubscription.getMonthlyFreeKWH().doubleValue() : 0;
                double usedFreeKWH = activeSubscription.getUsedFreeKWH() != null
                        ? activeSubscription.getUsedFreeKWH().doubleValue() : 0;
                freeKWhRemaining = Math.max(0, monthlyFreeKWH - usedFreeKWH);

                System.out.println("[DEBUG] Active subscription: - ChargingSessionController.java:110" + activeSubscription.getPlanName());
                System.out.println("[DEBUG] Free kWh remaining: - ChargingSessionController.java:111" + freeKWhRemaining);
            }

            // check wallet balance >= 0
            if (loginUser.getWalletBalance() <= 0 && freeKWhRemaining <= 0) {
                System.out.println("[WARN] User has insufficient wallet balance and no free kWh to start session. - ChargingSessionController.java:116");
                request.setAttribute("ERROR", "Wallet balance is 0 VND. Please top up before starting a session.");
                request.getRequestDispatcher("ViewChargingController").forward(request, response);
                return;
            }

            // Kiểm tra sự tồn tại của StationId, PoleId, ConnectorId
            if (!sessionDAO.isConnectorExist(stationId, poleId, connectorId)) {
                System.out.println("[WARN] Connector not available. - ChargingSessionController.java:124");
                request.setAttribute("ERROR", "Connector not available, please try again.");
                request.getRequestDispatcher("ViewChargingController").forward(request, response);
                return;
            }

            // Kiểm tra xem cổng sạc có đang được sử dụng không
            if (sessionDAO.isConnectorInUse(connectorId)) {
                System.out.println("[WARN] Connector is currently in use by another user. - ChargingSessionController.java:132");
                request.setAttribute("ERROR", "Connector in use. Please select another one.");
                request.getRequestDispatcher("ViewChargingController").forward(request, response);
                return;
            }

            //check xem user co book tram nay khong
            bookingDAO.expireOldBookings(); // Auto-expire old bookings first
            BookingDTO validBooking = bookingDAO.getValidBookingForConnector(loginUser.getUserId(), connectorId);
            if (validBooking == null) {
                // Check if the connector is booked by another user
                if (bookingDAO.isConnectorBookedByOtherUser(connectorId, loginUser.getUserId())) {
                    System.out.println("[WARN] Connector is actively booked by another user. - ChargingSessionController.java:144");
                    request.setAttribute("ERROR", "This connector is currently reserved by another user. Please choose another connector or wait until it becomes available.");
                    request.getRequestDispatcher("ViewChargingController").forward(request, response);
                    return;
                }
            }

            // If user chose a different vehicle, make it default first so DAO picks it
            if (selectedVehicleId != null && !selectedVehicleId.isEmpty()) {
                Vehicle v = vehicleDAO.getVehicleById(selectedVehicleId);
                if (v != null && loginUser.getUserId().equals(v.getUserId())) {
                    vehicleDAO.toggleVehicleDefault(loginUser.getUserId(), selectedVehicleId, true);
                    System.out.println("[INFO] Default vehicle switched to: - ChargingSessionController.java:156" + selectedVehicleId);
                }
            }

            // Check connector compatibility BEFORE starting session
            String compatibilityError = sessionDAO.checkConnectorCompatibility(loginUser.getUserId(), stationId, poleId, connectorId);
            if (compatibilityError != null) {
                System.out.println("[WARN] Connector compatibility issue: - ChargingSessionController.java:163" + compatibilityError);
                request.setAttribute("ERROR", compatibilityError);
                request.getRequestDispatcher("ViewChargingController").forward(request, response);
                return;
            }

            // Start charging session
            boolean success = sessionDAO.startQRChargingSession(loginUser.getUserId(), stationId, poleId, connectorId);
            System.out.println("[DEBUG] Session start result: - ChargingSessionController.java:171" + success);

            if (success) {
                response.sendRedirect("ViewChargingController");
            } else {
                request.setAttribute("ERROR", "Failed to start charging session. Please try again.");
                request.getRequestDispatcher("ViewChargingController").forward(request, response);
            }

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in startQRSession: - ChargingSessionController.java:181" + e.getMessage());
            e.printStackTrace();
            request.setAttribute("ERROR", "System error. Failed to start charging session. Please try again or contact support.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
        }
    }
    //Neww sua stop 
    private void handleStopSession(HttpServletRequest request, HttpServletResponse response, User loginUser)
            throws IOException, ServletException {

        String sessionId = request.getParameter("sessionId");
        System.out.println("[DEBUG] Stopping sessionId: - ChargingSessionController.java:192" + sessionId);

        if (sessionId == null || sessionId.isEmpty()) {
            HttpSession session = request.getSession();
            request.setAttribute("ERROR", "Invalid session ID");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
            return;
        }

        try {
            boolean success = sessionDAO.stopChargingSession(sessionId);
            System.out.println("[DEBUG] Stop session result: - ChargingSessionController.java:203" + success);

            if (success) {
                // Get updated session info after stopping
                ChargingSessionDTO updatedSessionInfo = sessionDAO.getSessionByIdAfterStop(sessionId);

                if (updatedSessionInfo != null) {
                    System.out.println("[DEBUG] SOC Summary: - ChargingSessionController.java:210" + updatedSessionInfo.getSOCSummary());
                    System.out.println("[DEBUG] Energy Delivered: - ChargingSessionController.java:211" + updatedSessionInfo.getEnergyDeliveredKWH() + " kWh");
                    System.out.println("[DEBUG] Battery Capacity: - ChargingSessionController.java:212" + updatedSessionInfo.getBatteryCapacityKWH() + " kWh");
                    System.out.println("[DEBUG] Total Cost: - ChargingSessionController.java:213" + updatedSessionInfo.getTotalCost() + " VND");

                }
                //Neww
                SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
                SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(loginUser.getUserId());

                if (activeSubscription != null && activeSubscription.getMonthlyFreeKWH() != null) {
                    double energyDelivered = updatedSessionInfo.getEnergyDeliveredKWH();
                    double sessionCost = updatedSessionInfo.getTotalCost();
                    
                    // Nếu cost = 0 mà có energy delivered -> đã dùng free kWh
                    if (sessionCost == 0 && energyDelivered > 0) {
                        updatedSessionInfo.setFreeKWhUsed(energyDelivered);
                    } else {
                        // Tính free kWh used từ session cost và pricing
                        // (Nếu cần logic phức tạp hơn, có thể query từ ChargingTransactions)
                        double freeKWhUsed = 0;
                        
                        // Query transaction để lấy FreeKWhUsed
                        try {
                            java.sql.Connection conn = utils.DBUtils.getConnection();
                            String sql = "SELECT ISNULL(FreeKWhUsed, 0) as FreeKWhUsed FROM ChargingTransactions WHERE SessionId = ?";
                            java.sql.PreparedStatement ps = conn.prepareStatement(sql);
                            ps.setString(1, sessionId);
                            java.sql.ResultSet rs = ps.executeQuery();
                            
                            if (rs.next()) {
                                freeKWhUsed = rs.getDouble("FreeKWhUsed");
                            }
                            
                            rs.close();
                            ps.close();
                            conn.close();
                        } catch (Exception e) {
                            System.out.println("[WARN] Could not get FreeKWhUsed from transaction: - ChargingSessionController.java:248" + e.getMessage());
                        }
                        
                        updatedSessionInfo.setFreeKWhUsed(freeKWhUsed);
                    }
                    
                    System.out.println("[DEBUG] Free kWh used in session: - ChargingSessionController.java:254" + updatedSessionInfo.getFreeKWhUsed());
                }
                
                // NEW: Refresh user wallet balance in session
                try {
                    dao.UserDAO userDAO = new dao.UserDAO();
                    User refreshedUser = userDAO.getUserById(loginUser.getUserId());
                    if (refreshedUser != null) {
                        HttpSession session = request.getSession();
                        session.setAttribute("user", refreshedUser);
                        System.out.println("[DEBUG] User wallet balance refreshed: - ChargingSessionController.java:264" + refreshedUser.getWalletBalance());
                    }
                } catch (Exception e) {
                    System.out.println("[WARN] Failed to refresh user wallet balance: - ChargingSessionController.java:267" + e.getMessage());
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
                System.out.println("[WARN] Session stop failed  checking if already stopped - ChargingSessionController.java:281");

                // Check if session exists and is already completed
                ChargingSessionDTO existingSession = sessionDAO.getSessionByIdAfterStop(sessionId);

                if (existingSession != null && "Completed".equals(existingSession.getStatus())) {
                    // Session already stopped - redirect to dashboard gracefully
                    System.out.println("[INFO] Session already stopped, redirecting to dashboard - ChargingSessionController.java:288");
                    session.setAttribute("INFO", "This charging session has already ended.");
                    response.sendRedirect("ViewChargingController");
                } else if (existingSession != null && "Active".equals(existingSession.getStatus())) {
                    // Session vẫn active - có thể do insufficient balance
                    System.out.println("[WARN] Cannot stop  possibly insufficient balance - ChargingSessionController.java:293");
                    session.setAttribute("ERROR", "Unable to complete payment. Please check your wallet balance and try again.");
                    response.sendRedirect("ViewChargingController");
                } else {
                    // Unknown error
                    System.out.println("[ERROR] Unknown error stopping session - ChargingSessionController.java:298");
                    session.setAttribute("ERROR", "Unable to stop charging. Please contact support.");
                    response.sendRedirect("ViewChargingController");
                }
            }
        } catch (Exception e) {
            System.out.println("[ERROR] Exception in stopSession: - ChargingSessionController.java:304" + e.getMessage());
            e.printStackTrace();
            request.setAttribute("ERROR", "System error. Failed to stop charging session. Please try again.");
            request.getRequestDispatcher("ViewChargingController").forward(request, response);
        }
    }

    private void handleSessionHistory(HttpServletRequest request, HttpServletResponse response, User loginUser)
            throws ServletException, IOException {

        try {
            System.out.println("[DEBUG] Getting session history for user: - ChargingSessionController.java:315" + loginUser.getUserId());

            // Lấy tham số filter từ request
            String startDate = request.getParameter("startDate");
            String endDate = request.getParameter("endDate");

            // Lấy page parameter
            String pageParam = request.getParameter("page");
            int page = 1;
            if (pageParam != null) {
                try {
                    page = Integer.parseInt(pageParam);
                    if (page < 1) {
                        page = 1;
                    }
                } catch (NumberFormatException e) {
                    page = 1;
                }
            }

            int pageSize = 10; // 10 sessions mỗi trang

            System.out.println("[DEBUG] Date filter  Start: - ChargingSessionController.java:337" + startDate + ", End: " + endDate + ", Page: " + page);

            // Lấy sessions và total count
            List<ChargingSessionDTO> allSessions;
            int totalSessions;
            int totalPages;

            if ((startDate != null && !startDate.isEmpty()) || (endDate != null && !endDate.isEmpty())) {
                // Có filter date
                totalSessions = sessionDAO.getTotalSessionCountByDateRange(loginUser.getUserId(), startDate, endDate);
                totalPages = (int) Math.ceil((double) totalSessions / pageSize);

                // Đảm bảo page không vượt quá totalPages
                if (page > totalPages && totalPages > 0) {
                    page = totalPages;
                }

                allSessions = sessionDAO.getAllSessionsByUserAndDateRange(
                        loginUser.getUserId(), startDate, endDate, page, pageSize
                );

                request.setAttribute("isFiltered", true);
                request.setAttribute("startDate", startDate);
                request.setAttribute("endDate", endDate);
            } else {
                // Không có filter
                totalSessions = sessionDAO.getTotalSessionCount(loginUser.getUserId());
                totalPages = (int) Math.ceil((double) totalSessions / pageSize);

                if (page > totalPages && totalPages > 0) {
                    page = totalPages;
                }

                allSessions = sessionDAO.getAllSessionsByUser(loginUser.getUserId(), page, pageSize);
            }

            // Tính thống kê cho trang hiện tại
            double totalEnergyConsumed = 0;
            double totalAmountSpent = 0;

            for (ChargingSessionDTO session : allSessions) {
                totalEnergyConsumed += session.getEnergyDeliveredKWH();
                totalAmountSpent += session.getTotalCost();
            }

            // Set attributes
            request.setAttribute("allSessions", allSessions);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalSessions", totalSessions);
            request.setAttribute("totalEnergyConsumed", totalEnergyConsumed);
            request.setAttribute("totalAmountSpent", totalAmountSpent);

            System.out.println("[DEBUG] Page - ChargingSessionController.java:390" + page + "/" + totalPages + " - Found " + allSessions.size() + " sessions");
            System.out.println("[DEBUG] Total energy: - ChargingSessionController.java:391" + totalEnergyConsumed + " kWh, Total cost: " + totalAmountSpent);

            // Forward đến session-history.jsp
            request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/session-history.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("[ERROR] Error getting session history: - ChargingSessionController.java:397" + e.getMessage());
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
