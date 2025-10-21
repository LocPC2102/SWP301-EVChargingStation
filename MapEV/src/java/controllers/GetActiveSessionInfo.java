package controllers;

import dao.ChargingSessionDAO;
import dto.ChargingSessionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "GetActiveSessionInfo", urlPatterns = {"/getActiveSessionInfo"})
public class GetActiveSessionInfo extends HttpServlet {

    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");
        if (loginUser == null) {
            System.out.println("[GetActiveSessionInfo] User not logged in");
            response.setStatus(401);
            return;
        }

        System.out.println("[GetActiveSessionInfo] Getting session info for user: " + loginUser.getUserId());

        List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
        ChargingSessionDTO activeSession = activeSessions.isEmpty() ? null : activeSessions.get(0);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        if (activeSession != null) {
            double soc = activeSession.getCurrentSOC();
            String timeRemaining = activeSession.getEstimatedTimeRemaining();
            String stationName = activeSession.getStationName();
            String sessionId = activeSession.getSessionId();
            double totalCost = activeSession.getTotalCost();
            
    System.out.println("[GetActiveSessionInfo] Returning SOC: " + soc + ", Time: " + timeRemaining + ", Cost: " + totalCost);

            out.print("{"
            + "\"sessionId\":\"" + sessionId + "\","
            + "\"SOC\":" + soc + ","
            + "\"estimatedTimeRemaining\":\"" + timeRemaining + "\","
            + "\"stationName\":\"" + stationName + "\","
            + "\"totalCost\":" + totalCost + "," // Trả về TotalCost
            + "\"hasActiveSession\":true"
            + "}");
        } else {
            System.out.println("[GetActiveSessionInfo] No active session");
              out.print("{"
            + "\"sessionId\":null,"
            + "\"SOC\":null,"
            + "\"estimatedTimeRemaining\":\"Not connected to the charging station\","
            + "\"stationName\":null,"
            + "\"totalCost\":0," // Nếu không có phiên sạc, TotalCost là 0
            + "\"hasActiveSession\":false"
            + "}");
        }
        out.flush();
    }
}
