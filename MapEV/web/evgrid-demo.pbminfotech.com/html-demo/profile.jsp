<%-- 
    Document   : index.jsp
    Created on : Oct 4, 2025, 6:46:00 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Thông tin người dùng</title>
        <style>
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                padding: 20px;
                color: #333;
            }

            .container {
                max-width: 900px;
                margin: 0 auto;
                background: #fff;
                padding: 25px 30px;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            }

            h2, h3 {
                color: #222;
                margin-bottom: 15px;
            }

            .avatar-info {
                display: flex;
                align-items: center;
                gap: 15px;
                background: #fff;
                padding: 15px;
                border-radius: 12px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
                width: fit-content;
                margin-bottom: 25px;
            }

            .avatar-info img {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid #ddd;
            }

            .avatar-text h3 {
                margin: 0;
                font-size: 20px;
                color: #333;
            }

            .avatar-text p {
                margin: 4px 0;
                color: #666;
            }

            .member-since {
                font-size: 14px;
                color: #888;
            }

            .vehicles-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 15px;
            }

            .vehicles-table th, .vehicles-table td {
                border: 1px solid #e0e0e0;
                padding: 10px 12px;
                text-align: left;
                font-size: 14px;
            }

            .vehicles-table th {
                background-color: #f7f7f7;
                font-weight: 600;
            }

            .vehicles-table tr:nth-child(even) {
                background-color: #fafafa;
            }

            .edit-vehicle-form {
                display: none;
                background: #f0f0f0;
            }

            .edit-vehicle-form input,
            .edit-vehicle-form textarea {
                width: 95%;
                padding: 6px 8px;
                margin-bottom: 6px;
                border: 1px solid #ccc;
                border-radius: 4px;
                font-size: 13px;
                box-sizing: border-box;
            }

            .edit-vehicle-form button {
                padding: 5px 12px;
                font-size: 13px;
                border-radius: 4px;
                border: none;
                cursor: pointer;
            }

            .delete-btn {
                background: #e74c3c;
                color: #fff;
            }

            .delete-btn:hover {
                background: #c0392b;
            }

            .edit-vehicle-form button[type="submit"] {
                background: #3498db;
                color: #fff;
            }

            .edit-vehicle-form button[type="button"] {
                background: #95a5a6;
                color: #fff;
            }

            .add-vehicle-form {
                margin-top: 25px;
                padding: 20px;
                border: 1px solid #e0e0e0;
                border-radius: 10px;
                background: #fcfcfc;
            }

            .add-vehicle-form label {
                font-weight: 500;
                margin-bottom: 4px;
                display: block;
                font-size: 14px;
            }

            .add-vehicle-form input,
            .add-vehicle-form textarea {
                width: 100%;
                padding: 8px 10px;
                margin-bottom: 12px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 14px;
                box-sizing: border-box;
            }

            .add-vehicle-form button {
                padding: 10px 20px;
                background: #2ecc71;
                color: #fff;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 14px;
            }

            .add-vehicle-form button:hover {
                background: #27ae60;
            }

            .back-btn {
                display: inline-block;
                padding: 8px 16px;
                margin-bottom: 20px;
                background: #7f8c8d;
                color: #fff;
                border-radius: 6px;
                text-decoration: none;
                font-size: 14px;
            }

            .back-btn:hover {
                background: #636e72;
            }

            .success-msg, .error-msg {
                padding: 10px 12px;
                border-radius: 6px;
                margin-bottom: 12px;
                font-size: 14px;
            }

            .success-msg {
                background: #d4edda;
                color: #155724;
            }

            .error-msg {
                background: #f8d7da;
                color: #721c24;
            }

            .no-vehicles {
                text-align: center;
                font-style: italic;
                color: #7f8c8d;
                padding: 20px 0;
                font-size: 14px;
            }

            /* Popup overlay */
            .modal {
                display: none; /* ẩn mặc định */
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0,0,0,0.6);
                transition: opacity 0.3s ease;
            }

            /* Popup content */
            .modal-content {
                background-color: #fff;
                margin: 8% auto;
                padding: 25px 30px;
                border-radius: 12px;
                width: 400px;
                max-width: 90%;
                box-shadow: 0 10px 25px rgba(0,0,0,0.2);
                transform: scale(0.9);
                opacity: 0;
                transition: all 0.3s ease;
                position: relative;
            }

            /* Khi popup hiện */
            .modal.show .modal-content {
                transform: scale(1);
                opacity: 1;
            }

            /* Nút đóng */
            .close-btn {
                position: absolute;
                top: 15px;
                right: 20px;
                font-size: 26px;
                font-weight: bold;
                color: #888;
                cursor: pointer;
                transition: color 0.2s;
            }

            .close-btn:hover {
                color: #e74c3c;
            }

            /* Form trong popup */
            .modal-content form {
                display: flex;
                flex-direction: column;
                gap: 12px;
            }

            .modal-content form label {
                font-weight: 500;
                font-size: 14px;
            }

            .modal-content form input,
            .modal-content form textarea {
                padding: 10px 12px;
                font-size: 14px;
                border-radius: 6px;
                border: 1px solid #ccc;
                outline: none;
                transition: border 0.2s;
            }

            .modal-content form input:focus,
            .modal-content form textarea:focus {
                border-color: #007bff;
            }

            /* Nút thêm xe */
            .modal-content form button {
                margin-top: 10px;
                padding: 10px 15px;
                font-size: 15px;
                font-weight: 500;
                border-radius: 6px;
                border: none;
                background: #2ecc71;
                color: #fff;
                cursor: pointer;
                transition: background 0.3s;
            }

            .modal-content form button:hover {
                background: #27ae60;
            }
        </style>
    </head>
    <body>
        <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="back-btn"> Back</a>

        <!-- Khu vực hiển thị avatar -->
        <div class="avatar-info">
            <c:choose>
                <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                    <c:choose>
                        <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                            <img src="${sessionScope.user.avatarUrl}" 
                                 alt="Avatar người dùng" 
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                 alt="Avatar người dùng" 
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                        </c:otherwise>
                    </c:choose>
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png"
                         alt="Avatar người dùng" />
                </c:otherwise>
            </c:choose>

            <div class="avatar-text">
                <h3>${sessionScope.user.fullName}</h3>
                <p>${sessionScope.user.email}</p>

                <c:if test="${not empty subscription}"> 
                    <p><strong>${subscription.planName}</strong></p> 
                </c:if> 
                <span class="member-since">
                    Thành viên từ 
                    <fmt:formatDate value="${sessionScope.user.createdAt}" pattern="dd/MM/yyyy" />
                </span>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="error-message">${error}</div>
        </c:if>

        <c:if test="${not empty SUCCESS}">
            <div class="success-message">${SUCCESS}</div>
        </c:if>

        <!-- Nút mở popup Thông tin cá nhân -->
        <button id="editProfileBtn" class="edit-profile-btn">Chỉnh sửa thông tin cá nhân</button>

        <!-- Popup Modal Thông tin cá nhân -->
        <div id="editProfileModal" class="modal">
            <div class="modal-content">
                <span class="close-profile-btn">&times;</span>
                <h3>Thông tin cá nhân</h3>
                <form id="profileForm" action="${pageContext.request.contextPath}/MainController" method="post">
                    <input type="hidden" name="action" value="updateUserInfo">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <label>Họ và Tên:</label>
                    <input type="text" name="fullName" value="${sessionScope.user.fullName}">

                    <label>Email:</label>
                    <input type="email" name="email" value="${sessionScope.user.email}" disabled>

                    <label>Số điện thoại:</label>
                    <input type="text" name="phoneNumber" value="${sessionScope.user.phoneNumber}">

                    <button type="submit">Cập nhật thông tin</button>
                </form>
            </div>
        </div>
                    
        <p>Tong nang luong sac</p>
        <p>${sessionScope.totalKWhConsumed}</p>

        <p>Lần sạc hoàn thành</p>
        <p>${sessionScope.totalChargingSession}</p>
        
        <p>Tổng thời gian sạc</p>
        <p>${sessionScope.totalChargingTime}</p>
        
        <div class="container">
            <h2>Thông tin xe điện</h2>

            <!-- Phần hiển thị danh sách xe đã đăng ký -->
            <div class="vehicles-list-section">
                <h3>Danh sách phương tiện đã đăng ký:</h3>
                <c:if test="${not empty requestScope.vehicles}">
                    <table class="vehicles-table">
                        <thead>
                            <tr>
                                <th>License Plate</th>
                                <th>Brand / Model</th>
                                <th>Battery Capacity (kWh)</th>
                                <th>AC Power (kW)</th>
                                <th>DC Power (kW)</th>
                                <th>Connectors</th>
                                <th>Default</th>
                                <th>Actions</th>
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
                                        <button onclick="showEditForm('${vehicle.vehicleId}')">Sửa</button>
                                        <form action="${pageContext.request.contextPath}/MainController" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="deleteVehicle">
                                            <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                            <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                                            <button type="submit" class="delete-btn" onclick="return confirm('Xóa xe này?')">Xóa</button>
                                        </form>
                                    </td>
                                </tr>
                                <tr id="editForm_${vehicle.vehicleId}" class="edit-vehicle-form">
                                    <td colspan="8">
                                        <form action="${pageContext.request.contextPath}/MainController" method="post">
                                            <input type="hidden" name="action" value="updateVehicle">
                                            <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                            <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                                            <label>Biển số xe:</label>
                                            <input type="text" name="licensePlate" required
                                                   pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                                                   title="Nhập đúng định dạng: ô tô (51A-12345) hoặc xe máy (60G1-57356)" value="${vehicle.licensePlate}">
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

            <!-- Nút Thêm xe popup -->
            <button id="addVehicleBtn" class="add-vehicle-btn">Thêm xe</button>
            <div id="addVehicleModal" class="modal">
                <div class="modal-content">
                    <span class="close-btn">&times;</span>
                    <h3>Thêm phương tiện mới</h3>
                    <form action="${pageContext.request.contextPath}/MainController" method="post">
                        <input type="hidden" name="action" value="addVehicle">
                        <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                        <label>Biển số xe:</label>
                        <input type="text" name="licensePlate" required
                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                               title="Nhập đúng định dạng: ô tô (51A-12345) hoặc xe máy (60G1-57356)">
                        <label>Hãng xe:</label>
                        <input type="text" name="brandName" required>
                        <label>Model:</label>
                        <input type="text" name="modelName" required>
                        <label>Dung lượng pin (kWh):</label>
                        <input type="number" step="0.01" name="batteryCapacityKWH" required>
                        <label>Công suất AC (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_AC">
                        <label>Công suất DC (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_DC">
                        <label>Chuẩn sạc hỗ trợ:</label>
                        <textarea name="supportedConnectors" rows="2"></textarea>
                        <button type="submit">Thêm xe</button>
                    </form>
                </div>
            </div>
        </div>

        <script>
            // Popup chỉnh sửa thông tin cá nhân
            const editProfileBtn = document.getElementById('editProfileBtn');
            const editProfileModal = document.getElementById('editProfileModal');
            const closeProfileBtn = editProfileModal.querySelector('.close-profile-btn');

            editProfileBtn.onclick = () => {
                editProfileModal.classList.add('show');
                editProfileModal.style.display = 'block';
            };

            closeProfileBtn.onclick = () => {
                editProfileModal.classList.remove('show');
                setTimeout(() => editProfileModal.style.display = 'none', 300);
            };

            window.onclick = (event) => {
                if (event.target == editProfileModal) {
                    editProfileModal.classList.remove('show');
                    setTimeout(() => editProfileModal.style.display = 'none', 300);
                }
                if (event.target == addVehicleModal) {
                    addVehicleModal.classList.remove('show');
                    setTimeout(() => addVehicleModal.style.display = 'none', 300);
                }
            };

            // Popup thêm xe
            const addVehicleBtn = document.getElementById('addVehicleBtn');
            const addVehicleModal = document.getElementById('addVehicleModal');
            const closeBtn = addVehicleModal.querySelector('.close-btn');

            addVehicleBtn.onclick = () => {
                addVehicleModal.classList.add('show');
                addVehicleModal.style.display = 'block';
            };

            closeBtn.onclick = () => {
                addVehicleModal.classList.remove('show');
                setTimeout(() => addVehicleModal.style.display = 'none', 300);
            };

            // Edit vehicle form
            function showEditForm(id) {
                document.getElementById('editForm_' + id).style.display = 'table-row';
            }
            function hideEditForm(id) {
                document.getElementById('editForm_' + id).style.display = 'none';
            }
        </script>
    </body>
</html>
