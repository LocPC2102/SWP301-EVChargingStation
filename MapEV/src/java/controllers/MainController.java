package controllers;

import dao.VehicleDAO;
import dao.StationDAO;
import dto.User;
import dto.Vehicle;
import dto.StationDTO;
import java.util.List;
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
            } // --- CÁC ACTION CÔNG KHAI (PUBLIC) ---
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
            } // --- CÁC ACTION CỦA USER ĐÃ ĐĂNG NHẬP (DRIVER) ---
            else if ("updateUserInfo".equalsIgnoreCase(action)
                    || "viewProfile".equalsIgnoreCase(action)
                    || "updateProfile".equalsIgnoreCase(action)
                    || "addVehicle".equalsIgnoreCase(action)
                    || "listVehicles".equalsIgnoreCase(action)
                    || "updateVehicle".equalsIgnoreCase(action)
                    || "deleteVehicle".equalsIgnoreCase(action)
                    || "manageVehicles".equalsIgnoreCase(action)
                    || "toggleVehicleDefault".equalsIgnoreCase(action)
                    || "updateAvt".equalsIgnoreCase(action)) {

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
                        // FIXED: Redirect to ViewProfileController to load all data
                        response.sendRedirect(request.getContextPath() + "/ViewProfileController");
                        isRedirected = true;
                    } else if (action.equalsIgnoreCase("updateAvt")) {
                        url = "UpdateAvtController";
                    }
                }
            } // --- CÁC ACTION CỦA ADMIN / STAFF (CẦN BẢO MẬT) ---
            else if ("showAddStaff".equalsIgnoreCase(action)
                    || "createStaff".equalsIgnoreCase(action)
                    || "manageStaff".equalsIgnoreCase(action)
                    || "manageUsers".equalsIgnoreCase(action)
                    || "showReportForm".equalsIgnoreCase(action)
                    || // STAFF
                    "submitIncident".equalsIgnoreCase(action)
                    || // STAFF
                    "listIncidents".equalsIgnoreCase(action)
                    || // ADMIN
                    "updateIncidentStatus".equalsIgnoreCase(action)
                    || // ADMIN
                    "deleteIncident".equalsIgnoreCase(action)
                    || "manageStations".equalsIgnoreCase(action)
                    ||// ADMIN
                    "manageSubscription".equalsIgnoreCase(action)
                    || "viewSettings".equalsIgnoreCase(action)) {

                // *** BỘ LỌC BẢO MẬT CHO ADMIN/STAFF ***
                HttpSession session = request.getSession(false);
                User loginUser = (session != null) ? (User) session.getAttribute("user") : null;

                if (loginUser == null) {
                    // 1. Chưa đăng nhập
                    log("SECURITY (Admin/Staff): User not logged in. Redirecting to login page.");
                    response.sendRedirect(LOGIN_PAGE);
                    isRedirected = true;
                } else {
                    // 2. Đã đăng nhập, kiểm tra vai trò
                    boolean isAdmin = "ADMIN".equalsIgnoreCase(loginUser.getRole());
                    boolean isStaff = "STAFF".equalsIgnoreCase(loginUser.getRole());

                    if (!isAdmin && !isStaff) {
                        // 3. Sai vai trò (ví dụ: DRIVER cố vào)
                        log("SECURITY (Admin/Staff): User '" + loginUser.getEmail() + "' with role '" + loginUser.getRole() + "' attempted unauthorized access to action '" + action + "'.");
                        response.sendRedirect(WELCOME_PAGE); // Đá về trang chủ của user
                        isRedirected = true;
                    } else {
                        // 4. Đã đăng nhập + Đúng vai trò -> Phân luồng

                        // --- KIỂM TRA QUYỀN ADMIN ---
                        if (("showAddStaff".equalsIgnoreCase(action)
                                || "createStaff".equalsIgnoreCase(action)
                                || "manageStaff".equalsIgnoreCase(action)
                                || "manageUsers".equalsIgnoreCase(action)
                                || "listIncidents".equalsIgnoreCase(action)
                                || "updateIncidentStatus".equalsIgnoreCase(action)
                                || "deleteIncident".equalsIgnoreCase(action)
                                || "manageStations".equalsIgnoreCase(action)
                                || "viewSettings".equalsIgnoreCase(action)) && !isAdmin) {

                            // Là STAFF nhưng cố vào trang ADMIN
                            log("SECURITY (Admin): Staff '" + loginUser.getEmail() + "' attempted ADMIN-ONLY action '" + action + "'.");
                            // Trả về trang chủ Staff (Giả sử là /staff-home.jsp)
                            response.sendRedirect(request.getContextPath() + "/staff-home.jsp");
                            isRedirected = true;

                            // --- KIỂM TRA QUYỀN STAFF ---
                        } else if (("showReportForm".equalsIgnoreCase(action)
                                || "submitIncident".equalsIgnoreCase(action)) && !isStaff) {

                            // Là ADMIN nhưng cố vào trang STAFF
                            log("SECURITY (Staff): Admin '" + loginUser.getEmail() + "' attempted STAFF-ONLY action '" + action + "'.");
                            // Trả về trang chủ Admin
                            response.sendRedirect(request.getContextPath() + "/MainController?action=listIncidents");
                            isRedirected = true;

                        } else {
                            // --- OK, TẤT CẢ CHECK ĐÃ QUA (Đúng vai trò) ---

                            // --- Xử lý ADMIN actions ---
                            if ("showAddStaff".equalsIgnoreCase(action)) {
                                // Load stations so the Add Staff form can populate the select
                                try {
                                    StationDAO stationDAO = new StationDAO();
                                    List<StationDTO> stations = stationDAO.getAllStations();
                                    request.setAttribute("stations", stations);
                                    System.out.println("[DEBUG] Loaded stations for AddStaff: " + (stations != null ? stations.size() : 0));
                                } catch (Exception ex) {
                                    System.err.println("Error loading stations for AddStaff: " + ex.getMessage());
                                    ex.printStackTrace();
                                }

                                request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
                                request.setAttribute("activePage", "addStaff");
                                url = "/evgrid-demo-admin/assets/admin-dashboard.jsp";
                            } else if ("createStaff".equalsIgnoreCase(action)) {
                                url = "AddStaffController";
                            } else if ("manageStaff".equalsIgnoreCase(action)) {
                                url = "/StaffController";
                            } else if ("manageUsers".equalsIgnoreCase(action)) {
                                url = "UserAdminController";
                            } else if ("listIncidents".equalsIgnoreCase(action)) {
                                url = "IncidentController";
                            } else if ("updateIncidentStatus".equalsIgnoreCase(action)) {
                                url = "IncidentController";
                            } else if ("deleteIncident".equalsIgnoreCase(action)) {
                                url = "IncidentController";
                            } else if ("manageStations".equalsIgnoreCase(action)) {
                                url = "/StationAdminController";
                            } else if ("viewSettings".equalsIgnoreCase(action)) {
                                request.setAttribute("view", "/evgrid-demo-admin/assets/setting.jsp");
                                request.setAttribute("activePage", "settings");
                                url = "/evgrid-demo-admin/assets/admin-dashboard.jsp";
                            } // --- Xử lý STAFF actions ---
                            else if ("showReportForm".equalsIgnoreCase(action)) {
                                // Kiểm tra xem có thông báo thành công không
                                String success = request.getParameter("success");
                                if ("true".equals(success)) {
                                    request.setAttribute("msg", "Report submitted successfully!     ");
                                }
                                url = "/evgrid-demo-staff/assets/staff-report-incidents.jsp";
                            } else if ("submitIncident".equalsIgnoreCase(action)) {
                                url = "IncidentController";
                            }
                        }
                    }
                }
            } // --------------------------------------------------------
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
