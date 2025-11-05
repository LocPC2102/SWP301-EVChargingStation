package controllers;

import com.google.gson.Gson;
import dao.StationDAO;
import dao.PoleDAO;
import dao.ConnectorDAO;
import dto.StationDTO;
import job.EmailNotificationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashMap;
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

        if ("getStationDetail".equals(action)) {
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

    private void handleGetStationDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String stationId = request.getParameter("stationId");

        try {
            Map<String, Object> stationData = stationDAO.getStationWithPolesAndConnectors(stationId);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            Gson gson = new Gson();
            response.getWriter().write(gson.toJson(stationData));

            System.out.println("[INFO] Loaded station detail: - StationAdminController.java:88" + stationId);

        } catch (Exception e) {
            System.out.println("[ERROR] handleGetStationDetail: - StationAdminController.java:91" + e.getMessage());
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
                response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");
                return;
            }

            double latitude = Double.parseDouble(latitudeStr);
            double longitude = Double.parseDouble(longitudeStr);

            if (latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) {
                request.getSession().setAttribute("error", "Invalid coordinates range.");
                response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");
                return;
            }

            boolean success = stationDAO.createStation(stationName, address, latitude, longitude, serviceHours, status);

            if (success) {
                request.getSession().setAttribute("message", "Station created successfully!");
                System.out.println("[INFO] Station created: - StationAdminController.java:132" + stationName);
            } else {
                request.getSession().setAttribute("error", "Failed to create station.");
            }

            response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");

        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "Invalid number format for coordinates.");
            response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");
        } catch (Exception e) {
            System.out.println("[ERROR] handleCreateStation: - StationAdminController.java:143" + e.getMessage());
            e.printStackTrace();
            request.getSession().setAttribute("error", "System error. Failed to create station.");
            response.sendRedirect(request.getContextPath() + "/MainController?action=manageStations");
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
            System.out.println("[ERROR] handleUpdateStation: - StationAdminController.java:173" + e.getMessage());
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

            System.out.println("[CONTROLLER] ===== UPDATE STATION STATUS ===== - StationAdminController.java:188");
            System.out.println("[CONTROLLER] Station: - StationAdminController.java:189" + stationName + " (" + stationId + ")");
            System.out.println("[CONTROLLER] New Status: - StationAdminController.java:190" + status);

            // ✅ NẾU ĐANG BẬT LẠI STATION → CLEANUP TRƯỚC
            if ("Active".equals(status)) {
                try {
                    job.ConnectorStatusCleanupJob cleanupJob = new job.ConnectorStatusCleanupJob();
                    int cleaned = cleanupJob.cleanupStaleConnectorStatus();
                    System.out.println("[CONTROLLER] Precleanup: - StationAdminController.java:197" + cleaned + " connectors fixed");
                } catch (Exception e) {
                    System.out.println("[CONTROLLER WARN] Cleanup failed: - StationAdminController.java:199" + e.getMessage());
                }
            }

            // ✅ UPDATE STATION (ĐỒNG BỘ - ĐỢI COMMIT XONG)
            boolean success = stationDAO.updateStationStatus(stationId, status);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                System.out.println("[CONTROLLER] ✓ Station status updated successfully - StationAdminController.java:210");

                // ✅ GỬI EMAIL + STOP SESSIONS (ĐỒNG BỘ - KHÔNG DÙNG THREAD)
                if ("Inactive".equals(status) || "Maintenance".equals(status)) {
                    try {
                        System.out.println("[CONTROLLER] Starting email notification (synchronous)... - StationAdminController.java:215");

                        // ✅ GỌI TRỰC TIẾP - KHÔNG DÙNG new Thread(...)
                        emailService.notifyStationStatusChange(stationId, stationName, status);

                        System.out.println("[CONTROLLER] ✓ Email notification completed - StationAdminController.java:220");

                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email notification failed: - StationAdminController.java:223" + e.getMessage());
                        e.printStackTrace();
                        // ❌ KHÔNG throw exception - vẫn trả về success cho admin
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Station status updated successfully\"}");

            } else {
                System.out.println("[CONTROLLER] ✗ Failed to update station status - StationAdminController.java:232");
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update station status\"}");
            }

            System.out.println("[CONTROLLER] ===== COMPLETED ===== - StationAdminController.java:236");

        } catch (Exception e) {
            System.out.println("[CONTROLLER ERROR] handleUpdateStationStatus: - StationAdminController.java:239" + e.getMessage());
            e.printStackTrace();

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleDeleteStation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String stationId = request.getParameter("stationId");
            String deleteType = request.getParameter("deleteType"); // "soft" or "hard"

            boolean success;
            if ("hard".equals(deleteType)) {
                success = stationDAO.hardDeleteStation(stationId);
            } else {
                success = stationDAO.deleteStation(stationId); // Soft delete
            }

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Station deleted successfully\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to delete station\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleDeleteStation: - StationAdminController.java:272" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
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
                response.getWriter().write("{\"success\":true,\"message\":\"Pole status updated\"}");

                if ("Inactive".equals(status) || "Maintenance".equals(status)) {
                    try {
                        System.out.println("[CONTROLLER] Starting email notification for pole (synchronous)... - StationAdminController.java:300");
                        emailService.notifyPoleStatusChange(poleId, poleName, stationName, status);
                        System.out.println("[CONTROLLER] ✓ Email notification completed - StationAdminController.java:302");
                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email failed: - StationAdminController.java:304" + e.getMessage());
                        e.printStackTrace();
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Pole status updated\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update pole status\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdatePoleStatus: - StationAdminController.java:315" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleDeletePole(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String poleId = request.getParameter("poleId");

            boolean success = poleDAO.deletePole(poleId);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Pole deleted successfully\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to delete pole\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleDeletePole: - StationAdminController.java:340" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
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
            System.out.println("[ERROR] handleUpdateConnectorPrice: - StationAdminController.java:366" + e.getMessage());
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
                response.getWriter().write("{\"success\":true,\"message\":\"Connector status updated\"}");

                if ("Unavailable".equals(status) || "Maintenance".equals(status)) {
                    try {
                        System.out.println("[CONTROLLER] Starting email notification for connector (synchronous)... - StationAdminController.java:402");
                        emailService.notifyConnectorStatusChange(connectorId, connectorType, poleName, stationName, status);
                        System.out.println("[CONTROLLER] ✓ Email notification completed - StationAdminController.java:404");
                    } catch (Exception e) {
                        System.out.println("[CONTROLLER ERROR] Email failed: - StationAdminController.java:406" + e.getMessage());
                        e.printStackTrace();
                    }
                }

                response.getWriter().write("{\"success\":true,\"message\":\"Connector status updated\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update connector status\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateConnectorStatus: - StationAdminController.java:417" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }

    private void handleDeleteConnector(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String connectorId = request.getParameter("connectorId");

            boolean success = connectorDAO.deleteConnector(connectorId);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"Connector deleted successfully\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to delete connector\"}");
            }

        } catch (Exception e) {
            System.out.println("[ERROR] handleDeleteConnector: - StationAdminController.java:442" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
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
            System.out.println("[ERROR] handleCreatePole: - StationAdminController.java:475" + e.getMessage());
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
                System.out.println("[INFO] New connector created: - StationAdminController.java:545" + connectorId);
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to create connector\"}");
            }

        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"Invalid number format\"}");
        } catch (Exception e) {
            System.out.println("[ERROR] handleCreateConnector: - StationAdminController.java:554" + e.getMessage());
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

            // Convert to JSON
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

            System.out.println("[INFO] Loaded station for edit: - StationAdminController.java:593" + stationId);

        } catch (Exception e) {
            System.out.println("[ERROR] handleGetStationForEdit: - StationAdminController.java:596" + e.getMessage());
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

            // Validate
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

            // Validate ranges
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

            // Update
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
            System.out.println("[ERROR] handleUpdateStationFull: - StationAdminController.java:663" + e.getMessage());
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

            System.out.println("[INFO] Loaded connector for edit: - StationAdminController.java:691" + connectorId);

        } catch (Exception e) {
            System.out.println("[ERROR] handleGetConnectorForEdit: - StationAdminController.java:694" + e.getMessage());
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
            String status = request.getParameter("status");
            String typeDescription = request.getParameter("typeDescription");

            // ✅ VALIDATION 1: Check required fields
            if (connectorId == null || chargingType == null || chargingLevel == null
                    || maxPowerStr == null || priceStr == null || position == null || status == null) {

                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"All required fields must be filled\"}");
                return;
            }

            // ✅ VALIDATION 2: Block Charging/Booking status
            if ("Charging".equals(status) || "Booking".equals(status)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"message\":\"❌ Cannot set status to Charging or Booking. These are auto-managed by system.\"}");
                return;
            }

            // ✅ VALIDATION 3: Only allow Available, Unavailable, Maintenance
            if (!Arrays.asList("Available", "Unavailable", "Maintenance").contains(status)) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Invalid status value. Allowed: Available, Unavailable, Maintenance\"}");
                return;
            }

            double maxPowerKW = Double.parseDouble(maxPowerStr);
            double basePricePerKWH = Double.parseDouble(priceStr);

            // ✅ VALIDATION 4: Check numeric ranges
            if (maxPowerKW <= 0 || basePricePerKWH < 0) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\":false,\"message\":\"Invalid power or price value\"}");
                return;
            }

            // Update
            boolean success = connectorDAO.updateConnectorFull(
                    connectorId, chargingType, chargingLevel, maxPowerKW,
                    basePricePerKWH, position, status, typeDescription
            );

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"✅ Connector updated successfully\"}");
                System.out.println("[INFO] Connector updated: - StationAdminController.java:759" + connectorId + " -> Status: " + status);
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"Failed to update connector\"}");
            }

        } catch (NumberFormatException e) {
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"Invalid number format\"}");
        } catch (Exception e) {
            System.out.println("[ERROR] handleUpdateConnectorFull: - StationAdminController.java:768" + e.getMessage());
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }
}
