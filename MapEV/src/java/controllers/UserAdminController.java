package controllers;

import dao.AdminDAO; // Import AdminDAO
// import dao.UserDAO; // You might not need UserDAO here anymore for filtering/details
import dao.VehicleDAO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
// import java.util.Base64; // Keep if you use it elsewhere, otherwise remove
import java.util.List;

@WebServlet("/UserAdminController")
public class UserAdminController extends HttpServlet {

    // private UserDAO userDAO = new UserDAO(); // Remove or comment out if not needed
    private AdminDAO adminDAO = new AdminDAO(); // Use AdminDAO
    private VehicleDAO vehicleDAO = new VehicleDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "manageUsers";
        }

        String statusFilter = request.getParameter("statusFilter");
        String searchTerm = request.getParameter("searchTerm");
        if (statusFilter == null) statusFilter = "";
        if (searchTerm == null) searchTerm = "";

        try {
            // --- MODIFIED: Use adminDAO for filtering ---
            List<User> filteredUsers = adminDAO.getFilteredUsers(statusFilter, searchTerm);
            request.setAttribute("users", filteredUsers);
            // --- End MODIFIED ---

            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchTerm", searchTerm);

            if ("viewUserDetail".equalsIgnoreCase(action)) {
                String userId = request.getParameter("userId");
                if (userId != null && !userId.isEmpty()) {
                    // --- MODIFIED: Use adminDAO for getting details ---
                    User detailedUser = adminDAO.getUserById(userId); // Use AdminDAO here too
                    // --- End MODIFIED ---

                    List<Vehicle> userVehicles = vehicleDAO.getVehiclesByUserId(userId);

                    request.setAttribute("detailedUser", detailedUser);
                    request.setAttribute("userVehicles", userVehicles);

                    if (detailedUser != null) {
                        // Ensure adminDAO.getUserById fetches CccdFront/Back
                        boolean hasFront = (detailedUser.getCccdFront() != null && detailedUser.getCccdFront().length > 0);
                        boolean hasBack = (detailedUser.getCccdBack() != null && detailedUser.getCccdBack().length > 0);
                        request.setAttribute("hasCccdFront", hasFront);
                        request.setAttribute("hasCccdBack", hasBack);
                    }
                }
            }

            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error in UserAdminController doGet: " + e.getMessage(), e);
            request.setAttribute("error", "Error loading user data: " + e.getMessage());
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        System.out.println("UserAdminController POST - Action: " + action);

        String statusFilter = request.getParameter("statusFilter");
        String searchTerm = request.getParameter("searchTerm");
        if (statusFilter == null) statusFilter = "";
        if (searchTerm == null) searchTerm = "";

        try {
            boolean success = false;
            String successMessage = "";
            String errorMessage = "";

            // AdminDAO is already used for update/delete, no change needed here
            if ("updateUser".equals(action)) {
                String userId = request.getParameter("userId");
                String fullName = request.getParameter("fullName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String status = request.getParameter("status");

                success = adminDAO.updateUser(userId, fullName, email, phone, status);
                if (success) successMessage = "User updated successfully!";
                else errorMessage = "Failed to update user.";

            } else if ("deleteUser".equals(action)) {
                String userId = request.getParameter("userId");
                success = adminDAO.deleteUserByAdmin(userId);
                 if (success) successMessage = "User deleted successfully!";
                 else errorMessage = "Failed to delete user.";
            }

            // --- REFRESH AFTER POST using AdminDAO ---
            if (!successMessage.isEmpty()) request.setAttribute("SUCCESS", successMessage);
            if (!errorMessage.isEmpty()) request.setAttribute("error", errorMessage);

            // --- MODIFIED: Reload using adminDAO ---
            List<User> users = adminDAO.getFilteredUsers(statusFilter, searchTerm);
            request.setAttribute("users", users);
            // --- End MODIFIED ---

            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchTerm", searchTerm);

            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error processing request: " + e.getMessage());
            try {
                // --- MODIFIED: Fallback using adminDAO ---
                List<User> users = adminDAO.getFilteredUsers("", ""); // Fallback on error
                request.setAttribute("users", users);
                 // --- End MODIFIED ---
            } catch (Exception ex) {
                log("Error loading users after POST error: " + ex.getMessage());
            }
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);
        }
    }
}