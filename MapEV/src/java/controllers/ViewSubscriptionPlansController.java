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
            SubscriptionPlanDAO planDAO = new SubscriptionPlanDAO();
            List<SubscriptionPlanDTO> plans = planDAO.getAllActivePlans();

            request.setAttribute("plans", plans);

            // ✅ CHECK: Nếu user đã đăng nhập, kiểm tra xem đã từng dùng Free Plan chưa
            User user = (User) request.getSession().getAttribute("user");
            if (user != null) {
                SubscriptionDAO subDAO = new SubscriptionDAO();

                // Check nếu user có subscription history với Free Plan
                boolean hasUsedFreePlan = subDAO.hasUserUsedFreePlan(user.getUserId());

                request.getSession().setAttribute("hasUsedFreePlan", hasUsedFreePlan);

                System.out.println("[INFO] User " + user.getUserId() + " hasUsedFreePlan: " + hasUsedFreePlan);
            }

            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/our-plans.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            System.out.println("[ERROR] ViewSubscriptionPlans: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Failed to load subscription plans");
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/our-plans.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
