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
        // Load danh sách xe khi truy cập trang vehicles.jsp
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
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi tải danh sách xe: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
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

            if ("addVehicle".equalsIgnoreCase(action)) {
                // Xử lý thêm xe
                String licensePlate = request.getParameter("licensePlate");
                String brandName = request.getParameter("brandName");
                String modelName = request.getParameter("modelName");
                double batteryCapacityKWH = Double.parseDouble(request.getParameter("batteryCapacityKWH"));
                Double maxChargingPowerKW_AC = request.getParameter("maxChargingPowerKW_AC") != null && !request.getParameter("maxChargingPowerKW_AC").isEmpty() 
                    ? Double.parseDouble(request.getParameter("maxChargingPowerKW_AC")) : null;
                Double maxChargingPowerKW_DC = request.getParameter("maxChargingPowerKW_DC") != null && !request.getParameter("maxChargingPowerKW_DC").isEmpty() 
                    ? Double.parseDouble(request.getParameter("maxChargingPowerKW_DC")) : null;
                String supportedConnectors = request.getParameter("supportedConnectors");

                if (licensePlate == null || licensePlate.trim().isEmpty() ||
                    brandName == null || brandName.trim().isEmpty() ||
                    modelName == null || modelName.trim().isEmpty() ||
                    batteryCapacityKWH <= 0) {
                    
                    // Load lại danh sách xe trước khi hiển thị lỗi
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Vui lòng nhập đầy đủ và hợp lệ thông tin xe.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                    return;
                }

                // Kiểm tra biển số tồn tại
                if (dao.licensePlateExists(licensePlate)) {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Biển số xe đã được sử dụng.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                    return;
                }

                Vehicle newVehicle = new Vehicle();
                newVehicle.setUserId(userId);
                newVehicle.setLicensePlate(licensePlate);
                newVehicle.setBrandName(brandName);
                newVehicle.setModelName(modelName);
                newVehicle.setBatteryCapacityKWH(batteryCapacityKWH);
                newVehicle.setMaxChargingPowerKW_AC(maxChargingPowerKW_AC);
                newVehicle.setMaxChargingPowerKW_DC(maxChargingPowerKW_DC);
                newVehicle.setSupportedConnectors(supportedConnectors != null ? supportedConnectors : "[]");

                boolean added = dao.addVehicle(newVehicle);
                if (added) {
                    response.sendRedirect(request.getContextPath() + "/VehicleController?success=true");
                } else {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Không thể thêm xe. Vui lòng thử lại!");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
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

                if (licensePlate == null || licensePlate.trim().isEmpty() ||
                    brandName == null || brandName.trim().isEmpty() ||
                    modelName == null || modelName.trim().isEmpty() ||
                    batteryCapacityKWH <= 0) {
                    
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Vui lòng nhập đầy đủ và hợp lệ thông tin xe.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                    return;
                }

                Vehicle existingVehicle = dao.getVehicleById(vehicleId);
                if (existingVehicle == null) {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Không tìm thấy xe để cập nhật.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                    return;
                }

                // Kiểm tra biển số tồn tại (ngoại trừ xe hiện tại)
                if (dao.licensePlateExists(licensePlate) && !licensePlate.equals(existingVehicle.getLicensePlate())) {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Biển số xe đã được sử dụng.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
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
                    response.sendRedirect(request.getContextPath() + "/VehicleController?success=true");
                } else {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Không thể cập nhật xe. Vui lòng thử lại!");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                }

            } else if ("deleteVehicle".equalsIgnoreCase(action)) {
                // Xử lý xóa xe
                String vehicleId = request.getParameter("vehicleId");

                if (vehicleId == null || vehicleId.trim().isEmpty()) {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Không xác định xe để xóa.");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                    return;
                }

                boolean deleted = dao.deleteVehicle(vehicleId);
                if (deleted) {
                    response.sendRedirect(request.getContextPath() + "/VehicleController?success=true");
                } else {
                    List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);
                    request.setAttribute("vehicles", vehicles);
                    request.setAttribute("error", "Không thể xóa xe. Vui lòng thử lại!");
                    request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/vehicles.jsp").forward(request, response);
        }
    }
}