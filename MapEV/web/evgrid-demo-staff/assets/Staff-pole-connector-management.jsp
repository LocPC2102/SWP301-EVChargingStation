<%-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\Staff-pole-connector-management.jsp --%>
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
    // Đảm bảo sidebar hiển thị đúng
    request.setAttribute("activePage", "poles");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Poles & Connectors - EVGrid Staff</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/css/responsive.css">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background: #f8f9fa;
                color: #1f2937;
                min-height: 100vh;
            }
            .app-container {
                display: flex;
                min-height: 100vh;
            }
            .main-content {
                flex: 1;
                margin-left: 256px;
                padding: 24px;
                overflow-x: hidden;
            }

            .content-wrapper {
                max-width: 1600px;
                margin: 0 auto;
            }

            /* Page Header */
            .page-header-top {
                background: transparent;
                padding: 0;
                margin-bottom: 16px;
            }
            .page-header-left {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }
            .page-breadcrumb {
                font-size: 13px;
                color: #9ca3af;
                font-weight: 400;
                margin: 0;
            }
            .page-breadcrumb a {
                color: #9ca3af;
                text-decoration: none;
            }
            .page-breadcrumb a:hover {
                text-decoration: underline;
            }
            .page-breadcrumb span {
                color: #9ca3af;
                margin: 0 5px;
            }
            .page-title-main {
                font-size: 28px;
                font-weight: 700;
                color: #1f2937;
                margin: 0;
            }
            .page-separator {
                height: 1px;
                background: linear-gradient(to right, #e5e7eb, #d1d5db, #e5e7eb);
                margin: 24px 0;
            }

            /* Stats */
            .stats-row {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                gap: 20px;
                margin-bottom: 32px;
            }
            .stat-card {
                background: white;
                padding: 24px;
                border-radius: 16px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
                border: 1px solid #e5e7eb;
                display: flex;
                align-items: center;
                gap: 16px;
                transition: all 0.3s ease;
            }

            .stat-card:hover {
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
                transform: translateY(-2px);
            }

            .stat-header {
                display: flex;
                align-items: center;
                gap: 16px;
            }

            .stat-icon {
                width: 56px;
                height: 56px;
                border-radius: 12px;
                background: linear-gradient(135deg, #10b981, #059669);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                background: linear-gradient(135deg, #10b981, #059669);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
                flex-shrink: 0;
            }

            .stat-info {
                flex: 1;
            }

            .stat-info h3 {
                font-size: 11px; /* ✅ CHANGED */
                color: #6b7280;
                font-weight: 500;
                margin: 0 0 6px 0; /* ✅ CHANGED */
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .stat-info p {
                font-size: 24px; /* ✅ CHANGED - Giảm từ 32px */
                font-weight: 700;
                color: #1f2937;
                line-height: 1.2;
                margin: 0; /* ✅ ADDED */
            }

            /* Filter */
            .filter-section {
                background: #ffffff;
                padding: 24px;
                border-radius: 12px;
                margin-bottom: 24px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                border: 1px solid #e5e7eb;
            }
            .filter-title {
                font-size: 20px;
                font-weight: 600;
                margin-bottom: 20px;
                color: #1f2937;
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
                color: #1f2937;
                font-family: 'Poppins', sans-serif;
            }
            .filter-input:focus, .filter-select:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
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
                background: #10b981;
                color: #ffffff;
            }
            .btn-primary:hover {
                background: #059669;
            }
            .btn-secondary {
                background: #f3f4f6;
                color: #374151;
                border: 2px solid #e5e7eb;
            }
            .btn-secondary:hover {
                background: #e5e7eb;
            }
            .btn-warning {
                background: #f59e0b;
                color: #ffffff;
            }
            .btn-warning:hover {
                background: #d97706;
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
                grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
                gap: 24px;
            }
            .pole-card {
                background: #ffffff;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                border: 1px solid #e5e7eb;
                overflow: hidden;
                transition: transform 0.2s, box-shadow 0.2s;
            }
            .pole-card:hover {
                transform: translateY(-4px);
                box-shadow: 0 8px 24px rgba(0,0,0,0.08);
            }
            .pole-header {
                background: #1f2937;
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
                background: rgba(255,255,255,0.15);
                color: #ffffff;
                font-weight: 600;
            }

            /* Connector */
            .connector-item {
                padding: 20px;
                border-bottom: 1px solid #e5e7eb;
                background: #ffffff;
                transition: background 0.2s;
                cursor: pointer;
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
                color: #1f2937;
                font-size: 16px;
                margin-bottom: 4px;
            }
            .connector-specs {
                font-size: 14px;
                color: #6b7280;
            }
            .status-badge {
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                white-space: nowrap;
                text-transform: uppercase;
                letter-spacing: 0.3px;
                border: 1px solid transparent;
            }
            .status-available {
                background: #d1fae5;
                color: #065f46;
                border-color: #6ee7b7;
            }
            .status-charging {
                background: #fef3c7;
                color: #92400e;
                border-color: #f59e0b;
            }
            .status-booking {
                background: #dbeafe;
                color: #1e40af;
                border-color: #93c5fd;
            }
            .status-unavailable {
                background: #fee2e2;
                color: #991b1b;
                border-color: #fca5a5;
            }
            .status-maintenance {
                background: #f3f4f6;
                color: #374151;
                border-color: #d1d5db;
            }

            /* User Info */
            .user-info, .booking-info {
                margin-top: 16px;
                padding: 12px 16px;
                border-radius: 8px;
                border-left: 4px solid;
                background: #f9fafb;
                border: 1px solid #e5e7eb;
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
                letter-spacing: 0.5px;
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
                margin: 6px 0;
                font-size: 14px;
                color: #1f2937;
            }
            .user-label {
                color: #6b7280;
                font-weight: 400;
            }
            .user-value {
                font-weight: 600;
                color: #1f2937;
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
                backdrop-filter: blur(4px);
                padding: 40px 20px;
            }
            .modal.show {
                display: flex;
                align-items: center;
                justify-content: center;
            }
            .modal-content {
                background: #ffffff;
                margin: auto;
                padding: 0;
                border-radius: 16px;
                width: 100%;
                max-width: 700px;
                box-shadow: 0 20px 60px rgba(0,0,0,0.3);
                border: 1px solid #e5e7eb;
                overflow: hidden;
            }
            .modal-header {
                background: #f9fafb;
                color: #1f2937;
                padding: 24px 32px;
                border-bottom: 1px solid #e5e7eb;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            .modal-title {
                font-size: 24px;
                font-weight: 700;
                color: #1f2937;
            }
            .close-btn {
                color: #9ca3af;
                font-size: 32px;
                font-weight: bold;
                cursor: pointer;
                background: none;
                border: none;
                line-height: 1;
            }
            .close-btn:hover {
                color: #1f2937;
            }
            .modal-body {
                padding: 32px;
            }
            .info-section {
                margin-bottom: 24px;
            }
            .info-section h3 {
                color: #10b981;
                font-size: 16px;
                font-weight: 600;
                margin-bottom: 16px;
                padding-bottom: 12px;
                border-bottom: 1px solid #e5e7eb;
            }
            .info-row {
                display: flex;
                justify-content: space-between;
                padding: 12px 0;
                border-bottom: 1px solid #f3f4f6;
                color: #1f2937;
                font-size: 15px;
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
                color: #1f2937;
                text-align: right;
            }
            .modal-actions {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 12px;
                margin-top: 24px;
                padding-top: 24px;
                border-top: 1px solid #e5e7eb;
            }
            .modal-actions .btn[style*="grid-column"] {
                width: 100%;
            }
            .modal-actions .btn {
                flex: 1;
                text-align: center;
                padding: 12px 24px;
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
            /* THAY ĐỔI 3: Cập nhật CSS icon */
            .empty-icon {
                font-size: 48px;
                margin-bottom: 16px;
                color: #10b981; /* Đổi màu thành xanh lá */
                opacity: 0.8;   /* Có thể giảm opacity nếu muốn */
            }
            .empty-state h3 {
                color: #1f2937;
                margin-bottom: 8px;
                font-weight: 600;
            }
            .empty-state p {
                color: #6b7280;
            }

            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
            }

            @media (max-width: 768px) {
                .poles-grid {
                    grid-template-columns: 1fr;
                }
                .stats-row {
                    grid-template-columns: 1fr;
                }
                .filter-grid {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <div class="staff-mobile-header hide-on-pc">
                <button type="button" id="staff-sidebar-toggle" class="staff-hamburger-btn" title="Open Menu">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>
            </div>
            <%@ include file="staff-sidebar.jsp" %>
            <div id="sidebar-backdrop" class="sidebar-backdrop hide-on-pc"></div>
            <div class="main-content">
                <div class="content-wrapper">
                    <div class="page-header-top">
                        <div class="page-header-left">
                            <p class="page-breadcrumb">
                                <a href="${pageContext.request.contextPath}/staff-dashboard.jsp">Dashboard</a>
                                <span>/</span>
                                Poles & Connectors
                            </p>
                            <h1 class="page-title-main">Poles & Connectors Management</h1>
                        </div>
                    </div>

                    <div class="page-separator"></div>

                    <c:if test="${not empty errorMessage}">
                        <div class="alert">${errorMessage}</div>
                    </c:if>


                    <div class="stats-row">
                        <div class="stat-card">
                            <div class="stat-icon">
                                <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"/>
                                </svg>
                            </div>
                            <div class="stat-info">
                                <h3>Total Poles</h3>
                                <p>
                                    <c:choose>
                                        <c:when test="${not empty poles}">${poles.size()}</c:when>
                                        <c:otherwise>0</c:otherwise>
                                    </c:choose>
                                </p>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon">
                                <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                </svg>
                            </div>
                            <div class="stat-info">
                                <h3>Total Connectors</h3>
                                <p id="totalConnectors">0</p>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon">
                                <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                <circle cx="12" cy="12" r="3" fill="currentColor"/>
                                </svg>
                            </div>
                            <div class="stat-info">
                                <h3>Currently Charging</h3>
                                <p id="chargingNow">0</p>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon">
                                <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                </svg>
                            </div>
                            <div class="stat-info">
                                <h3>Available</h3>
                                <p id="availableCount">0</p>
                            </div>
                        </div>
                    </div>

                    <div class="filter-section">
                        <div class="filter-title">Filter & Search</div>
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
                                        <option value="Type1" ${filterConnectorType == 'Type1' ? 'selected' : ''}>Type1</option>
                                        <option value="Type2" ${filterConnectorType == 'Type2' ? 'selected' : ''}>Type2</option>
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
                                <button type="submit" class="btn btn-primary">Apply Filters</button>
                                <a href="${pageContext.request.contextPath}/PoleConnectorController" class="btn btn-secondary">Clear</a>
                            </div>
                        </form>
                    </div>

                    <c:choose>
                        <c:when test="${empty poles}">
                            <div class="empty-state">
                                <i class='bx bxs-plug empty-icon'></i> 
                                <h3>No poles available</h3>
                                <p style="color: #6B7280; margin-top: 8px;">No charging poles found matching your criteria.</p>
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
                                                                            <fmt:formatDate value="${conn.startTime}" pattern="HH:mm dd/MM/yyyy"/>
                                                                        </span>
                                                                    </div>
                                                                </c:if>
                                                                <c:if test="${isBooking && conn.endTime != null}">
                                                                    <div class="user-detail">
                                                                        <span class="user-label">End Time:</span>
                                                                        <span class="user-value">
                                                                            <fmt:formatDate value="${conn.endTime}" pattern="HH:mm dd/MM/yyyy"/>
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
        </div>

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
                            html += '<h3 style="color: #1f2937;">Connector Information</h3>';
                            html += '<div class="info-row"><span class="info-label">Pole Name:</span><span class="info-value">' + poleName + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Connector ID:</span><span class="info-value" style="font-size: 11px; word-break: break-all;">' + connector.connectorId + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Type:</span><span class="info-value">' + connector.type + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Level:</span><span class="info-value">' + connector.level + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Power:</span><span class="info-value">' + connector.power.toFixed(1) + ' kW</span></div>';
                            html += '<div class="info-row"><span class="info-label">Position:</span><span class="info-value">' + connector.position + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Status:</span><span class="info-value">' + connector.status + '</span></div>';
                            html += '<div class="info-row"><span class="info-label">Price:</span><span class="info-value">' + connector.price.toLocaleString('vi-VN') + ' VND/kWh</span></div>';
                            html += '</div>';
                            if (connector.currentUser) {
                            html += '<div class="info-section">';
                            html += '<h3 style="' + (connector.status === 'Booking' ? 'color: #3b82f6;' : 'color: #f59e0b;') + '">';
                            html += connector.status === 'Booking' ?
                                    '📅 Booking Information' : '👤 Charging User Information';
                            html += '</h3>';
                            html += '<div class="info-row"><span class="info-label">Name:</span><span class="info-value">' + connector.currentUser.name + '</span></div>';
                            if (connector.currentUser.phone) {
                            html += '<div class="info-row"><span class="info-label">Phone:</span><span class="info-value">' + connector.currentUser.phone + '</span></div>';
                            }
                            if (connector.status === 'Booking') {
                            if (connector.currentUser.startTime) {
                            html += '<div class="info-row"><span class="info-label">Start Time:</span><span class="info-value">' +
                                    new Date(connector.currentUser.startTime).toLocaleString('vi-VN') + '</span></div>';
                            }
                            if (connector.currentUser.endTime) {
                            html += '<div class="info-row"><span class="info-label">End Time:</span><span class="info-value">' +
                                    new Date(connector.currentUser.endTime).toLocaleString('vi-VN') + '</span></div>';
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
//                html += '<a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/Staff-edit-status.jsp?poleId=' + poleId + '&poleName=' + encodeURIComponent(poleName) + '&connectorId=' + connectorId + '&connectorName=' + encodeURIComponent(connector.type + ' - ' + connector.position) + '" class="btn btn-warning">✏️ Edit Status</a>';
                            html += '<a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff-report-incidents.jsp?poleId=' + poleId + '&poleName=' + encodeURIComponent(poleName) + '&connectorId=' + connectorId + '&connectorName=' + encodeURIComponent(connector.type + ' - ' + connector.position) + '" class="btn btn-danger" style="grid-column: 1 / -1;">⚠️ Report Incident</a>';
                            html += '</div>';
                            document.getElementById('modalContent').innerHTML = html;
                            document.getElementById('connectorModal').classList.add('show');
                            }

                            function closeModal() {
                            document.getElementById('connectorModal').classList.remove('show');
                            }

                            window.onclick = function(event) {
                            const modal = document.getElementById('connectorModal');
                            if (event.target == modal) {
                            closeModal();
                            }
                            }
        </script>
        <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    </body>
</html>