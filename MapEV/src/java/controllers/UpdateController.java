package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "UpdateController", urlPatterns = {"/UpdateController"})
public class UpdateController extends HttpServlet {

// ...existing code...
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("[DEBUG] UpdateController.doPost started");

        try {
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                System.out.println("[ERROR] No user in session");
                response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/index.html");
                return;
            }

            // Lấy dữ liệu từ form
            String userId = request.getParameter("userId");
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phoneNumber");

            System.out.println("[DEBUG] Received parameters:");
            System.out.println("  - userId: " + userId);
            System.out.println("  - fullName: " + fullName);
            System.out.println("  - email: " + email);
            System.out.println("  - phone: " + phone);

            // --- Kiểm tra dữ liệu hợp lệ ---
            if (fullName == null || fullName.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || phone == null || phone.trim().isEmpty()) {

                System.out.println("[ERROR] Missing required fields");
                request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
                request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                return;
            }

            // Kiểm tra định dạng số điện thoại (VN: 10 chữ số, bắt đầu bằng 0)
            if (!phone.matches("^0\\d{9}$")) {
                System.out.println("[ERROR] Invalid phone format: " + phone);
                request.setAttribute("error", "Số điện thoại không hợp lệ (phải có 10 chữ số và bắt đầu bằng 0).");
                request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                return;
            }

            // Kiểm tra định dạng email
            if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
                System.out.println("[ERROR] Invalid email format: " + email);
                request.setAttribute("error", "Định dạng email không hợp lệ.");
                request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                return;
            }

            // Kiểm tra UserId có hợp lệ không
            if (userId == null || userId.trim().isEmpty()) {
                System.out.println("[ERROR] Missing userId");
                request.setAttribute("error", "Không tìm thấy thông tin người dùng.");
                request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                return;
            }

            // --- Kiểm tra email/phone có bị trùng không (nếu thay đổi) ---
            UserDAO dao = new UserDAO();

            // Chỉ kiểm tra trùng nếu email thay đổi
            if (!email.equals(loginUser.getEmail())) {
                System.out.println("[DEBUG] Email changed, checking for duplicates...");
                if (dao.emailExists(email)) {
                    System.out.println("[ERROR] Email already exists: " + email);
                    request.setAttribute("error", "Email đã được sử dụng bởi tài khoản khác.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }
            }

            // Chỉ kiểm tra trùng nếu phone thay đổi
            if (!phone.equals(loginUser.getPhoneNumber())) {
                System.out.println("[DEBUG] Phone changed, checking for duplicates...");
                if (dao.phoneExists(phone)) {
                    System.out.println("[ERROR] Phone already exists: " + phone);
                    request.setAttribute("error", "Số điện thoại đã được sử dụng bởi tài khoản khác.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }
            }

            // --- Cập nhật DB qua DAO ---
            System.out.println("[DEBUG] Calling dao.updateUser...");
            boolean updated = dao.updateUser(userId, fullName, email, phone);
            System.out.println("[DEBUG] Update result: " + updated);

            if (updated) {
                System.out.println("[SUCCESS] User updated successfully");

                // Cập nhật lại session
                loginUser.setFullName(fullName);
                loginUser.setEmail(email);
                loginUser.setPhoneNumber(phone);
                session.setAttribute("user", loginUser);

                request.setAttribute("SUCCESS", "Cập nhật thông tin thành công!");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
            } else {
                System.out.println("[ERROR] Update failed - no rows affected");
                request.setAttribute("error", "Không thể cập nhật thông tin. Có thể UserId không tồn tại hoặc không có thay đổi nào.");
                request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
            }

        } catch (Exception e) {
            System.err.println("[ERROR] UpdateController exception: " + e.getMessage());
            e.printStackTrace();

            String errorMsg = e.getMessage();
            if (errorMsg == null || errorMsg.trim().isEmpty()) {
                errorMsg = "Lỗi không xác định trong quá trình cập nhật";
            }

            request.setAttribute("error", "Lỗi hệ thống: " + errorMsg);
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        }
    }
// ...existing code...
}
