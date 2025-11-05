package servlet;

import utils.GoogleConfig;
import java.io.IOException;
import  jakarta.servlet.ServletException;
import  jakarta.servlet.annotation.WebServlet;
import  jakarta.servlet.http.HttpServlet;
import  jakarta.servlet.http.HttpServletRequest;
import  jakarta.servlet.http.HttpServletResponse;

@WebServlet("/google-login")
public class GoogleLoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Redirect đến Google OAuth
        String googleAuthUrl = GoogleConfig.buildAuthUrl();
        response.sendRedirect(googleAuthUrl);
    }
}