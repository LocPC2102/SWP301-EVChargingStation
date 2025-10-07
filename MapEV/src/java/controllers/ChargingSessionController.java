package controllers;

import dao.ChargingSessionDAO;
import dto.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ChargingSessionController", urlPatterns = {"/chargingSession"})
public class ChargingSessionController extends HttpServlet {
    
    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");
        
        if (loginUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        if ("startRandomSession".equals(action)) {
            // Bắt đầu phiên sạc tự động
            boolean success = sessionDAO.startRandomChargingSession(loginUser.getUserId());
            
            if (success) {
                response.sendRedirect("dashboardDriver.jsp");
            } else {
                response.sendRedirect("dashboardDriver.jsp?error=Không thể bắt đầu sạc");
            }
            
        } else if ("stopSession".equals(action)) {
            String sessionId = request.getParameter("sessionId");
            
            if (sessionId != null && !sessionId.isEmpty()) {
                boolean success = sessionDAO.stopChargingSession(sessionId);
                response.sendRedirect("dashboardDriver.jsp");
            } else {
                response.sendRedirect("dashboardDriver.jsp?error=Session không hợp lệ");
            }
            
        } else {
            response.sendRedirect("dashboardDriver.jsp");
        }
    }
}