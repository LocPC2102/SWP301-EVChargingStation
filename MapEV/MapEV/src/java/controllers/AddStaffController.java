package controllers;

import dao.UserDAO;
import dao.StationDAO; // <-- THÊM IMPORT
import dto.User;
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
        // Chuyển hướng này có thể nên được xử lý bởi MainController
        response.sendRedirect(request.getContextPath() + "/MainController?action=showAddStaff");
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
        String stationName = request.getParameter("stationName"); // <-- LẤY TÊN TRẠM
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
            String stationId = null; // ID (UUID) thật để lưu vào CSDL
            
            // Nếu admin có nhập tên trạm
            if (!isNullOrBlank(stationName)) {
                StationDAO stationDAO = new StationDAO();
                stationId = stationDAO.getStationIdByName(stationName.trim());
                
                // Nếu nhập tên mà không tìm thấy -> BÁO LỖI
                if (stationId == null) {
                    throw new Exception("Lỗi: Tên trạm '" + stationName + "' không tìm thấy. Vui lòng kiểm tra lại chính tả.");
                }
            }
            // Nếu stationName là rỗng, stationId sẽ là null (không gán trạm)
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
            request.setAttribute("param_stationName", stationName); // Gửi lại tên đã nhập
            request.setAttribute("param_notes", notes);
            request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
            request.setAttribute("activePage", "addStaff");
            request.getRequestDispatcher(forwardUrlOnError).forward(request, response);
        }
    }
}