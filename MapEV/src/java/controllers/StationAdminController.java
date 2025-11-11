package controllers;

import com.google.gson.Gson;
import dao.StationDAO;
import dao.PoleDAO;
import dao.ConnectorDAO;
import dto.ConnectorDTO;
import dto.StationDTO;
import job.EmailNotificationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/StationAdminController")
public class StationAdminController extends HttpServlet {

    private final StationDAO stationDAO = new StationDAO();
    private final PoleDAO poleDAO = new PoleDAO();
    private final ConnectorDAO connectorDAO = new ConnectorDAO();
    private final EmailNotificationService emailService = new EmailNotificationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("manageStations".equals(action)) {
            handleManageStations(request, response);
        } else if ("getStationDetail".equals(action)) {
            handleGetStationDetail(request, response);
        } else if ("getStationForEdit".equals(action)) {
            handleGetStationForEdit(request, response);
        } else if ("getConnectorForEdit".equals(action)) {
            handleGetConnectorForEdit(request, response);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("createStation".equals(action)) {
            handleCreateStation(request, response);
        } else if ("updateStationFull".equals(action)) {
            handleUpdateStationFull(request, response);
        } else if ("updateStationStatus".equals(action)) {
            handleUpdateStationStatus(request, response);
        } else if ("deleteStation".equals(action)) {
            handleDeleteStation(request, response);
        } else if ("createPole".equals(action)) {
            handleCreatePole(request, response);
        } else if ("updatePoleStatus".equals(action)) {
            handleUpdatePoleStatus(request, response);
        } else if ("deletePole".equals(action)) {
            handleDeletePole(request, response);
        } else if ("createConnector".equals(action)) {
            handleCreateConnector(request, response);
        } else if ("updateConnectorPrice".equals(action)) {
            handleUpdateConnectorPrice(request, response);
        } else if ("updateConnectorStatus".equals(action)) {
            handleUpdateConnectorStatus(request, response);
        } else if ("deleteConnector".equals(action)) {
            handleDeleteConnector(request, response);
        } else if ("updateConnectorFull".equals(action)) {
            handleUpdateConnectorFull(request, response);
        }
    }

