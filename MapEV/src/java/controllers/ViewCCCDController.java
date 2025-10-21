package controllers;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.awt.AlphaComposite;
import java.awt.Color;
import java.awt.Font;
import java.awt.FontMetrics;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.geom.AffineTransform;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import javax.imageio.ImageIO;

@WebServlet("/ViewCCCDController")
public class ViewCCCDController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userId = request.getParameter("userId");
        String type = request.getParameter("type"); 
        String thumbnail = request.getParameter("thumbnail");
        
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
        
        if (!isOwner && !isAdmin) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied. Only user owner or admin can view CCCD.");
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
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid image type");
            return;
        }
        
        if (imageData == null || imageData.length == 0) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "CCCD image not found");
            return;
        }
        
        // Log access
        if (!isOwner) {
            System.out.println("🔍 AUDIT LOG: " + loginUser.getRole() + " " + loginUser.getFullName() + 
                             " viewed CCCD " + type + " of user: " + targetUser.getFullName());
        }
        
        // Read original image
        BufferedImage originalImage = ImageIO.read(new ByteArrayInputStream(imageData));
        
        if (originalImage == null) {
            response.setContentType(detectImageType(imageData));
            response.setContentLength(imageData.length);
            response.getOutputStream().write(imageData);
            response.getOutputStream().flush();
            return;
        }
        
        BufferedImage processedImage = originalImage;
        
        // ✅ RESIZE FOR THUMBNAIL
        if ("true".equals(thumbnail)) {
            int maxWidth = 300; // Thumbnail max width
            int maxHeight = 300; // Thumbnail max height
            processedImage = resizeImage(originalImage, maxWidth, maxHeight);
            System.out.println("✅ Image resized to thumbnail: " + processedImage.getWidth() + "x" + processedImage.getHeight());
        }
        
        // ✅ APPLY WATERMARK (user viewing their own)
        boolean needsWatermark = isOwner && !isAdmin;
        if (needsWatermark) {
            processedImage = addWatermark(processedImage, "EV POWER - SECURITY INFORMATION");
            System.out.println("✅ Watermark applied for user: " + loginUser.getFullName());
        }
        
        // Convert to bytes
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        ImageIO.write(processedImage, "png", baos);
        imageData = baos.toByteArray();
        
        response.setContentType("image/png");
        response.setContentLength(imageData.length);
        response.setHeader("Content-Disposition", "inline; filename=\"" + imageName + ".png\"");
        response.setHeader("Cache-Control", "private, no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
        response.setHeader("X-Content-Type-Options", "nosniff");
        response.setHeader("X-Frame-Options", "DENY");
        
        response.getOutputStream().write(imageData);
        response.getOutputStream().flush();
        
    } catch (Exception e) {
        e.printStackTrace();
        response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error loading CCCD image: " + e.getMessage());
    }
}
    
    private BufferedImage addWatermark(BufferedImage sourceImage, String watermarkText) {
        int width = sourceImage.getWidth();
        int height = sourceImage.getHeight();
        
        // Create new image with same size
        BufferedImage watermarked = new BufferedImage(width, height, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g2d = watermarked.createGraphics();
        
        // Draw original image
        g2d.drawImage(sourceImage, 0, 0, null);
        
        // Set rendering hints for better quality
        g2d.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
        g2d.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        
        // Configure watermark style
        float alpha = 0.3f; // 30% transparency
        g2d.setComposite(AlphaComposite.getInstance(AlphaComposite.SRC_OVER, alpha));
        
        // Dynamic font size based on image size
        int fontSize = Math.max(20, Math.min(width, height) / 15);
        Font font = new Font(Font.SANS_SERIF, Font.BOLD, fontSize);
        g2d.setFont(font);
        
        // Rotate for diagonal watermark
        AffineTransform originalTransform = g2d.getTransform();
        double theta = Math.toRadians(-35);
        g2d.rotate(theta, width / 2.0, height / 2.0);
        
        // Calculate text position (centered)
        FontMetrics fm = g2d.getFontMetrics();
        int textWidth = fm.stringWidth(watermarkText);
        int x = (width - textWidth) / 2;
        int y = height / 2;
        
        // Draw shadow for better visibility
        g2d.setColor(new Color(0, 0, 0, 200));
        g2d.drawString(watermarkText, x + 2, y + 2);
        
        // Draw main watermark text
        g2d.setColor(Color.WHITE);
        g2d.drawString(watermarkText, x, y);
        
        // Draw additional watermarks at corners
        g2d.setComposite(AlphaComposite.getInstance(AlphaComposite.SRC_OVER, 0.2f));
        Font smallFont = new Font(Font.SANS_SERIF, Font.BOLD, fontSize / 2);
        g2d.setFont(smallFont);
        
        // Top-left corner
        g2d.setTransform(originalTransform);
        g2d.setColor(Color.WHITE);
        g2d.drawString("CONFIDENTIAL", 10, 30);
        
        // Bottom-right corner
        FontMetrics fmSmall = g2d.getFontMetrics();
        int smallTextWidth = fmSmall.stringWidth("CONFIDENTIAL");
        g2d.drawString("CONFIDENTIAL", width - smallTextWidth - 10, height - 10);
        
        g2d.dispose();
        return watermarked;
    }
    
    private BufferedImage resizeImage(BufferedImage originalImage, int maxWidth, int maxHeight) {
    int originalWidth = originalImage.getWidth();
    int originalHeight = originalImage.getHeight();
    
    // Calculate new dimensions maintaining aspect ratio
    double aspectRatio = (double) originalWidth / originalHeight;
    int newWidth = maxWidth;
    int newHeight = (int) (newWidth / aspectRatio);
    
    if (newHeight > maxHeight) {
        newHeight = maxHeight;
        newWidth = (int) (newHeight * aspectRatio);
    }
    
    // Create resized image
    BufferedImage resizedImage = new BufferedImage(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB);
    Graphics2D g2d = resizedImage.createGraphics();
    
    // Set rendering hints for better quality
    g2d.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
    g2d.setRenderingHint(RenderingHints.KEY_RENDERING, RenderingHints.VALUE_RENDER_QUALITY);
    g2d.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
    
    g2d.drawImage(originalImage, 0, 0, newWidth, newHeight, null);
    g2d.dispose();
    
    return resizedImage;
}
    
    private String detectImageType(byte[] imageData) {
        if (imageData.length < 4) {
            return "image/jpeg";
        }
        
        // Check PNG signature
        if (imageData[0] == (byte) 0x89 && imageData[1] == 0x50 && 
            imageData[2] == 0x4E && imageData[3] == 0x47) {
            return "image/png";
        }
        
        // Check JPEG signature
        if (imageData[0] == (byte) 0xFF && imageData[1] == (byte) 0xD8) {
            return "image/jpeg";
        }
        
        // Check GIF signature
        if (imageData[0] == 0x47 && imageData[1] == 0x49 && imageData[2] == 0x46) {
            return "image/gif";
        }
        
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