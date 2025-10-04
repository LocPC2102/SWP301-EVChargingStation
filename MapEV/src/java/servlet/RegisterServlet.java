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
        
        // Get parameters
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        
        // Validate input
        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            fullName == null || fullName.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Check password strength
        if (password.length() < 6 || !password.matches("^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=]).*$")) {
            request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự, bao gồm chữ hoa, chữ thường, số và ký tự đặc biệt!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Validate fullName (chỉ cho phép chữ cái, khoảng trắng và dấu)
        if (!fullName.matches("^[\\p{L}\\s]+$")) {
            request.setAttribute("error", "Họ tên chỉ được chứa chữ cái và khoảng trắng!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Check password match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Validate email format
        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            request.setAttribute("error", "Định dạng email không hợp lệ!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Validate phone number (Vietnamese format)
        if (!phone.matches("^(\\+84|0)[0-9]{9,10}$")) {
            request.setAttribute("error", "Số điện thoại không hợp lệ! (VD: 0987654321 hoặc +84987654321)");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        try {
            // Check if email exists
            if (userDAO.emailExists(email)) {
                request.setAttribute("error", "Email đã được sử dụng!");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }
            
            // Check if phone exists
            if (userDAO.phoneExists(phone)) {
                request.setAttribute("error", "Số điện thoại đã được sử dụng!");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }
        } catch (Exception ex) {
            Logger.getLogger(RegisterServlet.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("error", "Lỗi hệ thống khi kiểm tra thông tin! Vui lòng thử lại.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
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
                // Registration successful
                request.setAttribute("success", "Đăng ký thành công! Vui lòng đăng nhập.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            } else {
                // Registration failed
                request.setAttribute("error", "Đăng ký thất bại! Vui lòng thử lại.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }
        } catch (Exception ex) {
            Logger.getLogger(RegisterServlet.class.getName()).log(Level.SEVERE, null, ex);
            // Check if it's a duplicate key exception
            if (ex.getMessage() != null && ex.getMessage().contains("duplicate")) {
                if (ex.getMessage().toLowerCase().contains("email")) {
                    request.setAttribute("error", "Email đã được sử dụng bởi tài khoản khác!");
                } else if (ex.getMessage().toLowerCase().contains("phone")) {
                    request.setAttribute("error", "Số điện thoại đã được sử dụng bởi tài khoản khác!");
                } else {
                    request.setAttribute("error", "Thông tin đã tồn tại trong hệ thống!");
                }
            } else {
                request.setAttribute("error", "Lỗi hệ thống khi đăng ký! Vui lòng thử lại sau.");
            }
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}