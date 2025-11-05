package controllers;

import dao.IncidentDAO;
import dao.StaffDAO; // <-- 1. THÊM IMPORT
import dto.Incident;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet("/IncidentController")
public class IncidentController extends HttpServlet {

    private IncidentDAO dao = new IncidentDAO();
    private StaffDAO staffDao = new StaffDAO(); // <-- 2. KHỞI TẠO STAFF DAO

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String forwardUrl = "/evgrid-demo-admin/assets/admin-dashboard.jsp";

        try {
            // 1. Lấy các tham số lọc từ request (như cũ)
            String statusFilter = request.getParameter("statusFilter");
            String severityFilter = request.getParameter("severityFilter");
            String searchStation = request.getParameter("searchStation");
            String searchStaff = request.getParameter("searchStaff");

            // 2. Gọi hàm DAO mới với các tham số lọc (như cũ)
            List<Incident> incidents = dao.getFilteredIncidents(statusFilter, severityFilter, searchStation, searchStaff);
            request.setAttribute("incidents", incidents);

            // 3. Gửi lại các giá trị lọc về JSP (như cũ)
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSeverityFilter", severityFilter);
            request.setAttribute("currentSearchStation", searchStation);
            request.setAttribute("currentSearchStaff", searchStaff);

            // --- 4. MỚI: LẤY DỮ LIỆU THỐNG KÊ ---
            try {
                Map<String, Integer> stats = dao.getIncidentStatistics();
                request.setAttribute("totalIncident", stats.get("totalIncident"));
                request.setAttribute("newIncident", stats.get("newIncident"));
                request.setAttribute("resolvedIncident", stats.get("resolvedIncident"));
                request.setAttribute("todayIncident", stats.get("todayIncident"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê sự cố: " + e.getMessage(), e);
                // Đặt giá trị mặc định nếu có lỗi
                request.setAttribute("totalIncident", 0);
                request.setAttribute("newIncident", 0);
                request.setAttribute("resolvedIncident", 0);
                request.setAttribute("todayIncident", 0);
            }
            // --- KẾT THÚC PHẦN MỚI ---

            // 5. Thiết lập view và active page (như cũ)
            request.setAttribute("view", "/evgrid-demo-admin/assets/incident.jsp");
            request.setAttribute("activePage", "incidents");

        } catch (Exception e) {
            log("Lỗi khi tải danh sách sự cố (doGet): " + e.getMessage(), e); // Log lỗi rõ hơn
            request.setAttribute("view", "/evgrid-demo-admin/assets/incident.jsp");
            request.setAttribute("activePage", "incidents");
            request.setAttribute("message", "Lỗi tải sự cố: " + e.getMessage()); // Gửi message lỗi về JSP
            request.setAttribute("messageType", "error"); // Đặt type là error
        } finally {
            request.getRequestDispatcher(forwardUrl).forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String action = request.getParameter("action"); 

        try {
            if ("submitIncident".equalsIgnoreCase(action)) {
                HttpSession session = request.getSession(false);
                User u = (session != null) ? (User) session.getAttribute("user") : null;
                if (u == null) {
                    response.sendRedirect(request.getContextPath() + "/index.html");
                    return;
                }

                String userId = u.getUserId(); 
                String staffId = staffDao.getStaffIdByUserId(userId); 
                
                if (staffId == null) {
                    throw new Exception("Không tìm thấy hồ sơ nhân viên (StaffId). Không thể gửi báo cáo.");
                }

                Incident inc = new Incident();
                inc.setConnectorId(request.getParameter("connectorId"));
                inc.setPoleId(request.getParameter("poleId"));
                inc.setIncidentType(request.getParameter("incidentType"));
                inc.setSeverity(request.getParameter("severity"));
                inc.setDescription(request.getParameter("description"));
                
                inc.setReportedByStaffId(staffId); 
                
                inc.setStatus("New");

                dao.createIncident(inc); 
                
                response.sendRedirect(request.getContextPath() + "/MainController?action=showReportForm&success=true");
                return;
            } 
            else if ("updateIncidentStatus".equalsIgnoreCase(action)) {
                String incidentId = request.getParameter("incidentId");
                String newStatus = request.getParameter("newStatus");
                dao.updateIncidentStatus(incidentId, newStatus);
                response.sendRedirect(request.getContextPath() + "/MainController?action=listIncidents&update_success=true");
                return;
            } 
            else if ("deleteIncident".equalsIgnoreCase(action)) {
                String incidentId = request.getParameter("incidentId");
                dao.deleteIncident(incidentId);
                response.sendRedirect(request.getContextPath() + "/MainController?action=listIncidents&delete_success=true");
                return;
            }

        } catch (Exception e) {
            log("Error in IncidentController POST: " + e.getMessage(), e);
            
            if ("submitIncident".equalsIgnoreCase(action)) {
                request.setAttribute("msg", "Lỗi khi gửi báo cáo: " + e.getMessage());
                request.getRequestDispatcher("/evgrid-demo-staff/assets/staff-report-incidents.jsp").forward(request, response);
            } else {
                request.setAttribute("message", "Lỗi xử lý: " + e.getMessage());
                request.setAttribute("messageType", "error");
                try {
                    List<Incident> incidents = dao.getAllIncidents();
                    request.setAttribute("incidents", incidents);
                } catch (Exception ex) {
                    request.setAttribute("incidents", new ArrayList<Incident>());
                }
                request.setAttribute("view", "/evgrid-demo-admin/assets/incident.jsp");
                request.setAttribute("activePage", "incidents");
                request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
            }
        }
    }
}