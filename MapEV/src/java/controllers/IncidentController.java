package controllers;

import dao.IncidentDAO;
import dto.Incident;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/IncidentController")
public class IncidentController extends HttpServlet {
    private IncidentDAO dao = new IncidentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            if ("listIncidents".equalsIgnoreCase(action)) {
                List<Incident> incidents = dao.getAllIncidents();
                request.setAttribute("incidents", incidents);
                request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-incidents.jsp").forward(request, response);
                return;
            }
            // Default: show staff form
            request.getRequestDispatcher("/evgrid-demo-staff/assets/staff.jsp").forward(request, response);
        } catch (Exception e) {
            log("Error in IncidentController GET: " + e.getMessage(), e);
            request.setAttribute("msg", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo-staff/assets/staff.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            if ("submitIncident".equalsIgnoreCase(action)) {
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

                String newId = dao.createIncident(inc);
                if (newId != null) {
                    request.setAttribute("msg", "Báo cáo đã được gửi. ID: " + newId);
                } else {
                    request.setAttribute("msg", "Không thể gửi báo cáo. Vui lòng thử lại.");
                }
                request.getRequestDispatcher("/evgrid-demo-staff/assets/staff.jsp").forward(request, response);
                return;
            } else if ("updateIncidentStatus".equalsIgnoreCase(action)) {
                String incidentId = request.getParameter("incidentId");
                String newStatus = request.getParameter("newStatus");
                boolean ok = dao.updateIncidentStatus(incidentId, newStatus);
                if (ok) request.setAttribute("msg", "Cập nhật thành công");
                else request.setAttribute("msg", "Cập nhật thất bại");
                // show list again
                List<Incident> incidents = dao.getAllIncidents();
                request.setAttribute("incidents", incidents);
                request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-incidents.jsp").forward(request, response);
                return;
            } else {
                // Unknown action -> forward back to staff form
                request.getRequestDispatcher("/evgrid-demo-staff/assets/staff.jsp").forward(request, response);
                return;
            }
        } catch (Exception e) {
            log("Error in IncidentController POST: " + e.getMessage(), e);
            request.setAttribute("msg", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo-staff/assets/staff.jsp").forward(request, response);
        }
    }
}
