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
import com.google.gson.Gson;
import com.google.gson.JsonObject;

@WebServlet(name = "GetActiveSessionInfo", urlPatterns = {"/getActiveSessionInfo"})
public class GetActiveSessionInfo extends HttpServlet {

    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
    private WalletDAO walletDAO = new WalletDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        if (loginUser == null) {
            System.out.println("[GetActiveSessionInfo] User not logged in");
            JsonObject errorJson = new JsonObject();
            errorJson.addProperty("hasActiveSession", false);
            errorJson.addProperty("sessionForceStop", false);
            errorJson.addProperty("error", "User not logged in");
            out.print(new Gson().toJson(errorJson));
            return;
        }

        System.out.println("[GetActiveSessionInfo] Getting session info for user: " + loginUser.getUserId());

        try {
            // ✅ LẤY ACTIVE SESSIONS TỪ DB
            List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
            ChargingSessionDTO activeSession = activeSessions.isEmpty() ? null : activeSessions.get(0);

            JsonObject jsonResponse = new JsonObject();

            if (activeSession != null) {
                // ✅ KIỂM TRA: Session có bị stop không?
                String currentStatus = sessionDAO.getSessionStatus(activeSession.getSessionId());

                System.out.println("[GetActiveSessionInfo] Session " + activeSession.getSessionId() + " status: " + currentStatus);

                // ✅ NẾU SESSION BỊ STOP → THÔNG BÁO CHO FRONTEND
                if ("Completed".equals(currentStatus) || "Stopped".equals(currentStatus)) {
                    System.out.println("[GetActiveSessionInfo] ⚠️ Session was force-stopped!");

                    jsonResponse.addProperty("hasActiveSession", false);
                    jsonResponse.addProperty("sessionForceStop", true);
                    jsonResponse.addProperty("sessionId", activeSession.getSessionId());
                    jsonResponse.addProperty("message", "Your charging session was stopped due to station maintenance");

                    out.print(new Gson().toJson(jsonResponse));
                    return;
                }

                // ✅ SESSION ĐANG HOẠT ĐỘNG BÌNH THƯỜNG
                double soc = activeSession.getCurrentSOC();
                String timeRemaining = activeSession.getEstimatedTimeRemaining();
                String stationName = activeSession.getStationName();
                String sessionId = activeSession.getSessionId();
                double totalCost = activeSession.getTotalCost();
                double walletBalance = walletDAO.getWalletBalance(loginUser.getUserId());
                double freeKWhRemaining = 0;

                // Get subscription info
                try {
                    SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
                    SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(loginUser.getUserId());

                    if (activeSubscription != null) {
                        double monthlyFreeKWH = activeSubscription.getMonthlyFreeKWH() != null
                                ? activeSubscription.getMonthlyFreeKWH().doubleValue() : 0;
                        double usedFreeKWH = activeSubscription.getUsedFreeKWH() != null
                                ? activeSubscription.getUsedFreeKWH().doubleValue() : 0;
                        double currentSessionEnergy = activeSession.getEnergyDeliveredKWH();
                        double realTimeUsedKWh = usedFreeKWH + currentSessionEnergy;
                        freeKWhRemaining = Math.max(0, monthlyFreeKWH - realTimeUsedKWh);
                    }
                } catch (Exception e) {
                    System.out.println("[WARN] Failed to get subscription: " + e.getMessage());
                }

                System.out.println("[GetActiveSessionInfo] ✓ Returning active session data: SOC=" + soc + ", Cost=" + totalCost);

                jsonResponse.addProperty("hasActiveSession", true);
                jsonResponse.addProperty("sessionForceStop", false);
                jsonResponse.addProperty("sessionId", sessionId);
                jsonResponse.addProperty("SOC", soc);
                jsonResponse.addProperty("estimatedTimeRemaining", timeRemaining);
                jsonResponse.addProperty("stationName", stationName);
                jsonResponse.addProperty("totalCost", totalCost);
                jsonResponse.addProperty("walletBalance", walletBalance);
                jsonResponse.addProperty("freeKWhRemaining", freeKWhRemaining);

            } else {
                // ✅ KHÔNG CÓ SESSION ACTIVE
                double walletBalance = loginUser.getWalletBalance();
                System.out.println("[GetActiveSessionInfo] No active session");

                jsonResponse.addProperty("hasActiveSession", false);
                jsonResponse.addProperty("sessionForceStop", false);
                jsonResponse.addProperty("SOC", (Number) null);
                jsonResponse.addProperty("estimatedTimeRemaining", "Not connected to the charging station");
                jsonResponse.addProperty("totalCost", 0);
                jsonResponse.addProperty("walletBalance", walletBalance);
            }

            out.print(new Gson().toJson(jsonResponse));

        } catch (Exception e) {
            System.out.println("[ERROR] GetActiveSessionInfo: " + e.getMessage());
            e.printStackTrace();

            JsonObject errorJson = new JsonObject();
            errorJson.addProperty("hasActiveSession", false);
            errorJson.addProperty("sessionForceStop", false);
            errorJson.addProperty("error", e.getMessage());
            out.print(new Gson().toJson(errorJson));
        }
    }
}
