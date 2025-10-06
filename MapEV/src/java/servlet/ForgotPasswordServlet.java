package servlet;

import dao.UserDAO;
import dto.User;
import utils.EmailUtil;  // dùng để gửi email thật

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Random;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Servlet xử lý yêu cầu "Quên mật khẩu"
 * Bước 1: Nhập email → gửi mã OTP qua email
 */
public class ForgotPasswordServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    /**
     * Sinh mã OTP ngẫu nhiên 6 chữ số
     */
    private String generateOTP() {
        Random random = new Random();
        int otp = 100000 + random.nextInt(900000);
        return String.valueOf(otp);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Thiết lập encoding
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập email!");
            request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
            return;
        }

        try {
            // Kiểm tra email có tồn tại không
            User user = userDAO.getUserByEmail(email);
            if (user == null) {
                request.setAttribute("error", "Email not found. Please enter a registered email.");
                request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
                return;
            }
            
            // Sinh OTP
            String otp = generateOTP();

            // Lưu OTP vào session (hết hạn sau 5 phút)
            HttpSession session = request.getSession();
            session.setAttribute("resetEmail", email);
            session.setAttribute("resetOTP", otp);
            session.setAttribute("otpGeneratedTime", System.currentTimeMillis());
            session.setMaxInactiveInterval(5 * 60);

            // 📨 Gửi OTP qua email thật
            String subject = "OTP reset code[DO NOT REPLY]";
            String message = "Hi,\n\n"
                    + "Your otp code is " + otp + "\n\n"
                    + "This code is valid for 5 minutes.\n\n"
                    + "Regards,\nEV Charger Support";

            boolean sent = EmailUtil.sendEmail(email, subject, message);

            if (!sent) {
                request.setAttribute("error", "Failed to send OTP email. Please try again later.");
                request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
                return;
            }

            // ✅ Thành công
            request.setAttribute("success", "OTP code has been sent to your email!");
            request.setAttribute("email", email);

            // (debug) In OTP ra console
            System.out.println("📩 OTP gửi đến " + email + ": " + otp);

            request.getRequestDispatcher("/verify-otp.jsp").forward(request, response);

        } catch (Exception ex) {
            Logger.getLogger(ForgotPasswordServlet.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("error", "Lỗi trong quá trình gửi OTP: " + ex.getMessage());
            request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("forgot-password.jsp");
    }
}
