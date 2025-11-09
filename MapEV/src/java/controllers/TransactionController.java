package controllers;

import dao.TransactionDAO;
import dto.TransactionDTO;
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
                    filterByTransactionType(request, response);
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

        String pageParam = request.getParameter("page");
        int page = 1;
        if (pageParam != null) {
            try {
                page = Integer.parseInt(pageParam);
                if (page < 1) {
                    page = 1;
                }
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        int pageSize = 20;

        TransactionDAO dao = new TransactionDAO();

        // Lấy tổng số transactions
        int totalTransactions = dao.getTotalTransactionCount(userId);
        int totalPages = (int) Math.ceil((double) totalTransactions / pageSize);

        // Lấy transactions cho trang hiện tại
        List<TransactionDTO> transactions = dao.getTransactionsByUserId(userId, page, pageSize);

        if (transactions == null) {
            System.out.println("[DEBUG] transactions = null");
            transactions = new ArrayList<>();
        } else {
            System.out.println("[DEBUG] Trang " + page + "/" + totalPages + " có " + transactions.size() + " giao dịch.");
        }

        request.setAttribute("transactions", transactions);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalTransactions", totalTransactions);
        request.setAttribute("activePage", "history");
        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp").forward(request, response);

        System.out.println("----- [DEBUG] handleViewTransactions END -----");
    }

    private void filterByDate(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = (String) request.getAttribute("userId");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");

        // Lấy page parameter
        String pageParam = request.getParameter("page");
        int page = 1;
        if (pageParam != null) {
            try {
                page = Integer.parseInt(pageParam);
                if (page < 1) {
                    page = 1;
                }
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        TransactionDAO dao = new TransactionDAO();

        // Lấy tất cả transactions theo date range
        List<TransactionDTO> allTransactions = dao.getTransactionsByDateRange(userId, fromDate, toDate);

        // Tính pagination
        int pageSize = 20;
        int totalTransactions = allTransactions.size();
        int totalPages = (int) Math.ceil((double) totalTransactions / pageSize);

        // Đảm bảo page không vượt quá totalPages
        if (page > totalPages && totalPages > 0) {
            page = totalPages;
        }

        // Lấy transactions cho trang hiện tại
        int fromIndex = (page - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, totalTransactions);

        List<TransactionDTO> pageTransactions = totalTransactions > 0
                ? allTransactions.subList(fromIndex, toIndex)
                : new ArrayList<>();

        request.setAttribute("transactions", pageTransactions);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalTransactions", totalTransactions);
        request.setAttribute("fromDate", fromDate);
        request.setAttribute("toDate", toDate);
        request.setAttribute("isFiltered", true);
        request.setAttribute("activePage", "history");

        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
                .forward(request, response);
    }

    private void filterByTransactionType(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = (String) request.getAttribute("userId");
        String transactionType = request.getParameter("transactionType");

        System.out.println("[DEBUG] filterByTransactionType - userId: " + userId + ", type: " + transactionType);

        // Lấy page parameter
        String pageParam = request.getParameter("page");
        int page = 1;
        if (pageParam != null) {
            try {
                page = Integer.parseInt(pageParam);
                if (page < 1) {
                    page = 1;
                }
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        int pageSize = 20;

        TransactionDAO dao = new TransactionDAO();

        // Lấy tổng số transactions theo type
        int totalTransactions = dao.getTotalTransactionCount(userId, transactionType);
        int totalPages = (int) Math.ceil((double) totalTransactions / pageSize);

        // Đảm bảo page không vượt quá totalPages
        if (page > totalPages && totalPages > 0) {
            page = totalPages;
        }

        // Lấy transactions cho trang hiện tại theo type
        List<TransactionDTO> transactions = dao.getTransactionsByUserId(userId, page, pageSize, transactionType);

        if (transactions == null) {
            System.out.println("[DEBUG] transactions = null");
            transactions = new ArrayList<>();
        } else {
            System.out.println("[DEBUG] Trang " + page + "/" + totalPages + " có " + transactions.size() + " giao dịch (type: " + transactionType + ").");
        }

        request.setAttribute("transactions", transactions);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalTransactions", totalTransactions);
        request.setAttribute("transactionType", transactionType);
        request.setAttribute("isFilteredByType", true);
        request.setAttribute("activePage", "history");

        request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp")
                .forward(request, response);
    }
}
