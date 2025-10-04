package servlet;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Reset Password Servlet
 */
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
     * Handle OTP verification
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
     * Handle password reset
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
            request.getRequestDispatcher("/login.jsp").forward(request, response);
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