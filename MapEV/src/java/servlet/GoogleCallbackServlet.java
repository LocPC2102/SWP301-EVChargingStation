package servlet;

import utils.GoogleConfig;
import dao.UserDAO;
import dto.User;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

import java.io.*;
import java.net.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/google-callback")
public class GoogleCallbackServlet extends HttpServlet {
    
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html; charset=UTF-8");
    System.out.println("=== GOOGLE CALLBACK ===");
        
        String code = request.getParameter("code");
        String error = request.getParameter("error");
        
        // Handle cancel/deny
        if (error != null) {
            System.out.println("User cancelled: " + error);
            if ("access_denied".equals(error)) {
                response.sendRedirect("login.jsp?cancelled=true");
                return;
            }
            response.sendRedirect("login.jsp?error=" + URLEncoder.encode("Google login failed", "UTF-8"));
            return;
        }
        
        if (code == null) {
            response.sendRedirect("login.jsp?error=" + URLEncoder.encode("No code received", "UTF-8"));
            return;
        }
        
        try {
            // Get access token
            String accessToken = exchangeCodeForToken(code);
            
            if (accessToken != null) {
                // Get user info
                JsonObject userInfo = getUserInfo(accessToken);
                System.out.println("[RAW GOOGLE JSON] " + userInfo.toString());

                String googleId = userInfo.get("id").getAsString();
                String email = userInfo.get("email").getAsString();
                String name = userInfo.get("name").getAsString();
                String picture = userInfo.has("picture") ? userInfo.get("picture").getAsString() : null;

                // Save to database using UserDAO
                System.out.println("[DEBUG] Google picture URL: " + picture);
                User user = userDAO.findOrCreateSocialUser(googleId, "Google", email, name, picture);
                
                if (user != null) {
                    // Save to session
                    HttpSession session = request.getSession();
                    session.setAttribute("user", user);
                    System.out.println("[DEBUG] Session user avatar after Google login: " + user.getAvatarUrl());
                    session.setAttribute("userId", user.getUserId());
                    session.setAttribute("userEmail", user.getEmail());
                    session.setAttribute("userRole", user.getRole());
                    session.setAttribute("loginProvider", "Google");
                    
                    System.out.println("✅ Google login successful");
                    response.sendRedirect("dashboard.jsp");
                } else {
                    response.sendRedirect("login.jsp?error=" + URLEncoder.encode("Failed to save user", "UTF-8"));
                }
            } else {
                response.sendRedirect("login.jsp?error=" + URLEncoder.encode("Failed to get token", "UTF-8"));
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=" + URLEncoder.encode(e.getMessage(), "UTF-8"));
        }
    }
    
    private String exchangeCodeForToken(String code) throws IOException {
        URL url = new URL(GoogleConfig.GOOGLE_TOKEN_URL);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
        conn.setDoOutput(true);
        
        String postData = "client_id=" + URLEncoder.encode(GoogleConfig.CLIENT_ID, "UTF-8") +
                         "&client_secret=" + URLEncoder.encode(GoogleConfig.CLIENT_SECRET, "UTF-8") +
                         "&code=" + URLEncoder.encode(code, "UTF-8") +
                         "&grant_type=authorization_code" +
                         "&redirect_uri=" + URLEncoder.encode(GoogleConfig.REDIRECT_URI, "UTF-8");
        
        try (OutputStream os = conn.getOutputStream()) {
            os.write(postData.getBytes("UTF-8"));
        }
        
        if (conn.getResponseCode() == 200) {
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
                JsonObject tokenResponse = JsonParser.parseString(response.toString()).getAsJsonObject();
                return tokenResponse.get("access_token").getAsString();
            }
        }
        
        return null;
    }
    
    private JsonObject getUserInfo(String accessToken) throws IOException {
        URL url = new URL(GoogleConfig.GOOGLE_USER_INFO_URL + "?access_token=" + accessToken);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
            StringBuilder response = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                response.append(line);
            }
            return JsonParser.parseString(response.toString()).getAsJsonObject();
        }
    }
}