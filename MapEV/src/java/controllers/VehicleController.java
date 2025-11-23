package controllers;

import dao.VehicleDAO;
import dto.User;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "VehicleController", urlPatterns = {"/VehicleController"})
public class VehicleController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Load danh sách xe khi truy cập trang profile.jsp (nếu cần)
        try {
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");
            if (loginUser == null) {
                response.sendRedirect("index.html");
                return;
            }

            String userId = loginUser.getUserId();
            VehicleDAO dao = new VehicleDAO();
            List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
            request.setAttribute("vehicles", vehicles);
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi tải danh sách xe: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("user");

            if (loginUser == null) {
                response.sendRedirect("index.html");
                return;
            }

            String userId = request.getParameter("userId");
            String action = request.getParameter("action");
            VehicleDAO dao = new VehicleDAO();

            // Lấy lại danh sách xe sau mỗi thao tác
            List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
            request.setAttribute("vehicles", vehicles);

            if ("addVehicle".equalsIgnoreCase(action)) {
                // Xử lý thêm xe
                String licensePlate = request.getParameter("licensePlate");
                String brandName = request.getParameter("brandName");
                String modelName = request.getParameter("modelName");

                String batteryCapacityStr = request.getParameter("batteryCapacity");
                if (batteryCapacityStr == null || batteryCapacityStr.trim().isEmpty()) {
                    request.setAttribute("error", "Battery Capacity is required.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }
                double batteryCapacityKWH = Double.parseDouble(batteryCapacityStr);

                String maxACPowerStr = request.getParameter("maxACPower");
                Double maxChargingPowerKW_AC = (maxACPowerStr != null && !maxACPowerStr.trim().isEmpty())
                        ? Double.parseDouble(maxACPowerStr) : null;

                String maxDCPowerStr = request.getParameter("maxDCPower");
                Double maxChargingPowerKW_DC = (maxDCPowerStr != null && !maxDCPowerStr.trim().isEmpty())
                        ? Double.parseDouble(maxDCPowerStr) : null;

                String supportedConnectors = request.getParameter("supportedConnectors");

                // NEW: Get isDefault from radio button
                String isDefaultParam = request.getParameter("isDefault");
                boolean isDefault = "1".equals(isDefaultParam);

                if (licensePlate == null || licensePlate.trim().isEmpty()
                        || brandName == null || brandName.trim().isEmpty()
                        || modelName == null || modelName.trim().isEmpty()
                        || batteryCapacityKWH <= 0) {
                    request.setAttribute("error", "Please enter complete and valid vehicle information.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }

                // Kiểm tra biển số tồn tại
                if (dao.licensePlateExists(licensePlate)) {
                    request.setAttribute("error", "This license plate already in use.");
                    request.getRequestDispatcher("ViewProfileController").forward(request, response);
                    return;
                }

                String templateId = null;
                try {
                    templateId = dao.getTemplateIdByBrandModel(brandName, modelName);
                    if (templateId == null) {
                        System.out.println("No template found for: " + brandName + " " + modelName);
                    } else {
                        System.out.println("Found TemplateId: " + templateId + " for " + brandName + " " + modelName);
                    }
                } catch (Exception e) {
                    System.out.println("Error getting TemplateId: " + e.getMessage());
                }

                Vehicle newVehicle = new Vehicle();
                newVehicle.setUserId(userId);
                newVehicle.setLicensePlate(licensePlate);
                newVehicle.setTemplateId(templateId);
                newVehicle.setBrandName(brandName);
                newVehicle.setModelName(modelName);
                newVehicle.setBatteryCapacityKWH(batteryCapacityKWH);
                newVehicle.setMaxChargingPowerKW_AC(maxChargingPowerKW_AC);
                newVehicle.setMaxChargingPowerKW_DC(maxChargingPowerKW_DC);
                newVehicle.setSupportedConnectors(supportedConnectors != null ? supportedConnectors : "[]");
                newVehicle.setIsDefault(isDefault);

                boolean added = dao.addVehicle(newVehicle);
                if (added) {
                    // Get returnUrl from request parameter
                    String returnUrl = request.getParameter("returnUrl");
                    // Determine redirect URL based on returnUrl
                    if (returnUrl != null && returnUrl.contains("ViewChargingController")) {
//                        response.sendRedirect(request.getContextPath() + "/ViewChargingController?success=vehicle_added");
                        request.setAttribute("SUCCESS", "Vehicle added successfully!");
                        request.getRequestDispatcher("ViewChargingController").forward(request, response);
                    } else {
                        response.sendRedirect(request.getContextPath() + "/ViewProfileController?success=vehicle_added");
                    }
                    return;
                } else {
                    request.setAttribute("error", "Không thể thêm xe. Vui lòng thử lại!");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                }

            } else if ("updateVehicle".equalsIgnoreCase(action)) {
                // Xử lý cập nhật xe
                String vehicleId = request.getParameter("vehicleId");
                String licensePlate = request.getParameter("licensePlate");
                String brandName = request.getParameter("brandName");
                String modelName = request.getParameter("modelName");
                double batteryCapacityKWH = Double.parseDouble(request.getParameter("batteryCapacityKWH"));
                Double maxChargingPowerKW_AC = request.getParameter("maxChargingPowerKW_AC") != null && !request.getParameter("maxChargingPowerKW_AC").isEmpty()
                        ? Double.parseDouble(request.getParameter("maxChargingPowerKW_AC")) : null;
                Double maxChargingPowerKW_DC = request.getParameter("maxChargingPowerKW_DC") != null && !request.getParameter("maxChargingPowerKW_DC").isEmpty()
                        ? Double.parseDouble(request.getParameter("maxChargingPowerKW_DC")) : null;
                String supportedConnectors = request.getParameter("supportedConnectors");

                if (licensePlate == null || licensePlate.trim().isEmpty()
                        || brandName == null || brandName.trim().isEmpty()
                        || modelName == null || modelName.trim().isEmpty()
                        || batteryCapacityKWH <= 0) {
                    request.setAttribute("error", "Vui lòng nhập đầy đủ và hợp lệ thông tin xe.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }

                Vehicle existingVehicle = dao.getVehicleById(vehicleId);
                if (existingVehicle == null) {
                    request.setAttribute("error", "Không tìm thấy xe để cập nhật.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }

                // Kiểm tra biển số tồn tại (ngoại trừ xe hiện tại)
                if (dao.licensePlateExists(licensePlate) && !licensePlate.equals(existingVehicle.getLicensePlate())) {
                    request.setAttribute("error", "This license plate already in use.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }
                existingVehicle.setLicensePlate(licensePlate);
                existingVehicle.setBrandName(brandName);
                existingVehicle.setModelName(modelName);
                existingVehicle.setBatteryCapacityKWH(batteryCapacityKWH);
                existingVehicle.setMaxChargingPowerKW_AC(maxChargingPowerKW_AC);
                existingVehicle.setMaxChargingPowerKW_DC(maxChargingPowerKW_DC);
                existingVehicle.setSupportedConnectors(supportedConnectors != null ? supportedConnectors : "[]");

                boolean updated = dao.updateVehicle(existingVehicle);
                if (updated) {
                    response.sendRedirect(request.getContextPath() + "/ViewProfileController?success=vehicle_updated");
                } else {
                    request.setAttribute("error", "Không thể cập nhật xe. Vui lòng thử lại!");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                }

            } else if ("deleteVehicle".equalsIgnoreCase(action)) {
                // Xử lý xóa xe
                String vehicleId = request.getParameter("vehicleId");

                if (vehicleId == null || vehicleId.trim().isEmpty()) {
                    request.setAttribute("error", "Không xác định xe để xóa.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                    return;
                }

                boolean deleted = dao.deleteVehicle(vehicleId);
                if (deleted) {
                    response.sendRedirect(request.getContextPath() + "/ViewProfileController?success=vehicle_deleted");
                } else {
                    request.setAttribute("error", "Không thể xóa xe. Vui lòng thử lại!");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
                }
            } else if ("toggleVehicleDefault".equalsIgnoreCase(action)) {
                // Xử lý toggle default status
                String vehicleId = request.getParameter("vehicleId");
                String newIsDefaultStr = request.getParameter("newIsDefault");

                if (userId != null && vehicleId != null && newIsDefaultStr != null) {
                    try {
                        boolean newIsDefault = "1".equals(newIsDefaultStr);
                        boolean success = dao.toggleVehicleDefault(userId, vehicleId, newIsDefault);

                        if (success) {
                            request.setAttribute("SUCCESS", "Vehicle status updated successfully!");
                        } else {
                            request.setAttribute("error", "Failed to update vehicle status.");
                        }
                    } catch (Exception e) {
                        session.setAttribute("error", "Error updating vehicle status: " + e.getMessage());
                    }
                }

                response.sendRedirect(request.getContextPath() + "/ViewProfileController");
                return;
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "System error: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/profile.jsp").forward(request, response);
        }
    }
}
