package controllers;

import dao.StaffDAO;
import dao.UserDAO;
import dto.StaffDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/StaffController")
public class StaffController extends HttpServlet {

    private StaffDAO dao = new StaffDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // --- ĐỌC CÁC THAM SỐ FILTER VÀ SEARCH MỚI ---
            String statusFilter = request.getParameter("statusFilter");
            String cashFilter = request.getParameter("cashFilter");
            String searchStaffName = request.getParameter("searchStaffName");   // Mới
            String searchStationName = request.getParameter("searchStationName"); // Mới

            // Đảm bảo không null
            if (statusFilter == null) statusFilter = "";
            if (cashFilter == null) cashFilter = "";
            if (searchStaffName == null) searchStaffName = "";
            if (searchStationName == null) searchStationName = "";
            // --- KẾT THÚC ĐỌC THAM SỐ ---

            // --- GỌI DAO VỚI THAM SỐ MỚI ---
            List<StaffDTO> staffs = dao.getFilteredStaff(statusFilter, cashFilter, searchStaffName, searchStationName); 
            request.setAttribute("staffs", staffs); 
            // --- KẾT THÚC GỌI DAO ---

            // --- GỬI LẠI TẤT CẢ FILTER/SEARCH VỀ JSP ---
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentCashFilter", cashFilter);
            request.setAttribute("currentSearchStaffName", searchStaffName);     // Mới
            request.setAttribute("currentSearchStationName", searchStationName); // Mới
            // --- KẾT THÚC GỬI LẠI ---

            // --- LẤY THỐNG KÊ (Giữ nguyên) ---
            try {
                Map<String, Object> stats = dao.getStaffStatistics();
                request.setAttribute("totalStaff", stats.get("totalStaff"));
                request.setAttribute("activeStaff", stats.get("activeStaff"));
                request.setAttribute("totalCashHandledToday", stats.get("totalCashHandledToday"));
                request.setAttribute("todayStaffAdded", stats.get("todayStaffAdded"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê nhân viên: " + e.getMessage(), e);
                request.setAttribute("totalStaff", 0);
                request.setAttribute("activeStaff", 0);
                request.setAttribute("totalCashHandledToday", java.math.BigDecimal.ZERO);
                request.setAttribute("todayStaffAdded", 0);
            }
            // --- KẾT THÚC LẤY THỐNG KÊ ---

            // --- Thiết lập view (Giữ nguyên) ---
            request.setAttribute("view", "/evgrid-demo-admin/assets/staff-report-incidents.jsp");
            request.setAttribute("activePage", "staff");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error getting staff list: " + e.getMessage(), e); 
             request.setAttribute("errorMessage", "Lỗi tải danh sách nhân viên: " + e.getMessage());
             request.setAttribute("view", "/evgrid-demo-admin/assets/staff-report-incidents.jsp"); 
             request.setAttribute("activePage", "staff");
             request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String redirectUrl = request.getContextPath() + "/MainController?action=manageStaff"; // Default redirect
        boolean errorOccurred = false;

        try {
            if ("deleteStaff".equalsIgnoreCase(action)) {
                String staffId = request.getParameter("staffId");
                // IMPORTANT: Get the UserId associated with this StaffId to delete the User record
                String userIdToDelete = null; 
                try {
                    StaffDTO staffToDelete = dao.getByStaffId(staffId);
                    if (staffToDelete != null) {
                        userIdToDelete = staffToDelete.getUserId();
                    } else {
                         throw new Exception("Staff record not found for StaffId: " + staffId);
                    }
                } catch (Exception e) {
                     log("Error finding user ID for staff deletion: " + e.getMessage(), e);
                     request.getSession().setAttribute("message", "Lỗi: Không tìm thấy nhân viên để xóa.");
                     request.getSession().setAttribute("messageType", "error");
                     errorOccurred = true;
                     // Skip deletion if user ID couldn't be found
                }
                
                // Proceed only if we found the userIdToDelete
                if (userIdToDelete != null && !errorOccurred) {
                    try {
                        // Assuming ON DELETE CASCADE is set on the Staff table's UserId foreign key.
                        // If so, deleting the User automatically deletes the Staff record.
                        UserDAO userDAO = new UserDAO();
                        boolean userDeleted = userDAO.deleteUserById(userIdToDelete);

                        if (userDeleted) {
                            request.getSession().setAttribute("message", "Đã xóa thành công nhân viên và tài khoản.");
                            request.getSession().setAttribute("messageType", "success");
                        } else {
                             request.getSession().setAttribute("message", "Lỗi: Không thể xóa tài khoản User (ID: " + userIdToDelete + ").");
                            request.getSession().setAttribute("messageType", "error");
                             errorOccurred = true;
                        }
                    } catch (Exception ex) {
                        log("Lỗi khi xóa user (cascade staff): " + ex.getMessage(), ex);
                        request.getSession().setAttribute("message", "Lỗi hệ thống khi xóa nhân viên.");
                        request.getSession().setAttribute("messageType", "error");
                        errorOccurred = true;
                    }
                } else if (!errorOccurred) { // Only show this if no previous error occurred
                    request.getSession().setAttribute("message", "Thiếu thông tin StaffId hoặc không tìm thấy UserId liên kết.");
                    request.getSession().setAttribute("messageType", "error");
                    errorOccurred = true;
                }

            } else if ("updateStaff".equalsIgnoreCase(action)) {
                String staffId = request.getParameter("staffId");
                String stationId = request.getParameter("stationId"); // ID sent from hidden input
                String status = request.getParameter("status");
                String notes = request.getParameter("notes"); 

                // Ensure status has a default value if null
                String finalStatus = (status == null || status.trim().isEmpty()) ? "Active" : status.trim();

                try {
                    // Call updateStaff WITH notes
                    boolean updated = dao.updateStaff(staffId, stationId, finalStatus, notes);

                    if (updated) {
                         request.getSession().setAttribute("message", "Cập nhật thông tin nhân viên thành công.");
                         request.getSession().setAttribute("messageType", "success");
                    } else {
                         request.getSession().setAttribute("message", "Lỗi: Không thể cập nhật thông tin nhân viên.");
                         request.getSession().setAttribute("messageType", "error");
                         errorOccurred = true;
                    }
                } catch (Exception ex) {
                     log("Lỗi khi cập nhật staff: " + ex.getMessage(), ex);
                     request.getSession().setAttribute("message", "Lỗi hệ thống khi cập nhật nhân viên.");
                     request.getSession().setAttribute("messageType", "error");
                     errorOccurred = true;
                }
            } else {
                // Unknown action - redirect without message or set an error message
                 request.getSession().setAttribute("message", "Hành động không hợp lệ.");
                 request.getSession().setAttribute("messageType", "error");
                 errorOccurred = true;
            }

        } catch (Exception e) {
            log("Unhandled error in StaffController doPost: " + e.getMessage(), e);
             request.getSession().setAttribute("message", "Đã xảy ra lỗi không mong muốn.");
             request.getSession().setAttribute("messageType", "error");
             errorOccurred = true;
             // Consider redirecting to an error page or the dashboard
             // For simplicity, we still redirect back to manageStaff
        } finally {
             // Redirect back to the manageStaff page (handled by MainController)
             // Using Session attributes for messages because redirect loses request attributes.
            response.sendRedirect(redirectUrl);
        }
    }
}