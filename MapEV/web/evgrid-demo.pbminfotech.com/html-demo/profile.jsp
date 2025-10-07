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
                margin: 0;
                padding: 0;
                color: #333;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* Sidebar Styles */
            .sidebar {
                width: 256px;
                background: white;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            .sidebar-content {
                padding: 24px;
            }

            .sidebar h2 {
                font-size: 20px;
                font-weight: 600;
                margin-bottom: 32px;
                color: #374151;
            }

            .nav-menu {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .nav-item {
                width: 100%;
                padding: 12px;
                border: none;
                border-radius: 8px;
                background: transparent;
                color: #374151;
                cursor: pointer;
                text-align: left;
                display: flex;
                align-items: center;
                gap: 12px;
                font-size: 14px;
                transition: all 0.2s;
            }

            .nav-item:hover {
                background: #f3f4f6;
            }

            .nav-item.active {
                background: #111827;
                color: white;
            }

            .nav-icon {
                width: 20px;
                height: 20px;
                flex-shrink: 0;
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

            /* Back Button */
            .back-btn {
                display: inline-block;
                padding: 8px 16px;
                margin-bottom: 24px;
                background: #6b7280;
                color: white;
                border: none;
                border-radius: 8px;
                text-decoration: none;
                font-size: 14px;
                cursor: pointer;
                transition: background 0.2s;
            }

            .back-btn:hover {
                background: #4b5563;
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
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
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
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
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
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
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

            .status-badge.active {
                background: #d1fae5;
                color: #065f46;
            }

            .status-badge.maintenance {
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
                background-color: rgba(0,0,0,0.6);
                transition: opacity 0.3s ease;
            }

            .modal-content {
                background-color: white;
                margin: 8% auto;
                padding: 32px;
                border-radius: 16px;
                width: 448px;
                max-width: 90%;
                box-shadow: 0 20px 48px rgba(0,0,0,0.2);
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
            <div class="sidebar">
                <div class="sidebar-content">
                    <h2>EV Station</h2>
                    <nav class="nav-menu">
                        <button class="nav-item" onclick="setCurrentPage('dashboard')">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                            <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                            </svg>
                            Dashboard
                        </button>
                        <button class="nav-item" onclick="setCurrentPage('history')">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M3 3v5h5M3.05 13a9 9 0 1 0 1.5-5.2l-2 2H3"/>
                            </svg>
                            Lịch sử
                        </button>
                        <button class="nav-item active" onclick="setCurrentPage('profile')">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                            <circle cx="12" cy="7" r="4"/>
                            </svg>
                            Hồ sơ
                        </button>
                    </nav>
                </div>
            </div>
            <%--<c:if test="${not empty error}">--%>
                <!--<div class="error-message">${error}</div>-->
            <%--</c:if>--%>
            <div class="main-content">
                <div class="content-wrapper">
                    <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="back-btn"> Back</a>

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
                                <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                    <c:choose>
                                        <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                            <img src="${sessionScope.user.avatarUrl}" 
                                                 alt="Avatar người dùng" class="avatar"
                                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                                 alt="Avatar người dùng" class="avatar"
                                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                                        </c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png"
                                         alt="Avatar người dùng" class="avatar"/>
                                </c:otherwise>
                            </c:choose>

                            <div class="user-details">
                                <h2>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.fullName}">
                                            ${sessionScope.user.fullName}
                                        </c:when>
                                        <c:otherwise>
                                            Người dùng
                                        </c:otherwise>
                                    </c:choose>
                                </h2>
                                ${sessionScope.user.email}
                                <br>
                                <!--<br>-->
                                <%--<c:if test="${not empty subscription}">--%>
                                <!--${subscription.planName}-->
                                <%--</c:if>--%>
                                <c:if test="${not empty subscription}">
                                    <span class="vip-badge">
                                        👑 ${subscription.planName}
                                    </span>
                                </c:if>
                                <div class="member-since">
                                    <svg width="16" height="16" fill="currentColor" viewBox="0 0 24 24">
                                    <path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/>
                                    </svg>
                                    Tham gia từ: 
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.createdAt}">
                                            <fmt:formatDate value="${sessionScope.user.createdAt}" pattern="dd/MM/yyyy" />
                                        </c:when>
                                        <c:otherwise>
                                            15/03/2023
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <button id="editProfileBtn" class="edit-profile-btn">
                            <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                            </svg>
                            Chỉnh sửa hồ sơ
                        </button>
                    </div>
                    <!-- Stats Cards -->
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon energy">
                                <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M13 0L9 7h4v17l4-7h-4V0z"/>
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
                            <div class="stat-label">Tổng năng lượng sạc</div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon sessions">
                                <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
                                <polyline points="22,4 12,14.01 9,11.01"/>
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
                            <div class="stat-label">Lần sạc hoàn thành</div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon time">
                                <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="10"/>
                                <polyline points="12,6 12,12 16,14"/>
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
                            <div class="stat-label">Tổng thời gian sạc</div>
                        </div>
                    </div>

                    <!-- Vehicle Section -->
                    <div class="vehicle-section">
                        <div class="section-header">
                            <h3 class="section-title">Thông tin xe điện</h3>
                            <button id="addVehicleBtn" class="add-vehicle-btn">
                                <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <line x1="12" y1="5" x2="12" y2="19"/>
                                <line x1="5" y1="12" x2="19" y2="12"/>
                                </svg>
                                Thêm xe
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
                                                <div class="vehicle-model">${vehicle.modelName}</div>
                                                <div class="vehicle-details">
                                                    Biển số: ${vehicle.licensePlate}<br>
                                                    Pin: ${vehicle.batteryCapacityKWH} kWh<br>
                                                    Loại cổng: 
                                                    <c:choose>
                                                        <c:when test="${fn:startsWith(vehicle.supportedConnectors, '[') and fn:endsWith(vehicle.supportedConnectors, ']')}">
                                                            ${fn:substring(vehicle.supportedConnectors, 1, fn:length(vehicle.supportedConnectors) - 1)}
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${vehicle.supportedConnectors}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                            <div class="vehicle-actions">
                                                <span class="status-badge ${vehicle.isDefault ? 'active' : 'maintenance'}">
                                                    ${vehicle.isDefault ? 'Hoạt động' : 'Bảo trì'}
                                                </span>
                                                <button class="action-btn" onclick="showEditForm('${vehicle.vehicleId}')">
                                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                                                    </svg>
                                                </button>
                                                <form action="${pageContext.request.contextPath}/MainController" method="post" style="display: inline;">
                                                    <input type="hidden" name="action" value="deleteVehicle">
                                                    <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                                                    <button type="submit" class="action-btn delete" onclick="return confirm('Xóa xe này?')">
                                                        <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2m3 0v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6h14zM10 11v6M14 11v6"/>
                                                        </svg>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>

                                        <!-- Edit Form (Hidden) -->
                                        <div id="editForm_${vehicle.vehicleId}" class="edit-vehicle-form">
                                            <form action="${pageContext.request.contextPath}/MainController" method="post">
                                                <input type="hidden" name="action" value="updateVehicle">
                                                <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                                <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label>Biển số xe:</label>
                                                        <input type="text" name="licensePlate" value="${vehicle.licensePlate}" required
                                                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                                                               title="Nhập đúng định dạng: ô tô (51A-12345) hoặc xe máy (60G1-57356)">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Hãng xe:</label>
                                                        <input type="text" name="brandName" value="${vehicle.brandName}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Model:</label>
                                                        <input type="text" name="modelName" value="${vehicle.modelName}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Dung lượng pin (kWh):</label>
                                                        <input type="number" step="0.01" name="batteryCapacityKWH" value="${vehicle.batteryCapacityKWH}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Công suất sạc AC max (kW):</label>
                                                        <input type="number" step="0.01" name="maxChargingPowerKW_AC" value="${vehicle.maxChargingPowerKW_AC}">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Công suất sạc DC max (kW):</label>
                                                        <input type="number" step="0.01" name="maxChargingPowerKW_DC" value="${vehicle.maxChargingPowerKW_DC}">
                                                    </div>
                                                </div>
                                                <div class="form-group">
                                                    <label>Chuẩn sạc hỗ trợ:</label>
                                                    <textarea name="supportedConnectors" rows="2">${vehicle.supportedConnectors}</textarea>
                                                </div>
                                                <div class="form-actions">
                                                    <button type="submit" class="btn-primary">Cập nhật</button>
                                                    <button type="button" class="btn-secondary" onclick="hideEditForm('${vehicle.vehicleId}')">Hủy</button>
                                                </div>
                                            </form>
                                        </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <div class="no-vehicles">Chưa có phương tiện nào được đăng ký.</div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Nút mở popup Thông tin cá nhân -->
        <!--<button id="editProfileBtn" class="edit-profile-btn">Chỉnh sửa thông tin cá nhân</button>-->

        <!-- Edit Profile Modal -->
        <div id="editProfileModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('editProfileModal')">&times;</span>
                <h3>Chỉnh sửa thông tin cá nhân</h3>
                <form action="${pageContext.request.contextPath}/UpdateController" method="post" class="modal-form" onsubmit="return validateProfileForm(event)">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <div>
                        <label>Họ và Tên:</label>
                        <input type="text" name="fullName" id="profileFullName" value="${sessionScope.user.fullName}" required maxlength="255">
                        <div class="error-text" id="fullNameError" style="color: red; font-size: 12px; display: none;"></div>
                    </div>

                    <div>
                        <label>Email:</label>
                        <input type="email" name="email" id="profileEmail" value="${sessionScope.user.email}" readonly required maxlength="255">
                        <div class="error-text" id="emailError" style="color: red; font-size: 12px; display: none;"></div>
                    </div>

                    <div>
                        <label>Số điện thoại:</label>
                        <input type="text" name="phoneNumber" id="profilePhone" value="${sessionScope.user.phoneNumber}" 
                               placeholder="Ví dụ: 0123456789" required maxlength="10">
                        <div class="error-text" id="phoneError" style="color: red; font-size: 12px; display: none;"></div>
                    </div>

                    <button type="submit" class="modal-submit-btn">Cập nhật thông tin</button>
                </form>

                <script>
                    function validateForm() {
                        const fullName = document.querySelector('input[name="fullName"]').value.trim();
                        const email = document.querySelector('input[name="email"]').value.trim();
                        const phone = document.querySelector('input[name="phoneNumber"]').value.trim();

                        if (!fullName || !email || !phone) {
                            alert('Vui lòng nhập đầy đủ thông tin');
                            return false;
                        }

                        if (!phone.match(/^0\d{9}$/)) {
                            alert('Số điện thoại phải có 10 chữ số và bắt đầu bằng 0');
                            return false;
                        }

                        return true;
                    }
                </script>

            </div>
        </div>

        <!-- Add Vehicle Modal -->
        <div id="addVehicleModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('addVehicleModal')">&times;</span>
                <h3>Thêm phương tiện mới</h3>
                <form action="${pageContext.request.contextPath}/MainController" method="post" class="modal-form">
                    <input type="hidden" name="action" value="addVehicle">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <div>
                        <label>Biển số xe:</label>
                        <input type="text" name="licensePlate" required
                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                               title="Nhập đúng định dạng: ô tô (51A-12345) hoặc xe máy (60G1-57356)">
                    </div>

                    <div>
                        <label>Hãng xe:</label>
                        <input type="text" name="brandName" required>
                    </div>

                    <div>
                        <label>Model:</label>
                        <input type="text" name="modelName" required>
                    </div>

                    <div>
                        <label>Dung lượng pin (kWh):</label>
                        <input type="number" step="0.01" name="batteryCapacityKWH" required>
                    </div>

                    <div>
                        <label>Công suất AC (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_AC">
                    </div>

                    <div>
                        <label>Công suất DC (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_DC">
                    </div>

                    <div>
                        <label>Chuẩn sạc hỗ trợ:</label>
                        <textarea name="supportedConnectors" rows="2" placeholder="Ví dụ: Type 2, CCS2"></textarea>
                    </div>

                    <button type="submit" class="modal-submit-btn">Thêm xe</button>
                </form>
            </div>
        </div>
        <!--        <div class="container">
                    <h2>Thông tin xe điện</h2>
        
                     Phần hiển thị danh sách xe đã đăng ký 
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

     Nút Thêm xe popup 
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
</div>-->
        <script>
            // Validation functions
            function validateProfileForm(event) {
                // Prevent default form submission
                event.preventDefault();

                // Clear previous errors
                clearErrors();

                const fullName = document.getElementById('profileFullName').value.trim();
                const email = document.getElementById('profileEmail').value.trim();
                const phone = document.getElementById('profilePhone').value.trim();

                let isValid = true;

                // Validate full name
                if (!fullName) {
                    showError('fullNameError', 'Vui lòng nhập họ và tên');
                    isValid = false;
                } else if (fullName.length < 2) {
                    showError('fullNameError', 'Họ và tên phải có ít nhất 2 ký tự');
                    isValid = false;
                }

                // Validate email
                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!email) {
                    showError('emailError', 'Vui lòng nhập email');
                    isValid = false;
                } else if (!emailRegex.test(email)) {
                    showError('emailError', 'Định dạng email không hợp lệ');
                    isValid = false;
                }

                // Validate phone
                console.log('Phone input:', phone, 'Length:', phone.length);
                const phoneRegex = /^0\d{9}$/;
                if (!phone) {
                    showError('phoneError', 'Vui lòng nhập số điện thoại');
                    isValid = false;
                } else if (!phoneRegex.test(phone)) {
                    showError('phoneError', 'Số điện thoại phải có 10 chữ số và bắt đầu bằng 0');
                    isValid = false;
                    console.log('Phone validation failed:', phone, 'Regex test:', phoneRegex.test(phone));
                }

                // If validation passes, submit the form
                if (isValid) {
                    console.log('Validation passed, submitting form...');
                    // Submit form programmatically
                    event.target.submit();
                } else {
                    console.log('Validation failed');
                }

                return false; // Always return false to prevent default submission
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
                        // Remove non-numeric characters
                        let value = e.target.value.replace(/\D/g, '');

                        // Limit to 10 digits
                        if (value.length > 10) {
                            value = value.substring(0, 10);
                        }

                        e.target.value = value;

                        // Clear error if phone is valid
                        if (value.length === 10 && value.startsWith('0')) {
                            clearErrors();
                        }
                    });

                    phoneInput.addEventListener('keypress', function (e) {
                        // Only allow numbers
                        if (!/[0-9]/.test(e.key) && !['Backspace', 'Delete', 'Tab', 'Enter'].includes(e.key)) {
                            e.preventDefault();
                        }
                    });
                }
            });

            // Current page state
            let currentPage = 'profile';

            // Set current page
            function setCurrentPage(page) {
                currentPage = page;

                // Update navigation active state
                document.querySelectorAll('.nav-item').forEach(item => {
                    item.classList.remove('active');
                });

                // Set active item
                const navItems = document.querySelectorAll('.nav-item');
                if (page === 'dashboard')
                    navItems[0].classList.add('active');
                else if (page === 'history')
                    navItems[1].classList.add('active');
                else if (page === 'profile')
                    navItems[2].classList.add('active');
            }

            // Modal functions
            function openModal(modalId) {
                document.getElementById(modalId).style.display = 'block';
            }

            function closeModal(modalId) {
                document.getElementById(modalId).style.display = 'none';
                // Clear errors when closing modal
                clearErrors();
            }

            // Event listeners
            document.getElementById('editProfileBtn').onclick = () => openModal('editProfileModal');
            document.getElementById('addVehicleBtn').onclick = () => openModal('addVehicleModal');

            // Close modal when clicking outside
            window.onclick = function (event) {
                const modals = ['editProfileModal', 'addVehicleModal'];
                modals.forEach(modalId => {
                    const modal = document.getElementById(modalId);
                    if (event.target == modal) {
                        closeModal(modalId);
                    }
                });
            }

            // Vehicle edit functions
            function showEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'block';
            }

            function hideEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'none';
            }
        </script>
        <!--        <script>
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
                </script>-->
    </body>
</html>
