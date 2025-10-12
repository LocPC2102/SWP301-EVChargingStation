<%-- Document : profile.jsp Created on : Oct 4, 2025, 6:46:00 PM Author : Dep Bo --%>

<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>

    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <!-- CSS của Select2 -->
        <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css"
              rel="stylesheet" />

        <!-- jQuery -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

        <!-- JS của Select2 -->
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

        <title>User information</title>
        <style>
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                margin: 0;
                padding: 0;
                color: #333;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* Main Content */
            .main-content {
                flex: 1;
                padding: 32px;
            }

            .content-wrapper {
                max-width: 1152px;
                margin: 0 auto;
            }

            /* Messages */
            .success-msg {
                background: #d1fae5;
                border: 1px solid #a7f3d0;
                color: #065f46;
                padding: 12px 16px;
                border-radius: 8px;
                margin-bottom: 24px;
            }

            .error-msg {
                background: #fee2e2;
                border: 1px solid #fca5a5;
                color: #991b1b;
                padding: 12px 16px;
                border-radius: 8px;
                margin-bottom: 24px;
            }

            /* Profile Header Card */
            .profile-header {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                display: flex;
                align-items: center;
                justify-content: space-between;
            }

            .profile-info {
                display: flex;
                align-items: center;
                gap: 20px;
            }

            .avatar {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                object-fit: cover;
                border: 3px solid #e5e7eb;
            }

            .user-details h2 {
                margin: 0 0 4px 0;
                font-size: 30px;
                font-weight: 600;
                color: #111827;
            }

            .user-role {
                color: #6b7280;
                font-size: 11px;
                margin: 4px 0 8px 0;
            }

            .vip-badge {
                background: linear-gradient(135deg, #f97316, #ea580c);
                color: white;
                padding: 4px 12px;
                border-radius: 16px;
                font-size: 12px;
                font-weight: 500;
                display: inline-block;
                margin-bottom: 8px;
            }

            .member-since {
                display: flex;
                align-items: center;
                gap: 8px;
                color: #6b7280;
                font-size: 14px;
            }

            .edit-profile-btn {
                background: #000;
                color: white;
                border: none;
                padding: 12px 20px;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: background 0.2s;
            }

            .edit-profile-btn:hover {
                background: #374151;
            }

            /* Stats Cards */
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 24px;
                margin-bottom: 32px;
            }

            .stat-card {
                background: white;
                border-radius: 16px;
                padding: 24px;
                text-align: center;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .stat-icon {
                width: 48px;
                height: 48px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 16px auto;
                font-size: 24px;
            }

            .stat-icon.energy {
                background: #fef3c7;
                color: #d97706;
            }

            .stat-icon.sessions {
                background: #dbeafe;
                color: #2563eb;
            }

            .stat-icon.time {
                background: #e0e7ff;
                color: #6366f1;
            }

            .stat-value {
                font-size: 30px;
                font-weight: 700;
                color: #111827;
                margin-bottom: 8px;
            }

            .stat-label {
                color: #6b7280;
                font-size: 14px;
            }

            /* Vehicle Section */
            .vehicle-section {
                background: white;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .section-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 24px;
            }

            .section-title {
                font-size: 20px;
                font-weight: 600;
                color: #111827;
                margin: 0;
            }

            .add-vehicle-btn {
                background: #000;
                border: 1px solid #d1d5db;
                color: white;
                padding: 8px 16px;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: background 0.2s;
            }

            .add-vehicle-btn:hover {
                background: #374151;
            }

            /* Vehicle Cards */
            .vehicle-grid {
                display: flex;
                flex-direction: column;
                gap: 16px;
            }

            .vehicle-card {
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                padding: 20px;
                display: flex;
                align-items: center;
                gap: 16px;
                background: #f9fafb;
            }

            .vehicle-icon {
                width: 56px;
                height: 56px;
                background: #e5e7eb;
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 24px;
                color: #6b7280;
                flex-shrink: 0;
            }

            .vehicle-info {
                flex: 1;
            }

            .vehicle-brand {
                font-size: 18px;
                font-weight: 600;
                color: #111827;
                margin: 0 0 4px 0;
            }

            .vehicle-model {
                font-size: 16px;
                color: #111827;
                margin: 0 0 8px 0;
            }

            .vehicle-details {
                font-size: 14px;
                color: #6b7280;
                line-height: 1.4;
            }

            .vehicle-actions {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .status-badge {
                padding: 4px 12px;
                border-radius: 16px;
                font-size: 12px;
                font-weight: 500;
            }

            .status-badge.default {
                background: #d1fae5;
                color: #065f46;
            }

            .status-badge.non-default {
                background: #fee2e2;
                color: #991b1b;
            }

            .action-btn {
                width: 36px;
                height: 36px;
                border: none;
                border-radius: 8px;
                background: transparent;
                color: #6b7280;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s;
            }

            .action-btn:hover {
                background: #e5e7eb;
            }

            .action-btn.delete:hover {
                background: #fee2e2;
                color: #dc2626;
            }

            /* Edit Form */
            .edit-vehicle-form {
                display: none;
                margin-top: 16px;
                padding: 24px;
                background: #f9fafb;
                border-radius: 12px;
                border: 1px solid #e5e7eb;
            }

            .form-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
                margin-bottom: 16px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
            }

            .form-group label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
                margin-bottom: 8px;
            }

            .form-group input,
            .form-group textarea {
                padding: 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                transition: border-color 0.2s;
            }

            .form-group input:focus,
            .form-group textarea:focus {
                outline: none;
                border-color: #3b82f6;
            }

            .form-actions {
                display: flex;
                gap: 12px;
            }

            .btn-primary {
                padding: 8px 16px;
                background: #3b82f6;
                color: white;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                transition: background 0.2s;
            }

            .btn-primary:hover {
                background: #2563eb;
            }

            .btn-secondary {
                padding: 8px 16px;
                background: #6b7280;
                color: white;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                transition: background 0.2s;
            }

            .btn-secondary:hover {
                background: #4b5563;
            }

            /* Modal styles */
            .modal {
                display: none;
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0, 0, 0, 0.6);
                transition: opacity 0.3s ease;
            }

            .modal-content {
                background-color: white;
                margin: 8% auto;
                padding: 32px;
                border-radius: 16px;
                width: 448px;
                max-width: 90%;
                box-shadow: 0 20px 48px rgba(0, 0, 0, 0.2);
                position: relative;
            }

            .close-btn {
                position: absolute;
                top: 16px;
                right: 24px;
                font-size: 24px;
                font-weight: bold;
                color: #9ca3af;
                cursor: pointer;
                transition: color 0.2s;
            }

            .close-btn:hover {
                color: #6b7280;
            }

            .modal-content h3 {
                margin: 0 0 20px 0;
                font-size: 18px;
                font-weight: 600;
            }

            .modal-form {
                display: flex;
                flex-direction: column;
                gap: 16px;
            }

            .modal-form label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
                margin-bottom: 8px;
                display: block;
            }

            .modal-form input,
            .modal-form textarea {
                width: 100%;
                padding: 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                box-sizing: border-box;
                transition: border-color 0.2s;
            }

            .modal-form input:focus,
            .modal-form textarea:focus {
                outline: none;
                border-color: #3b82f6;
            }

            .modal-form input[disabled] {
                background: #f3f4f6;
            }

            .modal-submit-btn {
                width: 100%;
                margin-top: 24px;
                padding: 12px;
                background: #000;
                color: white;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-weight: 500;
                transition: background 0.2s;
            }

            .modal-submit-btn:hover {
                background: #374151;
            }

            .no-vehicles {
                text-align: center;
                font-style: italic;
                color: #6b7280;
                padding: 40px 0;
                font-size: 16px;
            }

            /* Clickable status badge */
            .status-badge.clickable-badge {
                cursor: pointer;
                transition: all 0.2s ease;
                user-select: none;
            }

            .status-badge.clickable-badge:hover {
                transform: scale(1.05);
                box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            }

            .status-badge.default:hover {
                background: #a7f3d0;
            }

            .status-badge.non-default:hover {
                background: #fca5a5;
            }

            /* Radio group styling */
            .radio-group {
                margin-top: 8px;
            }

            .radio-option {
                display: flex;
                align-items: center;
                gap: 8px;
                cursor: pointer;
                padding: 8px 12px;
                border-radius: 8px;
                transition: background 0.2s;
            }

            .radio-option:hover {
                background: #f3f4f6;
            }

            .radio-option input[type="radio"] {
                margin: 0;
                width: 16px;
                height: 16px;
            }

            /* Radio group styling */
            .radio-group {
                margin-top: 8px;
            }

            .radio-option {
                display: flex;
                align-items: center;
                gap: 8px;
                cursor: pointer;
                padding: 8px 12px;
                border-radius: 8px;
                transition: background 0.2s;
            }

            .radio-option:hover {
                background: #f3f4f6;
            }

            .radio-option input[type="radio"] {
                margin: 0;
                width: 16px;
                height: 16px;
            }

            /* Clickable status badge */
            .status-badge.clickable-badge {
                cursor: pointer;
                transition: all 0.2s ease;
                user-select: none;
            }

            .status-badge.clickable-badge:hover {
                transform: scale(1.05);
                box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            }

            .status-badge.default:hover {
                background: #a7f3d0;
            }

            .status-badge.non-default:hover {
                background: #fca5a5;
            }
            
            /* Responsive */
            @media (max-width: 768px) {
                .app-container {
                    flex-direction: column;
                }

                .sidebar {
                    width: 100%;
                }

                .profile-header {
                    flex-direction: column;
                    text-align: center;
                    gap: 16px;
                }

                .profile-info {
                    flex-direction: column;
                    text-align: center;
                }

                .stats-grid {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>

    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="main-content">
                <div class="content-wrapper">

                    <!-- Success/Error Messages -->
                    <c:if test="${not empty error}">
                        <div class="error-msg">${error}</div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">${SUCCESS}</div>
                    </c:if>

                    <!-- Profile Header -->
                    <div class="profile-header">
                        <div class="profile-info">
                            <c:choose>
                                <c:when
                                    test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                    <c:choose>
                                        <c:when
                                            test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                            <img src="${sessionScope.user.avatarUrl}"
                                                 alt="User Avatar" class="avatar"
                                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}"
                                                 alt="User Avatar" class="avatar"
                                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                                        </c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png"
                                         alt="User Avatar" class="avatar" />
                                </c:otherwise>
                            </c:choose>

                            <div class="user-details">
                                <h2>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.fullName}">
                                            ${sessionScope.user.fullName}
                                        </c:when>
                                        <c:otherwise>
                                            User
                                        </c:otherwise>
                                    </c:choose>
                                </h2>
                                ${sessionScope.user.email}
                                <br>
                                <c:if test="${not empty subscription}">
                                    <span class="vip-badge">
                                        👑 ${subscription.planName}
                                    </span>
                                </c:if>
                                <div class="member-since">
                                    <svg width="16" height="16" fill="currentColor"
                                         viewBox="0 0 24 24">
                                    <path
                                        d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z" />
                                    </svg>
                                    Participate from:
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.createdAt}">
                                            <fmt:formatDate value="${sessionScope.user.createdAt}"
                                                            pattern="dd/MM/yyyy" />
                                        </c:when>
                                        <c:otherwise>
                                            15/03/2023
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <button id="editProfileBtn" class="edit-profile-btn">
                            <svg width="16" height="16" fill="none" stroke="currentColor"
                                 viewBox="0 0 24 24">
                            <path
                                d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                            </svg>
                            Edit profile
                        </button>
                    </div>

                    <!-- Stats Cards -->
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon energy">
                                <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M13 0L9 7h4v17l4-7h-4V0z" />
                                </svg>
                            </div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalKWhConsumed}">
                                        ${sessionScope.totalKWhConsumed} kWh
                                    </c:when>
                                    <c:otherwise>
                                        1,245 kWh
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="stat-label">Total Energy Consumed</div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon sessions">
                                <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14" />
                                <polyline points="22,4 12,14.01 9,11.01" />
                                </svg>
                            </div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalChargingSession}">
                                        ${sessionScope.totalChargingSession}
                                    </c:when>
                                    <c:otherwise>
                                        127
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="stat-label">Completed Sessions</div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon time">
                                <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="10" />
                                <polyline points="12,6 12,12 16,14" />
                                </svg>
                            </div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalChargingTime}">
                                        ${sessionScope.totalChargingTime}
                                    </c:when>
                                    <c:otherwise>
                                        89h 32m
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="stat-label">Total Charging Time</div>
                        </div>
                    </div>

                    <!-- Vehicle Section -->
                    <div class="vehicle-section">
                        <div class="section-header">
                            <h3 class="section-title">Vehicle Information</h3>
                            <button id="addVehicleBtn" class="add-vehicle-btn">
                                <svg width="16" height="16" fill="none" stroke="currentColor"
                                     viewBox="0 0 24 24">
                                <line x1="12" y1="5" x2="12" y2="19" />
                                <line x1="5" y1="12" x2="19" y2="12" />
                                </svg>
                                Add Vehicle
                            </button>
                        </div>

                        <div class="vehicle-grid">
                            <c:choose>
                                <c:when test="${not empty requestScope.vehicles}">
                                    <c:forEach var="vehicle" items="${requestScope.vehicles}">
                                        <div class="vehicle-card">
                                            <div class="vehicle-icon">🚗</div>
                                            <div class="vehicle-info">
                                                <h4 class="vehicle-brand">${vehicle.brandName}</h4>
                                                <div class="vehicle-model">${vehicle.modelName}
                                                </div>
                                                <div class="vehicle-details">
                                                    License Plate: ${vehicle.licensePlate}<br>
                                                    Battery: ${vehicle.batteryCapacityKWH} kWh<br>
                                                    Connector Type:
                                                    <c:choose>
                                                        <c:when
                                                            test="${fn:startsWith(vehicle.supportedConnectors, '[') and fn:endsWith(vehicle.supportedConnectors, ']')}">
                                                            ${fn:substring(vehicle.supportedConnectors,
                                                              1,
                                                              fn:length(vehicle.supportedConnectors) -
                                                              1)}
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${vehicle.supportedConnectors}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                            <div class="vehicle-actions">
                                                <span class="status-badge ${vehicle.isDefault ? 'default' : 'non-default'} clickable-badge" 
                                                      onclick="toggleVehicleDefault('${vehicle.vehicleId}', ${vehicle.isDefault})"
                                                      title="Click to change default status">
                                                    ${vehicle.isDefault ? 'Default' : 'Non-default'}
                                                </span>
                                                <button class="action-btn"
                                                        onclick="showEditForm('${vehicle.vehicleId}')">
                                                    <svg width="16" height="16" fill="none"
                                                         stroke="currentColor" viewBox="0 0 24 24">
                                                    <path
                                                        d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                                                    <path
                                                        d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                                                    </svg>
                                                </button>
                                                <form
                                                    action="${pageContext.request.contextPath}/MainController"
                                                    method="post" style="display: inline;">
                                                    <input type="hidden" name="action"
                                                           value="deleteVehicle">
                                                    <input type="hidden" name="vehicleId"
                                                           value="${vehicle.vehicleId}">
                                                    <input type="hidden" name="userId"
                                                           value="${sessionScope.user.userId}">
                                                    <button type="submit" class="action-btn delete"
                                                            onclick="return confirm('Delete this vehicle?')">
                                                        <svg width="16" height="16" fill="none"
                                                             stroke="currentColor"
                                                             viewBox="0 0 24 24">
                                                        <path
                                                            d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2m3 0v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6h14zM10 11v6M14 11v6" />
                                                        </svg>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>

                                        <!-- Edit Form (Hidden) -->
                                        <div id="editForm_${vehicle.vehicleId}"
                                             class="edit-vehicle-form">
                                            <form
                                                action="${pageContext.request.contextPath}/MainController"
                                                method="post">
                                                <input type="hidden" name="action"
                                                       value="updateVehicle">
                                                <input type="hidden" name="vehicleId"
                                                       value="${vehicle.vehicleId}">
                                                <input type="hidden" name="userId"
                                                       value="${sessionScope.user.userId}">

                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label>License Plate:</label>
                                                        <input type="text" name="licensePlate"
                                                               value="${vehicle.licensePlate}" required
                                                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                                                               title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Brand:</label>
                                                        <input type="text" name="brandName"
                                                               value="${vehicle.brandName}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Model:</label>
                                                        <input type="text" name="modelName"
                                                               value="${vehicle.modelName}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Battery Capacity (kWh):</label>
                                                        <input type="number" step="0.01"
                                                               name="batteryCapacityKWH"
                                                               value="${vehicle.batteryCapacityKWH}"
                                                               required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Max AC Charging Power (kW):</label>
                                                        <input type="number" step="0.01"
                                                               name="maxChargingPowerKW_AC"
                                                               value="${vehicle.maxChargingPowerKW_AC}">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Max DC Charging Power (kW):</label>
                                                        <input type="number" step="0.01"
                                                               name="maxChargingPowerKW_DC"
                                                               value="${vehicle.maxChargingPowerKW_DC}">
                                                    </div>
                                                </div>
                                                <div class="form-group">
                                                    <label>Supported Connectors:</label>
                                                    <textarea name="supportedConnectors"
                                                              rows="2">${vehicle.supportedConnectors}</textarea>
                                                </div>
                                                <div class="form-actions">
                                                    <button type="submit"
                                                            class="btn-primary">Update</button>
                                                    <button type="button" class="btn-secondary"
                                                            onclick="hideEditForm('${vehicle.vehicleId}')">Cancel</button>
                                                </div>
                                            </form>
                                        </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <div class="no-vehicles">No vehicles registered yet.</div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Edit Profile Modal -->
        <div id="editProfileModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('editProfileModal')">&times;</span>
                <h3>Edit Personal Information</h3>
                <form action="${pageContext.request.contextPath}/UpdateController" method="post"
                      class="modal-form" onsubmit="return validateProfileForm(event)">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <div>
                        <label>Full Name:</label>
                        <input type="text" name="fullName" id="profileFullName"
                               value="${sessionScope.user.fullName}" required maxlength="255">
                        <div class="error-text" id="fullNameError"
                             style="color: red; font-size: 12px; display: none;"></div>
                    </div>

                    <div>
                        <label>Email:</label>
                        <input type="email" name="email" id="profileEmail"
                               value="${sessionScope.user.email}" readonly required maxlength="255">
                        <div class="error-text" id="emailError"
                             style="color: red; font-size: 12px; display: none;"></div>
                    </div>

                    <div>
                        <label>Phone Number:</label>
                        <input type="text" name="phoneNumber" id="profilePhone"
                               value="${sessionScope.user.phoneNumber}" placeholder="e.g: 0123456789"
                               required maxlength="10">
                        <div class="error-text" id="phoneError"
                             style="color: red; font-size: 12px; display: none;"></div>
                    </div>

                    <button type="submit" class="modal-submit-btn">Update Information</button>
                </form>
            </div>
        </div>

        <!-- Add Vehicle Modal (REPLACE existing block) -->
        <div id="addVehicleModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('addVehicleModal')">&times;</span>
                <h3>Add New Vehicle</h3>
                <form id="addVehicleForm" action="${pageContext.request.contextPath}/MainController"
                      method="post" class="modal-form">
                    <input type="hidden" name="action" value="addVehicle">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <div>
                        <label>License Plate:</label>
                        <input type="text" name="licensePlate" required
                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                               title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
                    </div>

                    <div>
                        <label>Brand:</label>
                        <input type="text" name="brandName" required>
                    </div>

                    <div>
                        <label>Model:</label>
                        <input type="text" name="modelName" required>
                    </div>

                    <div>
                        <label>Battery Capacity (kWh):</label>
                        <input type="number" step="0.01" name="batteryCapacityKWH" required>
                    </div>

                    <div>
                        <label>Maximum AC Charging Power (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_AC" placeholder="maximum the vehicle can charge on AC">
                    </div>

                    <div>
                        <label>Maximum DC Charging Power (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_DC" placeholder="maximum the vehicle can charge on DC">
                    </div>

                    <div>
                        <label>Supported Connectors:</label>
                        <!-- hidden input giữ đúng name backend -->
                        <input type="hidden" name="supportedConnectors" id="add_supportedConnectors"
                               value="" />
                        <!-- select2 tag input -->
                        <select id="add_connectors_select" class="connectors-select" multiple="multiple"
                                style="width:100%;" aria-label="Add supported connectors"></select>
                        <small style="color:#6b7280; display:block; margin-top:6px;">Nhập và nhấn Enter
                            để thêm, hoặc chọn từ danh sách.</small>
                    </div>

                    <!-- Default Vehicle Radio Buttons -->
                    <div>
                        <label>Vehicle Status:</label>
                        <div class="radio-group" style="display: flex; gap: 20px; margin-top: 8px;">
                            <label class="radio-option" style="display: flex; align-items: center; gap: 8px; cursor: pointer;">
                                <input type="radio" name="isDefault" value="1" style="margin: 0;">
                                <span>Default Vehicle</span>
                            </label>
                            <label class="radio-option" style="display: flex; align-items: center; gap: 8px; cursor: pointer;">
                                <input type="radio" name="isDefault" value="0" checked style="margin: 0;">
                                <span>Non-default Vehicle</span>
                            </label>
                        </div>
                        <small style="color:#6b7280; display:block; margin-top:6px;">
                            Only one vehicle can be set as default. Setting a new default will change your current default vehicle.
                        </small>
                    </div>

                    <button type="submit" class="modal-submit-btn">Add Vehicle</button>
                </form>
            </div>
        </div>


        <script>
            // Validation functions
            function validateProfileForm(event) {
                event.preventDefault();
                clearErrors();

                const fullName = document.getElementById('profileFullName').value.trim();
                const email = document.getElementById('profileEmail').value.trim();
                const phone = document.getElementById('profilePhone').value.trim();

                let isValid = true;

                if (!fullName) {
                    showError('fullNameError', 'Please enter your full name.');
                    isValid = false;
                } else if (fullName.length < 2) {
                    showError('fullNameError', 'Full name must have at least 2 characters.');
                    isValid = false;
                }

                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!email) {
                    showError('emailError', 'Please enter your email.');
                    isValid = false;
                } else if (!emailRegex.test(email)) {
                    showError('emailError', 'Invalid email format.');
                    isValid = false;
                }

                const phoneRegex = /^0\d{9}$/;
                if (!phone) {
                    showError('phoneError', 'Please enter your phone number.');
                    isValid = false;
                } else if (!phoneRegex.test(phone)) {
                    showError('phoneError', 'The phone number must have 10 digits and start with 0.');
                    isValid = false;
                }

                if (isValid) {
                    event.target.submit();
                }

                return false;
            }

            function showError(elementId, message) {
                const errorElement = document.getElementById(elementId);
                errorElement.textContent = message;
                errorElement.style.display = 'block';
            }

            function clearErrors() {
                const errorElements = document.querySelectorAll('.error-text');
                errorElements.forEach(element => {
                    element.style.display = 'none';
                    element.textContent = '';
                });
            }

            // Real-time phone validation
            document.addEventListener('DOMContentLoaded', function () {
                const phoneInput = document.getElementById('profilePhone');
                if (phoneInput) {
                    phoneInput.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\D/g, '');
                        if (value.length > 10) {
                            value = value.substring(0, 10);
                        }
                        e.target.value = value;
                        if (value.length === 10 && value.startsWith('0')) {
                            clearErrors();
                        }
                    });

                    phoneInput.addEventListener('keypress', function (e) {
                        if (!/[0-9]/.test(e.key) && !['Backspace', 'Delete', 'Tab', 'Enter'].includes(e.key)) {
                            e.preventDefault();
                        }
                    });
                }
            });

            // Modal functions
            function openModal(modalId) {
                document.getElementById(modalId).style.display = 'block';
            }

            function closeModal(modalId) {
                document.getElementById(modalId).style.display = 'none';
                clearErrors();
            }

            // Event listeners
            document.getElementById('editProfileBtn').onclick = () => openModal('editProfileModal');
            document.getElementById('addVehicleBtn').onclick = () => openModal('addVehicleModal');

            // Vehicle edit functions
            function showEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'block';
            }

            function hideEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'none';
            }
        </script>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Helper parse raw stored connectors (loại bỏ [ ] nếu có, split bởi , ; hoặc newline)
                function parseConnectors(raw) {
                    if (!raw)
                        return [];
                    raw = String(raw).trim();
                    raw = raw.replace(/^\[|\]$/g, ''); // remove [ and ]
                    return raw.split(/[,;\n]+/).map(s => s.trim()).filter(Boolean);
                }

                // Một số connector phổ biến (tuỳ bạn thêm bớt)
                const commonConnectors = ['Type2', 'CCS2', 'CHAdeMO', 'GB/T', 'Type1'];

                // --- INIT Add Vehicle Select2 ---
                // add options then initialize Select2 as tags (người dùng có thể nhập giá trị mới)
                commonConnectors.forEach(c => {
                    if (!$('#add_connectors_select option[value="' + c + '"]').length) {
                        $('#add_connectors_select').append(new Option(c, c, false, false));
                    }
                });
                $('#add_connectors_select').select2({
                    tags: true,
                    tokenSeparators: [','],
                    placeholder: 'Type or choose connectors'
                });

                // on submit của Add form: ghép giá trị và gán vào hidden input
                $('#addVehicleForm').on('submit', function () {
                    const vals = $('#add_connectors_select').val() || [];
                    $('#add_supportedConnectors').val(vals.join(', '));
                    // allow submit
                    return true;
                });

                // --- INIT Edit forms (nhiều form) ---
                // Tất cả select edit có class .edit-connectors-select
                document.querySelectorAll('.edit-connectors-select').forEach(function (sel) {
                    const $sel = $('#' + sel.id);
                    // thêm các option phổ biến nếu chưa có
                    commonConnectors.forEach(c => {
                        if (!$sel.find('option[value="' + c + '"]').length) {
                            $sel.append(new Option(c, c, false, false));
                        }
                    });
                    // init select2
                    $sel.select2({
                        tags: true,
                        tokenSeparators: [','],
                        placeholder: 'Type or choose connectors'
                    });

                    // prefill từ data-raw
                    const raw = sel.dataset.raw || '';
                    const values = parseConnectors(raw);
                    if (values.length) {
                        $sel.val(values).trigger('change');
                    }
                });

                // Bắt submit cho các edit form để gán hidden input cùng tên
                // Mỗi edit form wrapper có class .edit-vehicle-form (theo mã cũ của bạn)
                document.querySelectorAll('.edit-vehicle-form form').forEach(function (form) {
                    form.addEventListener('submit', function (e) {
                        // tìm select trong form rồi gán vào hidden input[name="supportedConnectors"]
                        const sel = form.querySelector('.edit-connectors-select');
                        if (sel) {
                            const vals = $('#' + sel.id).val() || [];
                            const hidden = form.querySelector('input[name="supportedConnectors"]');
                            if (hidden)
                                hidden.value = vals.join(', ');
                        }
                        // cho submit tiếp tục
                    });
                });
            });

        </script>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // danh sách connector mặc định (tuỳ chỉnh nếu cần)
                const commonConnectors = ['Type 2', 'CCS2', 'CHAdeMO', 'GB/T', 'Type 1'];

                // đảm bảo select tồn tại trước khi init
                const $addSelect = $('#add_connectors_select');
                if ($addSelect.length) {
                    // add default options
                    commonConnectors.forEach(function (c) {
                        if (!$addSelect.find('option[value="' + c + '"]').length) {
                            $addSelect.append(new Option(c, c, false, false));
                        }
                    });

                    // init select2 (tags cho phép nhập mới)
                    $addSelect.select2({
                        tags: true,
                        tokenSeparators: [',', ';'],
                        placeholder: 'Type or choose connectors'
                    });
                }

                // Bắt submit của form add vehicle: gán giá trị select2 -> hidden input trước submit
                const addForm = document.getElementById('addVehicleForm');
                if (addForm) {
                    addForm.addEventListener('submit', function (e) {
                        // lấy giá trị select2 (mảng)
                        const vals = $addSelect.val() || [];

                        // Format gửi về backend: mặc định giữ dạng "a, b" (giống textarea cũ)
                        // Nếu backend cần dạng khác (ví dụ JSON array hoặc có ngoặc []), đổi ở chỗ này.
                        const out = vals.join(', ');

                        const hidden = document.getElementById('add_supportedConnectors');
                        if (hidden) {
                            hidden.value = out;
                        } else {
                            // phòng trường hợp không có hidden (không xảy ra nếu bạn đã copy đúng)
                            const newHidden = document.createElement('input');
                            newHidden.type = 'hidden';
                            newHidden.name = 'supportedConnectors';
                            newHidden.value = out;
                            addForm.appendChild(newHidden);
                        }

                        // optional debug: uncomment nếu cần
                        // console.log('Submitting addVehicleForm supportedConnectors =', out);

                        // allow form submit normally
                    });
                } else {
                    console.warn('addVehicleForm not found — please ensure you replaced the Add Vehicle Modal correctly.');
                }
            });
        </script>
        <script>
            function toggleVehicleDefault(vehicleId, currentIsDefault) {
                // Show confirmation
                const action = currentIsDefault ? 'remove default status from' : 'set as default';
                const message = 'Are you sure you want to ' + action + ' this vehicle?';
                if (!confirm(message)) {
                    return;
                }

                // Create and submit form
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/MainController';
                form.style.display = 'none';

                // Add hidden inputs
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'toggleVehicleDefault';
                form.appendChild(actionInput);

                const vehicleIdInput = document.createElement('input');
                vehicleIdInput.type = 'hidden';
                vehicleIdInput.name = 'vehicleId';
                vehicleIdInput.value = vehicleId;
                form.appendChild(vehicleIdInput);

                const userIdInput = document.createElement('input');
                userIdInput.type = 'hidden';
                userIdInput.name = 'userId';
                userIdInput.value = '${sessionScope.user.userId}';
                form.appendChild(userIdInput);

                const newDefaultInput = document.createElement('input');
                newDefaultInput.type = 'hidden';
                newDefaultInput.name = 'newIsDefault';
                newDefaultInput.value = currentIsDefault ? '0' : '1';
                form.appendChild(newDefaultInput);

                // Submit form
                document.body.appendChild(form);
                form.submit();
            }
        </script>
    </body>

</html>