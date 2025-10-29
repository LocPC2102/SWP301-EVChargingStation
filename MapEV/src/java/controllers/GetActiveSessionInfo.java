package controllers;

import dao.ChargingSessionDAO;
import dao.SubscriptionDAO;
import dto.ChargingSessionDTO;
import dao.WalletDAO;
import dto.SubscriptionDTO;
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
    private WalletDAO walletDAO = new WalletDAO();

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
            double walletBalance = walletDAO.getWalletBalance(loginUser.getUserId());
            double freeKWhRemaining = 0;

            try {
                SubscriptionDAO subscriptionDAO = new dao.SubscriptionDAO();
                SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(loginUser.getUserId());

                if (activeSubscription != null) {
                    double monthlyFreeKWH = activeSubscription.getMonthlyFreeKWH() != null
                            ? activeSubscription.getMonthlyFreeKWH().doubleValue() : 0;
                    double usedFreeKWH = activeSubscription.getUsedFreeKWH() != null
                            ? activeSubscription.getUsedFreeKWH().doubleValue() : 0;

                    double currentSessionEnergy = activeSession.getEnergyDeliveredKWH();
                    double realTimeUsedKWh = usedFreeKWH + currentSessionEnergy;

                    freeKWhRemaining = Math.max(0, monthlyFreeKWH - realTimeUsedKWh);

                    System.out.println("[GetActiveSessionInfo] Monthly Free kWh: " + monthlyFreeKWH);
                    System.out.println("[GetActiveSessionInfo] Used Free kWh (DB): " + usedFreeKWH);
                    System.out.println("[GetActiveSessionInfo] Current Session Energy: " + currentSessionEnergy);
                    System.out.println("[GetActiveSessionInfo] Real-time Free kWh remaining: " + freeKWhRemaining);
                }
            } catch (Exception e) {
                System.out.println("[WARN] Failed to get subscription info: " + e.getMessage());
            }

            System.out.println("[GetActiveSessionInfo] Wallet balance from DB: " + walletBalance);

            System.out.println("[GetActiveSessionInfo] Returning SOC: " + soc + ", Time: " + timeRemaining + ", Cost: " + totalCost);

            out.print("{"
                    + "\"sessionId\":\"" + sessionId + "\","
                    + "\"SOC\":" + soc + ","
                    + "\"estimatedTimeRemaining\":\"" + timeRemaining + "\","
                    + "\"stationName\":\"" + stationName + "\","
                    + "\"totalCost\":" + totalCost + "," // Trả về TotalCost
                    + "\"walletBalance\":" + walletBalance + ","
                    + "\"freeKWhRemaining\":" + freeKWhRemaining + ","
                    + "\"hasActiveSession\":true"
                    + "}");
        } else {
            double walletBalance = loginUser.getWalletBalance();
            System.out.println("[GetActiveSessionInfo] No active session");
            out.print("{"
                    + "\"sessionId\":null,"
                    + "\"SOC\":null,"
                    + "\"estimatedTimeRemaining\":\"Not connected to the charging station\","
                    + "\"stationName\":null,"
                    + "\"totalCost\":0," // Nếu không có phiên sạc, TotalCost là 0
                    + "\"walletBalance\":" + walletBalance + ","
                    + "\"freeKWhRemaining\":0,"
                    + "\"hasActiveSession\":false"
                    + "}");
        }
        out.flush();
    }
}
