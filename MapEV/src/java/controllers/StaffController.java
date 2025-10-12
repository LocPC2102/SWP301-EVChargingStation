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

@WebServlet("/StaffController")
public class StaffController extends HttpServlet {

    private StaffDAO dao = new StaffDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<StaffDTO> staffs = dao.getAllStaff();
            request.setAttribute("staffs", staffs);

            request.setAttribute("view", "/evgrid-demo-admin/assets/staff.jsp");
            request.setAttribute("activePage", "staff");

            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            if ("deleteStaff".equalsIgnoreCase(action)) {
                String staffId = request.getParameter("staffId");
                if (staffId != null) {
                    dao.deleteStaff(staffId);
                }
            } else if ("updateStaff".equalsIgnoreCase(action)) {
                String staffId = request.getParameter("staffId");
                String stationId = request.getParameter("stationId");
                String salaryStr = request.getParameter("salary");
                String status = request.getParameter("status");
                Double salary = null;
                if (salaryStr != null && !salaryStr.trim().isEmpty()) {
                    salary = Double.parseDouble(salaryStr);
                }
                dao.updateStaff(staffId, stationId, salary, status == null ? "Active" : status);
            }
            doGet(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
