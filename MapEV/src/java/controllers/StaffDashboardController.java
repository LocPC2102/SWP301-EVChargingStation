package controllers;

import com.google.gson.Gson;
import dao.*;
import dto.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import utils.DBUtils;

@WebServlet(name = "StaffDashboardController", urlPatterns = {"/StaffDashboardController"})
public class StaffDashboardController extends HttpServlet {

    private Gson gson = new Gson();
    private StaffDAO staffDAO = new StaffDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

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

            if (action == null || action.isEmpty()) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("success", false);
                errorResponse.put("message", "Action parameter is required");
                out.print(gson.toJson(errorResponse));
                return;
            }

            switch (action) {
                case "getTodayStats":
                    handleGetTodayStats(out, stationId);
                    break;
                case "getRevenueChart":
                    String fromDate = request.getParameter("fromDate");
                    String toDate = request.getParameter("toDate");
                    handleGetRevenueChart(out, stationId, fromDate, toDate);
                    break;
                case "getActivityStats":
                    handleGetActivityStats(out, stationId);
                    break;
                default:
                    Map<String, Object> errorResponse = new HashMap<>();
                    errorResponse.put("success", false);
                    errorResponse.put("message", "Invalid action: " + action);
                    out.print(gson.toJson(errorResponse));
            }

        } catch (Exception e) {
            System.out.println("[ERROR] StaffDashboardController: " + e.getMessage());
            e.printStackTrace();
            
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Server error: " + e.getMessage());
            out.print(gson.toJson(errorResponse));
        }
    }

    /**
     * ✅ Get today's summary stats (for top cards)
     */
    private void handleGetTodayStats(PrintWriter out, String stationId) throws Exception {
        
        System.out.println("[DEBUG] Getting today stats for station: " + stationId);

        Map<String, Object> stats = new HashMap<>();

        // ✅ FIXED: JOIN with ChargingPoles to get StationId
        String sql1 = "SELECT "
                + "COUNT(cs.SessionId) AS totalSessions, "
                + "ISNULL(SUM(cs.TotalCost), 0) AS totalRevenue, "
                + "COUNT(CASE WHEN cs.Status = 'Active' THEN 1 END) AS activeSessions "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql1)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalSessions", rs.getInt("totalSessions"));
                stats.put("totalRevenue", rs.getDouble("totalRevenue"));
                stats.put("activeSessions", rs.getInt("activeSessions"));
            } else {
                stats.put("totalSessions", 0);
                stats.put("totalRevenue", 0.0);
                stats.put("activeSessions", 0);
            }
        }

        // Query 2: Bookings
        String sql2 = "SELECT COUNT(b.BookingId) AS totalBookings "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(b.StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql2)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalBookings", rs.getInt("totalBookings"));
            } else {
                stats.put("totalBookings", 0);
            }
        }

        System.out.println("[DEBUG] Today stats loaded: " + stats);
        out.print(gson.toJson(stats));
    }

    /**
     * ✅ Get revenue chart data (daily revenue in date range)
     */
    private void handleGetRevenueChart(PrintWriter out, String stationId, String fromDate, String toDate) 
            throws Exception {

        System.out.println("[DEBUG] Getting revenue chart for station: " + stationId);

        // Default to last 7 days if not provided
        if (fromDate == null || fromDate.isEmpty() || toDate == null || toDate.isEmpty()) {
            LocalDate today = LocalDate.now();
            toDate = today.format(DateTimeFormatter.ISO_DATE);
            fromDate = today.minusDays(6).format(DateTimeFormatter.ISO_DATE);
        }

        System.out.println("[DEBUG] Date range: " + fromDate + " to " + toDate);

        // ✅ FIXED: JOIN to get StationId
        String sql = "SELECT "
                + "CAST(cs.EndTime AS DATE) AS date, "
                + "ISNULL(SUM(cs.TotalCost), 0) AS dailyRevenue, "
                + "COUNT(cs.SessionId) AS sessionCount "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND cs.Status = 'Completed' "
                + "AND CAST(cs.EndTime AS DATE) BETWEEN ? AND ? "
                + "GROUP BY CAST(cs.EndTime AS DATE) "
                + "ORDER BY CAST(cs.EndTime AS DATE)";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ps.setString(2, fromDate);
            ps.setString(3, toDate);

            ResultSet rs = ps.executeQuery();

            List<Map<String, Object>> chartData = new ArrayList<>();
            while (rs.next()) {
                Map<String, Object> dataPoint = new HashMap<>();
                dataPoint.put("date", rs.getDate("date").toString());
                dataPoint.put("revenue", rs.getDouble("dailyRevenue"));
                dataPoint.put("sessions", rs.getInt("sessionCount"));
                chartData.add(dataPoint);
            }

            System.out.println("[DEBUG] Chart data loaded: " + chartData.size() + " data points");

            Map<String, Object> response = new HashMap<>();
            response.put("fromDate", fromDate);
            response.put("toDate", toDate);
            response.put("data", chartData);

            out.print(gson.toJson(response));
        }
    }

    /**
     * ✅ Get activity breakdown stats (for bottom section)
     */
    private void handleGetActivityStats(PrintWriter out, String stationId) throws Exception {

        System.out.println("[DEBUG] Getting activity stats for station: " + stationId);

        Map<String, Object> stats = new HashMap<>();

        // ✅ FIXED: 1. Charging Sessions by Status
        String sql1 = "SELECT cs.Status, COUNT(*) as count "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE) "
                + "GROUP BY cs.Status";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql1)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            Map<String, Integer> sessionsByStatus = new HashMap<>();
            while (rs.next()) {
                sessionsByStatus.put(rs.getString("Status"), rs.getInt("count"));
            }
            stats.put("sessionsByStatus", sessionsByStatus);
            System.out.println("[DEBUG] Sessions by status: " + sessionsByStatus);
        }

        // 2. Bookings by Status
        String sql2 = "SELECT b.Status, COUNT(*) as count "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(b.StartTime AS DATE) = CAST(GETDATE() AS DATE) "
                + "GROUP BY b.Status";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql2)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            Map<String, Integer> bookingsByStatus = new HashMap<>();
            while (rs.next()) {
                bookingsByStatus.put(rs.getString("Status"), rs.getInt("count"));
            }
            stats.put("bookingsByStatus", bookingsByStatus);
            System.out.println("[DEBUG] Bookings by status: " + bookingsByStatus);
        }

        // ✅ FIXED: 3. Revenue by Connector Type
        String sql3 = "SELECT c.ChargingType, "
                + "ISNULL(SUM(cs.TotalCost), 0) as revenue, "
                + "COUNT(cs.SessionId) as sessions "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE) "
                + "GROUP BY c.ChargingType";

        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql3)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            List<Map<String, Object>> revenueByType = new ArrayList<>();
            while (rs.next()) {
                Map<String, Object> typeData = new HashMap<>();
                typeData.put("type", rs.getString("ChargingType"));
                typeData.put("revenue", rs.getDouble("revenue"));
                typeData.put("sessions", rs.getInt("sessions"));
                revenueByType.add(typeData);
            }
            stats.put("revenueByType", revenueByType);
            System.out.println("[DEBUG] Revenue by type: " + revenueByType.size() + " types");
        }

        out.print(gson.toJson(stats));
    }
}