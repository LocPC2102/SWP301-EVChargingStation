package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

@WebServlet(name = "UpdateController", urlPatterns = {"/UpdateController"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
        maxFileSize = 1024 * 1024 * 10, // 10 MB
        maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class UpdateController extends HttpServlet {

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
            String userId = loginUser.getUserId();
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phoneNumber");
            String cccdNumber = request.getParameter("cccdNumber");
            Part frontImagePart = request.getPart("cccdFrontImage");
            Part backImagePart = request.getPart("cccdBackImage");

            System.out.println("[DEBUG] Received parameters:");
            System.out.println("  - userId: " + userId);
            System.out.println("  - fullName: " + fullName);
            System.out.println("  - email: " + email);
            System.out.println("  - phone: " + phone);
            System.out.println("  - cccdNumber: " + cccdNumber);
            System.out.println("  - frontImage size: " + (frontImagePart != null ? frontImagePart.getSize() : 0));
            System.out.println("  - backImage size: " + (backImagePart != null ? backImagePart.getSize() : 0));

            // --- Kiểm tra dữ liệu hợp lệ ---
            if (fullName == null || fullName.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || phone == null || phone.trim().isEmpty()) {

                System.out.println("[ERROR] Missing required fields");
                request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
                return;
            }

            // Validate CCCD number if provided
            if (cccdNumber != null && !cccdNumber.trim().isEmpty() && !cccdNumber.matches("\\d{12}")) {
                System.out.println("[ERROR] Invalid CCCD format: " + cccdNumber);
                request.setAttribute("error", "Số CCCD phải có đúng 12 chữ số.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
                return;
            }

            // Kiểm tra định dạng số điện thoại (VN: 10 chữ số, bắt đầu bằng 0)
            if (!phone.matches("^0\\d{9}$")) {
                System.out.println("[ERROR] Invalid phone format: " + phone);
                request.setAttribute("error", "Số điện thoại không hợp lệ (phải có 10 chữ số và bắt đầu bằng 0).");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
                return;
            }

            // Kiểm tra định dạng email
            if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
                System.out.println("[ERROR] Invalid email format: " + email);
                request.setAttribute("error", "Định dạng email không hợp lệ.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
                return;
            }

            // Validate image files if provided
            if (frontImagePart != null && frontImagePart.getSize() > 0 && !isValidImageFile(frontImagePart)) {
                System.out.println("[ERROR] Invalid front image file");
                request.setAttribute("error", "Ảnh CCCD mặt trước phải là file JPG, JPEG hoặc PNG.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
                return;
            }

            if (backImagePart != null && backImagePart.getSize() > 0 && !isValidImageFile(backImagePart)) {
                System.out.println("[ERROR] Invalid back image file");
                request.setAttribute("error", "Ảnh CCCD mặt sau phải là file JPG, JPEG hoặc PNG.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
                return;
            }

            // Kiểm tra UserId có hợp lệ không
            if (userId == null || userId.trim().isEmpty()) {
                System.out.println("[ERROR] Missing userId");
                request.setAttribute("error", "Không tìm thấy thông tin người dùng.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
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
                    request.getRequestDispatcher("ViewProfileController").forward(request, response);
                    return;
                }
            }

            // Chỉ kiểm tra trùng nếu phone thay đổi
            if (!phone.equals(loginUser.getPhoneNumber())) {
                System.out.println("[DEBUG] Phone changed, checking for duplicates...");
                if (dao.phoneExists(phone)) {
                    System.out.println("[ERROR] Phone already exists: " + phone);
                    request.setAttribute("error", "Số điện thoại đã được sử dụng bởi tài khoản khác.");
                    request.getRequestDispatcher("ViewProfileController").forward(request, response);
                    return;
                }
            }

            // --- Cập nhật DB qua DAO ---
            System.out.println("[DEBUG] Calling dao.updateUser...");
            boolean updated = dao.updateUser(userId, fullName, email, phone);
            System.out.println("[DEBUG] Update result: " + updated);

            boolean cccdUpdated = false;
            String cccdStatusMessage = "";

            if (cccdNumber != null && !cccdNumber.trim().isEmpty()) {
                System.out.println("[DEBUG] Updating CCCD information...");

                // Handle CCCD images - Keep existing if no new upload
                byte[] frontImageData = loginUser.getCccdFront(); // Keep existing
                byte[] backImageData = loginUser.getCccdBack();   // Keep existing

                if (frontImagePart != null && frontImagePart.getSize() > 0) {
                    frontImageData = convertInputStreamToByteArray(frontImagePart.getInputStream());
                    System.out.println("[DEBUG] New front image uploaded, size: " + frontImageData.length);
                }

                if (backImagePart != null && backImagePart.getSize() > 0) {
                    backImageData = convertInputStreamToByteArray(backImagePart.getInputStream());
                    System.out.println("[DEBUG] New back image uploaded, size: " + backImageData.length);
                }

                cccdUpdated = dao.updateUserCCCDWithStatusCheck(userId, cccdNumber.trim(), frontImageData, backImageData);
                System.out.println("[DEBUG] CCCD update result: " + cccdUpdated);

                if (cccdUpdated) {
                    cccdStatusMessage = dao.getCCCDStatusMessage(userId);
                }
            }

            if (updated || cccdUpdated) {
                System.out.println("[SUCCESS] User updated successfully");

                // Cập nhật lại session
                loginUser.setFullName(fullName);
                loginUser.setEmail(email);
                loginUser.setPhoneNumber(phone);

                if (cccdUpdated) {
                    // Reload user để lấy CCCD data và status mới
                    User updatedUser = dao.getUserById(userId);
                    if (updatedUser != null) {
                        loginUser = updatedUser;
                    }
                }
                session.setAttribute("user", loginUser);

                String successMessage = "Cập nhật thông tin thành công!";
                if (cccdUpdated) {
                    successMessage += " " + cccdStatusMessage;
                }

                request.setAttribute("SUCCESS", successMessage);
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
            } else {
                System.out.println("[ERROR] Update failed - no rows affected");
                request.setAttribute("error", "Không thể cập nhật thông tin. Có thể UserId không tồn tại hoặc không có thay đổi nào.");
                request.getRequestDispatcher("ViewProfileController").forward(request, response);
            }

        } catch (Exception e) {
            System.err.println("[ERROR] UpdateController exception: " + e.getMessage());
            e.printStackTrace();

            String errorMsg = e.getMessage();
            if (errorMsg == null || errorMsg.trim().isEmpty()) {
                errorMsg = "Lỗi không xác định trong quá trình cập nhật";
            }

            request.setAttribute("error", "Lỗi hệ thống: " + errorMsg);
            request.getRequestDispatcher("ViewProfileController").forward(request, response);
        }
    }

    private byte[] convertInputStreamToByteArray(InputStream inputStream) throws IOException {
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        int nRead;
        byte[] data = new byte[1024];

        while ((nRead = inputStream.read(data, 0, data.length)) != -1) {
            buffer.write(data, 0, nRead);
        }

        buffer.flush();
        return buffer.toByteArray();
    }

    private boolean isValidImageFile(Part filePart) {
        String fileName = filePart.getSubmittedFileName();
        if (fileName == null) {
            return false;
        }

        String lowerCase = fileName.toLowerCase();
        return lowerCase.endsWith(".jpg") || lowerCase.endsWith(".jpeg") || lowerCase.endsWith(".png");
    }
}
