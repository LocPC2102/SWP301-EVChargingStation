package controllers;

import dao.ChargingSessionDAO;
import dto.ChargingSessionDTO;
import dto.User;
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
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");

        System.out.println("===== [DEBUG] ChargingSessionController.doPost START =====");
        System.out.println("Action: " + action);

        if (loginUser == null) {
            System.out.println("[DEBUG] User not logged in, redirect to login.jsp");
            response.sendRedirect("login.jsp");
            return;
        }

        System.out.println("[DEBUG] Logged-in UserId: " + loginUser.getUserId());

        if ("startQRSession".equals(action)) {
            // New action for QR-based session start
            String stationId = request.getParameter("stationId");
            String poleId = request.getParameter("poleId");
            String connectorId = request.getParameter("connectorId");

            System.out.println("[DEBUG] Starting QR-based charging session...");
            System.out.println("[DEBUG] StationId: " + stationId + ", PoleId: " + poleId + ", ConnectorId: " + connectorId);

            // SET CONTENT TYPE FOR JSON RESPONSE
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (stationId != null && poleId != null && connectorId != null) {
                boolean success = sessionDAO.startQRChargingSession(loginUser.getUserId(), stationId, poleId, connectorId);
                System.out.println("[DEBUG] startQRChargingSession returned: " + success);

                if (success) {
                    response.setContentType("application/json");
                    response.setCharacterEncoding("UTF-8");
                    System.out.println("{\"success\": true, \"message\": \"Charging session started successfully!\"}");
                    request.getRequestDispatcher("ViewChargingController").forward(request, response);
                } else {
                    response.setContentType("application/json");
                    response.setCharacterEncoding("UTF-8");
                    System.out.println("{\"success\": false, \"message\": \"Failed to start charging session. Please try again.\"}");
                    request.getRequestDispatcher("ViewChargingController").forward(request, response);
                }
            } else {
                System.out.println("[DEBUG] Missing QR parameters");
                response.getWriter().write("{\"success\": false, \"message\": \"Invalid QR code data.\"}");
            }

        } else if ("stopSession".equals(action)) {
            String sessionId = request.getParameter("sessionId");
            System.out.println("[DEBUG] Stopping sessionId: " + sessionId);
            System.out.println("sessionId received from form: " + sessionId);

            if (sessionId != null && !sessionId.isEmpty()) {
                boolean success = sessionDAO.stopChargingSession(sessionId);
                System.out.println("[DEBUG] stopChargingSession returned: " + success);
                request.getRequestDispatcher("ViewChargingController").forward(request, response);

            } else {
                System.out.println("[DEBUG] Invalid sessionId");
                request.getRequestDispatcher("ViewChargingController").forward(request, response);
            }
        }
    }
}
