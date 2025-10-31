package controllers;

import dao.VehicleDAO;
import dao.VehicleTemplateDAO;
import dto.User;
import dto.Vehicle;
import dto.VehicleTemplate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "VehicleTemplateController", urlPatterns = {"/VehicleTemplateController"})
public class VehicleTemplateController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Check authentication
        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("user");
        if (loginUser == null) {
            response.sendRedirect("index.html");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("view".equalsIgnoreCase(action)) {
                // Load all vehicle templates
                VehicleTemplateDAO dao = new VehicleTemplateDAO();
                List<VehicleTemplate> templates = dao.getAllTemplates();

                request.setAttribute("templates", templates);
                request.setAttribute("activePage", "vehicleTemplates");

                String successMessage = (String) request.getAttribute("SUCCESS");
                String errorMessage = (String) request.getAttribute("ERROR");
                // Nếu có parameter error từ query string, ghi đè
                String paramError = request.getParameter("error");
                if (paramError != null && !paramError.isEmpty()) {
                    errorMessage = paramError; // ghi đè
                }

                if (successMessage != null) {
                    request.setAttribute("SUCCESS", successMessage);
                }
                if (errorMessage != null) {
                    request.setAttribute("ERROR", errorMessage);
                }

                request.getRequestDispatcher("/evgrid-demo-admin/assets/vehicle-template.jsp").forward(request, response);
            } else if ("saveTemplate".equalsIgnoreCase(action)) {
                String brandName = request.getParameter("brandName");
                String modelName = request.getParameter("modelName");
                String batteryCapacityStr = request.getParameter("batteryCapacityKWH");
                String maxACPowerStr = request.getParameter("maxChargingPowerKW_AC");
                String maxDCPowerStr = request.getParameter("maxChargingPowerKW_DC");
                String supportedConnectors = request.getParameter("supportedConnectors");
                String isActiveStr = request.getParameter("isActive");

                // Validation
                if (brandName == null || brandName.trim().isEmpty()
                        || modelName == null || modelName.trim().isEmpty()
                        || batteryCapacityStr == null || batteryCapacityStr.trim().isEmpty()
                        || supportedConnectors == null || supportedConnectors.trim().isEmpty()) {

                    response.sendRedirect(request.getContextPath()
                            + "/VehicleTemplateController?action=view");
                    return;
                }

                VehicleTemplateDAO dao = new VehicleTemplateDAO();

                // Check if brand/model already exists
                if (dao.checkBrandModelExists(brandName.trim(), modelName.trim())) {
                    response.sendRedirect(request.getContextPath()
                            + "/VehicleTemplateController?action=view");
                    return;
                }

                // Create template object
                VehicleTemplate template = new VehicleTemplate();
                template.setBrandName(brandName.trim());
                template.setModelName(modelName.trim());
                template.setBatteryCapacityKWH(Double.parseDouble(batteryCapacityStr));

                if (maxACPowerStr != null && !maxACPowerStr.trim().isEmpty()) {
                    template.setMaxChargingPowerKW_AC(Double.parseDouble(maxACPowerStr));
                }

                if (maxDCPowerStr != null && !maxDCPowerStr.trim().isEmpty()) {
                    template.setMaxChargingPowerKW_DC(Double.parseDouble(maxDCPowerStr));
                }

                template.setSupportedConnectors(supportedConnectors.trim());
                template.setActive("1".equals(isActiveStr));

                // Save to database
                boolean success = dao.addTemplate(template);

                if (success) {
                    // Sử dụng session để lưu thông báo
                    session.setAttribute("SUCCESS", "Add template successfully");
                    response.sendRedirect(request.getContextPath() + "/VehicleTemplateController?action=view");
                } else {
                    session.setAttribute("ERROR", "Failed to add template.");
                    response.sendRedirect(request.getContextPath() + "/VehicleTemplateController?action=view");
                }
            } else {
                request.setAttribute("activePage", "vehicleTemplates");
                response.sendRedirect(request.getContextPath() + "/VehicleTemplateController?action=view");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading vehicle templates: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo-admin/assets/vehicle-template.jsp").forward(request, response);
        }
    }
}
