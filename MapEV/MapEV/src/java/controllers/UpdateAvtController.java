package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.UUID;

@WebServlet(name = "UpdateAvtController", urlPatterns = {"/UpdateAvtController"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
                maxFileSize = 1024 * 1024 * 10,      // 10 MB
                maxRequestSize = 1024 * 1024 * 15)   // 15 MB
public class UpdateAvtController extends HttpServlet {

    private static final String UPLOAD_DIR = "uploads" + File.separator + "avatars";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect("http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
                return;
            }

            // Lấy file từ multipart request
            Part filePart = request.getPart("avatarFile");
            
            if (filePart == null || filePart.getSize() == 0) {
                response.sendRedirect(request.getContextPath() + 
                    "/evgrid-demo.pbminfotech.com/html-demo/index.jsp?error=no_file");
                return;
            }

            // Kiểm tra file type
            String contentType = filePart.getContentType();
            if (!isValidImageType(contentType)) {
                response.sendRedirect(request.getContextPath() + 
                    "/evgrid-demo.pbminfotech.com/html-demo/index.jsp?error=invalid_file");
                return;
            }

            // Tạo tên file unique
            String fileName = filePart.getSubmittedFileName();
            String fileExtension = getFileExtension(fileName);
            String newFileName = "avatar_" + loginUser.getUserId() + "_" + 
                               UUID.randomUUID().toString() + fileExtension;

            // Đường dẫn lưu file
            String applicationPath = request.getServletContext().getRealPath("");
            String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
            
            // Tạo thư mục nếu chưa có
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            // Lưu file
            String filePath = uploadPath + File.separator + newFileName;
            filePart.write(filePath);
            
            System.out.println("[DEBUG] Avatar saved to: " + filePath);

            // Cập nhật avatarUrl trong DB (đường dẫn relative)
            String avatarUrl = UPLOAD_DIR + "/" + newFileName;
            UserDAO dao = new UserDAO();
            boolean updated = dao.updateUserAvatar(loginUser.getUserId(), avatarUrl);

            if (updated) {
                // Cập nhật session
                loginUser.setAvatarUrl(avatarUrl);
                session.setAttribute("user", loginUser);
                
                System.out.println("[DEBUG] Avatar updated in DB: " + avatarUrl);
                response.sendRedirect(request.getContextPath() + 
                    "/evgrid-demo.pbminfotech.com/html-demo/index.jsp?success=avatar_updated");
            } else {
                // Xóa file đã upload nếu DB update thất bại
                new File(filePath).delete();
                response.sendRedirect(request.getContextPath() + 
                    "/evgrid-demo.pbminfotech.com/html-demo/index.jsp?error=db_error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + 
                "/evgrid-demo.pbminfotech.com/html-demo/index.jsp?error=system_error");
        }
    }

    private boolean isValidImageType(String contentType) {
        return contentType != null && 
               (contentType.startsWith("image/jpeg") || 
                contentType.startsWith("image/png") || 
                contentType.startsWith("image/jpg") ||
                contentType.startsWith("image/gif"));
    }

    private String getFileExtension(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return ".jpg"; // default
        }
        return fileName.substring(fileName.lastIndexOf("."));
    }
}