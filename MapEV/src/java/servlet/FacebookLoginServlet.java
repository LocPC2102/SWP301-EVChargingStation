package servlet;

import utils.FacebookConfig;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/facebook-login")
public class FacebookLoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("=== FACEBOOK LOGIN SERVLET ===");
        System.out.println("Building Facebook Auth URL...");
        
        // Tạo URL để redirect đến Facebook
        String facebookAuthUrl = FacebookConfig.buildAuthUrl();
        System.out.println("Auth URL: " + facebookAuthUrl);
        
        // Redirect người dùng đến Facebook OAuth
        response.sendRedirect(facebookAuthUrl);
    }
}