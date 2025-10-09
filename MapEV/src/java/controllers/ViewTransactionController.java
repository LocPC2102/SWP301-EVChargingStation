package controllers;

import dao.TransactionHistoryDAO;
import dao.UserDAO;
import dto.TransactionHistoryDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ViewTransactionController", urlPatterns = {"/ViewTransactionController"})
public class ViewTransactionController extends HttpServlet {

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
            System.out.println("===== [DEBUG] ViewTransactionHistory START =====");

            HttpSession session = request.getSession();
            if (session == null) {
                System.out.println("[DEBUG] Không tìm thấy session!");
            } else {
                System.out.println("[DEBUG] Session tồn tại: " + session.getId());
            }

            User loginUser = (User) session.getAttribute("user");
            if (loginUser == null) {
                System.out.println("[DEBUG] loginUser = null -> Chưa đăng nhập, chuyển hướng index.html");
                response.sendRedirect("index.html");
                return;
            }

            System.out.println("[DEBUG] UserId từ session: " + loginUser.getUserId());

            // Gọi DAO
            TransactionHistoryDAO dao = new TransactionHistoryDAO();
            System.out.println("[DEBUG] Tạo DAO thành công.");

            List<TransactionHistoryDTO> transactions = dao.getTransactionsByUserId(loginUser.getUserId());
            System.out.println("[DEBUG] DAO trả về " + (transactions != null ? transactions.size() : "null") + " giao dịch.");

            // Nếu null hoặc rỗng, cũng in ra
            if (transactions == null) {
                System.out.println("[DEBUG] transactions = null");
            } else if (transactions.isEmpty()) {
                System.out.println("[DEBUG] transactions rỗng.");
            }

            // Lưu session
            session.setAttribute("transactions", transactions);
            System.out.println("[DEBUG] Lưu transactions vào session thành công.");

            // Forward JSP
            String path = "/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp";
            System.out.println("[DEBUG] Forward tới: " + path);
            request.setAttribute("activePage", "history");
            request.getRequestDispatcher(path).forward(request, response);

            System.out.println("===== [DEBUG] ViewTransactionHistory END =====");

        } catch (Exception e) {
            System.out.println("===== [ERROR] ViewTransactionHistory gặp lỗi =====");
            e.printStackTrace(); // để in stacktrace chi tiết trên console

            // In thêm nguyên nhân gốc (nếu có)
            if (e.getCause() != null) {
                System.out.println("[CAUSE] " + e.getCause().getMessage());
            }

            request.setAttribute("error", "Không thể tải thông tin profile: " + e.getMessage());
        request.getRequestDispatcher("evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp").forward(request, response);
        }
    }

}
