package controllers;

import com.google.gson.Gson;
import dao.VehicleDAO;
import dao.VehicleTemplateDAO;
import dto.User;
import dto.Vehicle;
import dto.VehicleTemplate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "VehicleTemplateController", urlPatterns = {"/VehicleTemplateController"})
public class VehicleTemplateController extends HttpServlet {

    /**
     * Format supported connectors string to have space after commas
     * Input: "Type2,CCS2,CCS1" or "Type2, CCS2, CCS1"
     * Output: "Type2, CCS2, CCS1"
     */
    private String formatSupportedConnectors(String connectors) {
        if (connectors == null || connectors.trim().isEmpty()) {
            return connectors;
        }
        // Remove all spaces first, then add space after each comma
        return connectors.replaceAll("\\s*,\\s*", ", ").trim();
    }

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

                if (successMessage != null) {
                    request.setAttribute("success", successMessage);
                }
                if (errorMessage != null) {
                    request.setAttribute("error", errorMessage);
                }

                request.getRequestDispatcher("/evgrid-demo-admin/assets/vehicle-template.jsp").forward(request, response);
            } else if ("saveTemplate".equalsIgnoreCase(action)) {
                String brandName = request.getParameter("brandName");
                String modelName = request.getParameter("modelName");
                String batteryCapacityStr = request.getParameter("batteryCapacityKWH");
                String maxACPowerStr = request.getParameter("maxChargingPowerKW_AC");
                String maxDCPowerStr = request.getParameter("maxChargingPowerKW_DC");
                String supportedConnectors = request.getParameter("supportedConnectors");

                // Validation - Thêm kiểm tra AC/DC Power bắt buộc
                if (brandName == null || brandName.trim().isEmpty()
                        || modelName == null || modelName.trim().isEmpty()
                        || batteryCapacityStr == null || batteryCapacityStr.trim().isEmpty()
                        || maxACPowerStr == null || maxACPowerStr.trim().isEmpty()
                        || maxDCPowerStr == null || maxDCPowerStr.trim().isEmpty()
                        || supportedConnectors == null || supportedConnectors.trim().isEmpty()) {

                    request.setAttribute("ERROR", "All required fields must be filled.");
                    request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
                    return;
                }

                // Kiểm tra giá trị > 0
                double maxACPower = Double.parseDouble(maxACPowerStr);
                double maxDCPower = Double.parseDouble(maxDCPowerStr);

                if (maxACPower <= 0 || maxDCPower <= 0) {
                    request.setAttribute("ERROR", "Max AC Power and Max DC Power must be greater than 0.");
                    request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
                    return;
                }

                VehicleTemplateDAO dao = new VehicleTemplateDAO();

                // Check if brand/model already exists
                if (dao.checkBrandModelExists(brandName.trim(), modelName.trim())) {
                    System.out.println("Template with this brand and model already exists.");
                    request.setAttribute("ERROR", "Template with this brand and model already exists.");
                    request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
                    return;
                }

                // Create template object
                VehicleTemplate template = new VehicleTemplate();
                template.setBrandName(brandName.trim());
                template.setModelName(modelName.trim());
                template.setBatteryCapacityKWH(Double.parseDouble(batteryCapacityStr));
                template.setMaxChargingPowerKW_AC(maxACPower);
                template.setMaxChargingPowerKW_DC(maxDCPower);
                template.setSupportedConnectors(formatSupportedConnectors(supportedConnectors));

                // Save to database
                boolean success = dao.addTemplate(template);

                if (success) {
                    request.setAttribute("SUCCESS", "Add template successfully");
                } else {
                    request.setAttribute("ERROR", "Failed to add template.");
                }
                request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
            } else if ("updateTemplate".equalsIgnoreCase(action)) {
                String templateId = request.getParameter("templateId");
                String brandName = request.getParameter("brandName");
                String modelName = request.getParameter("modelName");
                String batteryCapacityStr = request.getParameter("batteryCapacityKWH");
                String maxACPowerStr = request.getParameter("maxChargingPowerKW_AC");
                String maxDCPowerStr = request.getParameter("maxChargingPowerKW_DC");
                String supportedConnectors = request.getParameter("supportedConnectors");

                // Validation
                if (templateId == null || brandName == null || brandName.trim().isEmpty()
                        || modelName == null || modelName.trim().isEmpty()
                        || batteryCapacityStr == null || batteryCapacityStr.trim().isEmpty()
                        || maxACPowerStr == null || maxACPowerStr.trim().isEmpty()
                        || maxDCPowerStr == null || maxDCPowerStr.trim().isEmpty()
                        || supportedConnectors == null || supportedConnectors.trim().isEmpty()) {

                    request.setAttribute("ERROR", "All required fields must be filled.");
                    request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
                    return;
                }

                // Kiểm tra giá trị > 0
                double maxACPower = Double.parseDouble(maxACPowerStr);
                double maxDCPower = Double.parseDouble(maxDCPowerStr);

                if (maxACPower <= 0 || maxDCPower <= 0) {
                    request.setAttribute("ERROR", "Max AC Power and Max DC Power must be greater than 0.");
                    request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
                    return;
                }

                VehicleTemplateDAO dao = new VehicleTemplateDAO();

                // Create updated template object
                VehicleTemplate template = new VehicleTemplate();
                template.setTemplateId(templateId);
                template.setBrandName(brandName.trim());
                template.setModelName(modelName.trim());
                template.setBatteryCapacityKWH(Double.parseDouble(batteryCapacityStr));
                template.setMaxChargingPowerKW_AC(maxACPower);
                template.setMaxChargingPowerKW_DC(maxDCPower);
                template.setSupportedConnectors(formatSupportedConnectors(supportedConnectors));

                // Update database
                boolean success = dao.updateTemplate(template);

                if (success) {
                    request.setAttribute("SUCCESS", "Template updated successfully!");
                } else {
                    request.setAttribute("ERROR", "Failed to update template.");

                }
                request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
            } else if ("getTemplateById".equalsIgnoreCase(action)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");

                String templateId = request.getParameter("templateId");

                try {
                    VehicleTemplateDAO dao = new VehicleTemplateDAO();
                    VehicleTemplate template = dao.getTemplateById(templateId);

                    if (template != null) {
                        // Convert to JSON
                        Map<String, Object> result = new HashMap<>();
                        result.put("success", true);

                        Map<String, Object> templateData = new HashMap<>();
                        templateData.put("templateId", template.getTemplateId());
                        templateData.put("brandName", template.getBrandName());
                        templateData.put("modelName", template.getModelName());
                        templateData.put("batteryCapacityKWH", template.getBatteryCapacityKWH());
                        templateData.put("maxChargingPowerKW_AC", template.getMaxChargingPowerKW_AC());
                        templateData.put("maxChargingPowerKW_DC", template.getMaxChargingPowerKW_DC());
                        templateData.put("supportedConnectors", template.getSupportedConnectors());

                        result.put("template", templateData);

                        Gson gson = new Gson();
                        response.getWriter().write(gson.toJson(result));
                    } else {
                        response.getWriter().write("{\"success\": false, \"message\": \"Template not found\"}");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    response.getWriter().write("{\"success\": false, \"message\": \"Error: " + e.getMessage() + "\"}");
                }
                return;
            } else if ("deleteTemplate".equalsIgnoreCase(action)) {
                String templateId = request.getParameter("templateId");

                if (templateId == null || templateId.trim().isEmpty()) {
                    request.setAttribute("ERROR", "Invalid template ID.");
                    request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
                    return;
                }
                VehicleTemplateDAO dao = new VehicleTemplateDAO();
                boolean success = dao.deleteTemplate(templateId);

                if (success) {
                    request.setAttribute("SUCCESS", "Template deleted successfully!");
                } else {
                    request.setAttribute("ERROR", "Failed to delete template.");

                }
                request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);

            } else {
                request.setAttribute("activePage", "vehicleTemplates");
                request.getRequestDispatcher("/VehicleTemplateController?action=view").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading vehicle templates: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo-admin/assets/vehicle-template.jsp").forward(request, response);
        }
    }
}
