package controllers;

import dao.AdminDAO;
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
import java.util.Base64; // Thêm import này
import java.util.List;

@WebServlet("/UserAdminController")
public class UserAdminController extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private VehicleDAO vehicleDAO = new VehicleDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "manageUsers"; // Mặc định là hiển thị danh sách
        }

        try {
            // Luôn tải danh sách tất cả user cho bảng nền
            List<User> allUsers = userDAO.getAllUsers();
            request.setAttribute("users", allUsers);

            // Xử lý khi người dùng click "Detail"
            if ("viewUserDetail".equalsIgnoreCase(action)) {
                String userId = request.getParameter("userId");
                if (userId != null && !userId.isEmpty()) {
                    // Lấy thông tin chi tiết của user được chọn
                    User detailedUser = userDAO.getUserById(userId);
                    // Lấy danh sách xe của user đó
                    List<Vehicle> userVehicles = vehicleDAO.getVehiclesByUserId(userId);

                    // Gửi cả 2 object này tới JSP
                    request.setAttribute("detailedUser", detailedUser);
                    request.setAttribute("userVehicles", userVehicles);

                    // --- PHẦN ĐÃ SỬA: XỬ LÝ ẢNH CCCD ---
                    if (detailedUser != null) {
                        // Chuyển đổi ảnh mặt trước (nếu có) sang Base64
                        if (detailedUser.getCccdFront() != null && detailedUser.getCccdFront().length > 0) {
                            String cccdFrontBase64 = Base64.getEncoder().encodeToString(detailedUser.getCccdFront());
                            request.setAttribute("cccdFrontBase64", cccdFrontBase64);
                        }
                        // Chuyển đổi ảnh mặt sau (nếu có) sang Base64
                        if (detailedUser.getCccdBack() != null && detailedUser.getCccdBack().length > 0) {
                            String cccdBackBase64 = Base64.getEncoder().encodeToString(detailedUser.getCccdBack());
                            request.setAttribute("cccdBackBase64", cccdBackBase64);
                        }
                    }
                    // --- KẾT THÚC PHẦN SỬA ---
                }
            }

            // Luôn forward về layout chính
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error in UserAdminController doGet: " + e.getMessage());
            throw new ServletException(e);
        }
    }

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String action = request.getParameter("action");
    System.out.println("UserAdminController POST - Action: " + action);

    try {
        if ("updateUser".equals(action)) {
            String userId = request.getParameter("userId");
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String status = request.getParameter("status");

            System.out.println("Updating user: " + userId + " with status: " + status);

            AdminDAO adminDAO = new AdminDAO();
            boolean success = adminDAO.updateUser(userId, fullName, email, phone, status);

            if (success) {
                System.out.println("User status updated successfully");
                request.setAttribute("SUCCESS", "User status updated successfully!");
            } else {
                System.out.println("Failed to update user status");
                request.setAttribute("error", "Failed to update user status.");
            }

            // SỬA: Load lại users và forward về đúng view
            UserDAO userDAO = new UserDAO();
            List<User> users = userDAO.getAllUsers();
            request.setAttribute("users", users);
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");  // ← SỬA ĐÂY
            request.setAttribute("activePage", "users");  // ← SỬA ĐÂY

            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);
            return;

        } else if ("deleteUser".equals(action)) {
            String userId = request.getParameter("userId");
            
            AdminDAO adminDAO = new AdminDAO();
            boolean success = adminDAO.deleteUserByAdmin(userId);
            
            if (success) {
                request.setAttribute("SUCCESS", "User deleted successfully!");
            } else {
                request.setAttribute("error", "Failed to delete user.");
            }
            
            // Load lại users
            UserDAO userDAO = new UserDAO();
            List<User> users = userDAO.getAllUsers();
            request.setAttribute("users", users);
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");

            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);
            return;
        }

    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Error: " + e.getMessage());

        // Load users cho error case
        try {
            UserDAO userDAO = new UserDAO();
            List<User> users = userDAO.getAllUsers();
            request.setAttribute("users", users);
        } catch (Exception ex) {
            // Ignore
        }
        
        request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
        request.setAttribute("activePage", "users");
        request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                .forward(request, response);
    }
}
}
