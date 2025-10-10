package controllers;

import dao.ChargingSessionDAO;
import dto.ChargingSessionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "GetActiveSessionSOC", urlPatterns = {"/getActiveSessionSOC"})
public class GetActiveSessionSOC extends HttpServlet {

    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");
        if (loginUser == null) {
            System.out.println("[GetActiveSessionSOC] User not logged in");
            response.setStatus(401);
            return;
        }

        System.out.println("[GetActiveSessionSOC] Getting SOC for user: " + loginUser.getUserId());

        List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
        ChargingSessionDTO activeSession = activeSessions.isEmpty() ? null : activeSessions.get(0);

        System.out.println("[GetActiveSessionSOC] Active sessions count: " + activeSessions.size());

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        if (activeSession != null) {
            double soc = activeSession.getCurrentSOC();
            System.out.println("[GetActiveSessionSOC] Returning SOC: " + soc);
            out.print("{\"SOC\":" + soc + "}");
        } else {
            System.out.println("[GetActiveSessionSOC] No active session, returning null");
            out.print("{\"SOC\":null}");
        }
        out.flush();
    }
}
