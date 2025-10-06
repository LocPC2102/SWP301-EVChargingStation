<%-- 
    Document   : vehicles.jsp
    Created on : Oct 5, 2025
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page import="dao.VehicleDAO"%>
<%@page import="dto.Vehicle"%>
<%@page import="dto.User"%>
<%@page import="java.util.List"%>

<%
    // Tự động load danh sách xe nếu chưa có trong request
    if (request.getAttribute("vehicles") == null) {
        try {
            User loginUser = (User) session.getAttribute("user");
            if (loginUser != null) {
                VehicleDAO vehicleDAO = new VehicleDAO();
                List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(loginUser.getUserId());
                request.setAttribute("vehicles", vehicles);
                System.out.println("Auto-loaded " + vehicles.size() + " vehicles for user: " + loginUser.getUserId());
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi tải danh sách xe: " + e.getMessage());
        }
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quản lý phương tiện - EVPower</title>
        <style>
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f2f2f2;
                padding: 20px;
            }

            .container {
                max-width: 800px;
                margin: 0 auto;
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            }

            h2 {
                color: #333;
                margin-bottom: 20px;
            }

            .vehicles-list-section {
                margin-bottom: 30px;
            }

            .vehicles-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            .vehicles-table th, .vehicles-table td {
                border: 1px solid #ddd;
                padding: 12px;
                text-align: left;
            }

            .vehicles-table th {
                background-color: #f2f2f2;
            }

            .edit-vehicle-form {
                display: none;
                margin-top: 10px;
                padding: 10px;
                background: #f8f9fa;
                border-radius: 4px;
            }

            .edit-vehicle-form input {
                width: calc(100% - 20px);
                margin-bottom: 5px;
            }

            .edit-vehicle-form button {
                padding: 5px 10px;
                margin-right: 5px;
                font-size: 12px;
            }

            .delete-btn {
                background: #dc3545 !important;
            }

            .delete-btn:hover {
                background: #c82333 !important;
            }

            .add-vehicle-form {
                padding: 20px;
                border: 1px solid #ddd;
                border-radius: 8px;
            }

            .add-vehicle-form label {
                display: block;
                font-weight: 500;
                margin-bottom: 5px;
                color: #444;
            }

            .add-vehicle-form input, .add-vehicle-form textarea {
                width: 100%;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 4px;
                margin-bottom: 10px;
                box-sizing: border-box;
            }

            .add-vehicle-form button {
                padding: 8px 16px;
                background: #28a745;
                color: white;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }

            .add-vehicle-form button:hover {
                background: #218838;
            }

            .back-btn {
                background: #6c757d;
                color: white;
                padding: 8px 16px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                text-decoration: none;
                margin-bottom: 20px;
                display: inline-block;
            }

            .back-btn:hover {
                background: #5a6268;
            }

            .success-msg {
                color: green;
                background: #d4edda;
                padding: 10px;
                border-radius: 4px;
                margin-bottom: 10px;
            }

            .error-msg {
                color: red;
                background: #f8d7da;
                padding: 10px;
                border-radius: 4px;
                margin-bottom: 10px;
            }

            .no-vehicles {
                text-align: center;
                color: #666;
                font-style: italic;
                padding: 20px;
            }
        </style>
    </head>
    <body>

        <div class="container">
            <!-- Hiển thị thông báo -->
            <c:if test="${not empty param.success}">
                <div class="success-msg">Thao tác thành công!</div>
            </c:if>
            <c:if test="${not empty requestScope.error}">
                <div class="error-msg">${requestScope.error}</div>
            </c:if>

            <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="back-btn">← Quay lại hồ sơ</a>

            <h2>Quản lý phương tiện</h2>

            <!-- Phần hiển thị danh sách xe đã đăng ký (phía trên form) -->
            <div class="vehicles-list-section">
                <h3>Danh sách phương tiện đã đăng ký:</h3>
                <c:if test="${not empty requestScope.vehicles}">
                    <table class="vehicles-table">
                        <thead>
                            <tr>
                                <th>Biển số</th>
                                <th>Hãng/Model</th>
                                <th>Dung lượng pin (kWh)</th>
                                <th>Công suất AC (kW)</th>
                                <th>Công suất DC (kW)</th>
                                <th>Chuẩn sạc</th>
                                <th>Mặc định</th>
                                <th>Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="vehicle" items="${requestScope.vehicles}">
                                <tr>
                                    <td>${vehicle.licensePlate}</td>
                                    <td>${vehicle.brandName} / ${vehicle.modelName}</td>
                                    <td>${vehicle.batteryCapacityKWH}</td>
                                    <td>${vehicle.maxChargingPowerKW_AC != null ? vehicle.maxChargingPowerKW_AC : 'N/A'}</td>
                                    <td>${vehicle.maxChargingPowerKW_DC != null ? vehicle.maxChargingPowerKW_DC : 'N/A'}</td>
                                    <td>${fn:substring(vehicle.supportedConnectors, 1, fn:length(vehicle.supportedConnectors) - 1)}</td>
                                    <td>${vehicle.isDefault ? 'Có' : 'Không'}</td>
                                    <td>
                                        <!-- Nút chỉnh sửa -->
                                        <button onclick="showEditForm('${vehicle.vehicleId}')">Sửa</button>
                                        <!-- Form xóa -->
                                        <form action="${pageContext.request.contextPath}/VehicleController" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="deleteVehicle">
                                            <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                            <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                                            <button type="submit" class="delete-btn" onclick="return confirm('Xóa xe này?')">Xóa</button>
                                        </form>
                                    </td>
                                </tr>
                                <!-- Form chỉnh sửa (ẩn) - Phần dưới mỗi hàng xe -->
                                <tr id="editForm_${vehicle.vehicleId}" class="edit-vehicle-form">
                                    <td colspan="8">
                                        <form action="${pageContext.request.contextPath}/VehicleController" method="post">
                                            <input type="hidden" name="action" value="updateVehicle">
                                            <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                            <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                                            <label>Biển số xe:</label>
                                            <input type="text" name="licensePlate" value="${vehicle.licensePlate}" required>

                                            <label>Hãng xe:</label>
                                            <input type="text" name="brandName" value="${vehicle.brandName}" required>

                                            <label>Model:</label>
                                            <input type="text" name="modelName" value="${vehicle.modelName}" required>

                                            <label>Dung lượng pin (kWh):</label>
                                            <input type="number" step="0.01" name="batteryCapacityKWH" value="${vehicle.batteryCapacityKWH}" required>

                                            <label>Công suất sạc AC max (kW):</label>
                                            <input type="number" step="0.01" name="maxChargingPowerKW_AC" value="${vehicle.maxChargingPowerKW_AC}">

                                            <label>Công suất sạc DC max (kW):</label>
                                            <input type="number" step="0.01" name="maxChargingPowerKW_DC" value="${vehicle.maxChargingPowerKW_DC}">

                                            <label>Chuẩn sạc hỗ trợ:</label>
                                            <textarea name="supportedConnectors" rows="2">${vehicle.supportedConnectors}</textarea>

                                            <button type="submit">Cập nhật</button>
                                            <button type="button" onclick="hideEditForm('${vehicle.vehicleId}')">Hủy</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
                <c:if test="${empty requestScope.vehicles}">
                    <div class="no-vehicles">Chưa có phương tiện nào được đăng ký.</div>
                </c:if>
            </div>

            <!-- Form thêm xe mới (phía dưới danh sách) -->
            <div class="add-vehicle-form">
                <h3>Thêm phương tiện mới:</h3>
                <form action="${pageContext.request.contextPath}/VehicleController" method="post">
                    <input type="hidden" name="action" value="addVehicle">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <label>Biển số xe:</label>
                    <input type="text" name="licensePlate" placeholder="Ví dụ: 51A-12345" required>

                    <label>Hãng xe:</label>
                    <input type="text" name="brandName" placeholder="Ví dụ: VinFast" required>

                    <label>Model:</label>
                    <input type="text" name="modelName" placeholder="Ví dụ: VF8" required>

                    <label>Dung lượng pin (kWh):</label>
                    <input type="number" step="0.01" name="batteryCapacityKWH" placeholder="Ví dụ: 87.7" required>

                    <label>Công suất sạc AC max (kW):</label>
                    <input type="number" step="0.01" name="maxChargingPowerKW_AC" placeholder="Ví dụ: 11.0">

                    <label>Công suất sạc DC max (kW):</label>
                    <input type="number" step="0.01" name="maxChargingPowerKW_DC" placeholder="Ví dụ: 150.0">

                    <label>Chuẩn sạc hỗ trợ (cách nhau bởi dấu phẩy):</label>
                    <textarea name="supportedConnectors" placeholder='Ví dụ: CCS2, Type2' rows="2"></textarea>

                    <button type="submit">Thêm xe</button>
                </form>
            </div>
        </div>

        <script>
            // Hàm hiển thị form edit xe
            function showEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'table-row';
            }

            // Hàm ẩn form edit xe
            function hideEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'none';
            }
        </script>
    </body>
</html>