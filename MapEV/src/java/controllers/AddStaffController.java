package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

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
        response.sendRedirect(request.getContextPath() + "/MainController?action=showAddStaff");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String forwardUrlOnError = "/evgrid-demo-admin/assets/admin-dashboard.jsp";

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String salaryStr = request.getParameter("salary");
        String stationId = request.getParameter("stationId");

        try {
            if (isNullOrBlank(fullName) || isNullOrBlank(email) || isNullOrBlank(phone) || isNullOrBlank(password)) {
                throw new Exception("Vui lòng điền đầy đủ thông tin bắt buộc.");
            }

            UserDAO userDAO = new UserDAO();
            if (userDAO.emailExists(email.trim())) {
                throw new Exception("Email này đã được sử dụng.");
            }

            BigDecimal salary = null;
            if (!isNullOrBlank(salaryStr)) {
                salary = new BigDecimal(salaryStr.trim());
            }

            User newUser = new User();
            newUser.setFullName(fullName.trim());
            newUser.setEmail(email.trim());
            newUser.setPhoneNumber(phone.trim());
            newUser.setPasswordHash(password);

            String createdUserId = userDAO.createStaff(newUser, salary, stationId);

            if (createdUserId != null) {
                response.sendRedirect(request.getContextPath() + "/MainController?action=manageStaff&add_success=true");
            } else {
                throw new Exception("Không thể tạo staff trong cơ sở dữ liệu.");
            }

        } catch (Exception e) {
            log("Error at AddStaffController: " + e.getMessage());
            request.setAttribute("message", e.getMessage());
            request.setAttribute("messageType", "error");
            
            request.setAttribute("view", "/evgrid-demo-admin/assets/admin.jsp");
            request.setAttribute("activePage", "addStaff");
            request.getRequestDispatcher(forwardUrlOnError).forward(request, response);
        }
    }
}