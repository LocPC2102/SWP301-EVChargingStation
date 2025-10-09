package controllers;

import dao.ChargingSessionDAO;
import dto.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ChargingSessionController", urlPatterns = {"/chargingSession"})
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

        if ("startRandomSession".equals(action)) {
            System.out.println("[DEBUG] Starting random charging session...");
            boolean success = sessionDAO.startRandomChargingSession(loginUser.getUserId());

            System.out.println("[DEBUG] startRandomChargingSession returned: " + success);
            if (success) {
                response.sendRedirect("evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp");
            } else {
                response.sendRedirect("dashboardDriver.jsp?error=Cannot start session");
            }

        } else if ("stopSession".equals(action)) {
            String sessionId = request.getParameter("sessionId");
            System.out.println("[DEBUG] Stopping sessionId: " + sessionId);

            if (sessionId != null && !sessionId.isEmpty()) {
                boolean success = sessionDAO.stopChargingSession(sessionId);
                System.out.println("[DEBUG] stopChargingSession returned: " + success);
                response.sendRedirect("evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp");
            } else {
                System.out.println("[DEBUG] Invalid sessionId");
                response.sendRedirect("dashboardDriver.jsp?error=Invalid session");
            }

        } else {
            System.out.println("[DEBUG] Unknown action, redirecting to dashboard");
            response.sendRedirect("dashboardDriver.jsp");
        }

        System.out.println("===== [DEBUG] ChargingSessionController.doPost END =====");
    }

}
