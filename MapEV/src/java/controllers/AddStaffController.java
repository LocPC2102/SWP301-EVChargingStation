package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/AddStaffController")
public class AddStaffController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private boolean isNullOrBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu truy cập GET trực tiếp, chuyển về form (qua MainController)
        response.sendRedirect(request.getContextPath() + "/MainController?action=showAddStaff");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // --- BỎ KIỂM TRA SESSION/ROLE: CHO PHÉP ANONYMOUS --- //

        // Lấy params
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String salaryStr = request.getParameter("salary");
        String stationId = request.getParameter("stationId");

        // Basic validation (không dùng isBlank để tương thích Java 8)
        if (isNullOrBlank(fullName) || isNullOrBlank(email) || isNullOrBlank(phone) || isNullOrBlank(password)) {
            request.setAttribute("message", "Vui lòng điền đầy đủ thông tin bắt buộc.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin.jsp").forward(request, response);
            return;
        }

        BigDecimal salary = null;
        try {
            if (!isNullOrBlank(salaryStr)) {
                salary = new BigDecimal(salaryStr.trim());
            }
        } catch (NumberFormatException ex) {
            request.setAttribute("message", "Giá trị salary không hợp lệ.");
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin.jsp").forward(request, response);
            return;
        }

        // Tạo DTO user (mật khẩu plain -> UserDAO sẽ hash)
        User newUser = new User();
        newUser.setFullName(fullName.trim());
        newUser.setEmail(email.trim());
        newUser.setPhoneNumber(phone.trim());
        newUser.setPasswordHash(password); // UserDAO.hashPassword sẽ xử lý

        UserDAO dao = new UserDAO();
        try {
            String createdUserId = dao.createStaff(newUser, salary, stationId); // returns UUID string
            request.setAttribute("message", "Tạo staff thành công. UserId: " + createdUserId);
            request.setAttribute("messageType", "success");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin.jsp").forward(request, response);
            return;
        } catch (Exception e) {
            // Hiện lỗi cho người dùng (dev)
            request.setAttribute("message", "Tạo staff thất bại: " + e.getMessage());
            request.setAttribute("messageType", "error");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin.jsp").forward(request, response);
            return;
        }
    }
}
