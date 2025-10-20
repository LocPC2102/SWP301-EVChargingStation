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
                case "filterByType":
//                    filterByType(request, response);
                    break;
                default:
                    System.out.println("[DEBUG] Action không hợp lệ: " + action);
                    request.setAttribute("error", "Invalid action.");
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

        TransactionHistoryDAO dao = new TransactionHistoryDAO();
        List<TransactionHistoryDTO> transactions;

        transactions = dao.getTransactionsByUserId(userId);

        if (transactions == null) {
            System.out.println("[DEBUG] transactions = null");
            transactions = new ArrayList<>();
        } else if (transactions.isEmpty()) {
            System.out.println("[DEBUG] transactions rỗng.");
        } else {
            System.out.println("[DEBUG] DAO trả về " + transactions.size() + " giao dịch.");

            // Load sessions cho mỗi transaction
//        for (TransactionHistoryDTO transaction : transactions) {
//            List<ChargingSessionDTO> sessions = dao.getChargingSessionsByTransactionId(transaction.getTransactionId());
//            transaction.setChargingSessions(sessions); // Cần thêm field này vào DTO
//        }
        }

        request.setAttribute("transactions", transactions);
        request.setAttribute("activePage", "history");
        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp").forward(request, response);

        System.out.println("----- [DEBUG] handleViewTransactions END -----");
    }

    private void filterByDate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = (String) request.getAttribute("userId");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");

        TransactionHistoryDAO dao = new TransactionHistoryDAO();
        List<TransactionHistoryDTO> list = dao.getTransactionsByDateRange(userId, fromDate, toDate);

        request.setAttribute("transactions", list);
        request.setAttribute("fromDate", fromDate);
        request.setAttribute("toDate", toDate);
        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp").forward(request, response);
    }

//    private void filterByType(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        String userId = (String) request.getAttribute("userId");
//        String transactionType = request.getParameter("transactionType");
//
//        TransactionHistoryDAO dao = new TransactionHistoryDAO();
//        List<TransactionHistoryDTO> list = dao.getTransactionsByType(userId, transactionType);
//
//        request.setAttribute("transactions", list);
//        request.setAttribute("selectedType", transactionType);
//        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
//                .forward(request, response);
//    }
}
