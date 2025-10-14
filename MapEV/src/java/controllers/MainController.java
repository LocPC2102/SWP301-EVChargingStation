package controllers;

import dao.VehicleDAO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class MainController extends HttpServlet {

    private static final String WELCOME_PAGE = "/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp";
    private static final String MAP_PAGE = "map.jsp";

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
        String url = WELCOME_PAGE; // mặc định

        try {
            String action = request.getParameter("action");
            if ("findStation".equals(action)) {
                url = MAP_PAGE;   // chuyển đến map.jsp
            } else if ("updateUserInfo".equalsIgnoreCase(action)) {
                url = "UpdateController";
            }else if ("viewProfile".equalsIgnoreCase(action)) {
                url = "ViewProfileController";
            } else if ("updateProfile".equalsIgnoreCase(action)) {
                url = "UpdateController"; // Sử dụng UpdateController có sẵn 
            } // -------------- Vehicles related actions ---------------
            else if ("addVehicle".equalsIgnoreCase(action)) {
                url = "VehicleController";
            } else if ("listVehicles".equalsIgnoreCase(action)) {
                url = "VehicleController";
            } else if ("updateVehicle".equalsIgnoreCase(action)) {
                url = "VehicleController";
            } else if ("deleteVehicle".equalsIgnoreCase(action)) {
                url = "VehicleController";
            } else if ("manageVehicles".equalsIgnoreCase(action)) {
                // Load danh sách xe cho người dùng hiện tại
                HttpSession session = request.getSession();
                User loginUser = (User) session.getAttribute("user");
                if (loginUser == null) {
                    response.sendRedirect("index.html");
                    return;
                }
                String userId = loginUser.getUserId();
                VehicleDAO dao = new VehicleDAO();
                List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                request.setAttribute("vehicles", vehicles);
                url = "/evgrid-demo.pbminfotech.com/html-demo/profile.jsp";
            } else if ("toggleVehicleDefault".equalsIgnoreCase(action)) {
                url = "VehicleController";
            } else if ("logout".equalsIgnoreCase(action)) {
                url = "LogoutController";
            } else if ("login".equalsIgnoreCase(action)) {
                url = "LoginServlet";
            } else if ("register".equalsIgnoreCase(action)) {
                url = "RegisterServlet";
            } else if ("forgotPassword".equalsIgnoreCase(action)) {
                url = "ForgotPasswordServlet";
            } else if (action.equalsIgnoreCase("updateAvt")) {
                url = "UpdateAvtController";
            } else if ("showAddStaff".equalsIgnoreCase(action)) {
                request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
                request.setAttribute("activePage", "addStaff"); // Dùng activePage mới
                url = "/evgrid-demo-admin/assets/admin-dashboard.jsp";
            } else if ("createStaff".equalsIgnoreCase(action)) {
                // forward request đến AddStaffController (là servlet)
                url = "AddStaffController";
            } else if ("manageStaff".equalsIgnoreCase(action)) {
                url = "StaffController"; // StaffController sẽ xử lý và forward đến dashboard
            } else if ("manageUsers".equalsIgnoreCase(action)) {
                url = "UserAdminController"; // UserAdminController sẽ xử lý
            } // -------------- INCIDENTS related actions ---------------
            else if ("showReportForm".equalsIgnoreCase(action)) {
                // Hiển thị form báo cáo sự cố cho staff
                url = "/evgrid-demo-staff/assets/staff.jsp";
            } else if ("submitIncident".equalsIgnoreCase(action)) {
                // gửi tới IncidentController để xử lý POST
                url = "IncidentController";
            } else if ("listIncidents".equalsIgnoreCase(action)) {
                // Admin muốn xem list -> gọi IncidentController (GET)
                url = "IncidentController";
            } else if ("updateIncidentStatus".equalsIgnoreCase(action)) {
                // Admin submit cập nhật trạng thái -> IncidentController xử lý POST
                url = "IncidentController";
            }
            // --------------------------------------------------------
        } catch (Exception e) {
            log("Error at MainController: " + e.toString());
        } finally {
            if (!"index.html".equals(url)) {  // Tránh forward nếu redirect login
                request.getRequestDispatcher(url).forward(request, response);
            }
        }
    }
}
