package controllers;

import com.google.gson.Gson;
import dao.StationDAO;
import dto.StationDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/StationController")
public class StationController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            // Get search parameters
            String searchText = request.getParameter("search");
            String location = request.getParameter("location");
            String connectorType = request.getParameter("connectorType");
            String status = request.getParameter("status");
            String chargingSpeed = request.getParameter("chargingSpeed");
            String minPriceStr = request.getParameter("minPrice");
            String maxPriceStr = request.getParameter("maxPrice");
            
            Double minPrice = null;
            Double maxPrice = null;
            
            if (minPriceStr != null && !minPriceStr.trim().isEmpty()) {
                try { minPrice = Double.parseDouble(minPriceStr); } catch (NumberFormatException e) {}
            }
            if (maxPriceStr != null && !maxPriceStr.trim().isEmpty()) {
                try { maxPrice = Double.parseDouble(maxPriceStr); } catch (NumberFormatException e) {}
            }

            StationDAO dao = new StationDAO();
            List<StationDTO> stations = dao.searchStations(searchText, location, connectorType, 
                                                         status, chargingSpeed, minPrice, maxPrice);

            System.out.println("=== StationController Search Debug ===");
            System.out.println("Search params - text:" + searchText + ", connectorType:" + connectorType + 
                             ", status:" + status + ", speed:" + chargingSpeed);
            System.out.println("Found stations: " + stations.size());

            Gson gson = new Gson();
            String json = gson.toJson(stations);
            response.getWriter().print(json);
            
        } catch (Exception e) {
            System.err.println("StationController Error: " + e.getMessage());
            e.printStackTrace();
            response.getWriter().print("[]");
        }
    }
}