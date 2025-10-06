package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "UpdateController", urlPatterns = {"/UpdateController"})
public class UpdateController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/index.html");
                return;
            }

            // Lấy dữ liệu từ form
            String userId = request.getParameter("userId");
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phoneNumber");

            // --- Kiểm tra dữ liệu hợp lệ ---
            if (fullName == null || fullName.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || phone == null || phone.trim().isEmpty()) {

                request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
                request.getRequestDispatcher("profile.jsp").forward(request, response);
                return;
            }

            // Kiểm tra định dạng số điện thoại (VN: 10 chữ số, bắt đầu bằng 0)
            if (!phone.matches("^0\\d{9}$")) {
                request.setAttribute("error", "Số điện thoại không hợp lệ (phải có 10 chữ số và bắt đầu bằng 0).");
                request.getRequestDispatcher("profile.jsp").forward(request, response);
                return;
            }

            // --- Cập nhật DB qua DAO ---
            UserDAO dao = new UserDAO();
            System.out.println("[DEBUG] UpdateController params: userId=" + userId + ", fullName=" + fullName + ", email=" + email + ", phone=" + phone);
            boolean updated = dao.updateUser(userId, fullName, email, phone);
            System.out.println("[DEBUG] UpdateController update result: " + updated);

            if (updated) {
                // Cập nhật lại session
                loginUser.setFullName(fullName);
                loginUser.setEmail(email);
                loginUser.setPhoneNumber(phone);
                session.setAttribute("user", loginUser);
                response.sendRedirect(request.getContextPath() + "/evgrid-demo.pbminfotech.com/html-demo/profile.jsp?success=true");
            } else {
                request.setAttribute("error", "Không thể cập nhật thông tin. Vui lòng thử lại!");
                // Khi forward, path phải là đường dẫn trong context (không kèm contextPath)
                request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        }
    }
}
