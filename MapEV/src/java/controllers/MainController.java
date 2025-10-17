package controllers;

import dao.VehicleDAO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

// Không cần @WebServlet vì nó được gọi từ web.xml hoặc là một controller trung tâm
public class MainController extends HttpServlet {

    private static final String WELCOME_PAGE = "/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp";
    // Giả sử index.html là trang login
    private static final String LOGIN_PAGE = "index.html"; 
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
        String action = request.getParameter("action");
        
        // Biến kiểm soát việc forward, tránh lỗi khi đã dùng sendRedirect
        boolean isRedirected = false; 

        try {
            if (action == null) {
                // Nếu không có action, về trang chủ
                url = WELCOME_PAGE;
            } 
            // --- CÁC ACTION CÔNG KHAI (PUBLIC) ---
            else if ("findStation".equals(action)) {
                url = MAP_PAGE;
            } else if ("login".equalsIgnoreCase(action)) {
                url = "LoginServlet";
            } else if ("register".equalsIgnoreCase(action)) {
                url = "RegisterServlet";
            } else if ("forgotPassword".equalsIgnoreCase(action)) {
                url = "ForgotPasswordServlet";
            } else if ("logout".equalsIgnoreCase(action)) {
                url = "LogoutController";
            } 
            
            // --- CÁC ACTION CỦA USER ĐÃ ĐĂNG NHẬP (DRIVER) ---
            else if ("updateUserInfo".equalsIgnoreCase(action) ||
                     "viewProfile".equalsIgnoreCase(action) ||
                     "updateProfile".equalsIgnoreCase(action) ||
                     "addVehicle".equalsIgnoreCase(action) ||
                     "listVehicles".equalsIgnoreCase(action) ||
                     "updateVehicle".equalsIgnoreCase(action) ||
                     "deleteVehicle".equalsIgnoreCase(action) ||
                     "manageVehicles".equalsIgnoreCase(action) ||
                     "toggleVehicleDefault".equalsIgnoreCase(action) ||
                     "updateAvt".equalsIgnoreCase(action)) {

                // **KIỂM TRA ĐĂNG NHẬP CỦA USER**
                HttpSession session = request.getSession(false);
                User loginUser = (session != null) ? (User) session.getAttribute("user") : null;

                if (loginUser == null) {
                    log("SECURITY: User not logged in. Redirecting to login page.");
                    response.sendRedirect(LOGIN_PAGE);
                    isRedirected = true;
                } else {
                    // Đã đăng nhập, điều hướng đến controller tương ứng
                    if ("updateUserInfo".equalsIgnoreCase(action)) {
                        url = "UpdateController";
                    } else if ("viewProfile".equalsIgnoreCase(action)) {
                        url = "ViewProfileController";
                    } else if ("updateProfile".equalsIgnoreCase(action)) {
                        url = "UpdateController";
                    } else if ("addVehicle".equalsIgnoreCase(action)) {
                        url = "VehicleController";
                    } else if ("listVehicles".equalsIgnoreCase(action)) {
                        url = "VehicleController";
                    } else if ("updateVehicle".equalsIgnoreCase(action)) {
                        url = "VehicleController";
                    } else if ("deleteVehicle".equalsIgnoreCase(action)) {
                        url = "VehicleController";
                    } else if ("manageVehicles".equalsIgnoreCase(action)) {
                        // Load danh sách xe cho người dùng hiện tại
                        String userId = loginUser.getUserId();
                        VehicleDAO dao = new VehicleDAO();
                        List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                        request.setAttribute("vehicles", vehicles);
                        url = "/evgrid-demo.pbminfotech.com/html-demo/profile.jsp";
                    } else if ("toggleVehicleDefault".equalsIgnoreCase(action)) {
                        url = "VehicleController";
                    } else if (action.equalsIgnoreCase("updateAvt")) {
                        url = "UpdateAvtController";
                    }
                }
            } 
            
            // --- CÁC ACTION CỦA ADMIN / STAFF (CẦN BẢO MẬT) ---
            else if ("showAddStaff".equalsIgnoreCase(action) ||
                     "createStaff".equalsIgnoreCase(action) ||
                     "manageStaff".equalsIgnoreCase(action) ||
                     "manageUsers".equalsIgnoreCase(action) ||
                     "showReportForm".equalsIgnoreCase(action) ||
                     "submitIncident".equalsIgnoreCase(action) ||
                     "listIncidents".equalsIgnoreCase(action) ||
                     "updateIncidentStatus".equalsIgnoreCase(action) ||
                     "viewSettings".equalsIgnoreCase(action)) {

                // *** BỘ LỌC BẢO MẬT CHO ADMIN/STAFF ***
                HttpSession session = request.getSession(false);
                User loginUser = (session != null) ? (User) session.getAttribute("user") : null;

                if (loginUser == null) {
                    // 1. Chưa đăng nhập
                    log("SECURITY (Admin): User not logged in. Redirecting to login page.");
                    response.sendRedirect(LOGIN_PAGE);
                    isRedirected = true;
                } else {
                    // 2. Đã đăng nhập, kiểm tra vai trò
                    boolean isAdmin = "ADMIN".equalsIgnoreCase(loginUser.getRole());
                    boolean isStaff = "STAFF".equalsIgnoreCase(loginUser.getRole());

                    if (!isAdmin && !isStaff) {
                        // 3. Sai vai trò (ví dụ: DRIVER cố vào)
                        log("SECURITY (Admin): User '" + loginUser.getEmail() + "' with role '" + loginUser.getRole() + "' attempted unauthorized access to action '" + action + "'.");
                        response.sendRedirect(WELCOME_PAGE); // Đá về trang chủ của user
                        isRedirected = true;
                    } else {
                        // 4. Đã đăng nhập + Đúng vai trò -> Phân luồng
                        
                        // Kiểm tra chi tiết hơn: Chỉ ADMIN được quản lý staff/users/settings
                        if (("showAddStaff".equalsIgnoreCase(action) ||
                             "createStaff".equalsIgnoreCase(action) ||
                             "manageStaff".equalsIgnoreCase(action) ||
                             "manageUsers".equalsIgnoreCase(action) ||
                             "viewSettings".equalsIgnoreCase(action)) && !isAdmin) {
                            
                            log("SECURITY (Admin): Staff '" + loginUser.getEmail() + "' attempted ADMIN-ONLY action '" + action + "'.");
                            response.sendRedirect(WELCOME_PAGE); // Hoặc trang chủ staff
                            isRedirected = true;
                        
                        // Kiểm tra chi tiết hơn: Chỉ STAFF được báo cáo (ví dụ)
                        } else if (("showReportForm".equalsIgnoreCase(action) ||
                                    "submitIncident".equalsIgnoreCase(action)) && !isStaff) {
                            
                            log("SECURITY (Staff): Admin '" + loginUser.getEmail() + "' attempted STAFF-ONLY action '" + action + "'.");
                            response.sendRedirect(WELCOME_PAGE); // Hoặc trang chủ admin
                            isRedirected = true;
                        
                        } else {
                            // --- OK, TẤT CẢ CHECK ĐÃ QUA ---
                            // Điều hướng bình thường
                            if ("showAddStaff".equalsIgnoreCase(action)) {
                                request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
                                request.setAttribute("activePage", "addStaff");
                                url = "/evgrid-demo-admin/assets/admin-dashboard.jsp";
                            } else if ("createStaff".equalsIgnoreCase(action)) {
                                url = "AddStaffController";
                            } else if ("manageStaff".equalsIgnoreCase(action)) {
                                url = "StaffController";
                            } else if ("manageUsers".equalsIgnoreCase(action)) {
                                url = "UserAdminController";
                            } else if ("showReportForm".equalsIgnoreCase(action)) {
                                url = "/evgrid-demo-staff/assets/staff.jsp";
                            } else if ("submitIncident".equalsIgnoreCase(action)) {
                                url = "IncidentController";
                            } else if ("listIncidents".equalsIgnoreCase(action)) {
                                // Cả Admin và Staff đều có thể xem list
                                url = "IncidentController";
                            } else if ("updateIncidentStatus".equalsIgnoreCase(action)) {
                                // Cả Admin và Staff đều có thể update
                                url = "IncidentController";
                            } else if ("viewSettings".equalsIgnoreCase(action)) {
                                request.setAttribute("view", "/evgrid-demo-admin/assets/setting.jsp");
                                request.setAttribute("activePage", "settings");
                                url = "/evgrid-demo-admin/assets/admin-dashboard.jsp";
                            }
                        }
                    }
                }
            }
            // --------------------------------------------------------
            else {
                // Action lạ, không xác định
                log("WARN: Unknown action '" + action + "'. Redirecting to welcome page.");
                url = WELCOME_PAGE;
            }
            
        } catch (Exception e) {
            log("Error at MainController: " + e.toString(), e); // Log cả stack trace
        } finally {
            // Chỉ forward nếu chúng ta CHƯA sendRedirect
            if (!isRedirected) { 
                request.getRequestDispatcher(url).forward(request, response);
            }
        }
    }
}