//package controllers;
//
//import dao.SubscriptionDAO;
//import dto.SubscriptionDTO;
//import dto.User;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.*;
//import java.io.IOException;
//
//@WebServlet(name = "SubscriptionController", urlPatterns = {"/SubscriptionController"})
//public class SubscriptionController extends HttpServlet {
//
//    private final SubscriptionDAO subscriptionDAO = new SubscriptionDAO(); // Khởi tạo DAO
//
//    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        HttpSession session = request.getSession();
//        User loginUser = (User) session.getAttribute("user");
//
//        if (loginUser == null) {
//            response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/index.html");
//            return;
//        }
//
//        try {
//            String userId = loginUser.getUserId();
//            SubscriptionDTO subscription = subscriptionDAO.getActiveB2CSubscriptionByUser(userId);
//
//            request.setAttribute("subscription", subscription);
//            request.getRequestDispatcher("/profile.jsp").forward(request, response);
//
//        } catch (Exception e) {
//            e.printStackTrace();
//            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
//            request.getRequestDispatcher("/profile.jsp").forward(request, response);
//        }
//    }
//
//    // Nếu muốn hỗ trợ POST (ví dụ form submit), có thể gọi doGet
//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        doGet(request, response);
//    }
//}
