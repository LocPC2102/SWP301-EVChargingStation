package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name = "VerifyOTPServlet", urlPatterns = {"/VerifyOTPServlet"})
public class VerifyOTPServlet extends HttpServlet {

    private static final long OTP_VALID_DURATION = 5 * 60 * 1000; // 5 minutes

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain; charset=UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        String inputOTP = request.getParameter("otp");
        String sessionOTP = (String) session.getAttribute("resetOTP");
        Long otpGeneratedTime = (Long) session.getAttribute("otpGeneratedTime");

        System.out.println("=== VERIFY OTP DEBUG ===");
        System.out.println("Input OTP: " + inputOTP);
        System.out.println("Session OTP: " + sessionOTP);
        System.out.println("OTP Generated Time: " + otpGeneratedTime);

        // Validate OTP existence
        if (inputOTP == null || sessionOTP == null) {
            System.out.println(" OTP validation failed - missing data");
            out.write("Session expired. Please request a new OTP code.");
            return;
        }

        // Check OTP expiration (5 minutes)
        if (otpGeneratedTime != null) {
            long currentTime = System.currentTimeMillis();
            if (currentTime - otpGeneratedTime > OTP_VALID_DURATION) {
                System.out.println(" OTP expired");
                session.removeAttribute("resetOTP");
                session.removeAttribute("otpGeneratedTime");
                out.write("OTP code has expired. Please request a new one.");
                return;
            }
        }

        // Verify OTP
        if (inputOTP.equals(sessionOTP)) {
            System.out.println(" OTP verified successfully");
            session.setAttribute("otpVerified", true);
            out.write("OTP verified successfully");
        } else {
            System.out.println(" Invalid OTP");
            out.write("Invalid OTP code. Please try again.");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }
}