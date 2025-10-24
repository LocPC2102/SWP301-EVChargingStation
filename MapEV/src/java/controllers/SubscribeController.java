package controllers;

import dao.SubscriptionDAO;
import dao.SubscriptionPlanDAO;
import dao.UserDAO;
import dto.SubscriptionDTO;
import dto.SubscriptionPlanDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


@WebServlet("/SubscribeController")
public class SubscribeController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }
        
        String planId = request.getParameter("planId");
        
        if (planId == null || planId.isEmpty()) {
            session.setAttribute("error", "Invalid plan selection.");
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
            return;
        }
        
        try {
            SubscriptionPlanDAO planDAO = new SubscriptionPlanDAO();
            SubscriptionPlanDTO selectedPlan = planDAO.getPlanById(planId);
            
            if (selectedPlan == null) {
                session.setAttribute("error", "Plan not found.");
                response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
                return;
            }
            
            // Load user's current subscription
            SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
            SubscriptionDTO currentSubscription = subscriptionDAO.getActiveSubscriptionByUser(user.getUserId().toString());
            
            // ✅ Load user wallet balance
            UserDAO userDAO = new UserDAO();
            double userBalance = userDAO.getWalletBalance(user.getUserId().toString());
            
            // Forward to confirmation page
            request.setAttribute("selectedPlan", selectedPlan);
            request.setAttribute("currentSubscription", currentSubscription);
            request.setAttribute("userBalance", userBalance);
            
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/subscription-confirm.jsp")
                   .forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Error loading subscription details: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }
        
        String planId = request.getParameter("planId");
        String action = request.getParameter("action");
        
        if (!"confirmSubscribe".equals(action)) {
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
            return;
        }
        
        try {
            SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
            String userId = user.getUserId().toString();
            
            // Upgrade/Subscribe to new plan (logic trừ tiền đã nằm trong method này)
            boolean success = subscriptionDAO.upgradeUserSubscription(userId, planId);
            
            if (success) {
                session.setAttribute("SUCCESS", "Successfully subscribed to new plan! Payment has been deducted from your wallet.");
                
                // Reload user's subscription
                SubscriptionDTO newSubscription = subscriptionDAO.getActiveSubscriptionByUser(userId);
                session.setAttribute("activeSubscription", newSubscription);
                
                // ✅ Reload user wallet balance
                UserDAO userDAO = new UserDAO();
                double newBalance = userDAO.getWalletBalance(userId);
                User updatedUser = (User) session.getAttribute("user");
                updatedUser.setWalletBalance(newBalance);
                session.setAttribute("user", updatedUser);
                
            } else {
                // ❌ KHÔNG ĐỦ TIỀN hoặc lỗi khác
                session.setAttribute("error", "Failed to subscribe. Insufficient wallet balance or invalid plan.");
            }
            
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Error processing subscription: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
        }
    }
}