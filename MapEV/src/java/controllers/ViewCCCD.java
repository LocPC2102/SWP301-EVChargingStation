package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/ViewCCCD")
public class ViewCCCD extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userId = request.getParameter("userId");
        String type = request.getParameter("type"); 
        
        if (userId == null || type == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing userId or type parameter");
            return;
        }
        
        // Authentication check
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Please login first");
            return;
        }
        
        User loginUser = (User) session.getAttribute("user");
        if (loginUser == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Please login first");
            return;
        }
        
        // Authorization check - chỉ cho phép user chính họ hoặc admin xem
        boolean isOwner = loginUser.getUserId().equals(userId);
        boolean isAdmin = "ADMIN".equalsIgnoreCase(loginUser.getRole());
        boolean isStaff = "STAFF".equalsIgnoreCase(loginUser.getRole());
        
        if (!isOwner && !isAdmin && !isStaff) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied. Only user owner or admin/staff can view CCCD.");
            return;
        }
        
        try {
            UserDAO userDAO = new UserDAO();
            User targetUser = userDAO.getUserById(userId);
            
            if (targetUser == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
                return;
            }
            
            byte[] imageData = null;
            String imageName = "";
            
            if ("front".equals(type)) {
                imageData = targetUser.getCccdFront();
                imageName = "CCCD_Front_" + targetUser.getFullName();
            } else if ("back".equals(type)) {
                imageData = targetUser.getCccdBack();
                imageName = "CCCD_Back_" + targetUser.getFullName();
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid image type. Use 'front' or 'back'");
                return;
            }
            
            if (imageData == null || imageData.length == 0) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "CCCD image not found for this user");
                return;
            }
            
            // Log access for audit (admin/staff viewing other users' CCCD)
            if (!isOwner) {
                System.out.println("🔍 AUDIT LOG: " + loginUser.getRole() + " " + loginUser.getFullName() + 
                                 " (" + loginUser.getEmail() + ") viewed CCCD " + type + " of user: " + 
                                 targetUser.getFullName() + " (" + targetUser.getEmail() + ")");
            }
            
            // Detect and set content type
            String contentType = detectImageType(imageData);
            response.setContentType(contentType);
            response.setContentLength(imageData.length);
            
            // Set headers
            response.setHeader("Content-Disposition", "inline; filename=\"" + imageName + getImageExtension(imageData) + "\"");
            response.setHeader("Cache-Control", "private, no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            
            // Security headers
            response.setHeader("X-Content-Type-Options", "nosniff");
            response.setHeader("X-Frame-Options", "DENY");
            
            // Write image data to response
            response.getOutputStream().write(imageData);
            response.getOutputStream().flush();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error loading CCCD image: " + e.getMessage());
        }
    }
    
    private String detectImageType(byte[] imageData) {
        if (imageData.length < 4) {
            return "image/jpeg"; // Default
        }
        
        // Check PNG signature (89 50 4E 47)
        if (imageData[0] == (byte) 0x89 && imageData[1] == 0x50 && 
            imageData[2] == 0x4E && imageData[3] == 0x47) {
            return "image/png";
        }
        
        // Check JPEG signature (FF D8)
        if (imageData[0] == (byte) 0xFF && imageData[1] == (byte) 0xD8) {
            return "image/jpeg";
        }
        
        // Check GIF signature (GIF87a or GIF89a)
        if (imageData[0] == 0x47 && imageData[1] == 0x49 && imageData[2] == 0x46) {
            return "image/gif";
        }
        
        // Default to JPEG
        return "image/jpeg";
    }
    
    private String getImageExtension(byte[] imageData) {
        String contentType = detectImageType(imageData);
        switch (contentType) {
            case "image/png":
                return ".png";
            case "image/gif":
                return ".gif";
            case "image/jpeg":
            default:
                return ".jpg";
        }
    }
}