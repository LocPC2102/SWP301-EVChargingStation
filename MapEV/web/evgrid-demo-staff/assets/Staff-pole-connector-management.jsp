<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\Staff-pole-connector-management.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Poles & Connectors</title>
        <!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\Staff-pole-connector-management.jsp -->
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Segoe UI', Roboto, Arial, sans-serif;
                background: #ffffff;
                color: #181818;
            }
            .app-container {
                display: flex;
                min-height: 100vh;
                background: #ffffff;
            }
            .main-content {
                flex: 1;
                padding: 24px;
                background: #f8f9fa;
            }
            .page-header {
                margin-bottom: 24px;
            }
            .page-title {
                font-size: 28px;
                font-weight: 700;
                color: #181818;
                letter-spacing: 0.5px;
            }

            /* Stats */
            .stats-row {
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                gap: 16px;
                margin-bottom: 24px;
            }
            .stat-card {
                background: #ffffff;
                padding: 20px;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                border: 1px solid #e5e7eb;
            }
            .stat-label {
                font-size: 12px;
                color: #6b7280;
                margin-bottom: 8px;
                text-transform: uppercase;
                font-weight: 600;
            }
            .stat-value {
                font-size: 24px;
                font-weight: 700;
                color: #181818;
            }

            /* Filter */
            .filter-section {
                background: #ffffff;
                padding: 20px;
                border-radius: 12px;
                margin-bottom: 24px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                border: 1px solid #e5e7eb;
            }
            .filter-title {
                font-size: 16px;
                font-weight: 600;
                margin-bottom: 16px;
                color: #181818;
            }
            .filter-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
                margin-bottom: 16px;
            }
            .filter-group {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }
            .filter-label {
                font-size: 13px;
                font-weight: 500;
                color: #374151;
            }
            .filter-input, .filter-select {
                padding: 10px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                background: #ffffff;
                color: #181818;
            }
            .filter-input:focus, .filter-select:focus {
                outline: none;
                border-color: #181818;
                box-shadow: 0 0 0 3px rgba(24, 24, 24, 0.1);
            }
            .filter-actions {
                display: flex;
                gap: 12px;
            }
            .btn {
                padding: 10px 20px;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                border: none;
                text-decoration: none;
                display: inline-block;
                transition: all 0.2s;
            }
            .btn-primary {
                background: #181818;
                color: #ffffff;
            }
            .btn-primary:hover {
                background: #000000;
            }
            .btn-secondary {
                background: #ffffff;
                color: #181818;
                border: 2px solid #181818;
            }
            .btn-secondary:hover {
                background: #f3f4f6;
            }
            .btn-warning {
                background: #181818;
                color: #ffffff;
            }
            .btn-warning:hover {
                background: #000000;
            }
            .btn-danger {
                background: #ef4444;
                color: #ffffff;
            }
            .btn-danger:hover {
                background: #dc2626;
            }

            /* Poles Grid */
            .poles-grid {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(450px, 1fr));
                gap: 24px;
            }
            .pole-card {
                background: #ffffff;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.08);
                border: 1px solid #e5e7eb;
                overflow: hidden;
                cursor: pointer;
                transition: transform 0.2s, box-shadow 0.2s;
            }
            .pole-card:hover {
                transform: translateY(-4px);
                box-shadow: 0 8px 24px rgba(0,0,0,0.15);
            }
            .pole-header {
                background: #181818;
                color: #ffffff;
                padding: 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            .pole-name {
                font-size: 20px;
                font-weight: 700;
            }
            .pole-status {
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 12px;
                background: rgba(255,255,255,0.2);
                color: #ffffff;
                font-weight: 600;
            }

            /* Connector */
            .connector-item {
                padding: 20px;
                border-bottom: 1px solid #e5e7eb;
                background: #ffffff;
                transition: background 0.2s;
            }
            .connector-item:hover {
                background: #f9fafb;
            }
            .connector-item:last-child {
                border-bottom: none;
            }
            .connector-header {
                display: flex;
                justify-content: space-between;
                margin-bottom: 8px;
                align-items: flex-start;
            }
            .connector-left {
                flex: 1;
            }
            .connector-info {
                font-weight: 600;
                color: #181818;
                font-size: 15px;
                margin-bottom: 4px;
            }
            .connector-specs {
                font-size: 13px;
                color: #6b7280;
            }
            .status-badge {
                padding: 6px 12px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: 600;
                white-space: nowrap;
            }
            .status-available {
                background: #d1fae5;
                color: #065f46;
                border: 1px solid #10b981;
            }
            .status-charging {
                background: #fef3c7;
                color: #92400e;
                border: 1px solid #f59e0b;
            }
            .status-booking {
                background: #dbeafe;
                color: #1e40af;
                border: 1px solid #3b82f6;
            }
            .status-unavailable {
                background: #fee2e2;
                color: #991b1b;
                border: 1px solid #ef4444;
            }
            .status-maintenance {
                background: #f3f4f6;
                color: #374151;
                border: 1px solid #9ca3af;
            }

            /* User Info */
            .user-info, .booking-info {
                margin-top: 12px;
                padding: 12px;
                border-radius: 8px;
                border-left: 3px solid;
                background: #f9fafb;
            }
            .user-info {
                border-left-color: #f59e0b;
            }
            .booking-info {
                border-left-color: #3b82f6;
            }
            .user-info-title, .booking-info-title {
                font-size: 12px;
                font-weight: 600;
                margin-bottom: 8px;
                text-transform: uppercase;
            }
            .user-info-title {
                color: #92400e;
            }
            .booking-info-title {
                color: #1e40af;
            }
            .user-detail {
                display: flex;
                justify-content: space-between;
                margin: 4px 0;
                font-size: 13px;
                color: #181818;
            }
            .user-label {
                color: #6b7280;
                font-weight: 500;
            }
            .user-value {
                font-weight: 600;
                color: #181818;
            }

            /* Modal */
            .modal {
                display: none;
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0,0,0,0.5);
            }
            .modal.show {
                display: block;
            }
            .modal-content {
                background: #ffffff;
                margin: 5% auto;
                padding: 0;
                border-radius: 16px;
                width: 90%;
                max-width: 700px;
                box-shadow: 0 20px 60px rgba(0,0,0,0.3);
                border: 1px solid #e5e7eb;
            }
            .modal-header {
                background: #181818;
                color: #ffffff;
                padding: 24px;
                border-radius: 16px 16px 0 0;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            .modal-title {
                font-size: 24px;
                font-weight: 700;
                color: #ffffff;
            }
            .close-btn {
                color: #ffffff;
                font-size: 32px;
                font-weight: bold;
                cursor: pointer;
                background: none;
                border: none;
            }
            .close-btn:hover {
                opacity: 0.8;
            }
            .modal-body {
                padding: 24px;
            }
            .info-section {
                margin-bottom: 20px;
            }
            .info-section h3 {
                color: #181818 !important;
                font-size: 18px;
                font-weight: 600;
            }
            .info-row {
                display: flex;
                justify-content: space-between;
                padding: 12px 0;
                border-bottom: 1px solid #e5e7eb;
                color: #181818;
            }
            .info-row:last-child {
                border-bottom: none;
            }
            .info-label {
                font-weight: 500;
                color: #6b7280;
            }
            .info-value {
                font-weight: 600;
                color: #181818;
            }
            .modal-actions {
                display: flex;
                gap: 12px;
                margin-top: 24px;
            }
            .modal-actions .btn {
                flex: 1;
                text-align: center;
            }

            .alert {
                padding: 16px;
                border-radius: 12px;
                margin-bottom: 24px;
                background: #fef3c7;
                color: #92400e;
                border: 1px solid #f59e0b;
            }
            .empty-state {
                text-align: center;
                padding: 60px;
                background: #ffffff;
                border-radius: 12px;
                border: 1px solid #e5e7eb;
            }
            .empty-icon {
                font-size: 48px;
                margin-bottom: 16px;
                opacity: 0.3;
                color: #6b7280;
            }
            .empty-state h3 {
                color: #181818;
                margin-bottom: 8px;
            }
            .empty-state p {
                color: #6b7280;
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <%@ include file="staff-sidebar.jsp" %>

            <div class="main-content">
                <div class="page-header">
                    <h1 class="page-title">⚡ Poles & Connectors Management</h1>
                </div>

                <c:if test="${not empty errorMessage}">
                    <div class="alert">${errorMessage}</div>
                </c:if>

                <!-- Statistics -->
                <div class="stats-row">
                    <div class="stat-card">
                        <div class="stat-label">Total Poles</div>
                        <div class="stat-value">
                            <c:choose>
                                <c:when test="${not empty poles}">${poles.size()}</c:when>
                                <c:otherwise>0</c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Total Connectors</div>
                        <div class="stat-value" id="totalConnectors">0</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Currently Charging</div>
                        <div class="stat-value" id="chargingNow">0</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Available</div>
                        <div class="stat-value" id="availableCount">0</div>
                    </div>
                </div>

                <!-- Filter Section -->
                <div class="filter-section">
                    <div class="filter-title">🔍 Filter & Search</div>
                    <form method="GET" action="${pageContext.request.contextPath}/PoleConnectorController">
                        <div class="filter-grid">
                            <div class="filter-group">
                                <label class="filter-label">Pole Name</label>
                                <input type="text" name="searchPoleName" class="filter-input" 
                                       placeholder="Search pole name..." 
                                       value="${searchPoleName != null ? searchPoleName : ''}">
                            </div>

                            <div class="filter-group">
                                <label class="filter-label">Connector Type</label>
                                <select name="filterConnectorType" class="filter-select">
                                    <option value="">All Types</option>
                                    <option value="Type1" ${filterConnectorType == 'Type1' ? 'selected' : ''}>Type 1</option>
                                    <option value="Type2" ${filterConnectorType == 'Type2' ? 'selected' : ''}>Type 2</option>
                                    <option value="CHAdeMO" ${filterConnectorType == 'CHAdeMO' ? 'selected' : ''}>CHAdeMO</option>
                                    <option value="CCS1" ${filterConnectorType == 'CCS1' ? 'selected' : ''}>CCS1</option>
                                    <option value="CCS2" ${filterConnectorType == 'CCS2' ? 'selected' : ''}>CCS2</option>
                                </select>
                            </div>

                            <div class="filter-group">
                                <label class="filter-label">Connector Status</label>
                                <select name="filterConnectorStatus" class="filter-select">
                                    <option value="">All Status</option>
                                    <option value="Available" ${filterConnectorStatus == 'Available' ? 'selected' : ''}>Available</option>
                                    <option value="Charging" ${filterConnectorStatus == 'Charging' ? 'selected' : ''}>Charging</option>
                                    <option value="Booking" ${filterConnectorStatus == 'Booking' ? 'selected' : ''}>Booking</option>
                                    <option value="Unavailable" ${filterConnectorStatus == 'Unavailable' ? 'selected' : ''}>Unavailable</option>
                                    <option value="Maintenance" ${filterConnectorStatus == 'Maintenance' ? 'selected' : ''}>Maintenance</option>
                                </select>
                            </div>

                            <div class="filter-group">
                                <label class="filter-label">Pole Status</label>
                                <select name="filterPoleStatus" class="filter-select">
                                    <option value="">All Status</option>
                                    <option value="Active" ${filterPoleStatus == 'Active' ? 'selected' : ''}>Active</option>
                                    <option value="Inactive" ${filterPoleStatus == 'Inactive' ? 'selected' : ''}>Inactive</option>
                                    <option value="Maintenance" ${filterPoleStatus == 'Maintenance' ? 'selected' : ''}>Maintenance</option>
                                </select>
                            </div>
                        </div>

                        <div class="filter-actions">
                            <button type="submit" class="btn btn-primary">🔍 Apply Filters</button>
                            <a href="${pageContext.request.contextPath}/PoleConnectorController" class="btn btn-secondary">Clear</a>
                        </div>
                    </form>
                </div>

                <!-- Poles Grid -->
                <c:choose>
                    <c:when test="${empty poles}">
                        <div class="empty-state">
                            <div class="empty-icon">🔌</div>
                            <h3>No poles available</h3>
                            <p style="color: #6B7280; margin-top: 8px;">No charging poles found</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="poles-grid">
                            <c:forEach items="${poles}" var="pole">
                                <div class="pole-card">
                                    <div class="pole-header">
                                        <div class="pole-name">⚡ ${pole.poleName}</div>
                                        <div class="pole-status">${pole.status}</div>
                                    </div>

                                    <c:choose>
                                        <c:when test="${empty pole.connectors}">
                                            <div style="padding: 20px; text-align: center; color: #6B7280;">
                                                No connectors in this pole
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach items="${pole.connectors}" var="conn">
                                                <div class="connector-item" onclick="openConnectorModal('${pole.poleId}', '${pole.poleName}', '${conn.connectorId}')">
                                                    <div class="connector-header">
                                                        <div class="connector-left">
                                                            <div class="connector-info">${conn.type} - ${conn.position}</div>
                                                            <div class="connector-specs">
                                                                <fmt:formatNumber value="${conn.power}" pattern="#,##0.0"/> kW • 
                                                                ${conn.level} • 
                                                                <fmt:formatNumber value="${conn.price}" pattern="#,##0"/> VND/kWh
                                                            </div>
                                                        </div>
                                                        <span class="status-badge
                                                              <c:choose>
                                                                  <c:when test="${conn.status == 'Available'}">status-available</c:when>
                                                                  <c:when test="${conn.status == 'Charging'}">status-charging</c:when>
                                                                  <c:when test="${conn.status == 'Booking'}">status-booking</c:when>
                                                                  <c:when test="${conn.status == 'Maintenance'}">status-maintenance</c:when>
                                                                  <c:otherwise>status-unavailable</c:otherwise>
                                                              </c:choose>">
                                                            ${conn.status}
                                                        </span>
                                                    </div>

                                                    <c:if test="${conn.hasUser()}">
                                                        <c:set var="isBooking" value="${conn.status == 'Booking'}" />
                                                        <div class="${isBooking ? 'booking-info' : 'user-info'}">
                                                            <div class="${isBooking ? 'booking-info-title' : 'user-info-title'}">
                                                                <c:choose>
                                                                    <c:when test="${isBooking}"> Booked by</c:when>
                                                                    <c:otherwise> Currently Charging</c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                            <div class="user-detail">
                                                                <span class="user-label">Name:</span>
                                                                <span class="user-value">${conn.userName}</span>
                                                            </div>
                                                            <c:if test="${isBooking && conn.startTime != null}">
                                                                <div class="user-detail">
                                                                    <span class="user-label">Start Time:</span>
                                                                    <span class="user-value">
                                                                        <fmt:formatDate value="${conn.startTime}" pattern="HH:mm:ss dd/MM/yyyy"/>
                                                                    </span>
                                                                </div>
                                                            </c:if>
                                                            <c:if test="${isBooking && conn.endTime != null}">
                                                                <div class="user-detail">
                                                                    <span class="user-label">End Time:</span>
                                                                    <span class="user-value">
                                                                        <fmt:formatDate value="${conn.endTime}" pattern="HH:mm:ss dd/MM/yyyy"/>
                                                                    </span>
                                                                </div>
                                                            </c:if>
                                                            <c:if test="${not empty conn.userPhone}">
                                                                <div class="user-detail">
                                                                    <span class="user-label">Phone:</span>
                                                                    <span class="user-value">${conn.userPhone}</span>
                                                                </div>
                                                            </c:if>

                                                            <c:if test="${conn.status == 'Charging'}">
                                                                <c:if test="${not empty conn.vehicle and conn.vehicle != ' '}">
                                                                    <div class="user-detail">
                                                                        <span class="user-label">Vehicle:</span>
                                                                        <span class="user-value">${conn.vehicle}</span>
                                                                    </div>
                                                                </c:if>
                                                                <c:if test="${not empty conn.licensePlate}">
                                                                    <div class="user-detail">
                                                                        <span class="user-label">License:</span>
                                                                        <span class="user-value">${conn.licensePlate}</span>
                                                                    </div>
                                                                </c:if>
                                                                <div class="user-detail">
                                                                    <span class="user-label">Energy:</span>
                                                                    <span class="user-value">
                                                                        <fmt:formatNumber value="${conn.energy}" pattern="#,##0.00"/> kWh
                                                                    </span>
                                                                </div>
                                                            </c:if>
                                                        </div>
                                                    </c:if>
                                                </div>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Connector Detail Modal -->
        <div id="connectorModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title" id="modalTitle">Connector Details</h2>
                    <button class="close-btn" onclick="closeModal()">&times;</button>
                </div>
                <div class="modal-body">
                    <div id="modalContent"></div>
                </div>
            </div>
        </div>

        <script>
            const polesData = {};
            <c:forEach items="${poles}" var="pole">
            polesData['${pole.poleId}'] = {
            poleId: '${pole.poleId}',
                    poleName: '${pole.poleName}',
                    status: '${pole.status}',
                    connectors: [
                <c:forEach items="${pole.connectors}" var="conn" varStatus="status">
                    {
                    connectorId: '${conn.connectorId}',
                            type: '${conn.type}',
                            level: '${conn.level}',
                            power: ${conn.power},
                            position: '${conn.position}',
                            status: '${conn.status}',
                            price: ${conn.price}
                    <c:if test="${conn.hasUser()}">
                    , currentUser: {
                    name: '${conn.userName}',
                            phone: '${conn.userPhone != null ? conn.userPhone : ""}',
                            vehicle: '${conn.vehicle != null ? conn.vehicle : ""}',
                            plate: '${conn.licensePlate != null ? conn.licensePlate : ""}',
                            energy: ${conn.energy},
                            startTime: '${conn.startTime != null ? conn.startTime : ""}',
                            endTime: '${conn.endTime != null ? conn.endTime : ""}'
                    }
                    </c:if>
                    }<c:if test="${!status.last}">,</c:if>
                </c:forEach>
                    ]
            };
            </c:forEach>

            // Calculate statistics
            let totalConnectors = 0, chargingCount = 0, availableCount = 0;
            <c:if test="${not empty poles}">
                <c:forEach items="${poles}" var="pole">
                    <c:forEach items="${pole.connectors}" var="conn">
            totalConnectors++;
                        <c:if test="${conn.status == 'Charging'}">chargingCount++;</c:if>
                        <c:if test="${conn.status == 'Available'}">availableCount++;</c:if>
                    </c:forEach>
                </c:forEach>
            </c:if>
                            document.getElementById('totalConnectors').textContent = totalConnectors;
                            document.getElementById('chargingNow').textContent = chargingCount;
                            document.getElementById('availableCount').textContent = availableCount;
                            function openConnectorModal(poleId, poleName, connectorId) {
                            const pole = polesData[poleId];
                            if (!pole) return;
                            const connector = pole.connectors.find(c => c.connectorId === connectorId);
                            if (!connector) return;
                            document.getElementById('modalTitle').textContent = '🔌 ' + connector.type + ' - ' + connector.position;
                            let html = '<div class="info-section">';
                            html += '<h3 style="margin-bottom: 16px; color: #111827;">Connector Information</h3>';
                            html += '<div class="info-row"><span class="info-label">Pole Name:</span><span class="info-value">' + poleName + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Connector ID:</span><span class="info-value" style="font-size: 11px; word-break: break-all;">' + connector.connectorId + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Type:</span><span class="info-value">' + connector.type + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Level:</span><span class="info-value">' + connector.level + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Power:</span><span class="info-value">' + connector.power.toFixed(1) + ' kW</span></div>';
                            html += '<div class="info-row"><span class="info-label">Position:</span><span class="info-value">' + connector.position + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Status:</span><span class="info-value">' + connector.status + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Price:</span><span class="info-value">' + connector.price.toLocaleString() + ' VND/kWh</span></div>';
                            html += '</div>';
                            if (connector.currentUser) {
                            html += '<div class="info-section">';
                            html += '<h3 style="margin-bottom: 16px; color: #FFD700;">';
                            html += connector.status === 'Booking' ? '📅 Booking Information' : '👤 Charging User Information';
                            html += '</h3>';
                            html += '<div class="info-row"><span class="info-label">Name:</span><span class="info-value">' + connector.currentUser.name + '</span></div>';
                            if (connector.currentUser.phone) {
                            html += '<div class="info-row"><span class="info-label">Phone:</span><span class="info-value">' + connector.currentUser.phone + '</span></div>';
                            }
                            // Hiển thị thời gian booking nếu là booking
                            if (connector.status === 'Booking') {
                            if (connector.currentUser.startTime) {
                            html += '<div class="info-row"><span class="info-label">Start Time:</span><span class="info-value">' +
                                    new Date(connector.currentUser.startTime).toLocaleString() + '</span></div>';
                            }
                            if (connector.currentUser.endTime) {
                            html += '<div class="info-row"><span class="info-label">End Time:</span><span class="info-value">' +
                                    new Date(connector.currentUser.endTime).toLocaleString() + '</span></div>';
                            }
                            }
                            if (connector.status === 'Charging') {
                            if (connector.currentUser.vehicle) {
                            html += '<div class="info-row"><span class="info-label">Vehicle:</span><span class="info-value">' + connector.currentUser.vehicle + '</span></div>';
                            }
                            if (connector.currentUser.plate) {
                            html += '<div class="info-row"><span class="info-label">License Plate:</span><span class="info-value">' + connector.currentUser.plate + '</span></div>';
                            }
                            html += '<div class="info-row"><span class="info-label">Energy Delivered:</span><span class="info-value">' + connector.currentUser.energy.toFixed(2) + ' kWh</span></div>';
                            }
                            html += '</div>';
                            }

                            html += '<div class="modal-actions">';
                            html += '<a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/Staff-edit-status.jsp?poleId=' + poleId + '&poleName=' + encodeURIComponent(poleName) + '&connectorId=' + connectorId + '&connectorName=' + encodeURIComponent(connector.type + ' - ' + connector.position) + '" class="btn btn-warning">✏️ Edit Status</a>';
                            html += '<a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff-report-incidents.jsp?poleId=' + poleId + '&poleName=' + encodeURIComponent(poleName) + '&connectorId=' + connectorId + '&connectorName=' + encodeURIComponent(connector.type + ' - ' + connector.position) + '" class="btn btn-danger">⚠️ Report Incident</a>';
                            html += '</div>';
                            document.getElementById('modalContent').innerHTML = html;
                            document.getElementById('connectorModal').classList.add('show');
                            }

                            function closeModal() {
                            document.getElementById('connectorModal').classList.remove('show');
                            }

                            window.onclick = function(event) {
                            const modal = document.getElementById('connectorModal');
                            if (event.target == modal) closeModal();
                            }
        </script>
    </body>
</html>