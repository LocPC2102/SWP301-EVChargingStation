package controllers;

import dao.ChargingSessionDAO;
import dao.SubscriptionDAO;
import dao.UserDAO;
import dao.VehicleDAO;
import dao.VehicleTemplateDAO;
import dto.SubscriptionDTO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import com.google.gson.Gson;
import dto.VehicleTemplate;

@WebServlet(name = "ViewProfileController", urlPatterns = {"/ViewProfileController"})
public class ViewProfileController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String action = request.getParameter("action");
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect("index.html");
                return;
            }
            String userId = loginUser.getUserId();

            UserDAO userDAO = new UserDAO();
            User updatedUser = userDAO.getUserById(userId);

            if (updatedUser != null) {
                // Cập nhật session với user data mới nhất
                session.setAttribute("user", updatedUser);
                loginUser = updatedUser;
                System.out.println("User data reloaded from database");
                System.out.println("   - CCCD Front: " + (updatedUser.getCccdFront() != null ? updatedUser.getCccdFront().length + " bytes" : "null"));
                System.out.println("   - CCCD Back: " + (updatedUser.getCccdBack() != null ? updatedUser.getCccdBack().length + " bytes" : "null"));
                System.out.println("   - Base64 Front: " + (updatedUser.getBase64CccdFront() != null ? updatedUser.getBase64CccdFront().length() + " chars" : "null"));
                System.out.println("   - Base64 Back: " + (updatedUser.getBase64CccdBack() != null ? updatedUser.getBase64CccdBack().length() + " chars" : "null"));
            }

            // Load subscription data
            SubscriptionDAO subDAO = new SubscriptionDAO();
            SubscriptionDTO subscription = subDAO.getActiveSubscriptionByUser(userId);

            System.out.println("[DEBUG] User: " + loginUser.getUserId());
            System.out.println("[DEBUG] Subscription: " + (subscription != null ? subscription.getPlanName() : "null"));
            System.out.println("[DEBUG] avatarUrl: " + loginUser.getAvatarUrl());

            session.setAttribute("activeSubscription", subscription);

            // Load vehicles
            VehicleDAO vehicleDAO = new VehicleDAO();
            List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(userId);
            request.setAttribute("vehicles", vehicles);

            // Kwh Consumed
            ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
            double totalKWh = sessionDAO.getTotalKWhByUser(userId);
            session.setAttribute("totalKWhConsumed", totalKWh);

            // Total Charged
            int totalChargingSession = sessionDAO.getTotalChargingSessionsByUserId(userId);
            session.setAttribute("totalChargingSession", totalChargingSession);

            // Total Charging Time
            String totalChargingTime = sessionDAO.getTotalChargingTimeByUser(userId);
            session.setAttribute("totalChargingTime", totalChargingTime);

            // Total Cost
            double totalCost = sessionDAO.getTotalChargingCost(userId);
            session.setAttribute("totalCost", totalCost);

            // Load Vehicle Templates for dropdowns
            VehicleTemplateDAO templateDAO = new VehicleTemplateDAO();
            List<String> brandList = templateDAO.getAllBrands();
            request.setAttribute("brandList", brandList);

            Map<String, List<String>> brandModelMap = new HashMap<>();
            for (String brand : brandList) {
                List<String> models = templateDAO.getModelsByBrand(brand);
                brandModelMap.put(brand, models);
            }
            request.setAttribute("brandModelMap", brandModelMap);

            Gson gson = new Gson();
            String brandModelJson = gson.toJson(brandModelMap);
            request.setAttribute("brandModelJson", brandModelJson);

            if ("getVehicleTemplate".equals(action)) {
            String brandName = request.getParameter("brandName");
            String modelName = request.getParameter("modelName");

            VehicleTemplate template = templateDAO.getTemplateByBrandAndModel(brandName, modelName);

            if (template != null) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");

                response.getWriter().write(gson.toJson(template));
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("{\"error\":\"Template not found\"}");
            }
            return;
        }

            // Forward to profile page
            request.setAttribute("activePage", "profile");
            request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Unable to load profile information: " + e.getMessage());
            request.setAttribute("activePage", "profile");
            request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        }
    }
}
