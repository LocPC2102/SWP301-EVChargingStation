package controllers;

import dao.UserDAO;
import dao.StationDAO; // <-- THÊM IMPORT
import dto.User;
import dto.StationDTO;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/AddStaffController")
public class AddStaffController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private boolean isNullOrBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Load stations and forward to add-staff view so admin can pick a station from a select
        try {
            StationDAO stationDAO = new StationDAO();
            List<StationDTO> stations = stationDAO.getAllStations();
            request.setAttribute("stations", stations);
            request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
            request.setAttribute("activePage", "addStaff");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            log("Error loading stations for add staff: " + e.getMessage(), e);
            response.sendRedirect(request.getContextPath() + "/MainController?action=showAddStaff");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String forwardUrlOnError = "/evgrid-demo-admin/assets/admin-dashboard.jsp";

        // Lấy dữ liệu thô từ form
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
    // New: get stationId from select. If not present, fallback to stationName (legacy)
    String stationId = request.getParameter("stationId");
    String stationName = request.getParameter("stationName"); // legacy fallback
        String notes = request.getParameter("notes");
        try {
            if (isNullOrBlank(fullName) || isNullOrBlank(email) || isNullOrBlank(phone) || isNullOrBlank(password)) {
                throw new Exception("Vui lòng điền đầy đủ thông tin bắt buộc.");
            }

            UserDAO userDAO = new UserDAO();
            if (userDAO.emailExists(email.trim())) {
                throw new Exception("Email này đã được sử dụng.");
            }

            // =========== LOGIC TRA CỨU ID ============
            // If stationId provided from select, use it. Otherwise, fall back to lookup by typed name.
            if (isNullOrBlank(stationId) && !isNullOrBlank(stationName)) {
                StationDAO stationDAO = new StationDAO();
                stationId = stationDAO.getStationIdByName(stationName.trim());
                if (stationId == null) {
                    throw new Exception("Lỗi: Tên trạm '" + stationName + "' không tìm thấy. Vui lòng kiểm tra lại chính tả.");
                }
            }
            // If still null or blank, it's acceptable (staff has no assigned station)
            // ========================================

            User newUser = new User();
            newUser.setFullName(fullName.trim());
            newUser.setEmail(email.trim());
            newUser.setPhoneNumber(phone.trim());
            newUser.setPasswordHash(password); // UserDAO sẽ hash mật khẩu này

            // Gọi createStaff với stationId (UUID) đã tra cứu (hoặc null)
            String createdUserId = userDAO.createStaff(newUser, stationId, notes);

            if (createdUserId != null) {
                response.sendRedirect(request.getContextPath() + "/MainController?action=manageStaff&add_success=true");
            } else {
                throw new Exception("Không thể tạo staff trong cơ sở dữ liệu.");
            }

        } catch (Exception e) {
            log("Error at AddStaffController: " + e.getMessage());
            request.setAttribute("message", e.getMessage());
            request.setAttribute("messageType", "error");
            
            // Gửi lại các giá trị đã nhập về form (quan trọng)
            request.setAttribute("param_fullName", fullName);
            request.setAttribute("param_email", email);
            request.setAttribute("param_phone", phone);
            // preserve selected station id when forwarding back
            request.setAttribute("param_stationId", stationId);
            request.setAttribute("param_stationName", stationName); // legacy
            request.setAttribute("param_notes", notes);
            // Also reload stations list so select can be populated
            try {
                StationDAO stationDAO = new StationDAO();
                List<StationDTO> stations = stationDAO.getAllStations();
                request.setAttribute("stations", stations);
            } catch (Exception ex) {
                log("Error reloading stations on error forward: " + ex.getMessage(), ex);
            }
            request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
            request.setAttribute("activePage", "addStaff");
            request.getRequestDispatcher(forwardUrlOnError).forward(request, response);
        }
    }
}