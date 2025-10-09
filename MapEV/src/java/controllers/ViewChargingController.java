package controllers;

import dao.ChargingSessionDAO;
import dto.ChargingSessionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.text.NumberFormat;
import java.util.List;
import java.util.Locale;

@WebServlet(name = "ViewChargingController", urlPatterns = {"/ViewChargingController"})
public class ViewChargingController extends HttpServlet {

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

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("===== [DEBUG 0] ViewChargingController START =====");

        try {
            HttpSession session = request.getSession();
            if (session == null) {
                System.out.println("[DEBUG 1] Không tìm thấy session!");
                response.sendRedirect("index.html");
                return;
            }
            System.out.println("[DEBUG 2] Session tồn tại: " + session.getId());

            User loginUser = (User) session.getAttribute("user");
            if (loginUser == null) {
                System.out.println("[DEBUG 3] loginUser = null -> Chưa đăng nhập");
                response.sendRedirect("index.html");
                return;
            }
            System.out.println("[DEBUG 4] Logged-in UserId: " + loginUser.getUserId());

            // === LẤY DỮ LIỆU PHIÊN SẠC ===
            ChargingSessionDAO sessionDAO = new ChargingSessionDAO();

            List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
            List<ChargingSessionDTO> todaySessions = sessionDAO.getTodayChargingSessions(loginUser.getUserId());

            System.out.println("[DEBUG 5] ActiveSessions size: " + (activeSessions != null ? activeSessions.size() : 0));
            System.out.println("[DEBUG 6] TodaySessions size: " + (todaySessions != null ? todaySessions.size() : 0));

            boolean hasActiveSession = false;
            ChargingSessionDTO activeSession = null;

            if (activeSessions != null && !activeSessions.isEmpty()) {
                hasActiveSession = true;
                activeSession = activeSessions.get(0);
                System.out.println("[DEBUG 7] Active sessionId: " + activeSession.getSessionId());
                System.out.println("[DEBUG 8] Current SOC: " + activeSession.getCurrentSOC());
            } else {
                System.out.println("[DEBUG 7] No active session found");
            }

            int todayChargingCount = sessionDAO.getTodayChargingCount(loginUser.getUserId());
            double thisMonthTotalCost = sessionDAO.getThisMonthTotalCost(loginUser.getUserId());
            System.out.println("[DEBUG 9] TodayChargingCount: " + todayChargingCount);
            System.out.println("[DEBUG 10] ThisMonthTotalCost: " + thisMonthTotalCost);

            NumberFormat currencyFormat = NumberFormat.getInstance(new Locale("vi", "VN"));
            String formattedMonthCost = currencyFormat.format(thisMonthTotalCost);

            // === GỬI DỮ LIỆU QUA JSP ===
            session.setAttribute("activeSessions", activeSessions);
            session.setAttribute("todaySessions", todaySessions);
            session.setAttribute("hasActiveSession", hasActiveSession);
            session.setAttribute("activeSession", activeSession);
            session.setAttribute("todayChargingCount", todayChargingCount);
            session.setAttribute("thisMonthTotalCost", formattedMonthCost);
            System.out.println("[DEBUG 11] Attributes set to session");

            request.setAttribute("activePage", "charging");

            System.out.println("[DEBUG 12] Forwarding to dashboardDriver.jsp");
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp")
                    .forward(request, response);

            System.out.println("===== [DEBUG 13] ViewChargingController END =====");

        } catch (Exception e) {
            System.out.println("[DEBUG ERROR] Exception in ViewChargingController");
            e.printStackTrace();
            request.setAttribute("errorMessage", "Đã xảy ra lỗi khi tải thông tin phiên sạc!");
            request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp")
                    .forward(request, response);
        }
    }
}
