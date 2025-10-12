package controllers;

import dao.UserDAO;
import dao.VehicleDAO; // Thêm import này
import dto.User;
import dto.Vehicle; // Thêm import này
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/UserAdminController")
public class UserAdminController extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private VehicleDAO vehicleDAO = new VehicleDAO(); // Thêm DAO của Vehicle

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
                    User detailedUser = userDAO.getUserById(userId); // Bạn cần có method này trong UserDAO
                    // Lấy danh sách xe của user đó
                    List<Vehicle> userVehicles = vehicleDAO.getVehiclesByUserId(userId);

                    // Gửi cả 2 object này tới JSP
                    request.setAttribute("detailedUser", detailedUser);
                    request.setAttribute("userVehicles", userVehicles);
                }
            }

            // Luôn forward về layout chính
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            if ("deleteUser".equalsIgnoreCase(action)) {
                String userId = request.getParameter("userId");
                if (userId != null) {
                    userDAO.deleteUserById(userId);
                }
            } else if ("updateUser".equalsIgnoreCase(action)) {
                String userId = request.getParameter("userId");
                String fullName = request.getParameter("fullName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                if (userId != null) {
                    userDAO.updateUser(userId, fullName, email, phone);
                }
            }
        } catch (Exception e) {
            log("Error in UserAdminController doPost: " + e.getMessage());
        }
        // Sau khi xử lý POST, redirect về trang danh sách để tránh submit lại form
        response.sendRedirect(request.getContextPath() + "/UserAdminController?action=manageUsers");
    }
}