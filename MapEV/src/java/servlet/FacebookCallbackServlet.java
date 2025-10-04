package servlet;

import utils.FacebookConfig;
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
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/facebook-callback")
public class FacebookCallbackServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("=== FACEBOOK CALLBACK ===");

        String code = request.getParameter("code");
        String error = request.getParameter("error");

        if (error != null) {
            response.sendRedirect("login.jsp?error=access_denied");
            return;
        }

        if (code == null) {
            response.sendRedirect("login.jsp?error=invalid_code");
            return;
        }

        try {
            // Exchange code for access token
            String accessToken = exchangeCodeForToken(code);
            if (accessToken == null) {
                response.sendRedirect("login.jsp?error=token_exchange_failed");
                return;
            }

            // Get user info from Facebook
            JsonObject userInfo = getUserInfo(accessToken);
            String facebookId = userInfo.get("id").getAsString();
            String email = userInfo.has("email") ? userInfo.get("email").getAsString() : null;
            String name = userInfo.get("name").getAsString();
            String avatarUrl = getProfilePicture(facebookId, accessToken);
            System.out.println("[DEBUG] Facebook profile picture URL: " + avatarUrl);

            // Nếu không có email, chuyển hướng sang trang nhập email
            if (email == null || email.trim().isEmpty()) {
                // Truyền thông tin Facebook qua query string để dùng lại sau khi nhập email
                response.sendRedirect("facebook-link-email.jsp?facebookId=" + facebookId + "&name=" + URLEncoder.encode(name, "UTF-8") + "&avatarUrl=" + URLEncoder.encode(avatarUrl, "UTF-8"));
                return;
            }

            // Kiểm tra email đã tồn tại chưa
            User existingUser = null;
            try {
                existingUser = userDAO.getUserByEmail(email);
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            if (existingUser != null) {
                // Gộp FacebookId vào user đã có
                try {
                    String updateSql = "UPDATE Users SET FacebookId = ?, AvatarUrl = COALESCE(?, AvatarUrl), UpdatedAt = GETDATE() WHERE Email = ?";
                    try (Connection conn = utils.DBUtils.getConnection(); PreparedStatement ps = conn.prepareStatement(updateSql)) {
                        ps.setString(1, facebookId);
                        ps.setString(2, avatarUrl);
                        ps.setString(3, email);
                        ps.executeUpdate();
                    }
                    // Đăng nhập user này
                    HttpSession session = request.getSession();
                    session.setAttribute("user", userDAO.getUserByEmail(email));
                    response.sendRedirect("dashboard.jsp");
                    return;
                } catch (Exception ex) {
                    ex.printStackTrace();
                    response.sendRedirect("login.jsp?error=Gộp Facebook vào tài khoản email thất bại!");
                    return;
                }
            }

            // Nếu email chưa tồn tại, tạo user mới như bình thường
            User user = userDAO.findOrCreateSocialUser(facebookId, "Facebook", email, name, avatarUrl);
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            System.out.println("[DEBUG] Session user avatar after Facebook login: " + (user != null ? user.getAvatarUrl() : "<null-user>"));
            response.sendRedirect("dashboard.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=internal_error");
        }
    }

    private String exchangeCodeForToken(String code) throws IOException {
        String tokenUrl = FacebookConfig.FB_TOKEN_URL +
                         "?client_id=" + URLEncoder.encode(FacebookConfig.APP_ID, "UTF-8") +
                         "&client_secret=" + URLEncoder.encode(FacebookConfig.APP_SECRET, "UTF-8") +
                         "&code=" + URLEncoder.encode(code, "UTF-8") +
                         "&redirect_uri=" + URLEncoder.encode(FacebookConfig.REDIRECT_URI, "UTF-8");

        URL url = new URL(tokenUrl);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");

        if (conn.getResponseCode() == 200) {
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
                System.out.println("[FB TOKEN RESPONSE] " + response.toString());
                // Facebook có thể trả về access_token dạng query string, cần xử lý trường hợp này
                if (response.toString().startsWith("{")) {
                    JsonObject json = com.google.gson.JsonParser.parseString(response.toString()).getAsJsonObject();
                    return json.get("access_token").getAsString();
                } else {
                    // Trường hợp trả về access_token=...&token_type=...
                    String[] params = response.toString().split("&");
                    for (String param : params) {
                        if (param.startsWith("access_token=")) {
                            return param.substring("access_token=".length());
                        }
                    }
                }
            }
        }

        return null;
    }

    private JsonObject getUserInfo(String accessToken) throws IOException {
        String userInfoUrl = FacebookConfig.FB_USER_INFO_URL + "?access_token=" + URLEncoder.encode(accessToken, "UTF-8");
        URL url = new URL(userInfoUrl);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");

        if (conn.getResponseCode() == 200) {
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
                System.out.println("[FB USERINFO RESPONSE] " + response.toString());
                if (response.toString().startsWith("{")) {
                    return com.google.gson.JsonParser.parseString(response.toString()).getAsJsonObject();
                } else {
                    throw new IOException("Facebook userinfo response is not valid JSON: " + response.toString());
                }
            }
        }

        return null;
    }

    private String getProfilePicture(String facebookId, String accessToken) throws IOException {
        String pictureUrl = FacebookConfig.FB_PROFILE_PICTURE_URL.replace("{facebookId}", facebookId) +
                            "?access_token=" + URLEncoder.encode(accessToken, "UTF-8") + "&redirect=false";
        URL url = new URL(pictureUrl);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");

        if (conn.getResponseCode() == 200) {
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
                System.out.println("[FB PROFILE PIC RESPONSE] " + response.toString());
                if (response.toString().startsWith("{")) {
                    JsonObject json = com.google.gson.JsonParser.parseString(response.toString()).getAsJsonObject();
                    return json.get("data").getAsJsonObject().get("url").getAsString();
                } else {
                    throw new IOException("Facebook profile picture response is not valid JSON: " + response.toString());
                }
            }
        }

        return null;
    }
}