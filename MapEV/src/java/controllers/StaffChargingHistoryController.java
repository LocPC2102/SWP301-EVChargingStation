package controllers;

import com.google.gson.Gson;
import dao.ChargingSessionDAO;
import dao.StaffDAO; // ✅ THÊM import
import dto.ChargingSessionDTO;
import dto.StaffDTO; // ✅ THÊM import
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import utils.DBUtils;

@WebServlet("/StaffChargingHistoryController")
public class StaffChargingHistoryController extends HttpServlet {

    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
    private StaffDAO staffDAO = new StaffDAO(); // ✅ THÊM DAO

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (!"Staff".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("getStationChargingHistory".equals(action)) {
                handleGetChargingHistory(request, response, user);
            } else if ("getTodayStats".equals(action)) {
                handleGetTodayStats(request, response, user);
            } else if ("getAllTimeStats".equals(action)) { // ✅ FIXED
                handleGetAllTimeStats(request, response, user);
            } else {
                request.setAttribute("activePage", "charging-history");
                request.getRequestDispatcher("/evgrid-demo-staff/assets/staff-charging-history.jsp")
                        .forward(request, response);
            }
        } catch (Exception e) {
            log("Error in StaffChargingHistoryController: " + e.getMessage(), e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Error loading charging history");
        }
    }
    // ✅ NEW METHOD: Get today's stats only

    private void handleGetTodayStats(HttpServletRequest request, HttpServletResponse response, User user)
            throws Exception {

        System.out.println("[DEBUG] ===== GET TODAY STATS FOR STAFF =====");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        Gson gson = new Gson();

        try {
            String staffId = staffDAO.getStaffIdByUserId(user.getUserId());

            if (staffId == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff record not found");
                out.print(gson.toJson(errorResponse));
                return;
            }

            StaffDTO staff = staffDAO.getByStaffId(staffId);

            if (staff == null || staff.getStationId() == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff not assigned to station");
                out.print(gson.toJson(errorResponse));
                return;
            }

            String stationId = staff.getStationId();

            // ✅ Get TODAY's sessions only
            List<ChargingSessionDTO> sessions = sessionDAO.getChargingSessionsByStationForStaff(
                    stationId, null, "today", null, null
            );

            // Calculate stats
            Map<String, Object> responseMap = new HashMap<>();
            Map<String, Object> stats = new HashMap<>();

            int totalSessions = sessions.size();
            int completedSessions = 0;
            double totalRevenue = 0;
            double totalEnergy = 0;

            for (ChargingSessionDTO session : sessions) {
                if ("Completed".equals(session.getStatus())) {
                    completedSessions++;
                    totalRevenue += session.getTotalCost();
                    totalEnergy += session.getEnergyDeliveredKWH();
                }
            }

            stats.put("totalSessions", totalSessions);
            stats.put("completedSessions", completedSessions);
            stats.put("totalRevenue", totalRevenue);
            stats.put("totalEnergy", totalEnergy);

            responseMap.put("stats", stats);

            out.print(gson.toJson(responseMap));

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in handleGetTodayStats: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Error loading today stats: " + e.getMessage());
            out.print(gson.toJson(errorResponse));
        }
    }

// ✅ MODIFIED: Get sessions with date range filter
    private void handleGetChargingHistory(HttpServletRequest request, HttpServletResponse response, User user)
            throws Exception {

        System.out.println("[DEBUG] ===== GET CHARGING HISTORY FOR STAFF =====");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        Gson gson = new Gson();

        try {
            String staffId = staffDAO.getStaffIdByUserId(user.getUserId());

            if (staffId == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff record not found");
                out.print(gson.toJson(errorResponse));
                return;
            }

            StaffDTO staff = staffDAO.getByStaffId(staffId);

            if (staff == null || staff.getStationId() == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Staff not assigned to station");
                out.print(gson.toJson(errorResponse));
                return;
            }

            String stationId = staff.getStationId();

            // Get filter parameters
            String statusFilter = request.getParameter("statusFilter");
            String fromDate = request.getParameter("fromDate"); // ✅ NEW
            String toDate = request.getParameter("toDate"); // ✅ NEW
            String searchDriver = request.getParameter("searchDriver");
            String searchVehicle = request.getParameter("searchVehicle");

            // ✅ Build date filter from fromDate/toDate
            String dateFilter = null;
            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                dateFilter = fromDate + "," + toDate; // Format: "2025-01-01,2025-01-31"
            }

            System.out.println("[DEBUG] Status Filter: " + statusFilter);
            System.out.println("[DEBUG] From Date: " + fromDate);
            System.out.println("[DEBUG] To Date: " + toDate);
            System.out.println("[DEBUG] Search Driver: " + searchDriver);
            System.out.println("[DEBUG] Search Vehicle: " + searchVehicle);

            // Get sessions
            List<ChargingSessionDTO> sessions = sessionDAO.getChargingSessionsByStationForStaff(
                    stationId, statusFilter, dateFilter, searchDriver, searchVehicle
            );

            System.out.println("[DEBUG] Found " + sessions.size() + " charging sessions");

            Map<String, Object> responseMap = new HashMap<>();
            responseMap.put("sessions", sessions);

            out.print(gson.toJson(responseMap));

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in handleGetChargingHistory: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Error loading charging history: " + e.getMessage());
            out.print(gson.toJson(errorResponse));
        }
    }
    // ✅ Get ALL TIME stats (not just today)

    private void handleGetAllTimeStats(HttpServletRequest request, HttpServletResponse response, User user)
            throws Exception {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String stationId = getStaffStation(user.getUserId());

            if (stationId == null) {
                response.getWriter().write("{\"success\": false, \"message\": \"Station not found\"}");
                return;
            }

            // Get ALL TIME stats (remove date filter)
            String sql = "SELECT "
                    + "COUNT(*) as totalSessions, "
                    + "ISNULL(SUM(EnergyDeliveredKWH), 0) as totalEnergy, "
                    + "COUNT(CASE WHEN Status = 'Completed' THEN 1 END) as completedSessions, "
                    + "ISNULL(SUM(CASE WHEN Status = 'Completed' THEN TotalCost ELSE 0 END), 0) as totalRevenue "
                    + "FROM ChargingSessions cs "
                    + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                    + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                    + "WHERE p.StationId = ?";

            try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, stationId);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String json = "{"
                            + "\"success\": true, "
                            + "\"stats\": {"
                            + "\"totalSessions\": " + rs.getInt("totalSessions") + ", "
                            + "\"totalEnergy\": " + rs.getDouble("totalEnergy") + ", "
                            + "\"completedSessions\": " + rs.getInt("completedSessions") + ", "
                            + "\"totalRevenue\": " + rs.getDouble("totalRevenue")
                            + "}}";

                    response.getWriter().write(json);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
        }
    }

    private String getStaffStation(String userId) throws Exception {
        String staffId = staffDAO.getStaffIdByUserId(userId);
        if (staffId == null) {
            return null;
        }

        StaffDTO staff = staffDAO.getByStaffId(staffId);
        return (staff != null) ? staff.getStationId() : null;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
