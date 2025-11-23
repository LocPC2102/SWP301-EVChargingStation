package controllers;

import dao.AdminDAO;
import dao.SubscriptionDAO;
import dao.UserDAO;
import dao.VehicleDAO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map; // Cần để lấy Statistics
import utils.EmailUtil;

@WebServlet("/UserAdminController")
public class UserAdminController extends HttpServlet {

    private UserDAO userDAO = new UserDAO(); // Dùng cho statistics
    private AdminDAO adminDAO = new AdminDAO(); // Dùng cho data chính
    private VehicleDAO vehicleDAO = new VehicleDAO();
    private SubscriptionDAO subscriptionDAO = new SubscriptionDAO();

    // 1. Đặt kích thước trang
    private static final int ITEMS_PER_PAGE = 5; // Hiển thị 5 user mỗi trang

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "manageUsers";
        }

        // --- ĐỌC CÁC THAM SỐ FILTER ---
        String statusFilter = request.getParameter("statusFilter");
        String searchName = request.getParameter("searchName");
        String searchEmail = request.getParameter("searchEmail");
        String searchPhone = request.getParameter("searchPhone");
        if (statusFilter == null) {
            statusFilter = "";
        }
        if (searchName == null) {
            searchName = "";
        }
        if (searchEmail == null) {
            searchEmail = "";
        }
        if (searchPhone == null) {
            searchPhone = "";
        }

        // --- ĐỌC THAM SỐ TRANG ---
        String pageParam = request.getParameter("page");
        int currentPage = 1; // Mặc định là trang 1
        if (pageParam != null && !pageParam.isEmpty()) {
            try {
                currentPage = Integer.parseInt(pageParam);
            } catch (NumberFormatException e) {
                currentPage = 1; // Lỗi thì về trang 1
            }
        }

        try {

            // --- LOGIC PHÂN TRANG MỚI ---
            // 3. Lấy tổng số user (đã lọc)
            int totalFilteredDrivers = adminDAO.getTotalDriverCount(statusFilter, searchName, searchEmail, searchPhone);

            // 4. Tính toán số trang
            int totalPages = (int) Math.ceil((double) totalFilteredDrivers / ITEMS_PER_PAGE);
            if (currentPage > totalPages && totalPages > 0) {
                currentPage = totalPages;
            }
            if (currentPage < 1) {
                currentPage = 1;
            }

            // 5. Tính offset
            int offset = (currentPage - 1) * ITEMS_PER_PAGE;

            // 6. Lấy danh sách user (đã lọc VÀ phân trang)
            List<User> filteredUsers = adminDAO.getFilteredUsers(statusFilter, searchName, searchEmail, searchPhone, ITEMS_PER_PAGE, offset);
            request.setAttribute("users", filteredUsers);

            // 7. Gửi thông tin phân trang về JSP
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalFilteredDrivers", totalFilteredDrivers); // Dùng cho (X users)

            // --- GỬI TRẢ LẠI TẤT CẢ FILTER VỀ JSP ---
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentSearchEmail", searchEmail);
            request.setAttribute("currentSearchPhone", searchPhone);

            // --- LẤY THỐNG KÊ (Giữ nguyên) ---
            try {
                Map<String, Integer> stats = userDAO.getUserStatistics();
                request.setAttribute("totalDrivers", stats.get("totalDrivers"));
                request.setAttribute("pendingDrivers", stats.get("pendingDrivers"));
                request.setAttribute("activeDrivers", stats.get("activeDrivers"));
                request.setAttribute("todaySignups", stats.get("todaySignups"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê user: " + e.getMessage(), e);
                // Set mặc định
                request.setAttribute("totalDrivers", 0);
                request.setAttribute("pendingDrivers", 0);
                request.setAttribute("activeDrivers", 0);
                request.setAttribute("todaySignups", 0);
            }
            // --- KẾT THÚC LẤY THỐNG KÊ ---

            if ("viewUserDetail".equalsIgnoreCase(action)) {
                String userId = request.getParameter("userId");
                if (userId != null && !userId.isEmpty()) {
                    User detailedUser = adminDAO.getUserById(userId);
                    List<Vehicle> userVehicles = vehicleDAO.getVehiclesByUserId(userId);

                    request.setAttribute("detailedUser", detailedUser);
                    request.setAttribute("userVehicles", userVehicles);

                    if (detailedUser != null) {
                        boolean hasFront = (detailedUser.getCccdFront() != null && detailedUser.getCccdFront().length > 0);
                        boolean hasBack = (detailedUser.getCccdBack() != null && detailedUser.getCccdBack().length > 0);
                        request.setAttribute("hasCccdFront", hasFront);
                        request.setAttribute("hasCccdBack", hasBack);
                    }
                }
            }

            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error in UserAdminController doGet: " + e.getMessage(), e);
            request.setAttribute("error", "Error loading user data: " + e.getMessage());
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        System.out.println("UserAdminController POST - Action: " + action);

        // --- ĐỌC LẠI FILTER KHI POST ---
        String statusFilter = request.getParameter("statusFilter");
        String searchName = request.getParameter("searchName");
        String searchEmail = request.getParameter("searchEmail");
        String searchPhone = request.getParameter("searchPhone");
        if (statusFilter == null) {
            statusFilter = "";
        }
        if (searchName == null) {
            searchName = "";
        }
        if (searchEmail == null) {
            searchEmail = "";
        }
        if (searchPhone == null) {
            searchPhone = "";
        }

        // --- XỬ LÝ TRANG HIỆN TẠI KHI POST ---
        // Sau khi update, ta sẽ tải lại trang 1
        int currentPage = 1;

        try {
            boolean success = false;
            String successMessage = "";
            String errorMessage = "";

            if ("updateUser".equals(action)) {
                String userId = request.getParameter("userId");
                String fullName = request.getParameter("fullName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String oldStatus = request.getParameter("oldStatus");
                String newStatus = request.getParameter("status");
                String reason = request.getParameter("reason");

                // (Giữ nguyên logic update, send email...)
                System.out.println(" Updating user: " + userId);
                success = adminDAO.updateUserStatus(userId, newStatus);
                if (success) {
                    successMessage = "User updated successfully!";
                    // (Giữ nguyên logic gửi mail Active/Rejected/Banned...)
                    if (("Pending".equalsIgnoreCase(oldStatus) || "Rejected".equalsIgnoreCase(oldStatus)) && "Active".equalsIgnoreCase(newStatus)) {
                        sendVerificationEmail(email, fullName);
                        subscriptionDAO.assignFreePlanToUser(userId);
                        successMessage += " Free Plan has been assigned.";
                    } else if ("Rejected".equalsIgnoreCase(newStatus)) {
                        sendRejectionEmail(email, fullName, reason);
                        successMessage += " Rejection notification sent.";
                    } else if ("Inactive".equalsIgnoreCase(newStatus)) {
                        sendInactiveEmail(email, fullName, reason);
                        successMessage += " Inactive notification sent.";
                    }
                } else {
                    errorMessage = "Failed to update user status.";
                }
            }

            if (!successMessage.isEmpty()) {
                request.setAttribute("SUCCESS", successMessage);
            }
            if (!errorMessage.isEmpty()) {
                request.setAttribute("error", errorMessage);
            }

            // --- TẢI LẠI DỮ LIỆU (SAO CHÉP TỪ DOGET) ---
            // 3. Lấy tổng số user (đã lọc)
            int totalFilteredDrivers = adminDAO.getTotalDriverCount(statusFilter, searchName, searchEmail, searchPhone);
            // 4. Tính toán số trang
            int totalPages = (int) Math.ceil((double) totalFilteredDrivers / ITEMS_PER_PAGE);
            if (currentPage > totalPages && totalPages > 0) {
                currentPage = totalPages;
            }
            if (currentPage < 1) {
                currentPage = 1;
            }
            // 5. Tính offset (luôn là 0 vì về trang 1)
            int offset = (currentPage - 1) * ITEMS_PER_PAGE;
            // 6. Lấy danh sách user
            List<User> users = adminDAO.getFilteredUsers(statusFilter, searchName, searchEmail, searchPhone, ITEMS_PER_PAGE, offset);
            request.setAttribute("users", users);
            // 7. Gửi thông tin phân trang
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalFilteredDrivers", totalFilteredDrivers);

            // Gửi lại filter
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentSearchEmail", searchEmail);
            request.setAttribute("currentSearchPhone", searchPhone);

            // Tải lại Stats
            try {
                Map<String, Integer> stats = userDAO.getUserStatistics();
                request.setAttribute("totalDrivers", stats.get("totalDrivers"));
                request.setAttribute("pendingDrivers", stats.get("pendingDrivers"));
                request.setAttribute("activeDrivers", stats.get("activeDrivers"));
                request.setAttribute("todaySignups", stats.get("todaySignups"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê user: " + e.getMessage(), e);
            }
            // --- KẾT THÚC TẢI LẠI DỮ LIỆU ---

            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error processing request: " + e.getMessage());
            try {
                // Tải lại trang 1 nếu có lỗi
                List<User> users = adminDAO.getFilteredUsers("", "", "", "", ITEMS_PER_PAGE, 0); // Fallback
                request.setAttribute("users", users);
                request.setAttribute("currentPage", 1);
                request.setAttribute("totalPages", 1);
                request.setAttribute("totalFilteredDrivers", 0);
            } catch (Exception ex) {
                log("Error loading users after POST error: " + ex.getMessage());
            }
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);
        }
    }

    private void sendVerificationEmail(String email, String fullName) {
        try {
            String subject = "Welcome to EV Power - Account Verified!";
            String body = buildVerificationEmailBody(fullName);
            EmailUtil.sendEmail(email, subject, body);
            System.out.println(" Verification email sent to: " + email);
        } catch (Exception e) {
            System.err.println(" Failed to send verification email: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void sendRejectionEmail(String email, String fullName, String reason) {
        try {
            String subject = "EV Power - Account Registration Rejected";
            String body = buildRejectionEmailBody(fullName, reason);
            EmailUtil.sendEmail(email, subject, body);
            System.out.println(" Rejection email sent to: " + email);
        } catch (Exception e) {
            System.err.println(" Failed to send rejection email: " + e.getMessage());
            throw e;
        }
    }

    private void sendInactiveEmail(String email, String fullName, String reason) {
        try {
            String subject = "EV Power - Account Deactivated";
            String body = buildInactiveEmailBody(fullName, reason);
            EmailUtil.sendEmail(email, subject, body);
            System.out.println(" Inactive email sent to: " + email);
        } catch (Exception e) {
            System.err.println(" Failed to send inactive email: " + e.getMessage());
            throw e;
        }
    }

    private String buildVerificationEmailBody(String fullName) {
        return "<!DOCTYPE html>"
                + "<html>"
                + "<head><meta charset='UTF-8'></head>"
                + "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>"
                + "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>"
                + "    <div style='background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>"
                + "      <h1 style='margin: 0; font-size: 28px;'>🎉 Welcome to EV Power!</h1>"
                + "    </div>"
                + "    <div style='padding: 30px 20px;'>"
                + "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>"
                + "      <p>Great news! Your account has been <strong style='color: #10b981;'>VERIFIED</strong> and is now active.</p>"
                + "      <p><strong>What's next?</strong></p>"
                + "      <ol>"
                + "        <li>Log in to your account</li>"
                + "        <li>Add your vehicle information</li>"
                + "        <li>Top up your wallet</li>"
                + "        <li>Find nearby charging stations</li>"
                + "        <li>Start charging!</li>"
                + "      </ol>"
                + "      <div style='text-align: center; margin: 30px 0;'>"
                + "        <a href='http://localhost:8084/MapEV/index.html' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>Login Now</a>"
                + "      </div>"
                + "      <p>If you have any questions, feel free to contact us at <a href='mailto:support@evpower.com' style='color: #10b981;'>support@evpower.com</a></p>"
                + "    </div>"
                + "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>"
                + "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>"
                + "      <p style='margin: 5px 0 0 0;'>© 2025 EV Power. All rights reserved.</p>"
                + "    </div>"
                + "  </div>"
                + "</body>"
                + "</html>";
    }

    /**
     * Build email body for rejection
     */
    private String buildRejectionEmailBody(String fullName, String reason) {
        return "<!DOCTYPE html>"
                + "<html>"
                + "<head><meta charset='UTF-8'></head>"
                + "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>"
                + "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>"
                + "    <div style='background: linear-gradient(135deg, #ef4444, #dc2626); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>"
                + "      <h2 style='margin: 0; font-size: 24px;'> Account Registration Rejected</h2>"
                + "    </div>"
                + "    <div style='padding: 30px 20px;'>"
                + "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>"
                + "      <p>We regret to inform you that your account registration has been <strong style='color: #ef4444;'>REJECTED</strong>.</p>"
                + "      <div style='background: #fef3c7; border-left: 4px solid #f59e0b; padding: 20px; margin: 25px 0; border-radius: 4px;'>"
                + "        <h3 style='margin-top: 0; color: #92400e;'>📋 Reason for Rejection:</h3>"
                + "        <p style='margin-bottom: 0; color: #92400e; white-space: pre-line;'>" + reason + "</p>"
                + "      </div>"
                + "      <p><strong>What you can do:</strong></p>"
                + "      <ul>"
                + "        <li>Review the reason above carefully</li>"
                + "        <li>Correct any issues with your documents or information</li>"
                + "        <li>Ensure all uploaded documents are clear and valid</li>"
                + "        <li>Upload CCCD again with accurate information</li>"
                + "      </ul>"
                + "      <div style='text-align: center; margin: 30px 0;'>"
                + "        <a href='http://localhost:8084/MapEV/index.html' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>Upload CCCD</a>"
                + "      </div>"
                + "      <p>If you believe this was a mistake or need assistance, please contact us at <a href='mailto:support@evpower.com' style='color: #10b981;'>support@evpower.com</a></p>"
                + "    </div>"
                + "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>"
                + "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>"
                + "      <p style='margin: 5px 0 0 0;'>© 2025 EV Power. All rights reserved.</p>"
                + "    </div>"
                + "  </div>"
                + "</body>"
                + "</html>";
    }

    /**
     * Build email body for inactive
     */
    private String buildInactiveEmailBody(String fullName, String reason) {
        return "<!DOCTYPE html>"
                + "<html>"
                + "<head><meta charset='UTF-8'></head>"
                + "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>"
                + "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>"
                + "    <div style='background: linear-gradient(135deg, #f59e0b, #d97706); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>"
                + "      <h2 style='margin: 0; font-size: 24px;'>⚠️ Account Deactivated</h2>"
                + "    </div>"
                + "    <div style='padding: 30px 20px;'>"
                + "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>"
                + "      <p>Your account has been <strong style='color: #f59e0b;'>DEACTIVATED</strong> temporarily.</p>"
                + "      <div style='background: #fef3c7; border-left: 4px solid #f59e0b; padding: 20px; margin: 25px 0; border-radius: 4px;'>"
                + "        <h3 style='margin-top: 0; color: #92400e;'>📋 Reason for Deactivation:</h3>"
                + "        <p style='margin-bottom: 0; color: #92400e; white-space: pre-line;'>" + reason + "</p>"
                + "      </div>"
                + "      <p><strong>What this means:</strong></p>"
                + "      <ul>"
                + "        <li>Your account access has been <strong>temporarily suspended</strong></li>"
                + "        <li>You will <strong>not be able to log in</strong> or use our services</li>"
                + "        <li>Any active charging sessions have been <strong>paused</strong></li>"
                + "        <li>Your wallet balance is temporarily frozen</li>"
                + "      </ul>"
                + "      <div style='background: #dbeafe; padding: 15px; border-radius: 4px; margin: 20px 0;'>"
                + "        <p style='margin: 0; color: #1e40af; font-size: 14px;'>"
                + "          <strong>ℹ️ Note:</strong> This is a <strong>temporary</strong> deactivation. You can reactivate your account by contacting support.</p>"
                + "      </div>"
                + "      <p>To reactivate your account, please contact our support team at <a href='mailto:support@evpower.com' style='color: #10b981;'>support@evpower.com</a> with:</p>"
                + "      <ul>"
                + "        <li>Your account email</li>"
                + "        <li>Reason for reactivation request</li>"
                + "        <li>Any additional information requested</li>"
                + "      </ul>"
                + "      <div style='text-align: center; margin: 30px 0;'>"
                + "        <a href='mailto:support@evpower.com' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>Contact Support</a>"
                + "      </div>"
                + "    </div>"
                + "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>"
                + "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>"
                + "      <p style='margin: 5px 0 0 0;'>© 2025 EV Power. All rights reserved.</p>"
                + "    </div>"
                + "  </div>"
                + "</body>"
                + "</html>";
    }
}
