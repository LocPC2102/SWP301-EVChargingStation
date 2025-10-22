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
import java.util.stream.Collectors;

@WebServlet(name = "ManageStationController", urlPatterns = {"/ManageStationController"})
public class ManageStationController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = "/evgrid-demo-admin/assets/admin-dashboard.jsp"; // Main template

        try {
            // --- NEW: Read Filter Parameters ---
            String searchName = request.getParameter("searchName");
            String statusFilter = request.getParameter("statusFilter");

            StationDAO dao = new StationDAO();
            // --- UPDATED: Pass filters to DAO ---
            // Pass searchName to searchText and statusFilter to the 'status' parameter of searchStations
             // Note: The original 'status' parameter in searchStations was for *connector* status.
             // We need to modify the DAO to handle *station* status filtering.
            List<StationDTO> stations = dao.searchStations(
                    searchName,      // Pass search name
                    null,            // location (not used)
                    null,            // connectorType (not used)
                    statusFilter,    // Pass station status filter (DAO needs adjustment)
                    null,            // chargingSpeed (not used)
                    null,            // minPrice (not used)
                    null             // maxPrice (not used)
            );


            // --- Keep the logic to calculate pole count ---
            for (StationDTO station : stations) {
                List<ConnectorDTO> connectors = station.getConnectors();
                long totalPoles = 0;
                if (connectors != null && !connectors.isEmpty()) {
                    totalPoles = connectors.stream()
                            .map(ConnectorDTO::getPoleId) // Ensure ConnectorDTO has getPoleId()
                            .distinct()
                            .count();
                }
                station.setConnectorSummary(String.valueOf(totalPoles));
            }
            // --- End pole count calculation ---


            request.setAttribute("stationList", stations);
            request.setAttribute("view", "/evgrid-demo-admin/assets/station.jsp");
            request.setAttribute("activePage", "stations");

            // --- NEW: Send current filter values back to JSP ---
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentStatusFilter", statusFilter);

        } catch (Exception e) {
            log("Error at ManageStationController: " + e.toString());
            e.printStackTrace();
            request.setAttribute("errorMessage", "Could not load station list.");
            request.setAttribute("view", "/evgrid-demo-admin/assets/error.jsp");
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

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