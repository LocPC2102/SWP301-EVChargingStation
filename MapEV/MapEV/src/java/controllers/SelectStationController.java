package controllers;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.google.gson.JsonObject;

@WebServlet(name = "SelectStationController", urlPatterns = {"/SelectStationController"})
public class SelectStationController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        JsonObject jsonResponse = new JsonObject();
        
        try {
            String stationId = request.getParameter("stationId");
            String connectorId = request.getParameter("connectorId");
            
            if (stationId == null || stationId.trim().isEmpty() || 
                connectorId == null || connectorId.trim().isEmpty()) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Thông tin trạm không đầy đủ");
                out.print(jsonResponse.toString());
                return;
            }
            
            HttpSession session = request.getSession();
            
            // Lưu thông tin vào session
            session.setAttribute("selectedStationId", stationId);
            session.setAttribute("selectedConnectorId", connectorId);
            session.setAttribute("stationSelectionTime", System.currentTimeMillis());
            
            jsonResponse.addProperty("success", true);
            jsonResponse.addProperty("message", "Đã chọn trạm thành công");
            jsonResponse.addProperty("stationId", stationId);
            jsonResponse.addProperty("connectorId", connectorId);
            
        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Có lỗi xảy ra: " + e.getMessage());
        }
        
        out.print(jsonResponse.toString());
        out.flush();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}