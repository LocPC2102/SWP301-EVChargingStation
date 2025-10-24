package controllers;

import dao.SubscriptionPlanDAO;
import dao.SubscriptionDAO;
import dto.SubscriptionPlanDTO;
import dto.SubscriptionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewSubscriptionPlans")
public class ViewSubscriptionPlansController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Load all subscription plans
            SubscriptionPlanDAO planDAO = new SubscriptionPlanDAO();
            List<SubscriptionPlanDTO> plans = planDAO.getAllActivePlans();
            System.out.println("Total active plans: " + plans.size());
            
            // Check if user is logged in
            HttpSession session = request.getSession(false);
            User user = (session != null) ? (User) session.getAttribute("user") : null;
            
            if (user != null) {
                // User is logged in - load their active subscription
                SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
                SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(user.getUserId().toString());
                
                if (activeSubscription != null) {
                    // ✅ SET VÀO SESSION (không phải request)
                    session.setAttribute("activeSubscription", activeSubscription);
                    
                    System.out.println(">>> Active subscription found:");
                    System.out.println("    Plan Name: " + activeSubscription.getPlanName());
                    System.out.println("    End Date: " + activeSubscription.getEndDate());
                    System.out.println("    Monthly Fee: " + activeSubscription.getMonthlyFee());
                } else {
                    session.removeAttribute("activeSubscription");
                    System.out.println(">>> No active subscription found");
                }
            }
            
            request.setAttribute("plans", plans);
            
            request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/our-plans.jsp")
               .forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Error loading subscription plans: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/our-plans.jsp");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}