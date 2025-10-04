package utils;

public class FacebookConfig {
    // Thông tin từ Facebook Developers
    public static final String APP_ID = "4280474272217161";
    public static final String APP_SECRET = "e336dde45b1b0bc4b22f4c806c28a690";
    public static final String REDIRECT_URI = "http://localhost:8084/MapEV/facebook-callback";

    // Facebook OAuth2 URLs
    public static final String FB_AUTH_URL = "https://www.facebook.com/v18.0/dialog/oauth";
    public static final String FB_TOKEN_URL = "https://graph.facebook.com/v18.0/oauth/access_token";
    public static final String FB_USER_INFO_URL = "https://graph.facebook.com/v18.0/me";
    public static final String FB_PROFILE_PICTURE_URL = "https://graph.facebook.com/v18.0/{facebookId}/picture"; // Added missing field

    public static String buildAuthUrl() {
        return FB_AUTH_URL + 
               "?client_id=" + APP_ID +
               "&redirect_uri=" + REDIRECT_URI +
               "&scope=email,public_profile" +
               "&response_type=code";
    }
}