package controllers;

import dao.ChargingSessionDAO;
import dao.SubscriptionDAO;
import dto.ChargingSessionDTO;
import dto.SubscriptionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "GetSubscriptionInfo", urlPatterns = {"/getSubscriptionInfo"})
public class GetSubscriptionInfo extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");
        
        if (loginUser == null) {
            response.setStatus(401);
            return;
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
            SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(loginUser.getUserId());

            if (activeSubscription != null) {
                double monthlyFreeKWH = activeSubscription.getMonthlyFreeKWH() != null 
                    ? activeSubscription.getMonthlyFreeKWH().doubleValue() : 0;
                double usedFreeKWH = activeSubscription.getUsedFreeKWH() != null 
                    ? activeSubscription.getUsedFreeKWH().doubleValue() : 0;
                
                // ✅ TÍNH REAL-TIME: Cộng thêm kWh của session đang active (giống GetActiveSessionInfo)
                ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
                List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
                
                double currentSessionEnergy = 0;
                if (activeSessions != null && !activeSessions.isEmpty()) {
                    currentSessionEnergy = activeSessions.get(0).getEnergyDeliveredKWH();
                    System.out.println("[GetSubscriptionInfo] Current session energy: " + currentSessionEnergy + " kWh");
                }
                
                // Tính real-time used kWh
                double realTimeUsedKWh = usedFreeKWH + currentSessionEnergy;
                double freeKWhRemaining = Math.max(0, monthlyFreeKWH - realTimeUsedKWh);
                double usagePercentage = monthlyFreeKWH > 0 ? (realTimeUsedKWh / monthlyFreeKWH * 100) : 0;

                System.out.println("[GetSubscriptionInfo] Monthly Free: " + monthlyFreeKWH);
                System.out.println("[GetSubscriptionInfo] Used (DB): " + usedFreeKWH);
                System.out.println("[GetSubscriptionInfo] Current Session: " + currentSessionEnergy);
                System.out.println("[GetSubscriptionInfo] Real-time Used: " + realTimeUsedKWh);
                System.out.println("[GetSubscriptionInfo] Remaining: " + freeKWhRemaining);

                out.print("{");
                out.print("\"planName\":\"" + activeSubscription.getPlanName() + "\",");
                out.print("\"monthlyFreeKWH\":" + monthlyFreeKWH + ",");
                out.print("\"usedFreeKWH\":" + realTimeUsedKWh + ","); // ✅ Dùng realTimeUsedKWh thay vì usedFreeKWH
                out.print("\"freeKWhRemaining\":" + freeKWhRemaining + ",");
                out.print("\"usagePercentage\":" + String.format("%.1f", usagePercentage) + ",");
                out.print("\"priceDiscountPercent\":" + activeSubscription.getPriceDiscountPercent() + ",");
                out.print("\"hasSubscription\":true");
                out.print("}");
            } else {
                out.print("{\"hasSubscription\":false}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"hasSubscription\":false,\"error\":\"" + e.getMessage() + "\"}");
        }
        
        out.flush();
    }
}