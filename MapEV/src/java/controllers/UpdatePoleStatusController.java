package controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import utils.DBUtils;
import java.io.IOException;
import java.sql.*;
import com.google.gson.Gson;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/UpdatePoleStatusController")
public class UpdatePoleStatusController extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        String poleId = request.getParameter("poleId");
        String status = request.getParameter("status");
        
        Map<String, Object> result = new HashMap<>();
        
        try {
            if (updatePoleStatus(poleId, status)) {
                result.put("success", true);
                result.put("message", "Pole status updated successfully");
            } else {
                result.put("success", false);
                result.put("message", "Failed to update pole status");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", e.getMessage());
        }
        
        response.getWriter().write(new Gson().toJson(result));
    }
    
    private boolean updatePoleStatus(String poleId, String status) throws Exception {
        String sql = "UPDATE ChargingPoles SET Status = ?, UpdatedAt = GETDATE() WHERE PoleId = ?";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setString(2, poleId);
            
            return ps.executeUpdate() > 0;
        }
    }
}