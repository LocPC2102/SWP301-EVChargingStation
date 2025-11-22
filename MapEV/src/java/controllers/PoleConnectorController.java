package controllers;

import dto.User;
import dto.PoleDTO;
import dto.ConnectorWithUserDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import utils.DBUtils;
import java.util.*;

@WebServlet("/PoleConnectorController")
public class PoleConnectorController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"STAFF".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }
        String action = request.getParameter("action");
        if ("getConnectorStats".equals(action)) {
            try {
                handleGetConnectorStats(request, response, user);
                return; // ✅ IMPORTANT: Return to prevent forward
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().write("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
                return;
            }
        }
        try {
            // Get staff's station
            String stationId = getStaffStation(user.getUserId());

            if (stationId == null) {
                request.setAttribute("errorMessage", "Bạn chưa được phân công trạm");
                request.setAttribute("poles", new ArrayList<>());
            } else {
                // Get filter parameters
                String searchPoleName = request.getParameter("searchPoleName");
                String filterConnectorType = request.getParameter("filterConnectorType");
                String filterConnectorStatus = request.getParameter("filterConnectorStatus");
                String filterPoleStatus = request.getParameter("filterPoleStatus");

                // Load poles with filters
                List<PoleDTO> poles = loadPolesWithConnectors(stationId, searchPoleName,
                        filterConnectorType, filterConnectorStatus, filterPoleStatus);

                request.setAttribute("poles", poles);

                // Set filter values for form
                request.setAttribute("searchPoleName", searchPoleName);
                request.setAttribute("filterConnectorType", filterConnectorType);
                request.setAttribute("filterConnectorStatus", filterConnectorStatus);
                request.setAttribute("filterPoleStatus", filterPoleStatus);
            }

            request.setAttribute("activePage", "poles");
            request.getRequestDispatcher("/evgrid-demo-staff/assets/Staff-pole-connector-management.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi: " + e.getMessage());
            request.setAttribute("poles", new ArrayList<>());
            request.getRequestDispatcher("/evgrid-demo-staff/assets/Staff-pole-connector-management.jsp")
                    .forward(request, response);
        }
    }

    private String getStaffStation(String userId) throws Exception {
        String sql = "SELECT s.StationId FROM Staff s WHERE s.UserId = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? rs.getString("StationId") : null;
        }
    }

    private List<PoleDTO> loadPolesWithConnectors(String stationId, String searchPoleName,
            String filterConnectorType, String filterConnectorStatus, String filterPoleStatus) throws Exception {

        List<PoleDTO> poles = new ArrayList<>();

        StringBuilder sql = new StringBuilder();
        sql.append("SELECT p.PoleId, p.PoleName, p.Status as PoleStatus, ");
        sql.append("c.ConnectorId, c.ChargingType, c.ChargingLevel, c.MaxPowerKW, ");
        sql.append("c.Position, c.Status as ConnectorStatus, c.BasePricePerKWH, ");

        // Charging session info
        sql.append("cs.SessionId, cs.StartTime, cs.EnergyDeliveredKWH, ");
        sql.append("u.FullName as ChargingUserName, u.PhoneNumber as ChargingPhone, ");
        sql.append("v.LicensePlate, v.BrandName, v.ModelName, ");

        // Booking info - FIX: Dùng Status = 'Active' thay vì 'Confirmed'
        sql.append("b.BookingId, b.StartTime as BookingStartTime, b.EndTime as BookingEndTime, b.Status as BookingStatus, ");
        sql.append("ub.FullName as BookingUserName, ub.PhoneNumber as BookingPhone ");

        sql.append("FROM ChargingPoles p ");
        sql.append("LEFT JOIN Connectors c ON p.PoleId = c.PoleId ");

        // Join charging sessions (Active only)
        sql.append("LEFT JOIN ChargingSessions cs ON c.ConnectorId = cs.ConnectorId AND cs.Status = 'Active' ");
        sql.append("LEFT JOIN Users u ON cs.UserId = u.UserId ");
        sql.append("LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId ");

        // Join bookings - FIX: Lấy booking đang active (chưa hết hạn)
        sql.append("LEFT JOIN Bookings b ON c.ConnectorId = b.ConnectorId ");
        sql.append("    AND b.Status IN ('Active', 'Booked') "); // Lấy cả 2 status
        sql.append("    AND b.EndTime > GETDATE() "); // Chưa hết hạn
        sql.append("LEFT JOIN Users ub ON b.UserId = ub.UserId ");

        sql.append("WHERE p.StationId = ? ");
        sql.append("AND p.Status != 'Deleted' "); // Exclude deleted poles
        sql.append("AND (c.ConnectorId IS NULL OR c.Status != 'Deleted') "); // Exclude deleted connectors

        List<Object> params = new ArrayList<>();
        params.add(stationId);

        // Add filters
        if (searchPoleName != null && !searchPoleName.trim().isEmpty()) {
            sql.append("AND p.PoleName LIKE ? ");
            params.add("%" + searchPoleName.trim() + "%");
        }

        if (filterPoleStatus != null && !filterPoleStatus.trim().isEmpty()) {
            sql.append("AND p.Status = ? ");
            params.add(filterPoleStatus);
        }

        if (filterConnectorType != null && !filterConnectorType.trim().isEmpty()) {
            sql.append("AND c.ChargingType = ? ");
            params.add(filterConnectorType);
        }

        if (filterConnectorStatus != null && !filterConnectorStatus.trim().isEmpty()) {
            sql.append("AND c.Status = ? ");
            params.add(filterConnectorStatus);
        }

        sql.append("ORDER BY p.PoleName, c.Position");

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();

            Map<String, PoleDTO> poleMap = new LinkedHashMap<>();

            while (rs.next()) {
                String poleId = rs.getString("PoleId");

                // Add pole if not exists
                if (!poleMap.containsKey(poleId)) {
                    PoleDTO pole = new PoleDTO();
                    pole.setPoleId(poleId);
                    pole.setPoleName(rs.getString("PoleName"));
                    pole.setStatus(rs.getString("PoleStatus"));
                    poleMap.put(poleId, pole);
                }

                // Add connector
                String connectorId = rs.getString("ConnectorId");
                if (connectorId != null) {
                    ConnectorWithUserDTO connector = new ConnectorWithUserDTO();
                    connector.setConnectorId(connectorId);
                    connector.setType(rs.getString("ChargingType"));
                    connector.setLevel(rs.getString("ChargingLevel"));
                    connector.setPower(rs.getDouble("MaxPowerKW"));
                    connector.setPosition(rs.getString("Position"));
                    connector.setStatus(rs.getString("ConnectorStatus"));
                    connector.setPrice(rs.getDouble("BasePricePerKWH"));

                    String connStatus = rs.getString("ConnectorStatus");

                    // Debug
                    System.out.println("DEBUG - ConnectorId: " + connectorId + ", Status: " + connStatus);

                    // Priority 1: Active Charging Session
                    String sessionId = rs.getString("SessionId");
                    if (sessionId != null && "Charging".equals(connStatus)) {
                        System.out.println("DEBUG - Found charging session: " + sessionId);
                        String fullName = rs.getString("ChargingUserName");
                        String brandName = rs.getString("BrandName");
                        String modelName = rs.getString("ModelName");

                        connector.setUserName(fullName != null ? fullName : "N/A");
                        connector.setUserPhone(rs.getString("ChargingPhone"));
                        connector.setVehicle((brandName != null ? brandName : "") + " "
                                + (modelName != null ? modelName : "").trim());
                        connector.setLicensePlate(rs.getString("LicensePlate"));
                        connector.setEnergy(rs.getDouble("EnergyDeliveredKWH"));
                        connector.setStartTime(rs.getTimestamp("StartTime"));
                    } // Priority 2: Active Booking
                    else if ("Booking".equals(connStatus)) {
                        String bookingId = rs.getString("BookingId");
                        String bookingStatus = rs.getString("BookingStatus");

                        System.out.println("DEBUG - Connector has Booking status");
                        System.out.println("DEBUG - BookingId: " + bookingId + ", BookingStatus: " + bookingStatus);

                        if (bookingId != null) {
                            String bookingUserName = rs.getString("BookingUserName");
                            String bookingPhone = rs.getString("BookingPhone");

                            System.out.println("DEBUG - Found booking user: " + bookingUserName + ", Phone: " + bookingPhone);

                            connector.setUserName(bookingUserName != null ? bookingUserName : "N/A");
                            connector.setUserPhone(bookingPhone);
                            connector.setBookingId(bookingId);
                            connector.setStartTime(rs.getTimestamp("BookingStartTime"));
                            connector.setEndTime(rs.getTimestamp("BookingEndTime"));
                        } else {
                            System.out.println("DEBUG - WARNING: Connector status=Booking but no BookingId found!");
                        }
                    }

                    poleMap.get(poleId).addConnector(connector);
                }
            }

            poles.addAll(poleMap.values());
        }

        return poles;
    }
    // ✅ ADD: Handle connector stats for dashboard

    private void handleGetConnectorStats(HttpServletRequest request, HttpServletResponse response, User user)
            throws Exception {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String stationId = getStaffStation(user.getUserId());

            if (stationId == null) {
                response.getWriter().write("{\"success\": false, \"message\": \"Station not found\"}");
                return;
            }

            // Count connectors by status
            String sql = "SELECT "
                    + "COUNT(CASE WHEN c.Status = 'Charging' THEN 1 END) as chargingCount, "
                    + "COUNT(CASE WHEN c.Status = 'Available' THEN 1 END) as availableCount, "
                    + "COUNT(CASE WHEN c.Status = 'Booking' THEN 1 END) as bookingCount, "
                    + "COUNT(*) as totalCount "
                    + "FROM Connectors c "
                    + "INNER JOIN ChargingPoles p ON c.PoleId = p.PoleId "
                    + "WHERE p.StationId = ? "
                    + "AND p.Status != 'Deleted' "
                    + "AND c.Status != 'Deleted'"; // Exclude deleted poles and connectors

            try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, stationId);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String json = "{"
                            + "\"success\": true, "
                            + "\"stats\": {"
                            + "\"chargingCount\": " + rs.getInt("chargingCount") + ", "
                            + "\"availableCount\": " + rs.getInt("availableCount") + ", "
                            + "\"bookingCount\": " + rs.getInt("bookingCount") + ", "
                            + "\"totalCount\": " + rs.getInt("totalCount")
                            + "}}";

                    response.getWriter().write(json);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
        }
    }   
}
