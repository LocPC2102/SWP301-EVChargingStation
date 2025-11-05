package utils;

public class GoogleConfig {
    // ✅ CẬP NHẬT với thông tin MỚI từ Google Console
    public static final String CLIENT_ID = "142710195331-9ufj7keaml4ft6cs8pgmsbt0cf13a836.apps.googleusercontent.com";
    public static final String CLIENT_SECRET = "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";
    public static final String REDIRECT_URI = "http://localhost:8084/MapEV/google-callback";
    
    // Google OAuth2 URLs - giữ nguyên
    public static final String GOOGLE_AUTH_URL = "https://accounts.google.com/o/oauth2/auth";
    public static final String GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token";
    public static final String GOOGLE_USER_INFO_URL = "https://www.googleapis.com/oauth2/v2/userinfo";
    
    public static String buildAuthUrl() {
        return GOOGLE_AUTH_URL + 
               "?client_id=" + CLIENT_ID +
               "&redirect_uri=" + REDIRECT_URI +
               "&scope=openid email profile" +
               "&response_type=code" +
               "&access_type=offline";
    }
}