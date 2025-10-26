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

@WebServlet("/UpdateConnectorStatusController")
public class UpdateConnectorStatusController extends HttpServlet {
    
    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException {
    
    String connectorId = request.getParameter("connectorId");
    String status = request.getParameter("status");
    
    try {
        if (updateConnectorStatus(connectorId, status)) {
            // Redirect về pole-connector-management sau khi cập nhật thành công
            response.sendRedirect(request.getContextPath() + "/PoleConnectorController");
        } else {
            // Nếu thất bại, hiển thị lỗi và giữ nguyên trang
            request.setAttribute("errorMessage", "Failed to update connector status");
            request.getRequestDispatcher("/evgrid-demo-staff/assets/Staff-edit-status.jsp").forward(request, response);
        }
    } catch (Exception e) {
        // Nếu có lỗi, hiển thị lỗi và giữ nguyên trang
        request.setAttribute("errorMessage", "Error: " + e.getMessage());
        request.getRequestDispatcher("/evgrid-demo-staff/assets/Staff-edit-status.jsp").forward(request, response);
    }
}
    private boolean updateConnectorStatus(String connectorId, String status) throws Exception {
        String sql = "UPDATE Connectors SET Status = ? WHERE ConnectorId = ?";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setString(2, connectorId);
            
            return ps.executeUpdate() > 0;
        }
    }
}