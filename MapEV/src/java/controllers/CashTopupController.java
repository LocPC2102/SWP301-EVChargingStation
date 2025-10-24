package controllers;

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
import java.util.List;
import java.util.Map;

@WebServlet("/CashTopupController")
public class CashTopupController extends HttpServlet {
    
    private CashTopupDAO cashTopupDAO = new CashTopupDAO();
    private StaffDAO staffDAO = new StaffDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("user");
        
        if (loggedUser == null || !"STAFF".equals(loggedUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }
        
        try {
            // Get staff ID
            String staffId = staffDAO.getStaffIdByUserId(loggedUser.getUserId());
            
            // Get statistics
            Map<String, Object> stats = cashTopupDAO.getTopupStatistics(staffId);
            request.setAttribute("todayTopupCount", stats.get("todayTopupCount"));
            request.setAttribute("todayTotalAmount", stats.get("todayTotalAmount"));
            
            // Get today's history
            List<Map<String, Object>> history = cashTopupDAO.getTodayTopupHistory(staffId);
            request.setAttribute("topupHistory", history);
            
            // Set active page and view
            request.setAttribute("activePage", "money");
            request.setAttribute("view", "/evgrid-demo-staff/assets/Staff-money-management.jsp");
            
            // Forward to layout
            request.getRequestDispatcher("/evgrid-demo-staff/assets/staff-layout.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error loading page: " + e.getMessage());
            request.setAttribute("view", "/evgrid-demo-staff/assets/Staff-money-management.jsp");
            request.getRequestDispatcher("/evgrid-demo-staff/assets/staff-layout.jsp").forward(request, response);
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
            request.getSession().setAttribute("errorMessage", "Vui lòng nhập số CCCD");
            response.sendRedirect(request.getContextPath() + "/CashTopupController");
            return;
        }
        
        User foundUser = cashTopupDAO.findUserByCCCD(cccd.trim());
        
        if (foundUser == null) {
            request.getSession().setAttribute("errorMessage", "Không tìm thấy người dùng với CCCD: " + cccd);
        } else if (!"Active".equalsIgnoreCase(foundUser.getStatus())) {
            request.getSession().setAttribute("warningMessage", 
                "Người dùng này có trạng thái: " + foundUser.getStatus());
            request.getSession().setAttribute("foundUser", foundUser);
        } else {
            request.getSession().setAttribute("successMessage", "Tìm thấy người dùng!");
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
            request.getSession().setAttribute("errorMessage", "Thiếu thông tin bắt buộc");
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
            request.getSession().setAttribute("errorMessage", "Số tiền không hợp lệ");
            response.sendRedirect(request.getContextPath() + "/CashTopupController");
            return;
        }
        
        boolean success = cashTopupDAO.processCashTopup(userId, amount, staffId, note);
        
        if (success) {
            request.getSession().setAttribute("successMessage", 
                String.format("Nạp tiền thành công: %,.0f VND", amount));
            request.getSession().removeAttribute("foundUser");
        } else {
            request.getSession().setAttribute("errorMessage", "Nạp tiền thất bại");
        }
        
        response.sendRedirect(request.getContextPath() + "/CashTopupController");
    }
}