package servlet;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Register Servlet
 */
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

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

    // Detect AJAX request to return JSON instead of forwarding HTML
    boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(request.getHeader("X-Requested-With"))
        || (request.getHeader("Accept") != null && request.getHeader("Accept").toLowerCase().contains("application/json"));

        // Get parameters
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");

        System.out.println("=== [REGISTER REQUEST] ===");
        System.out.println("Email: " + email);
        System.out.println("FullName: " + fullName);
        System.out.println("Phone: " + phone);
                System.out.println("Phone: " + password);

        System.out.println("Password length: " + (password != null ? password.length() : 0));
        // Validate input
        if (email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || fullName == null || fullName.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()) {
            System.out.println("❌ [ERROR] Missing required fields!");

            if (isAjax) {
                writeJson(response, false, "Please fill in all required fields!");
            } else {
                request.setAttribute("error", "Please fill in all required fields!");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        // Check password strength
        if (password.length() < 6 || !password.matches("^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).*$")) {
            System.out.println("❌ [ERROR] Weak password: " + password);

            if (isAjax) {
                writeJson(response, false, "Password must be at least 6 characters and include uppercase, lowercase, number, and special character!");
            } else {
                request.setAttribute("error", "Password must be at least 6 characters and include uppercase, lowercase, number, and special character!");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        // Validate fullName (chỉ cho phép chữ cái, khoảng trắng và dấu)
        if (!fullName.matches("^[\\p{L}\\s]+$")) {
            if (isAjax) {
                writeJson(response, false, "Full name may only contain letters and spaces!");
            } else {
                request.setAttribute("error", "Full name may only contain letters and spaces!");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        // Check password match
        if (!password.equals(confirmPassword)) {
            if (isAjax) {
                writeJson(response, false, "Confirm password does not match!");
            } else {
                request.setAttribute("error", "Confirm password does not match!");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        // Validate email format
        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            if (isAjax) {
                writeJson(response, false, "Invalid email format!");
            } else {
                request.setAttribute("error", "Invalid email format!");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        // Validate phone number (Vietnamese format)
        if (!phone.matches("^(\\+84|0)[0-9]{9,10}$")) {
            if (isAjax) {
                writeJson(response, false, "Invalid phone number! (e.g., 0987654321 or +84987654321)");
            } else {
                request.setAttribute("error", "Invalid phone number! (e.g., 0987654321 or +84987654321)");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        try {
            // Check if email exists
            if (userDAO.emailExists(email)) {
                if (isAjax) {
                    writeJson(response, false, "Email is already in use!");
                } else {
                    request.setAttribute("error", "Email is already in use!");
                    request.getRequestDispatcher("/index.html").forward(request, response);
                }
                return;
            }

            // Check if phone exists
            if (userDAO.phoneExists(phone)) {
                if (isAjax) {
                    writeJson(response, false, "Phone number is already in use!");
                } else {
                    request.setAttribute("error", "Phone number is already in use!");
                    request.getRequestDispatcher("/index.html").forward(request, response);
                }
                return;
            }
        } catch (Exception ex) {
            Logger.getLogger(RegisterServlet.class.getName()).log(Level.SEVERE, null, ex);
            if (isAjax) {
                writeJson(response, false, "System error while validating information! Please try again.");
            } else {
                request.setAttribute("error", "System error while validating information! Please try again.");
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
            return;
        }

        // Create new user
        User user = new User(email, password, fullName, phone);

        try {
            System.out.println("=== PROCESSING REGISTRATION ===");
            System.out.println("Email: " + email);
            System.out.println("FullName: " + fullName);
            System.out.println("Phone: " + phone);

            // Register user
            if (userDAO.registerUser(user)) {
                System.out.println("✅ [SUCCESS] User registered successfully: " + email);

                if (isAjax) {
                    writeJson(response, true, "Registration successful! Please log in.");
                } else {
                    // Registration successful
                    request.setAttribute("success", "Registration successful! Please log in.");
                    request.getRequestDispatcher("/index.html").forward(request, response);
                }
            } else {
                // Registration failed
                System.out.println("❌ [ERROR] User registration failed: " + email);
                if (isAjax) {
                    writeJson(response, false, "Registration failed! Please try again.");
                } else {
                    request.setAttribute("error", "Registration failed! Please try again.");
                    request.getRequestDispatcher("/index.html").forward(request, response);
                }
            }
        } catch (Exception ex) {
            Logger.getLogger(RegisterServlet.class.getName()).log(Level.SEVERE, null, ex);
            System.out.println("💥 [EXCEPTION] " + ex.getMessage());

            // Check if it's a duplicate key exception
            if (ex.getMessage() != null && ex.getMessage().contains("duplicate")) {
                System.out.println("⚠️ Duplicate key error (email hoặc phone)");

                if (ex.getMessage().toLowerCase().contains("email")) {
                    if (isAjax) {
                        writeJson(response, false, "Email is already used by another account!");
                        return;
                    }
                    request.setAttribute("error", "Email is already used by another account!");
                } else if (ex.getMessage().toLowerCase().contains("phone")) {
                    if (isAjax) {
                        writeJson(response, false, "Phone number is already used by another account!");
                        return;
                    }
                    request.setAttribute("error", "Phone number is already used by another account!");
                } else {
                    if (isAjax) {
                        writeJson(response, false, "Information already exists in the system!");
                        return;
                    }
                    request.setAttribute("error", "Information already exists in the system!");
                }
            } else {
                if (isAjax) {
                    writeJson(response, false, "System error during registration! Please try again later.");
                    return;
                }
                request.setAttribute("error", "System error during registration! Please try again later.");
            }
            if (!isAjax) {
                request.getRequestDispatcher("/index.html").forward(request, response);
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }

    private void writeJson(HttpServletResponse response, boolean success, String message) throws IOException {
        response.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");
        String json = String.format("{\"success\":%s,\"message\":\"%s\"}", success ? "true" : "false", escapeJson(message));
        response.getWriter().write(json);
    }

    private String escapeJson(String text) {
        if (text == null) return "";
        return text.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }
}
