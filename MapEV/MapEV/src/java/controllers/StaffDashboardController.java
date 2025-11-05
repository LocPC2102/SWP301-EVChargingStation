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
import java.time.YearMonth;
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
                    String yearMonth = request.getParameter("yearMonth"); // Format: 2025-01
                    handleGetRevenueChart(out, stationId, yearMonth);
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

        // Query 1: Today's Sessions
        String sql1 = "SELECT "
                + "COUNT(cs.SessionId) AS totalSessions, "
                + "COUNT(CASE WHEN cs.Status = 'Active' THEN 1 END) AS activeSessions "
                + "FROM ChargingSessions cs "
                + "INNER JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(cs.StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql1)) {

            ps.setString(1, stationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stats.put("totalSessions", rs.getInt("totalSessions"));
                stats.put("activeSessions", rs.getInt("activeSessions"));
            } else {
                stats.put("totalSessions", 0);
                stats.put("activeSessions", 0);
            }
        }

        // Query 2: Today's Bookings
        String sql2 = "SELECT COUNT(b.BookingId) AS totalBookings "
                + "FROM Bookings b "
                + "INNER JOIN Connectors c ON b.ConnectorId = c.ConnectorId "
                + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                + "WHERE p.StationId = ? "
                + "AND CAST(b.StartTime AS DATE) = CAST(GETDATE() AS DATE)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql2)) {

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
     * ✅ Get revenue chart data (daily revenue for entire month)
     */
    private void handleGetRevenueChart(PrintWriter out, String stationId, String yearMonth)
            throws Exception {

        System.out.println("[DEBUG] Getting revenue chart for station: " + stationId);

        // Default to current month if not provided
        if (yearMonth == null || yearMonth.isEmpty()) {
            yearMonth = YearMonth.now().format(DateTimeFormatter.ofPattern("yyyy-MM"));
        }

        // Parse year-month and get first/last day of month
        YearMonth ym = YearMonth.parse(yearMonth);
        LocalDate firstDay = ym.atDay(1);
        LocalDate lastDay = ym.atEndOfMonth();

        String fromDate = firstDay.format(DateTimeFormatter.ISO_DATE);
        String toDate = lastDay.format(DateTimeFormatter.ISO_DATE);

        System.out.println("[DEBUG] Month: " + yearMonth + " (" + fromDate + " to " + toDate + ")");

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

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stationId);
            ps.setString(2, fromDate);
            ps.setString(3, toDate);

            ResultSet rs = ps.executeQuery();

            // Create map of existing data
            Map<String, Map<String, Object>> dataMap = new HashMap<>();
            while (rs.next()) {
                String date = rs.getDate("date").toString();
                Map<String, Object> dataPoint = new HashMap<>();
                dataPoint.put("date", date);
                dataPoint.put("revenue", rs.getDouble("dailyRevenue"));
                dataPoint.put("sessions", rs.getInt("sessionCount"));
                dataMap.put(date, dataPoint);
            }

            // Fill in missing dates with 0 values
            List<Map<String, Object>> chartData = new ArrayList<>();
            LocalDate currentDate = firstDay;
            while (!currentDate.isAfter(lastDay)) {
                String dateStr = currentDate.format(DateTimeFormatter.ISO_DATE);

                if (dataMap.containsKey(dateStr)) {
                    chartData.add(dataMap.get(dateStr));
                } else {
                    Map<String, Object> dataPoint = new HashMap<>();
                    dataPoint.put("date", dateStr);
                    dataPoint.put("revenue", 0.0);
                    dataPoint.put("sessions", 0);
                    chartData.add(dataPoint);
                }

                currentDate = currentDate.plusDays(1);
            }

            System.out.println("[DEBUG] Chart data loaded: " + chartData.size() + " days for " + yearMonth);

            Map<String, Object> response = new HashMap<>();
            response.put("yearMonth", yearMonth);
            response.put("fromDate", fromDate);
            response.put("toDate", toDate);
            response.put("data", chartData);

            out.print(gson.toJson(response));
        }
    }
}
