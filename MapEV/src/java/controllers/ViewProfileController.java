package controllers;

import dao.ChargingSessionDAO;
import dao.SubscriptionDAO;
import dao.UserDAO;
import dao.VehicleDAO;
import dto.SubscriptionDTO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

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
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect("index.html");
                return;
            }
            String userId = loginUser.getUserId();

            // Load subscription data
            SubscriptionDAO subDAO = new SubscriptionDAO();
            SubscriptionDTO subscription = subDAO.getActiveB2CSubscriptionByUser(userId);

            System.out.println("[DEBUG] ProfileController - User: " + loginUser.getUserId());
            System.out.println("[DEBUG] ProfileController - Subscription: " + (subscription != null ? subscription.getPlanName() : "null"));
            System.out.println("DEBUG avatarUrl: " + loginUser.getAvatarUrl());

            session.setAttribute("subscription", subscription);

            // Load vehicles
            VehicleDAO vehicleDAO = new VehicleDAO();
            List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(userId);
            request.setAttribute("vehicles", vehicles);
//            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);

            // Kwh Consumed
            ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
            double totalKWh = sessionDAO.getTotalKWhByUser(userId); // Tính tổng EnergyDeliveredKWH của các session Completed
            session.setAttribute("totalKWhConsumed", totalKWh);

            // Total Charged
            int totalChargingSession = sessionDAO.getTotalChargingSessionsByUserId(userId);
            session.setAttribute("totalChargingSession", totalChargingSession);

            // Total Charging Time
            String totalChargingTime = sessionDAO.getTotalChargingTimeByUser(userId);
            session.setAttribute("totalChargingTime", totalChargingTime);

            // Forward tới profile page
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải thông tin profile: " + e.getMessage());
            request.getRequestDispatcher(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        }
    }
}
