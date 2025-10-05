package controllers;

import dao.SubscriptionDAO;
import dao.UserDAO;
import dto.SubscriptionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "ViewProfileController", urlPatterns = {"/ViewProfileController"})
public class ViewProfileController extends HttpServlet {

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
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/index.html");
                return;
            }

            // Load subscription data
            SubscriptionDAO subDAO = new SubscriptionDAO();
            SubscriptionDTO subscription = subDAO.getActiveB2CSubscriptionByUser(loginUser.getUserId());

            System.out.println("[DEBUG] ProfileController - User: " + loginUser.getUserId());
            System.out.println("[DEBUG] ProfileController - Subscription: " + (subscription != null ? subscription.getPlanName() : "null"));
            System.out.println("DEBUG avatarUrl: " + loginUser.getAvatarUrl());

//            String defaultAvtURL = "images/avtar/default-avt-2.png";
//            if (loginUser.getAvatarUrl() == null || loginUser.getAvatarUrl().trim().isEmpty()) {
//                loginUser.setAvatarUrl(defaultAvtURL);
//                System.out.println("[DEBUG] Avatar rỗng → gán default: " + defaultAvtURL);
//            }
//
            // Cập nhật lại vào session
//            session.setAttribute("user", loginUser);
            session.setAttribute("subscription", subscription);
//            session.setAttribute("defaultAvtURL", defaultAvtURL);

            // Forward tới profile page
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải thông tin profile: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/index.jsp")
                    .forward(request, response);
        }
    }
}
