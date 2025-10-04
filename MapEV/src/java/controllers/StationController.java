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
            StationDAO dao = new StationDAO();
            List<StationDTO> stations = dao.getAllStations();

            // Debug chi tiết từng station
            System.out.println("=== StationController Debug ===");
            System.out.println("Total stations found: " + stations.size());
            
            for (int i = 0; i < stations.size(); i++) {
                StationDTO station = stations.get(i);
                System.out.println("Station " + (i+1) + ":");
                System.out.println("  - stationId: " + station.getStationId());
                System.out.println("  - name: " + station.getName());
                System.out.println("  - address: " + station.getAddress());
                System.out.println("  - latitude: " + station.getLatitude());
                System.out.println("  - longitude: " + station.getLongitude());
                System.out.println("  - status: " + station.getStatus());
                System.out.println("  - connectorSummary: " + station.getConnectorSummary());
            }

            Gson gson = new Gson();
            String json = gson.toJson(stations);
            
            System.out.println("JSON Output:");
            System.out.println(json);
            System.out.println("================================");

            response.getWriter().print(json);
            
        } catch (Exception e) {
            System.err.println("StationController Error: " + e.getMessage());
            e.printStackTrace();
            response.getWriter().print("[]");
        }
    }
}