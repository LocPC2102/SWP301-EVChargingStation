package servlet;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "ResetPasswordServlet", urlPatterns = {"/ResetPasswordServlet"})
public class ResetPasswordServlet extends HttpServlet {

    private UserDAO userDAO;
    private static final long OTP_VALID_DURATION = 5 * 60 * 1000; // 5 minutes

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        HttpSession session = request.getSession();
            String action = request.getParameter("action");

        // ✅ NEW: Handle reset from profile header (AJAX call)
        if (action == null || action.isEmpty()) {
            handleResetPasswordAjax(request, response);
            return;
        }

        // Existing actions for JSP pages
        if ("verifyOTP".equals(action)) {
            handleVerifyOTP(request, response, session);
        } else if ("resetPassword".equals(action)) {
            try {
                handleResetPassword(request, response, session);
            } catch (Exception ex) {
                Logger.getLogger(ResetPasswordServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
        } else {
            response.sendRedirect("forgot-password.jsp");
        }
    }

    /**
     * ✅ NEW: Handle password reset from profile header (AJAX)
     */
    private void handleResetPasswordAjax(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain; charset=UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        Boolean otpVerified = (Boolean) session.getAttribute("otpVerified");

        System.out.println("=== RESET PASSWORD AJAX DEBUG ===");
        System.out.println("OTP Verified: " + otpVerified);

        // Check if OTP was verified
        if (otpVerified == null || !otpVerified) {
            System.out.println("❌ OTP not verified");
            out.write("Please verify OTP first.");
            return;
        }

        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");

        System.out.println("Email: " + email);
        System.out.println("New Password length: " + (newPassword != null ? newPassword.length() : 0));

        // Validate input
        if (newPassword == null || newPassword.trim().isEmpty()) {
            System.out.println("❌ Empty password");
            out.write("Please enter a new password.");
            return;
        }

        if (newPassword.length() < 6) {
            System.out.println("❌ Password too short");
            out.write("Password must be at least 6 characters long.");
            return;
        }

        // Update password
        try {
            boolean updated = userDAO.updatePassword(email, newPassword);

            if (updated) {
                System.out.println("✅ Password reset successfully for: " + email);
                
                // Clear session data
                session.removeAttribute("resetEmail");
                session.removeAttribute("resetOTP");
                session.removeAttribute("otpGeneratedTime");
                session.removeAttribute("otpVerified");

                out.write("Password reset successfully");
            } else {
                System.out.println("❌ Failed to update password");
                out.write("Failed to reset password. Please try again.");
            }
        } catch (Exception e) {
            System.err.println("❌ Error resetting password: " + e.getMessage());
            e.printStackTrace();
            out.write("An error occurred. Please try again later.");
        }
    }

    /**
     * Handle OTP verification (for JSP flow)
     */
    private void handleVerifyOTP(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {

        String inputOTP = request.getParameter("otp");
        String sessionOTP = (String) session.getAttribute("resetOTP");
        Long otpGeneratedTime = (Long) session.getAttribute("otpGeneratedTime");

        // Validate OTP
        if (inputOTP == null || sessionOTP == null) {
            request.setAttribute("error", "Phiên làm việc đã hết hạn!");
            request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
            return;
        }

        // Check OTP expiration (5 minutes)
        if (otpGeneratedTime != null) {
            long currentTime = System.currentTimeMillis();
            if (currentTime - otpGeneratedTime > OTP_VALID_DURATION) {
                session.removeAttribute("resetOTP");
                session.removeAttribute("otpGeneratedTime");
                request.setAttribute("error", "Mã OTP đã hết hạn!");
                request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
                return;
            }
        }

        // Verify OTP
        if (inputOTP.equals(sessionOTP)) {
            session.setAttribute("otpVerified", true);
            request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Mã OTP không đúng!");
            String email = (String) session.getAttribute("resetEmail");
            request.setAttribute("email", email);
            request.getRequestDispatcher("/verify-otp.jsp").forward(request, response);
        }
    }

    /**
     * Handle password reset (for JSP flow)
     */
    private void handleResetPassword(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException, Exception {

        Boolean otpVerified = (Boolean) session.getAttribute("otpVerified");

        if (otpVerified == null || !otpVerified) {
            request.setAttribute("error", "Vui lòng xác thực OTP trước!");
            response.sendRedirect("forgot-password.jsp");
            return;
        }

        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = (String) session.getAttribute("resetEmail");

        // Validate input
        if (newPassword == null || newPassword.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập mật khẩu mới!");
            request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
            return;
        }

        // Check password match
        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
            request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
            return;
        }

        // Update password
        if (userDAO.updatePassword(email, newPassword)) {
            // Clear session
            session.removeAttribute("resetEmail");
            session.removeAttribute("resetOTP");
            session.removeAttribute("otpGeneratedTime");
            session.removeAttribute("otpVerified");

            request.setAttribute("success", "Đổi mật khẩu thành công! Vui lòng đăng nhập.");
            request.getRequestDispatcher("/index.html").forward(request, response);
        } else {
            request.setAttribute("error", "Đổi mật khẩu thất bại! Vui lòng thử lại.");
            request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("forgot-password.jsp");
    }
}