    private void handleManageStations(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String url = "/evgrid-demo-admin/assets/admin-dashboard.jsp";

        try {
            // Read filter parameters
            String searchName = request.getParameter("searchName");
            String statusFilter = request.getParameter("statusFilter");

            // Search stations
            List<StationDTO> stations = stationDAO.searchStations(
                    searchName,
                    null,
                    null,
                    statusFilter,
                    null,
                    null,
                    null
            );

            // Calculate connector summary
            for (StationDTO station : stations) {
                List<ConnectorDTO> connectors = station.getConnectors();
                long totalConnectors = 0;
                long availableConnectors = 0;
                if (connectors != null && !connectors.isEmpty()) {
                    totalConnectors = connectors.size();
                    availableConnectors = connectors.stream()
                            .filter(c -> "Available".equalsIgnoreCase(c.getStatus()))
                            .count();
                }
                station.setConnectorSummary(availableConnectors + "/" + totalConnectors);
            }

            request.setAttribute("stationList", stations);
            request.setAttribute("view", "/evgrid-demo-admin/assets/station.jsp");
            request.setAttribute("activePage", "stations");

            // Send current filter values back
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentStatusFilter", statusFilter);

            // Get and set station statistics
            try {
                // Read includeDeleted parameter
                String includeDeletedParam = request.getParameter("includeDeleted");
                boolean includeDeleted = "true".equalsIgnoreCase(includeDeletedParam);
                
                // Read date filter parameters
                String fromDate = request.getParameter("statisticsFromDate");
                String toDate = request.getParameter("statisticsToDate");

                // Get basic station statistics (count)
                Map<String, Integer> stats = stationDAO.getStationStatistics();
                request.setAttribute("totalStations", stats.get("totalStations"));
                request.setAttribute("activeStations", stats.get("activeStations"));
                request.setAttribute("inactiveStations", stats.get("inactiveStations"));

                // Get statistics with includeDeleted flag
                Map<String, Object> allStatsMap = stationDAO.getAllStationsStatistics(fromDate, toDate, includeDeleted);

                request.setAttribute("totalRevenue", allStatsMap.get("totalRevenue"));
                request.setAttribute("totalSessions", allStatsMap.get("totalSessions"));
                request.setAttribute("totalKWh", allStatsMap.get("totalKWh"));

                // Send date range back to JSP for display
                if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                    request.setAttribute("statisticsFromDate", fromDate);
                    request.setAttribute("statisticsToDate", toDate);
                }
                
                // Send includeDeleted flag back to JSP
                request.setAttribute("includeDeleted", includeDeleted);

            } catch (Exception e) {
                System.out.println("Error loading station statistics: " + e.getMessage());
                e.printStackTrace();
                request.setAttribute("totalStations", 0);
                request.setAttribute("activeStations", 0);
                request.setAttribute("inactiveStations", 0);
                request.setAttribute("totalRevenue", 0.0);
                request.setAttribute("totalSessions", 0);
                request.setAttribute("totalKWh", 0.0);
            }

        } catch (Exception e) {
            System.out.println("Error at handleManageStations: " + e.toString());
            e.printStackTrace();
            request.setAttribute("errorMessage", "Could not load station list.");
            request.setAttribute("view", "/evgrid-demo-admin/assets/station.jsp");
            request.setAttribute("activePage", "stations");
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    private void handleGetStationDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String stationId = request.getParameter("stationId");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");

        try {
            // 1. Get station basic info with poles & connectors
            Map<String, Object> stationData = stationDAO.getStationWithPolesAndConnectors(stationId);

            // 2. Get statistics (with optional date filter)
            Map<String, Object> statistics = stationDAO.getStationStatistics(stationId, fromDate, toDate);

            // 3. Merge statistics into response
            stationData.put("totalRevenue", statistics.get("totalRevenue"));
            stationData.put("totalSessions", statistics.get("totalSessions"));
            stationData.put("totalKWh", statistics.get("totalKWh"));

            // 4. Add date range info for debugging
            if (fromDate != null && toDate != null) {
                stationData.put("dateRange", fromDate + " to " + toDate);
            } else {
                stationData.put("dateRange", "All Time");
            }

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            Gson gson = new Gson();
            response.getWriter().write(gson.toJson(stationData));

            System.out.println("[INFO] Loaded station detail: - StationAdminController.java:199" + stationId);

        } catch (Exception e) {
            System.out.println("[ERROR] handleGetStationDetail: - StationAdminController.java:202" + e.getMessage());
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"Failed to load station details\"}");
        }
    }

    private void handleCreateStation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String stationName = request.getParameter("stationName");
            String address = request.getParameter("address");
            String latitudeStr = request.getParameter("latitude");
            String longitudeStr = request.getParameter("longitude");
            String serviceHours = request.getParameter("serviceHours");
            String status = request.getParameter("status");

            if (stationName == null || stationName.trim().isEmpty()
                    || address == null || address.trim().isEmpty()
                    || latitudeStr == null || longitudeStr == null
                    || status == null) {

                request.getSession().setAttribute("error", "All required fields must be filled.");
                response.sendRedirect(request.getContextPath() + "/StationAdminController?action=manageStations");
                return;
            }

            double latitude = Double.parseDouble(latitudeStr);
            double longitude = Double.parseDouble(longitudeStr);

            if (latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) {
                request.getSession().setAttribute("error", "Invalid coordinates range.");
                response.sendRedirect(request.getContextPath() + "/StationAdminController?action=manageStations");
                return;
            }

            boolean success = stationDAO.createStation(stationName, address, latitude, longitude, serviceHours, status);

            if (success) {
//                request.getSession().setAttribute("message", "Station created successfully!");
                System.out.println("[INFO] Station created: - StationAdminController.java:243" + stationName);
            } else {
                request.getSession().setAttribute("error", "Failed to create station.");
            }

            response.sendRedirect(request.getContextPath() + "/StationAdminController?action=manageStations");

        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "Invalid number format for coordinates.");
            response.sendRedirect(request.getContextPath() + "/StationAdminController?action=manageStations");
        } catch (Exception e) {
            System.out.println("[ERROR] handleCreateStation: - StationAdminController.java:254" + e.getMessage());
            e.printStackTrace();
            request.getSession().setAttribute("error", "System error. Failed to create station.");
            response.sendRedirect(request.getContextPath() + "/StationAdminController?action=manageStations");
        }
    }

    private void handleUpdateStation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String stationId = request.getParameter("stationId");
            String stationName = request.getParameter("stationName");
            String address = request.getParameter("address");
            double latitude = Double.parseDouble(request.getParameter("latitude"));
            double longitude = Double.parseDouble(request.getParameter("longitude"));
            String serviceHours = request.getParameter("serviceHours");
            String status = request.getParameter("status");

            boolean success = stationDAO.updateStation(stationId, stationName, address, latitude, longitude, serviceHours, status);

            if (success) {
                request.getSession().setAttribute("message", "Station updated successfully!");
            } else {
                request.getSession().setAttribute("error", "Failed to update station.");
            }

            response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");

        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateStation: - StationAdminController.java:284" + e.getMessage());
            e.printStackTrace();
            request.getSession().setAttribute("error", "System error.");
            response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");
        }
    }

    private void handleUpdateStationStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String stationId = request.getParameter("stationId");
            String status = request.getParameter("status");
            String stationName = stationDAO.getStationNameById(stationId);

            System.out.println("[CONTROLLER] ===== UPDATE STATION STATUS ===== - StationAdminController.java:299");
            System.out.println("[CONTROLLER] Station: - StationAdminController.java:300" + stationName + " (" + stationId + ")");
            System.out.println("[CONTROLLER] New Status: - StationAdminController.java:301" + status);

            // NẾU ĐANG BẬT LẠI STATION → CLEANUP TRƯỚC
            if ("Active".equals(status)) {
                try {
                    job.ConnectorStatusCleanupJob cleanupJob = new job.ConnectorStatusCleanupJob();
                    int cleaned = cleanupJob.cleanupStaleConnectorStatus();
                    System.out.println("[CONTROLLER] Precleanup: - StationAdminController.java:308" + cleaned + " connectors fixed");
                } catch (Exception e) {
                    System.out.println("[CONTROLLER WARN] Cleanup failed: - StationAdminController.java:310" + e.getMessage());
                }
            }

            // UPDATE STATION (ĐỒNG BỘ - ĐỢI COMMIT XONG)
            boolean success = stationDAO.updateStationStatus(stationId, status);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                System.out.println("[CONTROLLER] Station status updated successfully - StationAdminController.java:321");

                // GỬI EMAIL + STOP SESSIONS (ĐỒNG BỘ - KHÔNG DÙNG THREAD)
                if ("Inactive".equals(status) || "Maintenance".equals(status)) {
                    try {
                        System.out.println("[CONTROLLER] Starting email notification (synchronous)... - StationAdminController.java:326");

                        // GỌI TRỰC TIẾP - KHÔNG DÙNG new Thread(...)
                        emailService.notifyStationStatusChange(stationId, stationName, status);

                        System.out.println("[CONTROLLER] Email notification completed - StationAdminController.java:331");

                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email notification failed: - StationAdminController.java:334" + e.getMessage());
                        e.printStackTrace();
                        // ❌ KHÔNG throw exception - vẫn trả về success cho admin
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Station status updated successfully\"}");

            } else {
                System.out.println("[CONTROLLER] ✗ Failed to update station status - StationAdminController.java:343");
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update station status\"}");
            }

            System.out.println("[CONTROLLER] ===== COMPLETED ===== - StationAdminController.java:347");

        } catch (Exception e) {
            System.out.println("[CONTROLLER ERROR] handleUpdateStationStatus: - StationAdminController.java:350" + e.getMessage());
            e.printStackTrace();

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleDeleteStation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String stationId = request.getParameter("stationId");

            System.out.println("[CONTROLLER] Delete station request: - StationAdminController.java:368" + stationId);

            boolean success = stationDAO.deleteStation(stationId);

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Station deleted successfully\"}");
                System.out.println("[CONTROLLER] Soft deleted station: - StationAdminController.java:374" + stationId);
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to delete station\"}");
            }

        } catch (SQLException e) {
            System.out.println("[CONTROLLER ERROR] Delete station failed: - StationAdminController.java:380" + e.getMessage());
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");

        } catch (Exception e) {
            System.out.println("[CONTROLLER ERROR] handleDeleteStation: - StationAdminController.java:384" + e.getMessage());
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"System error: " + e.getMessage() + "\"}");
        }
    }

    private void handleUpdatePoleStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String poleId = request.getParameter("poleId");
            String status = request.getParameter("status");

            Map<String, String> poleInfo = poleDAO.getPoleInfo(poleId);
            String poleName = poleInfo.get("poleName");
            String stationName = poleInfo.get("stationName");

            boolean success = poleDAO.updatePoleStatus(poleId, status);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                if ("Inactive".equals(status) || "Maintenance".equals(status)) {
                    try {
                        System.out.println("[CONTROLLER] Starting email notification for pole (synchronous)... - StationAdminController.java:409");
                        emailService.notifyPoleStatusChange(poleId, poleName, stationName, status);
                        System.out.println("[CONTROLLER] Email notification completed - StationAdminController.java:411");
                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email failed: - StationAdminController.java:413" + e.getMessage());
                        e.printStackTrace();
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Pole status updated\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update pole status\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdatePoleStatus: - StationAdminController.java:424" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleDeletePole(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String poleId = request.getParameter("poleId");

            System.out.println("[CONTROLLER] Delete pole request: - StationAdminController.java:440" + poleId);

            boolean success = poleDAO.deletePole(poleId);

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Pole deleted successfully\"}");
                System.out.println("[CONTROLLER] Soft deleted pole: - StationAdminController.java:446" + poleId);
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to delete pole\"}");
            }

        } catch (SQLException e) {
            System.out.println("[CONTROLLER ERROR] Delete pole failed: - StationAdminController.java:452" + e.getMessage());
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");

        } catch (Exception e) {
            System.out.println("[CONTROLLER ERROR] handleDeletePole: - StationAdminController.java:456" + e.getMessage());
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"System error: " + e.getMessage() + "\"}");
        }
    }

    private void handleUpdateConnectorPrice(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String connectorId = request.getParameter("connectorId");
            double newPrice = Double.parseDouble(request.getParameter("price"));

            boolean success = connectorDAO.updateConnectorPrice(connectorId, newPrice);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Price updated successfully\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update price\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateConnectorPrice: - StationAdminController.java:481" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleUpdateConnectorStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String connectorId = request.getParameter("connectorId");
            String status = request.getParameter("status");

            if ("Charging".equals(status) || "Booking".equals(status)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"message\":\"❌ Cannot manually set status to Charging or Booking.\"}");
                return;
            }

            Map<String, String> connectorInfo = connectorDAO.getConnectorInfo(connectorId);
            String connectorType = connectorInfo.get("chargingType");
            String poleName = connectorInfo.get("poleName");
            String stationName = connectorInfo.get("stationName");

            boolean success = connectorDAO.updateConnectorStatus(connectorId, status);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                if ("Unavailable".equals(status) || "Maintenance".equals(status)) {
                    try {
                        System.out.println("[CONTROLLER] Starting email notification for connector (synchronous)... - StationAdminController.java:515");
                        emailService.notifyConnectorStatusChange(connectorId, connectorType, poleName, stationName, status);
                        System.out.println("[CONTROLLER] Email notification completed - StationAdminController.java:517");
                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email failed: - StationAdminController.java:519" + e.getMessage());
                        e.printStackTrace();
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Connector status updated\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update connector status\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateConnectorStatus: - StationAdminController.java:530" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleDeleteConnector(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String connectorId = request.getParameter("connectorId");

            System.out.println("[CONTROLLER] Delete connector request: - StationAdminController.java:546" + connectorId);

            boolean success = connectorDAO.deleteConnector(connectorId);

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Connector deleted successfully\"}");
                System.out.println("[CONTROLLER] Soft deleted connector: - StationAdminController.java:552" + connectorId);
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to delete connector\"}");
            }

        } catch (SQLException e) {
            System.out.println("[CONTROLLER ERROR] Delete connector failed: - StationAdminController.java:558" + e.getMessage());
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");

        } catch (Exception e) {
            System.out.println("[CONTROLLER ERROR] handleDeleteConnector: - StationAdminController.java:562" + e.getMessage());
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"System error: " + e.getMessage() + "\"}");
        }
    }

    private void handleCreatePole(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String stationId = request.getParameter("stationId");
            String poleName = request.getParameter("poleName");
            String status = request.getParameter("status");

            if (poleName == null || poleName.trim().isEmpty()) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Pole name is required\"}");
                return;
            }

            String poleId = poleDAO.createPole(stationId, poleName, status);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (poleId != null) {
                response.getWriter().write("{\"success\":true,\"message\":\"Pole created successfully\",\"poleId\":\"" + poleId + "\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to create pole\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleCreatePole: - StationAdminController.java:594" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleCreateConnector(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String poleId = request.getParameter("poleId");

            int currentConnectorCount = connectorDAO.getConnectorCountByPole(poleId);

            if (currentConnectorCount >= 2) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"message\":\"❌ Maximum 2 connectors per pole!\"}");
                return;
            }

            String chargingType = request.getParameter("chargingType");
            String chargingLevel = request.getParameter("chargingLevel");
            String maxPowerStr = request.getParameter("maxPowerKW");
            String position = request.getParameter("position");
            String priceStr = request.getParameter("basePricePerKWH");
            String typeDescription = request.getParameter("typeDescription");
            String status = request.getParameter("status");

            if (connectorDAO.isPositionOccupied(poleId, position)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"message\":\"❌ Position already occupied!\"}");
                return;
            }

            if (poleId == null || chargingType == null || chargingLevel == null
                    || maxPowerStr == null || position == null || priceStr == null) {

                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"All required fields must be filled\"}");
                return;
            }

            double maxPowerKW = Double.parseDouble(maxPowerStr);
            double basePricePerKWH = Double.parseDouble(priceStr);

            if (maxPowerKW <= 0 || basePricePerKWH < 0) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Invalid power or price value\"}");
                return;
            }

            String connectorId = connectorDAO.createConnector(
                    poleId,
                    chargingType,
                    chargingLevel,
                    maxPowerKW,
                    position,
                    basePricePerKWH,
                    typeDescription,
                    status
            );

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (connectorId != null) {
                response.getWriter().write("{\"success\":true,\"message\":\"Connector created successfully\",\"connectorId\":\"" + connectorId + "\"}");
                System.out.println("[INFO] New connector created: - StationAdminController.java:664" + connectorId);
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to create connector\"}");
            }

        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"Invalid number format\"}");
        } catch (Exception e) {
            System.out.println("[ERROR] handleCreateConnector: - StationAdminController.java:673" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleGetStationForEdit(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String stationId = request.getParameter("stationId");

        try {
            StationDTO station = stationDAO.getStationByIdWithBookingFee(stationId);

            if (station == null) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("{\"error\":\"Station not found\"}");
                return;
            }

            Map<String, Object> data = new HashMap<>();
            data.put("stationId", station.getStationId());
            data.put("stationName", station.getName());
            data.put("address", station.getAddress());
            data.put("latitude", station.getLatitude());
            data.put("longitude", station.getLongitude());
            data.put("serviceHours", station.getServiceHours());
            data.put("status", station.getStatus());
            data.put("bookingFee", station.getBookingFee());

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            Gson gson = new Gson();
            response.getWriter().write(gson.toJson(data));

            System.out.println("[INFO] Loaded station for edit: - StationAdminController.java:711" + stationId);

        } catch (Exception e) {
            System.out.println("[ERROR] handleGetStationForEdit: - StationAdminController.java:714" + e.getMessage());
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"Failed to load station\"}");
        }
    }

    private void handleUpdateStationFull(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String stationId = request.getParameter("stationId");
            String stationName = request.getParameter("stationName");
            String address = request.getParameter("address");
            String latitudeStr = request.getParameter("latitude");
            String longitudeStr = request.getParameter("longitude");
            String serviceHours = request.getParameter("serviceHours");
            String status = request.getParameter("status");
            String bookingFeeStr = request.getParameter("bookingFee");

            if (stationId == null || stationName == null || stationName.trim().isEmpty()
                    || address == null || address.trim().isEmpty()
                    || latitudeStr == null || longitudeStr == null
                    || status == null || bookingFeeStr == null) {

                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"All required fields must be filled\"}");
                return;
            }

            double latitude = Double.parseDouble(latitudeStr);
            double longitude = Double.parseDouble(longitudeStr);
            double bookingFee = Double.parseDouble(bookingFeeStr);

            if (latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Invalid coordinates range\"}");
                return;
            }

            if (bookingFee < 0) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Booking fee cannot be negative\"}");
                return;
            }

            boolean success = stationDAO.updateStationWithBookingFee(
                    stationId, stationName, address, latitude, longitude,
                    serviceHours, status, bookingFee
            );

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Station updated successfully\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update station\"}");
            }

        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"Invalid number format\"}");
        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateStationFull: - StationAdminController.java:778" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleGetConnectorForEdit(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String connectorId = request.getParameter("connectorId");

        try {
            Map<String, Object> data = connectorDAO.getConnectorForEdit(connectorId);

            if (data == null) {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("{\"error\":\"Connector not found\"}");
                return;
            }

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            Gson gson = new Gson();
            response.getWriter().write(gson.toJson(data));

            System.out.println("[INFO] Loaded connector for edit: - StationAdminController.java:806" + connectorId);

        } catch (Exception e) {
            System.out.println("[ERROR] handleGetConnectorForEdit: - StationAdminController.java:809" + e.getMessage());
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"Failed to load connector\"}");
        }
    }

    private void handleUpdateConnectorFull(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String connectorId = request.getParameter("connectorId");
            String chargingType = request.getParameter("chargingType");
            String chargingLevel = request.getParameter("chargingLevel");
            String maxPowerStr = request.getParameter("maxPowerKW");
            String priceStr = request.getParameter("basePricePerKWH");
            String position = request.getParameter("position");
            String newStatus = request.getParameter("status");
            String typeDescription = request.getParameter("typeDescription");

            if (connectorId == null || chargingType == null || chargingLevel == null
                    || maxPowerStr == null || priceStr == null || position == null || newStatus == null) {

                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"All required fields must be filled\"}");
                return;
            }

            if ("Charging".equals(newStatus) || "Booking".equals(newStatus)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"message\":\"❌ Cannot set status to Charging or Booking. These are auto-managed by system.\"}");
                return;
            }

            if (!Arrays.asList("Available", "Unavailable", "Maintenance").contains(newStatus)) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Invalid status value. Allowed: Available, Unavailable, Maintenance\"}");
                return;
            }

            double maxPowerKW = Double.parseDouble(maxPowerStr);
            double basePricePerKWH = Double.parseDouble(priceStr);

            if (maxPowerKW <= 0 || basePricePerKWH < 0) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Invalid power or price value\"}");
                return;
            }

            Map<String, String> connectorInfo = connectorDAO.getConnectorInfo(connectorId);
            String oldStatus = connectorInfo.get("status");
            String connectorType = connectorInfo.get("chargingType");
            String poleName = connectorInfo.get("poleName");
            String stationName = connectorInfo.get("stationName");

            System.out.println("[CONTROLLER] Updating connector - StationAdminController.java:865" + connectorId);
            System.out.println("[CONTROLLER] Old Status: - StationAdminController.java:866" + oldStatus + " → New Status: " + newStatus);

            boolean success = connectorDAO.updateConnectorFull(
                    connectorId, chargingType, chargingLevel, maxPowerKW,
                    basePricePerKWH, position, newStatus, typeDescription
            );

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                System.out.println("[CONTROLLER] Connector updated successfully - StationAdminController.java:877");

                if (("Unavailable".equals(newStatus) || "Maintenance".equals(newStatus))
                        && !"Unavailable".equals(oldStatus) && !"Maintenance".equals(oldStatus)) {

                    try {
                        System.out.println("[CONTROLLER] Starting email notification & session cleanup (synchronous)... - StationAdminController.java:883");

                        emailService.notifyConnectorStatusChange(
                                connectorId, connectorType, poleName, stationName, newStatus
                        );

                        System.out.println("[CONTROLLER] Email notification completed - StationAdminController.java:889");
                        boolean forceStatus = connectorDAO.forceUpdateConnectorStatus(connectorId, newStatus);

                        if (forceStatus) {
                            System.out.println("[CONTROLLER] Force connector status back to: - StationAdminController.java:893" + newStatus);
                        } else {
                            System.out.println("[CONTROLLER] Failed to force status - StationAdminController.java:895");
                        }
                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email/cleanup failed: - StationAdminController.java:898" + e.getMessage());
                        e.printStackTrace();
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Connector updated successfully\"}");
                System.out.println("[CONTROLLER] Connector updated: - StationAdminController.java:904" + connectorId + " -> Status: " + newStatus);

            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update connector\"}");
            }

        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"Invalid number format\"}");
        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateConnectorFull: - StationAdminController.java:914" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }
}
