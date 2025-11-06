package controllers;

import dao.ChargingSessionDAO;
import dao.SubscriptionDAO;
import dao.UserDAO;
import dao.VehicleDAO;
import dao.VehicleTemplateDAO;
import dto.ChargingSessionDTO;
import dto.SubscriptionDTO;
import dto.User;
import dto.Vehicle;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.text.NumberFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

@WebServlet(name = "ViewChargingController", urlPatterns = {"/ViewChargingController"})
public class ViewChargingController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        User user = (User) session.getAttribute("user");
        String userId = user.getUserId().toString();

        System.out.println("===== [DEBUG 0] ViewChargingController START =====");

        try {

            // ✅ NEW: ALWAYS reload subscription để đảm bảo data mới nhất
            SubscriptionDAO subscriptionDAO = new SubscriptionDAO();
            SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(userId);

            if (activeSubscription != null) {
                session.setAttribute("activeSubscription", activeSubscription);
                System.out.println("✅ [SUBSCRIPTION REFRESH] Updated subscription in session");
                System.out.println("   - Plan: " + activeSubscription.getPlanName());
                System.out.println("   - Used Free kWh: " + activeSubscription.getUsedFreeKWH() + " / " + activeSubscription.getMonthlyFreeKWH());
            } else {
                session.removeAttribute("activeSubscription");
                System.out.println("⚠️ [SUBSCRIPTION REFRESH] No active subscription found");
            }
            processRequest(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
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
            System.out.println("[DEBUG 4.1] Current Wallet Balance in Session: " + loginUser.getWalletBalance());

            // === QUAN TRỌNG: LẤY LẠI USER MỚI NHẤT TỪ DATABASE ===
            UserDAO userDAO = new UserDAO();
            User updatedUser = userDAO.getUserById(loginUser.getUserId());

            if (updatedUser != null) {
                // Cập nhật user trong session với dữ liệu mới nhất từ DB
                session.setAttribute("user", updatedUser);
                loginUser = updatedUser; // Dùng updated user cho các xử lý tiếp theo

                System.out.println("[DEBUG 4.2] User refreshed from database");
                System.out.println("[DEBUG 4.3] Updated Wallet Balance: " + updatedUser.getWalletBalance());
            } else {
                System.out.println("[WARNING] Failed to refresh user from database");
            }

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
            double todayTotalCost = sessionDAO.getTodayTotalCost(loginUser.getUserId());

            System.out.println("[DEBUG 9] TodayChargingCount: " + todayChargingCount);
            System.out.println("[DEBUG 10] ThisMonthTotalCost: " + thisMonthTotalCost);
            System.out.println("[DEBUG 10.1] TodayTotalCost: " + todayTotalCost);

//            NumberFormat currencyFormat = NumberFormat.getInstance(new Locale("vi", "VN"));
//            String formattedMonthCost = currencyFormat.format(thisMonthTotalCost);
            // Lay thong tin xe default 
            VehicleDAO vehicleDAO = new VehicleDAO();
            Vehicle defaultVehicle = vehicleDAO.getDefaultVehicleByUserId(loginUser.getUserId());
            List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(loginUser.getUserId());

            if (defaultVehicle != null) {
                session.setAttribute("defaultVehicle", defaultVehicle);
                System.out.println("[DEBUG VEHICLE] Default vehicle loaded: " + defaultVehicle.getLicensePlate());
                double totalKwhConsumed = vehicleDAO.getTotalEnergyByVehicle(defaultVehicle.getVehicleId());
                session.setAttribute("vehicleTotalKwh", totalKwhConsumed);
                System.out.println("[DEBUG VEHICLE] Total KWH consumed: " + totalKwhConsumed);
            } else {
                session.removeAttribute("defaultVehicle");
                System.out.println("[DEBUG VEHICLE] No default vehicle found for user");
            }

            // Check nếu có session nào đã được auto-stop và cần hiển thị summary
            String pendingSessionId = sessionDAO.getPendingSummarySession(loginUser.getUserId());

            if (pendingSessionId != null) {
                System.out.println("[SUMMARY] Found pending session to display: " + pendingSessionId);

                // Load session info để hiển thị modal
                ChargingSessionDTO stoppedSession = sessionDAO.getSessionByIdAfterStop(pendingSessionId);

                if (stoppedSession != null) {
                    session.setAttribute("stoppedSessionInfo", stoppedSession);
                    session.setAttribute("pendingPayment", false); // Đã thanh toán rồi
                    System.out.println("[SUMMARY] Loaded session summary for display");
                }
            }

            // === GỬI DỮ LIỆU QUA JSP ===
            session.setAttribute("activeSessions", activeSessions);
            session.setAttribute("todaySessions", todaySessions);
            session.setAttribute("hasActiveSession", hasActiveSession);
            session.setAttribute("activeSession", activeSession);
            session.setAttribute("todayChargingCount", todayChargingCount);
            session.setAttribute("thisMonthTotalCost", thisMonthTotalCost);
            session.setAttribute("todayTotalCost", todayTotalCost);
            session.setAttribute("vehicles", vehicles);

            System.out.println("[DEBUG 11] Attributes set to session");
            System.out.println("[DEBUG 11.1] Final Wallet Balance in Session: " + loginUser.getWalletBalance());

            request.setAttribute("activePage", "charging");

            // Load Vehicle Templates for Add Vehicle Modal
            VehicleTemplateDAO templateDAO = new VehicleTemplateDAO();
            List<String> brandList = templateDAO.getAllBrands();
            request.setAttribute("brandList", brandList);

            Map<String, List<String>> brandModelMap = new HashMap<>();
            for (String brand : brandList) {
                List<String> models = templateDAO.getModelsByBrand(brand);
                brandModelMap.put(brand, models);
            }
            request.setAttribute("brandModelMap", brandModelMap);

            Gson gson = new Gson();
            String brandModelJson = gson.toJson(brandModelMap);
            request.setAttribute("brandModelJson", brandModelJson);

            String successMessage = (String) request.getAttribute("SUCCESS");
            String errorMessage = (String) request.getAttribute("ERROR");

            // Nếu có parameter error từ query string, ghi đè
            String paramError = request.getParameter("error");
            if (paramError != null && !paramError.isEmpty()) {
                errorMessage = paramError; // ghi đè
            }

            if (successMessage != null) {
                request.setAttribute("SUCCESS", successMessage);
            }
            if (errorMessage != null) {
                request.setAttribute("ERROR", errorMessage);
            }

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
