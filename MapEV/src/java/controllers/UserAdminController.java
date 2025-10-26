package controllers;

import dao.AdminDAO;
import dao.SubscriptionDAO;
import dao.UserDAO; 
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
import java.util.List;
import java.util.Map; // Cần để lấy Statistics

@WebServlet("/UserAdminController")
public class UserAdminController extends HttpServlet {

    private UserDAO userDAO = new UserDAO(); // Dùng cho statistics
    private AdminDAO adminDAO = new AdminDAO(); // Dùng cho data chính
    private VehicleDAO vehicleDAO = new VehicleDAO();
    private SubscriptionDAO subscriptionDAO = new SubscriptionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "manageUsers";
        }

        // --- ĐỌC CÁC THAM SỐ FILTER MỚI ---
        String statusFilter = request.getParameter("statusFilter");
        String searchName = request.getParameter("searchName");
        String searchEmail = request.getParameter("searchEmail");
        String searchPhone = request.getParameter("searchPhone");

        // Đảm bảo giá trị không bị null
        if (statusFilter == null) statusFilter = "";
        if (searchName == null) searchName = "";
        if (searchEmail == null) searchEmail = "";
        if (searchPhone == null) searchPhone = "";
        // --- KẾT THÚC ĐỌC THAM SỐ ---

        try {
            // --- MODIFIED: Gọi hàm DAO mới với các tham số chi tiết ---
            List<User> filteredUsers = adminDAO.getFilteredUsers(statusFilter, searchName, searchEmail, searchPhone);
            request.setAttribute("users", filteredUsers);
            // --- End MODIFIED ---

            // --- GỬI TRẢ LẠI TẤT CẢ FILTER VỀ JSP ---
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentSearchEmail", searchEmail);
            request.setAttribute("currentSearchPhone", searchPhone);
            // --- KẾT THÚC GỬI TRẢ ---

            // --- LẤY THỐNG KÊ (Giữ nguyên) ---
            try {
                Map<String, Integer> stats = userDAO.getUserStatistics();
                request.setAttribute("totalDrivers", stats.get("totalDrivers"));
                request.setAttribute("pendingDrivers", stats.get("pendingDrivers"));
                request.setAttribute("activeDrivers", stats.get("activeDrivers"));
                request.setAttribute("todaySignups", stats.get("todaySignups"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê user: " + e.getMessage(), e);
                request.setAttribute("totalDrivers", 0);
                request.setAttribute("pendingDrivers", 0);
                request.setAttribute("activeDrivers", 0);
                request.setAttribute("todaySignups", 0);
            }
            // --- KẾT THÚC LẤY THỐNG KÊ ---

            if ("viewUserDetail".equalsIgnoreCase(action)) {
                String userId = request.getParameter("userId");
                if (userId != null && !userId.isEmpty()) {
                    User detailedUser = adminDAO.getUserById(userId); 
                    List<Vehicle> userVehicles = vehicleDAO.getVehiclesByUserId(userId);

                    request.setAttribute("detailedUser", detailedUser);
                    request.setAttribute("userVehicles", userVehicles);

                    if (detailedUser != null) {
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

        // --- ĐỌC LẠI FILTER KHI POST ---
        String statusFilter = request.getParameter("statusFilter");
        String searchName = request.getParameter("searchName");
        String searchEmail = request.getParameter("searchEmail");
        String searchPhone = request.getParameter("searchPhone");
        if (statusFilter == null) statusFilter = "";
        if (searchName == null) searchName = "";
        if (searchEmail == null) searchEmail = "";
        if (searchPhone == null) searchPhone = "";
        // --- KẾT THÚC ĐỌC FILTER ---

        try {
            boolean success = false;
            String successMessage = "";
            String errorMessage = "";

            if ("updateUser".equals(action)) {
                String userId = request.getParameter("userId");
                String fullName = request.getParameter("fullName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String oldStatus = request.getParameter("oldStatus"); 
                String newStatus = request.getParameter("status");    

                System.out.println(" Updating user: " + userId);
                System.out.println("   Old Status: " + oldStatus);
                System.out.println("   New Status: " + newStatus);

                success = adminDAO.updateUser(userId, fullName, email, phone, newStatus);

                if (success) {
                    successMessage = "User updated successfully!";

                    if ("PENDING".equalsIgnoreCase(oldStatus) && "ACTIVE".equalsIgnoreCase(newStatus)) {
                        System.out.println("User verified! Assigning Free Plan...");

                        try {
                            boolean planAssigned = subscriptionDAO.assignFreePlanToUser(userId);
                            if (planAssigned) {
                                successMessage += " Free Plan has been assigned to this user.";
                                System.out.println("Free Plan assigned successfully!");
                            } else {
                                System.out.println("Free Plan assignment failed or user already has a plan.");
                            }
                        } catch (Exception e) {
                            System.err.println("Error assigning Free Plan: " + e.getMessage());
                            e.printStackTrace();
                        }
                    }
                } else {
                    errorMessage = "Failed to update user.";
                }
            } else if ("deleteUser".equals(action)) {
                String userId = request.getParameter("userId");
                success = adminDAO.deleteUserByAdmin(userId);
                 if (success) successMessage = "User deleted successfully!";
                 else errorMessage = "Failed to delete user.";
            }

            if (!successMessage.isEmpty()) request.setAttribute("SUCCESS", successMessage);
            if (!errorMessage.isEmpty()) request.setAttribute("error", errorMessage);

            // --- MODIFIED: Tải lại danh sách dùng hàm DAO mới ---
            List<User> users = adminDAO.getFilteredUsers(statusFilter, searchName, searchEmail, searchPhone);
            request.setAttribute("users", users);
            // --- End MODIFIED ---

            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentSearchEmail", searchEmail);
            request.setAttribute("currentSearchPhone", searchPhone);
            try {
                Map<String, Integer> stats = userDAO.getUserStatistics();
                request.setAttribute("totalDrivers", stats.get("totalDrivers"));
                request.setAttribute("pendingDrivers", stats.get("pendingDrivers"));
                request.setAttribute("activeDrivers", stats.get("activeDrivers"));
                request.setAttribute("todaySignups", stats.get("todaySignups"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê user: " + e.getMessage(), e);
                request.setAttribute("totalDrivers", 0);
                request.setAttribute("pendingDrivers", 0);
                request.setAttribute("activeDrivers", 0);
                request.setAttribute("todaySignups", 0);
            }
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error processing request: " + e.getMessage());
            try {
                List<User> users = adminDAO.getFilteredUsers("", "", "", ""); // Fallback
                request.setAttribute("users", users);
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