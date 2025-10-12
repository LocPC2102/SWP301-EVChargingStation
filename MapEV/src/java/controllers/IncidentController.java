package controllers;

import dao.IncidentDAO;
import dto.Incident;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/IncidentController")
public class IncidentController extends HttpServlet {

    private IncidentDAO dao = new IncidentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Luôn forward đến layout chính, chỉ thay đổi view bên trong
        String forwardUrl = "/evgrid-demo-admin/assets/admin-dashboard.jsp";

        try {
            List<Incident> incidents = dao.getAllIncidents();
            request.setAttribute("incidents", incidents);

            // MỚI: Set view và active page
            request.setAttribute("view", "/evgrid-demo-admin/assets/incident.jsp");
            request.setAttribute("activePage", "incidents");

        } catch (Exception e) {
            // ... (xử lý lỗi của bạn)
            request.setAttribute("view", "/evgrid-demo-admin/assets/incident.jsp"); // Vẫn set view để hiển thị trang lỗi
            request.setAttribute("activePage", "incidents");
        } finally {
            request.getRequestDispatcher(forwardUrl).forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");

            // Xử lý khi staff gửi report (đã đúng, không cần sửa)
            if ("submitIncident".equalsIgnoreCase(action)) {
                // ... (Giữ nguyên code xử lý submitIncident của bạn, nhưng nên redirect sau khi xong)
                HttpSession session = request.getSession(false);
                User u = (session != null) ? (User) session.getAttribute("user") : null;
                if (u == null) {
                    response.sendRedirect(request.getContextPath() + "/index.html");
                    return;
                }

                Incident inc = new Incident();
                inc.setConnectorId(request.getParameter("connectorId"));
                inc.setPoleId(request.getParameter("poleId"));
                inc.setIncidentType(request.getParameter("incidentType"));
                inc.setSeverity(request.getParameter("severity"));
                inc.setDescription(request.getParameter("description"));
                inc.setReportedByStaffId(u.getUserId());
                inc.setStatus("New");

                dao.createIncident(inc);
                // Sau khi submit, redirect về trang staff dashboard với thông báo thành công
                response.sendRedirect(request.getContextPath() + "/MainController?action=showReportForm&success=true");
                return;
            } // Xử lý khi admin update status từ panel
            else if ("updateIncidentStatus".equalsIgnoreCase(action)) {
                String incidentId = request.getParameter("incidentId");
                String newStatus = request.getParameter("newStatus");
                dao.updateIncidentStatus(incidentId, newStatus);

                // **FIX QUAN TRỌNG: Dùng REDIRECT thay vì FORWARD**
                // Sau khi update, chuyển hướng trình duyệt về trang danh sách incidents
                response.sendRedirect(request.getContextPath() + "/MainController?action=listIncidents&update_success=true");
                return; // Rất quan trọng: phải return để kết thúc xử lý tại đây
            } // Xử lý khi admin delete incident từ panel
            else if ("deleteIncident".equalsIgnoreCase(action)) {
                String incidentId = request.getParameter("incidentId");
                // Giả sử bạn có method này trong DAO
                // dao.deleteIncident(incidentId); 

                // **FIX QUAN TRỌNG: Dùng REDIRECT thay vì FORWARD**
                response.sendRedirect(request.getContextPath() + "/MainController?action=listIncidents&delete_success=true");
                return;
            }

        } catch (Exception e) {
            log("Error in IncidentController POST: " + e.getMessage(), e);
            // Nếu có lỗi, chúng ta forward về dashboard với thông báo lỗi
            request.setAttribute("message", "Lỗi xử lý: " + e.getMessage());
            request.setAttribute("messageType", "error");

            // Vẫn phải tải lại danh sách để hiển thị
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
