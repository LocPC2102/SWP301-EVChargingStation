<%-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff-charging-history.jsp --%>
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
    
    request.setAttribute("activePage", "charging-history");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Charging History - EVGrid Staff</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
                overflow-x: hidden;
                padding: 24px;
            }

            .charging-container {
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

            /* Stats Grid */
            .stats-grid {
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

            /* Filter Section */
            .filter-section {
                background: white;
                padding: 24px;
                border-radius: 12px;
                border: 1px solid #e5e7eb;
                margin-bottom: 24px;
            }

            .filter-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
                margin-bottom: 16px;
            }

            .filter-item label {
                display: block;
                font-size: 13px;
                font-weight: 600;
                color: #374151;
                margin-bottom: 8px;
            }

            .filter-item select,
            .filter-item input {
                width: 100%;
                padding: 10px 14px;
                border: 2px solid #e5e7eb;
                border-radius: 8px;
                font-size: 14px;
                transition: all 0.2s ease;
            }

            .filter-item select:focus,
            .filter-item input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .filter-actions {
                display: flex;
                gap: 12px;
                justify-content: flex-end;
            }

            .btn {
                padding: 10px 20px;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                border: none;
                font-size: 14px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .btn-primary {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }

            .btn-primary:hover {
                background: linear-gradient(135deg, #059669, #047857);
                transform: translateY(-2px);
                box-shadow: 0 4px 16px rgba(16, 185, 129, 0.35);
            }

            .btn-secondary {
                background: #f3f4f6;
                color: #374151;
                border: 2px solid #e5e7eb;
            }

            .btn-secondary:hover {
                background: #e5e7eb;
                color: #1f2937;
            }

            /* Table Section */
            .table-section {
                background: white;
                padding: 32px;
                border-radius: 12px;
                border: 1px solid #e5e7eb;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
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
                color: #1f2937;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .section-title svg {
                color: #10b981;
            }

            .refresh-btn {
                padding: 10px 20px;
                background: linear-gradient(135deg, #ecfdf5, #d1fae5);
                color: #065f46;
                border: 1px solid #a7f3d0;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 14px;
            }

            .refresh-btn:hover {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                border-color: #6ee7b7;
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);
            }

            .refresh-btn svg {
                color: #10b981;
            }

            /* Table */
            .table-container {
                overflow-x: auto;
                border-radius: 8px;
                border: 1px solid #e5e7eb;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background: white;
            }

            thead {
                background: #f9fafb;
                position: sticky;
                top: 0;
                z-index: 10;
            }

            th {
                padding: 12px 14px;
                text-align: left;
                font-weight: 600;
                font-size: 11px;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                border-bottom: 2px solid #e5e7eb;
                white-space: nowrap;
            }

            tbody tr {
                border-bottom: 1px solid #f3f4f6;
                transition: all 0.2s ease;
                cursor: pointer;
            }

            tbody tr:hover {
                background: #f9fafb;
            }

            td {
                padding: 12px 14px; /* ✅ Giảm từ 16px */
                color: #374151;
                font-size: 13px; /* ✅ Giảm từ 14px */
            }
            /* ✅ THÊM: Style cho driver name bold */
            td strong {
                font-weight: 600;
                color: #1f2937;
            }
            /* Status Badges */
            .status-badge {
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                display: inline-block;
                text-transform: uppercase;
                letter-spacing: 0.3px;
            }

            .status-active {
                background: linear-gradient(135deg, #fef3c7, #fde68a);
                color: #92400e;
                border: 1px solid #fcd34d;
            }

            .status-completed {
                background: linear-gradient(135deg, #dbeafe, #bfdbfe);
                color: #1e40af;
                border: 1px solid #93c5fd;
            }

            /* Modal */
            .modal-overlay {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(4px);
                z-index: 1000;
                overflow-y: auto;
                padding: 40px 20px;
            }

            .modal-overlay.show {
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .modal-content {
                background: white;
                border-radius: 16px;
                border: 1px solid #e5e7eb;
                max-width: 900px;
                width: 100%;
                max-height: 90vh;
                overflow-y: auto;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            }

            .modal-header {
                padding: 32px;
                border-bottom: 1px solid #e5e7eb;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .modal-title {
                font-size: 24px;
                font-weight: 700;
                color: #1f2937;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .modal-title svg {
                color: #10b981;
            }

            .modal-body {
                padding: 32px;
            }

            .detail-section {
                margin-bottom: 32px;
            }

            .detail-section:last-child {
                margin-bottom: 0;
            }

            .section-subtitle {
                font-size: 16px;
                font-weight: 600;
                color: #10b981;
                margin-bottom: 16px;
                display: flex;
                align-items: center;
                gap: 8px;
                padding-bottom: 12px;
                border-bottom: 1px solid #e5e7eb;
            }

            .section-icon {
                font-size: 18px;
            }

            .detail-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
            }

            .detail-item {
                background: #f9fafb;
                padding: 16px;
                border-radius: 8px;
                border: 1px solid #e5e7eb;
            }

            .detail-item.full-width {
                grid-column: 1 / -1;
            }

            .detail-label {
                font-size: 12px;
                font-weight: 500;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                margin-bottom: 8px;
            }

            .detail-value {
                font-size: 15px;
                font-weight: 600;
                color: #1f2937;
            }

            .highlight-box {
                background: linear-gradient(135deg, #ecfdf5, #d1fae5);
                border: 2px solid #a7f3d0;
                border-radius: 12px;
                padding: 20px;
                margin-top: 16px;
            }

            .highlight-box .detail-grid {
                gap: 12px;
            }

            .highlight-box .detail-item {
                background: white;
                border: 1px solid #6ee7b7;
            }

            .modal-footer {
                padding: 24px 32px;
                border-top: 1px solid #e5e7eb;
                display: flex;
                justify-content: flex-end;
                gap: 12px;
            }

            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
            }

            @media (max-width: 768px) {
                .page-title-main {
                    font-size: 24px;
                }

                .stats-grid {
                    grid-template-columns: 1fr;
                }

                .filter-grid {
                    grid-template-columns: 1fr;
                }

                .table-section {
                    padding: 20px;
                }

                .modal-content {
                    margin: 20px;
                }

                .modal-header,
                .modal-body,
                .modal-footer {
                    padding: 20px;
                }

                .detail-grid {
                    grid-template-columns: 1fr;
                }

                .detail-item.full-width {
                    grid-column: 1;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <div class="staff-mobile-header hide-on-pc">
                <button type="button" id="staff-sidebar-toggle" class="staff-hamburger-btn" title="Open Menu">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>
            </div>
            <jsp:include page="staff-sidebar.jsp" />
            <div id="sidebar-backdrop" class="sidebar-backdrop hide-on-pc"></div>

            <!-- Main Content -->
            <div class="main-content">
                <div class="charging-container">
                    <!-- Page Header -->
                    <div class="page-header-top">
                        <div class="page-header-left">
                            <p class="page-breadcrumb">Staff / Charging History</p>
                            <h1 class="page-title-main">Charging History</h1>
                        </div>
                    </div>

                    <!-- Page Separator -->
                    <div class="page-separator"></div>

                    <!-- Stats Grid -->
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Total Sessions</h3>
                                    <p id="totalSessions">0</p>
                                </div>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Completed</h3>
                                    <p id="completedSessions">0</p>
                                </div>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Total Revenue (VND)</h3>
                                    <p id="totalRevenue">0</p>
                                </div>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Total Energy (kWh)</h3>
                                    <p id="totalEnergy">0 </p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Filter Section -->
                    <div class="filter-section">
                        <form id="filterForm">
                            <div class="filter-grid">
                                <div class="filter-item">
                                    <label>Status</label>
                                    <select id="statusFilter" name="statusFilter">
                                        <option value="all">All Status</option>
                                        <option value="Active">Active</option>
                                        <option value="Completed">Completed</option>
                                    </select>
                                </div>

                                <!-- ✅ THAY ĐỔI: Date Range → Date Picker -->
                                <div class="filter-item">
                                    <label>From Date</label>
                                    <input type="date" id="fromDate" name="fromDate">
                                </div>

                                <div class="filter-item">
                                    <label>To Date</label>
                                    <input type="date" id="toDate" name="toDate">
                                </div>

                                <div class="filter-item">
                                    <label>Driver Name</label>
                                    <input type="text" id="searchDriver" name="searchDriver" placeholder="Search by driver name...">
                                </div>

                                <div class="filter-item">
                                    <label>Vehicle</label>
                                    <input type="text" id="searchVehicle" name="searchVehicle" placeholder="Search by license plate...">
                                </div>
                            </div>

                            <div class="filter-actions">
                                <button type="button" class="btn btn-secondary" onclick="clearFilters()">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                                    </svg>
                                    Clear
                                </button>
                                <button type="submit" class="btn btn-primary">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.293A1 1 0 013 6.586V4z"/>
                                    </svg>
                                    Apply Filters
                                </button>
                            </div>
                        </form>
                    </div>

                    <!-- Sessions Table -->
                    <div class="table-section">
                        <div class="section-header">
                            <h2 class="section-title">
                                <svg width="20" height="20" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                </svg>
                                Charging Sessions
                            </h2>
                            <button class="refresh-btn" onclick="loadChargingSessions()">
                                <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                </svg>
                                Refresh
                            </button>
                        </div>

                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Driver Name</th>
                                        <th>Vehicle</th>
                                        <th>Pole - Connector</th>
                                        <th>Start Time</th>
                                        <th>End Time</th>
                                        <th>Energy (kWh)</th>
                                        <th>Total Cost (VND)</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody id="sessionsTableBody">
                                    <tr>
                                        <td colspan="8" style="text-align: center; padding: 40px;">
                                            <div style="font-size: 16px; color: #6b7280;">Loading sessions...</div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Session Detail Modal -->
        <div class="modal-overlay" id="sessionModal" onclick="closeModal(event)">
            <div class="modal-content" onclick="event.stopPropagation()">
                <div class="modal-header">
                    <h2 class="modal-title">
                        <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                        </svg>
                        Charging Session Details
                    </h2>
                </div>

                <div class="modal-body">
                    <!-- Driver Information -->
                    <div class="detail-section">
                        <div class="section-subtitle">
                            <span class="section-icon">👤</span>
                            Driver Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item">
                                <div class="detail-label">Full Name</div>
                                <div class="detail-value" id="modal-driverName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Phone Number</div>
                                <div class="detail-value" id="modal-driverPhone">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">CCCD/ID</div>
                                <div class="detail-value" id="modal-driverCCCD">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Email</div>
                                <div class="detail-value" id="modal-driverEmail">--</div>
                            </div>
                        </div>
                    </div>

                    <!-- Vehicle Information -->
                    <div class="detail-section">
                        <div class="section-subtitle">
                            <span class="section-icon">🚗</span>
                            Vehicle Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item">
                                <div class="detail-label">Vehicle</div>
                                <div class="detail-value" id="modal-vehicleName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">License Plate</div>
                                <div class="detail-value" id="modal-licensePlate">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Battery Capacity</div>
                                <div class="detail-value" id="modal-batteryCapacity">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Max Charging Power</div>
                                <div class="detail-value" id="modal-maxPower">--</div>
                            </div>
                        </div>
                    </div>

                    <!-- Session Information -->
                    <div class="detail-section">
                        <div class="section-subtitle">
                            <span class="section-icon">⚡</span>
                            Session Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item full-width">
                                <div class="detail-label">Session ID</div>
                                <div class="detail-value" id="modal-sessionId">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Pole Name</div>
                                <div class="detail-value" id="modal-poleName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Connector Type</div>
                                <div class="detail-value" id="modal-connectorType">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Start Time</div>
                                <div class="detail-value" id="modal-startTime">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">End Time</div>
                                <div class="detail-value" id="modal-endTime">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Duration</div>
                                <div class="detail-value" id="modal-duration">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Status</div>
                                <div class="detail-value" id="modal-status">--</div>
                            </div>
                        </div>
                    </div>

                    <!-- Billing Information -->
                    <div class="detail-section">
                        <div class="section-subtitle">
                            <span class="section-icon">💰</span>
                            Billing Information
                        </div>
                        <div class="highlight-box">
                            <div class="detail-grid">
                                <div class="detail-item">
                                    <div class="detail-label">Energy Delivered</div>
                                    <div class="detail-value" id="modal-energy">--</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Base Price/kWh</div>
                                    <div class="detail-value" id="modal-basePrice">--</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Applied Price/kWh</div>
                                    <div class="detail-value" id="modal-appliedPrice">--</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Free kWh Used</div>
                                    <div class="detail-value" id="modal-freeKwh">--</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Original Cost</div>
                                    <div class="detail-value" id="modal-originalCost">--</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label" style="color: #10b981;">Total Cost(VND)</div>
                                    <div class="detail-value" style="color: #10b981; font-size: 18px;" id="modal-totalCost">--</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button class="btn btn-secondary" onclick="closeModal()">Close</button>
                </div>
            </div>
        </div>

        <script>
            let allSessions = [];

            // Load sessions on page load
            document.addEventListener('DOMContentLoaded', function () {
                loadTodayStats(); // ✅ Load stats for today only
                loadChargingSessions(); // Load all sessions

                // Setup filter form
                document.getElementById('filterForm').addEventListener('submit', function (e) {
                    e.preventDefault();
                    loadChargingSessions(); // ✅ Only reload sessions, NOT stats
                });
            });

            // ✅ NEW: Load today's stats ONLY
            function loadTodayStats() {
                console.log('[DEBUG] Loading today stats...');

                const params = new URLSearchParams({
                    action: 'getTodayStats'
                });

                fetch('<%= request.getContextPath() %>/StaffChargingHistoryController?' + params)
                        .then(response => response.json())
                        .then(data => {
                            console.log('[DEBUG] Today stats received:', data);

                            if (data.success === false) {
                                console.error('[ERROR]', data.message);
                                return;
                            }

                            // Update stats cards
                            if (data.stats) {
                                document.getElementById('totalSessions').textContent = data.stats.totalSessions || 0;
                                document.getElementById('completedSessions').textContent = data.stats.completedSessions || 0;
                                document.getElementById('totalRevenue').textContent = formatCurrency(Math.round(data.stats.totalRevenue || 0));
                                document.getElementById('totalEnergy').textContent = (data.stats.totalEnergy || 0).toFixed(2);
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading today stats:', error);
                        });
            }

            // ✅ MODIFIED: Load sessions with filters (không ảnh hưởng stats)
            function loadChargingSessions() {
                console.log('[DEBUG] Loading charging sessions...');

                // Get filter values
                const statusFilter = document.getElementById('statusFilter').value;
                const fromDate = document.getElementById('fromDate').value;
                const toDate = document.getElementById('toDate').value;
                const searchDriver = document.getElementById('searchDriver').value;
                const searchVehicle = document.getElementById('searchVehicle').value;

                // Build query string
                const params = new URLSearchParams({
                    action: 'getStationChargingHistory',
                    statusFilter: statusFilter,
                    fromDate: fromDate,
                    toDate: toDate,
                    searchDriver: searchDriver,
                    searchVehicle: searchVehicle
                });

                fetch('<%= request.getContextPath() %>/StaffChargingHistoryController?' + params)
                        .then(response => {
                            if (!response.ok) {
                                throw new Error('Failed to fetch. Status: ' + response.status);
                            }
                            return response.json();
                        })
                        .then(data => {
                            console.log('[DEBUG] Sessions data received:', data);

                            if (data.success === false) {
                                showError(data.message);
                                return;
                            }

                            // ✅ CHỈ update table, KHÔNG update stats
                            if (data.sessions && data.sessions.length > 0) {
                                allSessions = data.sessions;
                                renderSessionsTable(data.sessions);
                            } else {
                                showNoData();
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading sessions:', error);
                            showError('Failed to load charging sessions: ' + error.message);
                        });
            }

            function renderSessionsTable(sessions) {
                const tableBody = document.getElementById('sessionsTableBody');
                tableBody.innerHTML = '';

                sessions.forEach((session, index) => {
                    const statusClass = session.status === 'Active' ? 'status-active' : 'status-completed';

                    const row = document.createElement('tr');
                    row.onclick = () => openSessionDetail(index);
                    row.innerHTML = `
                <td><strong>\${session.userFullName || 'N/A'}</strong></td>
                <td>
                    <strong>\${session.vehicleName || 'Unknown'}</strong><br>
                    <small style="color: #6b7280; font-size: 11px;">\${session.licensePlate || 'N/A'}</small>
                </td>
                <td>\${session.poleName || 'N/A'} - \${session.connectorType || 'N/A'}</td>
                <td>\${formatDateTime(session.startTime)}</td>
                <td>\${session.endTime ? formatDateTime(session.endTime) : '<span style="color: #f59e0b;">Ongoing</span>'}</td>
                <td><strong>\${session.energyDeliveredKWH.toFixed(2)}</strong></td>
                <td><strong>\${formatCurrency(Math.round(session.totalCost))}</strong></td>
                <td><span class="status-badge \${statusClass}">\${session.status}</span></td>
            `;
                    tableBody.appendChild(row);
                });
            }

            function openSessionDetail(index) {
                const session = allSessions[index];

                // Driver info
                document.getElementById('modal-driverName').textContent = session.userFullName || 'N/A';
                document.getElementById('modal-driverPhone').textContent = session.userPhone || 'N/A';
                document.getElementById('modal-driverCCCD').textContent = session.userCCCD || 'N/A';
                document.getElementById('modal-driverEmail').textContent = session.userEmail || 'N/A';

                // Vehicle info
                document.getElementById('modal-vehicleName').textContent = session.vehicleName || 'Unknown Vehicle';
                document.getElementById('modal-licensePlate').textContent = session.licensePlate || 'N/A';
                document.getElementById('modal-batteryCapacity').textContent = (session.batteryCapacityKWH || 0) + ' kWh';
                document.getElementById('modal-maxPower').textContent = (session.maxChargingPowerKW || 0) + ' kW';

                // Session info
                document.getElementById('modal-sessionId').textContent = session.sessionId;
                document.getElementById('modal-poleName').textContent = session.poleName || 'N/A';
                document.getElementById('modal-connectorType').textContent = session.connectorType || 'N/A';
                document.getElementById('modal-startTime').textContent = formatDateTime(session.startTime);
                document.getElementById('modal-endTime').textContent = session.endTime ? formatDateTime(session.endTime) : 'Ongoing';
                document.getElementById('modal-duration').textContent = calculateDuration(session.startTime, session.endTime);

                const statusClass = session.status === 'Active' ? 'status-active' : 'status-completed';
                document.getElementById('modal-status').innerHTML = `<span class="status-badge \${statusClass}">\${session.status}</span>`;

                // Billing info
                document.getElementById('modal-energy').textContent = session.energyDeliveredKWH.toFixed(2) + ' kWh';
                document.getElementById('modal-basePrice').textContent = formatCurrency(Math.round(session.basePricePerKWH));
                document.getElementById('modal-appliedPrice').textContent = formatCurrency(Math.round(session.appliedPricePerKWH));
                document.getElementById('modal-freeKwh').textContent = (session.freeKWhUsed || 0).toFixed(2) + ' kWh';
                document.getElementById('modal-originalCost').textContent = formatCurrency(Math.round(session.originalCost || 0));
                document.getElementById('modal-totalCost').textContent = formatCurrency(Math.round(session.totalCost));

                document.getElementById('sessionModal').classList.add('show');
            }

            function closeModal(event) {
                if (!event || event.target.id === 'sessionModal') {
                    document.getElementById('sessionModal').classList.remove('show');
                }
            }

            function clearFilters() {
                document.getElementById('statusFilter').value = 'all';
                document.getElementById('fromDate').value = '';
                document.getElementById('toDate').value = '';
                document.getElementById('searchDriver').value = '';
                document.getElementById('searchVehicle').value = '';
                loadChargingSessions();
            }

            function formatCurrency(amount) {
                const roundedAmount = Math.round(amount);
                return new Intl.NumberFormat('vi-VN').format(roundedAmount);
            }

            function formatDateTime(dateTimeString) {
                if (!dateTimeString)
                    return '--';
                const date = new Date(dateTimeString);
                const day = String(date.getDate()).padStart(2, '0');
                const month = String(date.getMonth() + 1).padStart(2, '0');
                const year = date.getFullYear();
                const hours = String(date.getHours()).padStart(2, '0');
                const minutes = String(date.getMinutes()).padStart(2, '0');
                return `\${hours}:\${minutes} \${day}/\${month}/\${year}`;
            }

            function calculateDuration(start, end) {
                if (!start)
                    return '--';
                const startDate = new Date(start);
                const endDate = end ? new Date(end) : new Date();
                const diffMs = endDate - startDate;
                const diffMins = Math.floor(diffMs / 60000);

                if (diffMins < 60) {
                    return diffMins + ' min';
                } else {
                    const hours = Math.floor(diffMins / 60);
                    const mins = diffMins % 60;
                    return hours + 'h ' + mins + 'm';
                }
            }

            function showError(message) {
                const tableBody = document.getElementById('sessionsTableBody');
                tableBody.innerHTML = `
            <tr>
                <td colspan="8" style="text-align: center; padding: 40px;">
                    <div style="color: #ef4444; font-size: 16px;">
                        <strong>⚠️ Error:</strong><br>
                        \${message}
                    </div>
                </td>
            </tr>
        `;
            }

            function showNoData() {
                const tableBody = document.getElementById('sessionsTableBody');
                tableBody.innerHTML = `
            <tr>
                <td colspan="8" style="text-align: center; padding: 40px;">
                    <div style="font-size: 16px; color: #6b7280;">
                        <svg width="48" height="48" fill="none" stroke="currentColor" viewBox="0 0 24 24" style="margin: 0 auto 16px; display: block; opacity: 0.5;">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"/>
                        </svg>
                        No charging sessions found.
                    </div>
                </td>
            </tr>
        `;
            }
        </script>
        <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    </body>
</html>