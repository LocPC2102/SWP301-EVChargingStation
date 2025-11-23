package servlet;

import dao.StaffDAO;
import dao.SubscriptionDAO;
import dao.UserDAO;
import dto.StaffDTO;
import dto.SubscriptionDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Login Servlet (with debug logs)
 */
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;
    private SubscriptionDAO subscriptionDAO;
    private StaffDAO staffDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        subscriptionDAO = new SubscriptionDAO();
        staffDAO = new StaffDAO();
        System.out.println("✅ [INIT] LoginServlet initialized successfully!");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        System.out.println("\n=== [LOGIN REQUEST] ===");

        // Get parameters
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("📩 Email: " + email);
        System.out.println("🔑 Password: " + password);

        // Validate input
        if (email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            System.out.println("❌ [ERROR] Missing email or password!");
            response.sendRedirect(request.getContextPath() + "/index.html?error=missing_fields");
            return;
        }

        // Authenticate user
        User user = null;
        try {
            System.out.println("🔍 Checking user in database...");
            user = userDAO.loginUser(email, password);
        } catch (Exception ex) {
            Logger.getLogger(LoginServlet.class.getName()).log(Level.SEVERE, null, ex);
            System.out.println("💥 [EXCEPTION] " + ex.getMessage());

            response.sendRedirect(request.getContextPath() + "/index.html?error=system_error");
            return;
        }

        if (user != null) {
            // Login successful
            System.out.println("✅ [SUCCESS] Login successful for user: " + user.getEmail());
            System.out.println("🧑‍💼 Role: " + user.getRole());

            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("userRole", user.getRole());
            System.out.println("💰 WalletBalance: " + user.getWalletBalance());
            boolean hasPassword = (user.getPasswordHash() != null && !user.getPasswordHash().isEmpty());
            session.setAttribute("hasPassword", hasPassword);
            System.out.println("🔑 hasPassword flag: " + hasPassword);
            System.out.println("🔑 PasswordHash in user object: " + (user.getPasswordHash() != null ? "EXISTS" : "NULL"));
            
            // Load staff status if user is STAFF role
            if ("STAFF".equalsIgnoreCase(user.getRole())) {
                try {
                    System.out.println("🔍 Loading staff info for userId: " + user.getUserId());
                    StaffDTO staffInfo = staffDAO.getByUserId(user.getUserId().toString());
                    
                    if (staffInfo != null) {
                        session.setAttribute("staffStatus", staffInfo.getStatus());
                        session.setAttribute("staffId", staffInfo.getStaffId());
                        session.setAttribute("stationId", staffInfo.getStationId());
                        System.out.println("✅ [STAFF] Loaded staff status: " + staffInfo.getStatus());
                        System.out.println("   - Staff ID: " + staffInfo.getStaffId());
                        System.out.println("   - Station ID: " + staffInfo.getStationId());
                    } else {
                        System.out.println("⚠️ [STAFF] No staff record found for userId: " + user.getUserId());
                    }
                } catch (Exception ex) {
                    System.err.println("❌ [STAFF ERROR] Failed to load staff info: " + ex.getMessage());
                    ex.printStackTrace();
                }
            }
            
            try {
                System.out.println("🔍 Loading active subscription for userId: " + user.getUserId());
                SubscriptionDTO activeSubscription = subscriptionDAO.getActiveSubscriptionByUser(user.getUserId().toString());

                if (activeSubscription != null) {
                    session.setAttribute("activeSubscription", activeSubscription);
                    System.out.println("✅ [SUBSCRIPTION] Loaded: " + activeSubscription.getPlanName());
                    System.out.println("   - Monthly Free kWh: " + activeSubscription.getMonthlyFreeKWH());
                    System.out.println("   - Used Free kWh: " + activeSubscription.getUsedFreeKWH());
                    System.out.println("   - Discount: " + activeSubscription.getPriceDiscountPercent() + "%");
                    System.out.println("   - Monthly Fee: " + activeSubscription.getMonthlyFee() + " VND");
                    System.out.println("   - Start Date: " + activeSubscription.getStartDate());
                    System.out.println("   - End Date: " + activeSubscription.getEndDate());
                } else {
                    session.removeAttribute("activeSubscription");
                    System.out.println("⚠️ [SUBSCRIPTION] No active subscription found");
                }
            } catch (Exception ex) {
                System.err.println("❌ [SUBSCRIPTION ERROR] Failed to load subscription: " + ex.getMessage());
                ex.printStackTrace();
                // Don't block login if subscription loading fails
                session.removeAttribute("activeSubscription");
            }

            // Redirect to dashboard (fix: giữ context path)
            String redirectURL = request.getContextPath() + "/dashboard.jsp";
            System.out.println("➡️ Redirecting to: " + redirectURL);
            response.sendRedirect(redirectURL);

        } else {
            // Login failed
            System.out.println("[ERROR] Login failed! Invalid credentials for: " + email);
            response.sendRedirect(request.getContextPath() + "/index.html?error=invalid_credentials");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("🔁 [GET] Redirecting to index.html");
        response.sendRedirect("index.html");
    }
}
