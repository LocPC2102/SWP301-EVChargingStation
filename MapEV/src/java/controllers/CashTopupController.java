package controllers;

import com.google.gson.Gson;
import dao.CashTopupDAO;
import dao.StaffDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.NumberFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import utils.DBUtils;

@WebServlet("/CashTopupController")
public class CashTopupController extends HttpServlet {

    private CashTopupDAO cashTopupDAO = new CashTopupDAO();
    private StaffDAO staffDAO = new StaffDAO();
    private Gson gson = new Gson();

    // ✅ UPDATE doGet method
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("user");

        if (loggedUser == null || !"STAFF".equals(loggedUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String action = request.getParameter("action");

        try {
            String staffId = staffDAO.getStaffIdByUserId(loggedUser.getUserId());

            if ("getFilteredHistory".equals(action)) {
                // ✅ NEW ACTION: Handle filtered history
                handleGetFilteredHistory(request, response, staffId);
            } else if ("getMyTotalTopup".equals(action)) {
                handleGetMyTotalTopup(request, response, staffId);
                return;
            } else {
                // ✅ DEFAULT: Load page with today's data
                loadPageData(request, response, staffId);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading page: " + e.getMessage());
            request.setAttribute("view", "/evgrid-demo-staff/assets/Staff-money-management.jsp");
            request.getRequestDispatcher("/evgrid-demo-staff/assets/Staff-money-management.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("user");

        if (loggedUser == null || !"STAFF".equals(loggedUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        try {
            String staffId = staffDAO.getStaffIdByUserId(loggedUser.getUserId());

            if ("findUser".equals(action)) {
                handleFindUser(request, response);
            } else if ("processTopup".equals(action)) {
                handleProcessTopup(request, response, staffId);
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "System error: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/CashTopupController");
        }
    }

    private void handleFindUser(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        String cccd = request.getParameter("cccd");

        if (cccd == null || cccd.trim().isEmpty()) {
            request.getSession().setAttribute("errorMessage", "Please enter your CCCD number");
            response.sendRedirect(request.getContextPath() + "/CashTopupController");
            return;
        }

        User foundUser = cashTopupDAO.findUserByCCCD(cccd.trim());

        if (foundUser == null) {
            request.getSession().setAttribute("errorMessage", "No user found with CCCD number: " + cccd);
        } else if (!"Active".equalsIgnoreCase(foundUser.getStatus())) {
            request.getSession().setAttribute("warningMessage",
                    "Người dùng này có trạng thái: " + foundUser.getStatus());
            request.getSession().setAttribute("foundUser", foundUser);
        } else {
            request.getSession().setAttribute("successMessage", "User found!");
            request.getSession().setAttribute("foundUser", foundUser);
        }

        response.sendRedirect(request.getContextPath() + "/CashTopupController");
    }

    private void handleProcessTopup(HttpServletRequest request, HttpServletResponse response, String staffId)
            throws Exception {

        String userId = request.getParameter("userId");
        String amountStr = request.getParameter("amount");
        String note = request.getParameter("note");

        if (userId == null || amountStr == null || amountStr.trim().isEmpty()) {
            request.getSession().setAttribute("errorMessage", "Missing required information");
            response.sendRedirect(request.getContextPath() + "/CashTopupController");
            return;
        }

        double amount;
        try {
            amount = Double.parseDouble(amountStr);
            if (amount <= 0) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid amount");
            response.sendRedirect(request.getContextPath() + "/CashTopupController");
            return;
        }

        boolean success = cashTopupDAO.processCashTopup(userId, amount, staffId, note);

        if (success) {
            NumberFormat vn = NumberFormat.getInstance(new Locale("vi", "VN"));
            request.getSession().setAttribute("successMessage",
                    "Top-up successful: " + vn.format(amount) + " VND");
            request.getSession().removeAttribute("foundUser");
        } else {
            request.getSession().setAttribute("errorMessage", "Top-up failed");
        }

        response.sendRedirect(request.getContextPath() + "/CashTopupController");
    }

// ✅ NEW: Extract page loading logic
    private void loadPageData(HttpServletRequest request, HttpServletResponse response, String staffId)
            throws Exception {

        // Get statistics
        Map<String, Object> stats = cashTopupDAO.getTopupStatistics(staffId);
        request.setAttribute("todayTopupCount", stats.get("todayTopupCount"));
        request.setAttribute("todayTotalAmount", stats.get("todayTotalAmount"));

        // Get today's history
        List<Map<String, Object>> history = cashTopupDAO.getTodayTopupHistory(staffId);
        request.setAttribute("topupHistory", history);

        // Set active page
        request.setAttribute("activePage", "money");

        // Forward to page
        request.getRequestDispatcher("/evgrid-demo-staff/assets/Staff-money-management.jsp")
                .forward(request, response);
    }

// ✅ NEW: Handle filtered history
    private void handleGetFilteredHistory(HttpServletRequest request, HttpServletResponse response, String staffId)
            throws Exception {

        System.out.println("[DEBUG] ===== GET FILTERED TOPUP HISTORY =====");

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
            // Get filter parameters
            String fromDate = request.getParameter("fromDate");
            String toDate = request.getParameter("toDate");
            String searchCustomer = request.getParameter("searchCustomer");
            String searchCCCD = request.getParameter("searchCCCD");

            System.out.println("[DEBUG] From Date: " + fromDate);
            System.out.println("[DEBUG] To Date: " + toDate);
            System.out.println("[DEBUG] Search Customer: " + searchCustomer);
            System.out.println("[DEBUG] Search CCCD: " + searchCCCD);

            // Get filtered history
            List<Map<String, Object>> history = cashTopupDAO.getFilteredTopupHistory(
                    staffId, fromDate, toDate, searchCustomer, searchCCCD
            );

            System.out.println("[DEBUG] Found " + history.size() + " topup records");

            // Return JSON
            out.print(gson.toJson(history));

        } catch (Exception e) {
            System.out.println("[ERROR] Exception in handleGetFilteredHistory: " + e.getMessage());
            e.printStackTrace();

            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "Error loading history: " + e.getMessage());
            out.print(gson.toJson(errorResponse));
        }
    }

    private void handleGetMyTotalTopup(HttpServletRequest request, HttpServletResponse response, String staffId)
            throws Exception {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            // Get total amount from all topups by this staff (from PaymentDetails)
            String sql = "SELECT ISNULL(SUM(Amount), 0) AS totalAmount "
                    + "FROM Transactions "
                    + "WHERE TransactionType = 'Cash Topup' "
                    + "AND Status = 'Completed' "
                    + "AND PaymentDetails LIKE ?";

            try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, "%staff: " + staffId + "%");
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    double totalAmount = rs.getDouble("totalAmount");

                    String json = "{"
                            + "\"success\": true, "
                            + "\"totalAmount\": " + totalAmount
                            + "}";

                    response.getWriter().write(json);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
        }
    }
}
