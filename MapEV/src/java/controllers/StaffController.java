package controllers;

import dao.StaffDAO;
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
    
    // BƯỚC 1: Quy định số lượng nhân viên mỗi trang
    // Bạn có thể thay đổi số 5 này thành 10, 20 tùy ý
    private static final int ITEMS_PER_PAGE = 5;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // --- ĐỌC CÁC THAM SỐ FILTER VÀ SEARCH ---
            String statusFilter = request.getParameter("statusFilter");
            String cashFilter = request.getParameter("cashFilter");
            String searchStaffName = request.getParameter("searchStaffName");
            String searchStationName = request.getParameter("searchStationName");

            // Đảm bảo không null
            if (statusFilter == null) statusFilter = "";
            if (cashFilter == null) cashFilter = "";
            if (searchStaffName == null) searchStaffName = "";
            if (searchStationName == null) searchStationName = "";

            // --- BƯỚC 2: ĐỌC THAM SỐ TRANG (PAGE) ---
            String pageParam = request.getParameter("page");
            int currentPage = 1; // Mặc định là trang 1
            if (pageParam != null && !pageParam.isEmpty()) {
                try {
                    currentPage = Integer.parseInt(pageParam);
                } catch (NumberFormatException e) {
                    currentPage = 1; // Nếu nhập bậy thì về trang 1
                }
            }

            // --- BƯỚC 3: LẤY TỔNG SỐ NHÂN VIÊN (ĐÃ LỌC) ---
            // Hàm này sẽ được thêm vào StaffDAO
            int totalStaffs = dao.getTotalStaffCount(statusFilter, cashFilter, searchStaffName, searchStationName);

            // --- BƯỚC 4: TÍNH TOÁN PHÂN TRANG ---
            int totalPages = (int) Math.ceil((double) totalStaffs / ITEMS_PER_PAGE);
            if (currentPage > totalPages && totalPages > 0) {
                currentPage = totalPages; // Nếu trang hiện tại vượt quá tổng số trang
            }
            if (currentPage < 1) {
                currentPage = 1; // Không có trang âm
            }
            
            // Tính vị trí bắt đầu (offset) cho câu SQL
            int offset = (currentPage - 1) * ITEMS_PER_PAGE;

            // --- BƯỚC 5: GỌI DAO VỚI PHÂN TRANG ---
            // Hàm này sẽ được cập nhật trong StaffDAO
            List<StaffDTO> staffs = dao.getFilteredStaff(statusFilter, cashFilter, searchStaffName, searchStationName, ITEMS_PER_PAGE, offset);
            request.setAttribute("staffs", staffs);

            // --- BƯỚC 6: GỬI TẤT CẢ DỮ LIỆU VỀ JSP ---
            
            // Gửi thông tin phân trang
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalStaffs", totalStaffs); // Gửi tổng số nhân viên

            // Gửi lại các filter/search (để giữ trạng thái khi chuyển trang)
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentCashFilter", cashFilter);
            request.setAttribute("currentSearchStaffName", searchStaffName);
            request.setAttribute("currentSearchStationName", searchStationName);

            // --- LẤY THỐNG KÊ (Giữ nguyên) ---
            try {
                Map<String, Object> stats = dao.getStaffStatistics();
                request.setAttribute("totalStaff", stats.get("totalStaff"));
                request.setAttribute("activeStaff", stats.get("activeStaff"));
                request.setAttribute("totalCashHandledToday", stats.get("totalCashHandledToday"));
                request.setAttribute("todayStaffAdded", stats.get("todayStaffAdded"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê nhân viên: " + e.getMessage(), e);
                // Đặt giá trị mặc định nếu lỗi
                request.setAttribute("totalStaff", 0);
                request.setAttribute("activeStaff", 0);
                request.setAttribute("totalCashHandledToday", java.math.BigDecimal.ZERO);
                request.setAttribute("todayStaffAdded", 0);
            }

            // --- Thiết lập view (Giữ nguyên) ---
            request.setAttribute("view", "/evgrid-demo-admin/assets/staff.jsp");
            request.setAttribute("activePage", "staff");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error getting staff list: " + e.getMessage(), e);
            request.setAttribute("errorMessage", "Lỗi tải danh sách nhân viên: " + e.getMessage());
            request.setAttribute("view", "/evgrid-demo-admin/assets/staff.jsp");
            request.setAttribute("activePage", "staff");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Phần doPost() của bạn đã chuẩn, không cần thay đổi
        // (Giữ nguyên code doPost của bạn ở đây)
        String action = request.getParameter("action");
        String redirectUrl = request.getContextPath() + "/MainController?action=manageStaff"; // Default redirect
        boolean errorOccurred = false;

        try {
            if ("updateStaff".equalsIgnoreCase(action)) {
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
        } finally {
            response.sendRedirect(redirectUrl);
        }
    }
}