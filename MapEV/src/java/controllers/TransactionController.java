package controllers;

import dao.TransactionHistoryDAO;
import dto.ChargingSessionDTO;
import dto.TransactionHistoryDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "TransactionController", urlPatterns = {"/TransactionController"})
public class TransactionController extends HttpServlet {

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
        try {
            System.out.println("----- [DEBUG] TransactionController processRequest START -----");

            HttpSession session = request.getSession(false);
            if (session == null) {
                response.sendRedirect("index.html");
                return;
            }

            User loginUser = (User) session.getAttribute("user");
            if (loginUser == null) {
                response.sendRedirect("index.html");
                return;
            }

            request.setAttribute("userId", loginUser.getUserId());
            request.setAttribute("role", loginUser.getRole());
            request.setAttribute("companyId", loginUser.getCompanyId());

            String action = request.getParameter("action");
            if (action == null) {
                action = "view"; // mặc định
            }

            System.out.println("===== [DEBUG] TransactionController START | action = " + action + " =====");

            switch (action) {
                case "view":
                    handleViewTransactions(request, response);
                    break;
                case "filterByDate":
                    filterByDate(request, response);
                    break;
//            case "dropSession": // Thêm case mới
//                handleDropSession(request, response);
//                break;
                default:
                    System.out.println("[DEBUG] Action không hợp lệ: " + action);
                    request.setAttribute("error", "Hành động không hợp lệ.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
                            .forward(request, response);
            }

        } catch (Exception e) {
            System.out.println("===== [ERROR] processRequest gặp lỗi =====");
            e.printStackTrace();

            request.setAttribute("error", "Không thể xử lý yêu cầu: " + e.getMessage());
            request.setAttribute("transactions", new ArrayList<>());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
                    .forward(request, response);
        }
    }
private void handleViewTransactions(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    String userId = (String) request.getAttribute("userId");
    String role = (String) request.getAttribute("role");
    String companyId = (String) request.getAttribute("companyId");

    TransactionHistoryDAO dao = new TransactionHistoryDAO();
    List<TransactionHistoryDTO> transactions;

    if ("COMPANY".equals(role) && companyId != null) {
        transactions = dao.getTransactionsByCompanyId(companyId);
    } else {
        transactions = dao.getTransactionsByUserId(userId);
    }

    if (transactions == null) {
        System.out.println("[DEBUG] transactions = null");
        transactions = new ArrayList<>();
    } else if (transactions.isEmpty()) {
        System.out.println("[DEBUG] transactions rỗng.");
    } else {
        System.out.println("[DEBUG] DAO trả về " + transactions.size() + " giao dịch.");
        
        // Load sessions cho mỗi transaction
        for (TransactionHistoryDTO transaction : transactions) {
            List<ChargingSessionDTO> sessions = dao.getChargingSessionsByTransactionId(transaction.getTransactionId());
            transaction.setChargingSessions(sessions); // Cần thêm field này vào DTO
        }
    }

    request.setAttribute("transactions", transactions);
    request.setAttribute("activePage", "history");
    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
            .forward(request, response);

    System.out.println("----- [DEBUG] handleViewTransactions END -----");
}
    //run
//    private void handleViewTransactions(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        String userId = (String) request.getAttribute("userId");
//        String role = (String) request.getAttribute("role");
//        String companyId = (String) request.getAttribute("companyId");
//
//        TransactionHistoryDAO dao = new TransactionHistoryDAO();
//        List<TransactionHistoryDTO> transactions;
//
//        if ("COMPANY".equals(role) && companyId != null) {
//            transactions = dao.getTransactionsByCompanyId(companyId);
//        } else {
//            transactions = dao.getTransactionsByUserId(userId);
//        }
//
//        if (transactions == null) {
//            System.out.println("[DEBUG] transactions = null");
//            transactions = new ArrayList<>();
//        } else if (transactions.isEmpty()) {
//            System.out.println("[DEBUG] transactions rỗng.");
//        } else {
//            System.out.println("[DEBUG] DAO trả về " + transactions.size() + " giao dịch.");
//        }
//
//        request.setAttribute("transactions", transactions);
//        request.setAttribute("activePage", "history");
//        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
//                .forward(request, response);
//
//        System.out.println("----- [DEBUG] handleViewTransactions END -----");
//    }

    private void filterByDate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = (String) request.getAttribute("userId");
        String role = (String) request.getAttribute("role");
        String companyId = (String) request.getAttribute("companyId");

        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");

        TransactionHistoryDAO dao = new TransactionHistoryDAO();
        List<TransactionHistoryDTO> list;

        if ("COMPANY".equals(role) && companyId != null) {
            list = dao.getTransactionsByDateRange(companyId, fromDate, toDate);
        } else {
            list = dao.getTransactionsByDateRange(userId, fromDate, toDate);
        }

        request.setAttribute("transactions", list);
        request.setAttribute("fromDate", fromDate);
        request.setAttribute("toDate", toDate);
        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp").forward(request, response);
    }

// Thêm method mới để xử lý dropdown session
private void handleDropSession(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    response.setContentType("application/json");
    response.setCharacterEncoding("UTF-8");

    String transactionId = request.getParameter("transactionId");

    if (transactionId == null || transactionId.trim().isEmpty()) {
        response.getWriter().write("{\"error\": \"Transaction ID is required\"}");
        return;
    }

    try {
        TransactionHistoryDAO dao = new TransactionHistoryDAO();
        List<ChargingSessionDTO> sessions = dao.getChargingSessionsByTransactionId(transactionId);

        // Convert to JSON
        StringBuilder json = new StringBuilder();
        json.append("{\"sessions\": [");

        for (int i = 0; i < sessions.size(); i++) {
            ChargingSessionDTO session = sessions.get(i);
            if (i > 0) {
                json.append(",");
            }

            json.append("{")
                    .append("\"sessionId\":\"").append(escapeJson(session.getSessionId())).append("\",")
                    .append("\"startTime\":\"").append(session.getStartTime() != null
                    ? new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(session.getStartTime()) : "").append("\",")
                    .append("\"endTime\":\"").append(session.getEndTime() != null
                    ? new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(session.getEndTime()) : "").append("\",")
                    .append("\"stationName\":\"").append(escapeJson(session.getStationName())).append("\",")
                    .append("\"stationAddress\":\"").append(escapeJson("")).append("\",") // Cần thêm field này vào DTO nếu cần
                    .append("\"licensePlate\":\"").append(escapeJson(session.getLicensePlate())).append("\",")
                    .append("\"chargingType\":\"").append(escapeJson("")).append("\",") // Cần mapping từ connector
                    .append("\"energyDelivered\":").append(session.getEnergyDeliveredkWh()).append(",")
                    .append("\"totalCost\":").append(session.getTotalCost()).append(",")
                    .append("\"percentCharged\":\"").append(session.getChargedPercentageFormatted()).append("\"")
                    .append("}");
        }

        json.append("]}");
        response.getWriter().write(json.toString());

    } catch (Exception e) {
        System.out.println("[ERROR] handleDropSession: " + e.getMessage());
        e.printStackTrace();
        response.getWriter().write("{\"error\": \"" + escapeJson(e.getMessage()) + "\"}");
    }
}

    private String escapeJson(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }
}
