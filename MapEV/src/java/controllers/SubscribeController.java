package controllers;

import dao.SubscriptionDAO;
import dao.UserDAO;
import dto.SubscriptionDTO;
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
    
    /**
     * POST method - Xử lý subscription payment
     * (JavaScript trong our-plans.jsp đã check CCCD/verification trước khi submit form)
     */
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
            // ✅ DOUBLE CHECK CCCD VÀ VERIFICATION (Backend security - không tin tưởng client)
            if (user.getCccd() == null || user.getCccd().trim().isEmpty()) {
                System.out.println(">>> ❌ Backend check failed: User has no CCCD - SubscribeController.java:45");
                session.setAttribute("error", "Please update your CCCD before subscribing to a plan.");
                response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans?cccd_required=true");
                return;
            }
            
            if (!"ACTIVE".equalsIgnoreCase(user.getStatus())) {
                System.out.println(">>> ❌ Backend check failed: User status is - SubscribeController.java:52" + user.getStatus());
                session.setAttribute("error", "Your account is not verified yet. Please wait for admin approval.");
                response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans?not_verified=true");
                return;
            }
            
            SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
            String userId = user.getUserId().toString();
            
            System.out.println(">>> Processing subscription for user: - SubscribeController.java:61" + userId);
            System.out.println(">>> Plan ID: - SubscribeController.java:62" + planId);
            
            // Upgrade/Subscribe to new plan (logic trừ tiền và check balance đã có trong method này)
            boolean success = subscriptionDAO.upgradeUserSubscription(userId, planId);
            
            if (success) {
                System.out.println(">>> ✅ Subscription successful - SubscribeController.java:68");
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
                
                System.out.println(">>> New wallet balance: - SubscribeController.java:82" + newBalance);
                
            } else {
                System.err.println(">>> ❌ Subscription failed (insufficient balance or other error) - SubscribeController.java:85");
                session.setAttribute("error", "Failed to subscribe. Insufficient wallet balance or invalid plan.");
            }
            
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
            
        } catch (Exception e) {
            System.err.println(">>> ❌ Exception in SubscribeController: - SubscribeController.java:92" + e.getMessage());
            e.printStackTrace();
            session.setAttribute("error", "Error processing subscription: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/ViewSubscriptionPlans");
        }
    }
}