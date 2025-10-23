package controllers;

import dao.StationDAO;
import dto.ConnectorDTO;
import dto.StationDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.DoubleSummaryStatistics;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet(name = "ManageStationController", urlPatterns = {"/ManageStationController"})
public class ManageStationController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = "/evgrid-demo-admin/assets/admin-dashboard.jsp"; // Main template

        try {
            // --- Read Filter Parameters (Keep as is) ---
            String searchName = request.getParameter("searchName");
            String statusFilter = request.getParameter("statusFilter"); // This is STATION status filter

            StationDAO dao = new StationDAO();

            // --- Modify DAO call if needed ---
            // Adjust the searchStations method in DAO if the 'status' parameter
            // wasn't originally intended for STATION status.
            // For now, assuming searchStations filters by STATION status when passed.
            List<StationDTO> stations = dao.searchStations(
                    searchName,
                    null,
                    null,
                    statusFilter, // Pass station status filter
                    null,
                    null,
                    null
            );

            // --- Calculate pole/connector summary (Keep as is) ---
            for (StationDTO station : stations) {
                List<ConnectorDTO> connectors = station.getConnectors(); // Fetch connectors if not already done by searchStations
                 long totalConnectors = 0;
                 long availableConnectors = 0;
                 if (connectors != null && !connectors.isEmpty()) {
                     totalConnectors = connectors.size();
                     availableConnectors = connectors.stream()
                                                    .filter(c -> "Available".equalsIgnoreCase(c.getStatus()))
                                                    .count();
                 }
                // Updated summary format: Available/Total
                 station.setConnectorSummary(availableConnectors + "/" + totalConnectors);
            }
            // --- End summary calculation ---


            request.setAttribute("stationList", stations);
            request.setAttribute("view", "/evgrid-demo-admin/assets/station.jsp");
            request.setAttribute("activePage", "stations");

            // --- Send current filter values back (Keep as is) ---
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentStatusFilter", statusFilter);


            // --- NEW: GET AND SET STATION STATISTICS ---
            try {
                Map<String, Integer> stats = dao.getStationStatistics();
                request.setAttribute("totalStations", stats.get("totalStations"));
                request.setAttribute("activeStations", stats.get("activeStations"));
                request.setAttribute("inactiveStations", stats.get("inactiveStations"));
            } catch (Exception e) {
                log("Error loading station statistics: " + e.getMessage(), e);
                // Set default values on error
                request.setAttribute("totalStations", 0);
                request.setAttribute("activeStations", 0);
                request.setAttribute("inactiveStations", 0);
            }
            // --- END NEW STATISTICS ---


        } catch (Exception e) {
            log("Error at ManageStationController: " + e.toString());
            e.printStackTrace();
            request.setAttribute("errorMessage", "Could not load station list.");
            // Decide where to show error, maybe stay on station page with error
             request.setAttribute("view", "/evgrid-demo-admin/assets/station.jsp");
             request.setAttribute("activePage", "stations");
             // request.setAttribute("view", "/evgrid-demo-admin/assets/error.jsp"); // Option B
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    // doGet and doPost remain the same, calling processRequest
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}