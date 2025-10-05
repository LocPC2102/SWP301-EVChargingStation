package controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "MainController", urlPatterns = {"/MainController"})
public class MainController extends HttpServlet {

    private static final String WELCOME_PAGE = "welcome.jsp";
    private static final String MAP_PAGE = "map.jsp";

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
        String url = WELCOME_PAGE; // mặc định

        try {
            String action = request.getParameter("action");
            if ("findStation".equals(action)) {
                url = MAP_PAGE;   // chuyển đến map.jsp
            } else if (action.equalsIgnoreCase("updateUserInfo")) {
                url = "UpdateController";
            }else if (action.equalsIgnoreCase("logout")) {
                url = "LogoutController";
            }else if (action.equalsIgnoreCase("login")) {
                url = "LoginServlet";
            }else if (action.equalsIgnoreCase("register")) {
                url = "RegisterServlet";
            }else if (action.equalsIgnoreCase("forgotPassword")) {
                url = "ForgotPasswordServlet";
            }else if (action.equalsIgnoreCase("updateAvt")) {
                url = "UpdateAvtController";
            }
        } catch (Exception e) {
            log("Error at MainController: " + e.toString());
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }
}
