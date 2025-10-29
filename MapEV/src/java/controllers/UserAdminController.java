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

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "manageUsers";
        }

        // --- ĐỌC CÁC THAM SỐ FILTER MỚI ---
        String statusFilter = request.getParameter("statusFilter");
        String searchName = request.getParameter("searchName");
        String searchEmail = request.getParameter("searchEmail");
        String searchPhone = request.getParameter("searchPhone");

        // Đảm bảo giá trị không bị null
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
        // --- KẾT THÚC ĐỌC THAM SỐ ---

        try {
            // --- MODIFIED: Gọi hàm DAO mới với các tham số chi tiết ---
            List<User> filteredUsers = adminDAO.getFilteredUsers(statusFilter, searchName, searchEmail, searchPhone);
            request.setAttribute("users", filteredUsers);
            // --- End MODIFIED ---

            // --- GỬI TRẢ LẠI TẤT CẢ FILTER VỀ JSP ---
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentSearchEmail", searchEmail);
            request.setAttribute("currentSearchPhone", searchPhone);
            // --- KẾT THÚC GỬI TRẢ ---

            // --- LẤY THỐNG KÊ (Giữ nguyên) ---
            try {
                Map<String, Integer> stats = userDAO.getUserStatistics();
                request.setAttribute("totalDrivers", stats.get("totalDrivers"));
                request.setAttribute("pendingDrivers", stats.get("pendingDrivers"));
                request.setAttribute("activeDrivers", stats.get("activeDrivers"));
                request.setAttribute("todaySignups", stats.get("todaySignups"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê user: " + e.getMessage(), e);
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
        // --- KẾT THÚC ĐỌC FILTER ---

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

                System.out.println(" Updating user: " + userId);
                System.out.println("   Old Status: " + oldStatus);
                System.out.println("   New Status: " + newStatus);

                if (reason != null && !reason.trim().isEmpty()) {
                    System.out.println("   Reason: " + reason);
                }

                success = adminDAO.updateUserStatus(userId, newStatus);

                if (success) {
                    successMessage = "User updated successfully!";

                    if ("Pending".equalsIgnoreCase(oldStatus) && "Active".equalsIgnoreCase(newStatus)) {
                        System.out.println("User verified! Assigning Free Plan...");
                        sendVerificationEmail(email, fullName);
                        try {
                            boolean planAssigned = subscriptionDAO.assignFreePlanToUser(userId);
                            if (planAssigned) {
                                successMessage += " Free Plan has been assigned to this user.";
                                System.out.println("Free Plan assigned successfully!");
                            } else {
                                System.out.println("Free Plan assignment failed or user already has a plan.");
                            }
                        } catch (Exception e) {
                            System.err.println("Error assigning Free Plan: " + e.getMessage());
                            e.printStackTrace();
                        }
                    } else if ("Rejected".equalsIgnoreCase(newStatus)) {
                        if (reason != null && !reason.trim().isEmpty()) {
                            try {
                                sendRejectionEmail(email, fullName, reason);
                                successMessage += "Rejection notification has been sent to user.";
                                System.out.println(" Rejection email sent to: " + email);
                            } catch (Exception e) {
                                System.err.println(" Failed to send rejection email: " + e.getMessage());
                                e.printStackTrace();
                            }
                        } else {
                            System.out.println("No reason provided for rejection, email not sent.");
                        }
                    } else if ("Banned".equalsIgnoreCase(newStatus)) {
                        if (reason != null && !reason.trim().isEmpty()) {
                            try {
                                sendBannedEmail(email, fullName, reason);
                                successMessage += " Ban notification has been sent to user.";
                                System.out.println(" Ban email sent to: " + email);
                            } catch (Exception e) {
                                System.err.println(" Failed to send ban email: " + e.getMessage());
                                e.printStackTrace();
                            }
                        } else {
                            System.out.println("⚠️ No reason provided for ban, email not sent.");
                        }
                    }

                } else {
                    errorMessage = "Failed to update user status.";
                }
            } else if ("deleteUser".equals(action)) {
                String userId = request.getParameter("userId");
                success = adminDAO.deleteUserByAdmin(userId);
                if (success) {
                    successMessage = "User deleted successfully!";
                } else {
                    errorMessage = "Failed to delete user.";
                }
            }

            if (!successMessage.isEmpty()) {
                request.setAttribute("SUCCESS", successMessage);
            }
            if (!errorMessage.isEmpty()) {
                request.setAttribute("error", errorMessage);
            }

            // --- MODIFIED: Tải lại danh sách dùng hàm DAO mới ---
            List<User> users = adminDAO.getFilteredUsers(statusFilter, searchName, searchEmail, searchPhone);
            request.setAttribute("users", users);
            // --- End MODIFIED ---

            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchName", searchName);
            request.setAttribute("currentSearchEmail", searchEmail);
            request.setAttribute("currentSearchPhone", searchPhone);
            try {
                Map<String, Integer> stats = userDAO.getUserStatistics();
                request.setAttribute("totalDrivers", stats.get("totalDrivers"));
                request.setAttribute("pendingDrivers", stats.get("pendingDrivers"));
                request.setAttribute("activeDrivers", stats.get("activeDrivers"));
                request.setAttribute("todaySignups", stats.get("todaySignups"));
            } catch (Exception e) {
                log("Lỗi khi tải thống kê user: " + e.getMessage(), e);
                request.setAttribute("totalDrivers", 0);
                request.setAttribute("pendingDrivers", 0);
                request.setAttribute("activeDrivers", 0);
                request.setAttribute("todaySignups", 0);
            }
            request.setAttribute("view", "/evgrid-demo-admin/assets/users.jsp");
            request.setAttribute("activePage", "users");
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error processing request: " + e.getMessage());
            try {
                List<User> users = adminDAO.getFilteredUsers("", "", "", ""); // Fallback
                request.setAttribute("users", users);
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

    private void sendBannedEmail(String email, String fullName, String reason) {
        try {
            String subject = "EV Power - Account Suspended";
            String body = buildBannedEmailBody(fullName, reason);
            EmailUtil.sendEmail(email, subject, body);
            System.out.println(" Ban email sent to: " + email);
        } catch (Exception e) {
            System.err.println(" Failed to send ban email: " + e.getMessage());
            throw e;
        }
    }

    private String buildVerificationEmailBody(String fullName) {
        return "<!DOCTYPE html>" +
               "<html>" +
               "<head><meta charset='UTF-8'></head>" +
               "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>" +
               "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>" +
               "    <div style='background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>" +
               "      <h1 style='margin: 0; font-size: 28px;'>🎉 Welcome to EV Power!</h1>" +
               "    </div>" +
               "    <div style='padding: 30px 20px;'>" +
               "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>" +
               "      <p>Great news! Your account has been <strong style='color: #10b981;'>VERIFIED</strong> and is now active.</p>" +
               "      <p><strong>What's next?</strong></p>" +
               "      <ol>" +
               "        <li>Log in to your account</li>" +
               "        <li>Add your vehicle information</li>" +
               "        <li>Top up your wallet</li>" +
               "        <li>Find nearby charging stations</li>" +
               "        <li>Start charging!</li>" +
               "      </ol>" +
               "      <div style='text-align: center; margin: 30px 0;'>" +
               "        <a href='http://localhost:8084/MapEV/index.html' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>Login Now</a>" +
               "      </div>" +
               "      <p>If you have any questions, feel free to contact us at <a href='mailto:support@evpower.com' style='color: #10b981;'>support@evpower.com</a></p>" +
               "    </div>" +
               "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>" +
               "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>" +
               "      <p style='margin: 5px 0 0 0;'>© 2024 EV Power. All rights reserved.</p>" +
               "    </div>" +
               "  </div>" +
               "</body>" +
               "</html>";
    }

    /**
     * Build email body for rejection
     */
    private String buildRejectionEmailBody(String fullName, String reason) {
        return "<!DOCTYPE html>" +
               "<html>" +
               "<head><meta charset='UTF-8'></head>" +
               "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>" +
               "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>" +
               "    <div style='background: linear-gradient(135deg, #ef4444, #dc2626); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>" +
               "      <h2 style='margin: 0; font-size: 24px;'> Account Registration Rejected</h2>" +
               "    </div>" +
               "    <div style='padding: 30px 20px;'>" +
               "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>" +
               "      <p>We regret to inform you that your account registration has been <strong style='color: #ef4444;'>REJECTED</strong>.</p>" +
               "      <div style='background: #fef3c7; border-left: 4px solid #f59e0b; padding: 20px; margin: 25px 0; border-radius: 4px;'>" +
               "        <h3 style='margin-top: 0; color: #92400e;'>📋 Reason for Rejection:</h3>" +
               "        <p style='margin-bottom: 0; color: #92400e; white-space: pre-line;'>" + reason + "</p>" +
               "      </div>" +
               "      <p><strong>What you can do:</strong></p>" +
               "      <ul>" +
               "        <li>Review the reason above carefully</li>" +
               "        <li>Correct any issues with your documents or information</li>" +
               "        <li>Ensure all uploaded documents are clear and valid</li>" +
               "        <li>Register again with accurate information</li>" +
               "      </ul>" +
               "      <div style='text-align: center; margin: 30px 0;'>" +
               "        <a href='http://localhost:8084/MapEV/index.html' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>Register Again</a>" +
               "      </div>" +
               "      <p>If you believe this was a mistake or need assistance, please contact us at <a href='mailto:support@evpower.com' style='color: #10b981;'>support@evpower.com</a></p>" +
               "    </div>" +
               "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>" +
               "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>" +
               "      <p style='margin: 5px 0 0 0;'>© 2024 EV Power. All rights reserved.</p>" +
               "    </div>" +
               "  </div>" +
               "</body>" +
               "</html>";
    }

    /**
     * Build email body for ban
     */
    private String buildBannedEmailBody(String fullName, String reason) {
        return "<!DOCTYPE html>" +
               "<html>" +
               "<head><meta charset='UTF-8'></head>" +
               "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>" +
               "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>" +
               "    <div style='background: linear-gradient(135deg, #dc2626, #991b1b); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>" +
               "      <h2 style='margin: 0; font-size: 24px;'>🚫 Account Suspended</h2>" +
               "    </div>" +
               "    <div style='padding: 30px 20px;'>" +
               "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>" +
               "      <p>Your account has been <strong style='color: #dc2626;'>SUSPENDED</strong> due to a violation of our terms of service.</p>" +
               "      <div style='background: #fee2e2; border-left: 4px solid #ef4444; padding: 20px; margin: 25px 0; border-radius: 4px;'>" +
               "        <h3 style='margin-top: 0; color: #991b1b;'>⚠️ Reason for Suspension:</h3>" +
               "        <p style='margin-bottom: 0; color: #991b1b; white-space: pre-line;'>" + reason + "</p>" +
               "      </div>" +
               "      <p><strong>Important Information:</strong></p>" +
               "      <ul>" +
               "        <li>Your account access has been <strong>revoked</strong></li>" +
               "        <li>Any active charging sessions have been <strong>stopped</strong></li>" +
               "        <li>You will <strong>not be able to log in</strong> or use our services</li>" +
               "        <li>Your wallet balance is frozen until further notice</li>" +
               "      </ul>" +
               "      <div style='background: #fef3c7; padding: 15px; border-radius: 4px; margin: 20px 0;'>" +
               "        <p style='margin: 0; color: #92400e; font-size: 14px;'>" +
               "          <strong>⚠️ Note:</strong> Repeated violations may result in <strong>permanent account termination</strong> and legal action.</p>" +
               "      </div>" +
               "      <p>If you wish to appeal this decision, please contact our support team at <a href='mailto:support@evpower.com' style='color: #10b981;'>support@evpower.com</a> with:</p>" +
               "      <ul>" +
               "        <li>Your account email</li>" +
               "        <li>Detailed explanation of the situation</li>" +
               "        <li>Any supporting evidence</li>" +
               "      </ul>" +
               "    </div>" +
               "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>" +
               "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>" +
               "      <p style='margin: 5px 0 0 0;'>© 2024 EV Power. All rights reserved.</p>" +
               "    </div>" +
               "  </div>" +
               "</body>" +
               "</html>";
    }
}
