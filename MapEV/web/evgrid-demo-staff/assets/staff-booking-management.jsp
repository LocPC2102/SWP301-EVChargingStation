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
    
    request.setAttribute("activePage", "bookings");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Booking Management - EVGrid Staff</title>
        <!--<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">-->
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href='https://cdn.boxicons.com/3.0.3/fonts/basic/boxicons.min.css' rel='stylesheet'>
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

            .booking-container {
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
                font-size: 11px;
                color: #6b7280;
                font-weight: 500;
                margin: 0 0 6px 0;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .stat-info p {
                font-size: 24px;
                font-weight: 700;
                color: #1f2937;
                line-height: 1.2;
                margin: 0;
            }

            /* Table Section */
            .table-section {
                background: white;
                padding: 32px;
                border-radius: 12px;
                border: 1px solid #e5e7eb;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                margin-bottom: 32px;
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
                padding: 12px 14px;
                color: #374151;
                font-size: 13px;
            }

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
                background: linear-gradient(135deg, #dbeafe, #bfdbfe);
                color: #1e40af;
                border: 1px solid #93c5fd;
            }

            .status-confirmed {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
                border: 1px solid #6ee7b7;
            }

            .status-cancelled {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
                border: 1px solid #fca5a5;
            }

            .status-expired {
                background: linear-gradient(135deg, #fef3c7, #fde68a);
                color: #92400e;
                border: 1px solid #fcd34d;
            }

            .status-system-cancelled {
                background: linear-gradient(135deg, #e9d5ff, #d8b4fe);
                color: #6b21a8;
                border: 1px solid #c084fc;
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
                max-width: 800px;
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

            .section-title {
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
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 16px;
            }

            .detail-item {
                background: #f9fafb;
                padding: 18px;
                border-radius: 8px;
                border: 1px solid #e5e7eb;
                min-height: 80px;
                display: flex;
                flex-direction: column;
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
                flex-shrink: 0;
            }

            .detail-value {
                font-size: 15px;
                font-weight: 600;
                color: #1f2937;
                word-break: break-word;
                overflow-wrap: break-word;
                line-height: 1.5;
            }

            .modal-footer {
                padding: 24px 32px;
                border-top: 1px solid #e5e7eb;
                display: flex;
                justify-content: flex-end;
                gap: 12px;
            }

            .btn {
                padding: 12px 24px;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                border: none;
                font-size: 14px;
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

            <div class="main-content">
                <div class="booking-container">
                    <!-- Page Header -->
                    <div class="page-header-top">
                        <div class="page-header-left">
                            <p class="page-breadcrumb">Staff / Booking Management</p>
                            <h1 class="page-title-main">Booking Management</h1>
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
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Total Bookings</h3>
                                    <p id="totalBookings">0</p>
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
                                    <h3>Total Active</h3>
                                    <p id="totalActive">0</p>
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
                                    <h3>Total Confirmed</h3>
                                    <p id="totalConfirmed">0</p>
                                </div>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Total Cancelled/Expired</h3>
                                    <p id="totalCancelledExpired">0</p>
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
                                        <option value="Confirmed">Confirmed</option>
                                        <option value="Cancelled">Cancelled</option>
                                        <option value="Expired">Expired</option>
                                    </select>
                                </div>

                                <div class="filter-item">
                                    <label>From Date</label>
                                    <input type="date" id="fromDate" name="fromDate">
                                </div>

                                <div class="filter-item">
                                    <label>To Date</label>
                                    <input type="date" id="toDate" name="toDate">
                                </div>

                                <div class="filter-item">
                                    <label>Customer Name</label>
                                    <input type="text" id="searchCustomer" name="searchCustomer" placeholder="Search by customer name...">
                                </div>

                                <div class="filter-item">
                                    <label>Phone Number</label>
                                    <input type="text" id="searchPhone" name="searchPhone" placeholder="Search by phone...">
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

                    <!-- Bookings Table -->
                    <div class="table-section">
                        <div class="section-header">
                            <h2 class="section-title">
                                <svg width="20" height="20" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
                                </svg>
                                Station Bookings
                            </h2>
                            <button class="refresh-btn" onclick="loadStationBookings()">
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
                                        <th>Customer Name</th>
                                        <th>Phone</th>
                                        <th>Connector</th>
                                        <th>Pole</th>
                                        <th>Start Time</th>
                                        <th>End Time</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody id="bookingTableBody">
                                    <tr>
                                        <td colspan="7" style="text-align: center; padding: 40px;">
                                            <div style="font-size: 16px; color: #6b7280;">Loading bookings...</div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>


        <!-- Booking Detail Modal -->
        <div class="modal-overlay" id="bookingModal" onclick="closeModal(event)">
            <div class="modal-content" onclick="event.stopPropagation()">
                <div class="modal-header">
                    <h2 class="modal-title">
                        <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                        Booking Details
                    </h2>
                </div>

                <div class="modal-body">
                    <!-- Customer Information -->
                    <div class="detail-section">
                        <div class="section-title">
                            <i class='bx bxs-user-detail'></i>
                            Customer Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item">
                                <div class="detail-label">Full Name</div>
                                <div class="detail-value" id="modal-userName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Phone Number</div>
                                <div class="detail-value" id="modal-userPhone">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">CCCD/ID</div>
                                <div class="detail-value" id="modal-userCCCD">--</div>
                            </div>
                            <div class="detail-item full-width">
                                <div class="detail-label">Email</div>
                                <div class="detail-value" id="modal-userEmail">--</div>
                            </div>
                        </div>
                    </div>

                    <!-- Booking Information -->
                    <div class="detail-section">
                        <div class="section-title">
                            <i class='bx bx-clipboard' ></i>
                            Booking Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item full-width">
                                <div class="detail-label">Booking ID</div>
                                <div class="detail-value" id="modal-bookingId">--</div>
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
                                <div class="detail-label">Created At</div>
                                <div class="detail-value" id="modal-createdAt">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Status</div>
                                <div class="detail-value" id="modal-status">--</div>
                            </div>
                        </div>
                    </div>

                    <!-- Station & Connector Information -->
                    <div class="detail-section">
                        <div class="section-title">
                            <i class='bxr  bx-location'></i> 
                            Station & Connector Details
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item full-width">
                                <div class="detail-label">Station Name</div>
                                <div class="detail-value" id="modal-stationName">--</div>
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
                                <div class="detail-label">Max Power</div>
                                <div class="detail-value" id="modal-maxPower">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Booking Fee</div>
                                <div class="detail-value" id="modal-bookingFee">--</div>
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
            let allBookings = [];

            // Load on page load
            document.addEventListener('DOMContentLoaded', function () {
                loadStationBookings();

                // Setup filter form
                document.getElementById('filterForm').addEventListener('submit', function (e) {
                    e.preventDefault();
                    loadStationBookings();
                });
            });

            // Load stats based on current filters
            function loadBookingStats() {
                console.log('[DEBUG] Loading booking stats with filters...');

                // Get filter values
                const statusFilter = document.getElementById('statusFilter').value;
                const fromDate = document.getElementById('fromDate').value;
                const toDate = document.getElementById('toDate').value;
                const searchCustomer = document.getElementById('searchCustomer').value;
                const searchPhone = document.getElementById('searchPhone').value;

                // Build query string
                const params = new URLSearchParams({
                    action: 'getBookingStatsWithFilters',
                    statusFilter: statusFilter,
                    fromDate: fromDate,
                    toDate: toDate,
                    searchCustomer: searchCustomer,
                    searchPhone: searchPhone
                });

                fetch('<%= request.getContextPath() %>/BookingController?' + params)
                        .then(response => response.json())
                        .then(data => {
                            console.log('[DEBUG] Stats received:', data);

                            if (data.success === false) {
                                console.error('[ERROR]', data.message);
                                return;
                            }

                            // Update stats cards
                            if (data.stats) {
                                document.getElementById('totalBookings').textContent = data.stats.totalBookings || 0;
                                document.getElementById('totalActive').textContent = data.stats.totalActive || 0;
                                document.getElementById('totalConfirmed').textContent = data.stats.totalConfirmed || 0;
                                document.getElementById('totalCancelledExpired').textContent = data.stats.totalCancelledExpired || 0;
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading stats:', error);
                        });
            }

            // Load bookings AND stats together
            function loadStationBookings() {
                console.log('[DEBUG] Loading station bookings and stats...');

                // Get filter values
                const statusFilter = document.getElementById('statusFilter').value;
                const fromDate = document.getElementById('fromDate').value;
                const toDate = document.getElementById('toDate').value;
                const searchCustomer = document.getElementById('searchCustomer').value;
                const searchPhone = document.getElementById('searchPhone').value;

                // Build query string
                const params = new URLSearchParams({
                    action: 'getStationBookingsForStaff',
                    statusFilter: statusFilter,
                    fromDate: fromDate,
                    toDate: toDate,
                    searchCustomer: searchCustomer,
                    searchPhone: searchPhone
                });

                // Load stats with same filters
                loadBookingStats();

                // Load bookings table
                fetch('<%= request.getContextPath() %>/BookingController?' + params)
                        .then(response => {
                            console.log('[DEBUG] Response status:', response.status);
                            if (!response.ok) {
                                throw new Error('Failed to fetch. Status: ' + response.status);
                            }
                            return response.json();
                        })
                        .then(data => {
                            console.log('[DEBUG] Data received:', data);

                            const tableBody = document.getElementById('bookingTableBody');
                            tableBody.innerHTML = '';

                            if (data && data.success === false) {
                                tableBody.innerHTML = `
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 40px; color: #ef4444;">
                                    <strong>Error:</strong> \${data.message}
                                </td>
                            </tr>
                        `;
                                return;
                            }

                            if (data && Array.isArray(data) && data.length > 0) {
                                allBookings = data;

                                data.forEach((booking, index) => {
                                    const statusClass =
                                            (booking.status === 'Active' || booking.status === 'Booking') ? 'status-active' :
                                            booking.status === 'Confirmed' ? 'status-confirmed' :
                                            booking.status === 'Expired' ? 'status-expired' :
                                            booking.status === 'System_Cancelled' ? 'status-system-cancelled' :
                                            booking.status === 'Cancelled' ? 'status-cancelled' :
                                            'status-cancelled';

                                    const row = document.createElement('tr');
                                    row.onclick = () => openBookingDetail(index);
                                    row.innerHTML = `
                                <td><strong>\${booking.userFullName || 'N/A'}</strong></td>
                                <td>\${booking.userPhone || 'N/A'}</td>
                                <td>\${booking.connectorType || 'N/A'}</td>
                                <td>\${booking.poleName || 'N/A'}</td>
                                <td>\${new Date(booking.startTime).toLocaleString('vi-VN', {
                                    hour: '2-digit',
                                    minute: '2-digit',
                                    day: '2-digit',
                                    month: '2-digit',
                                    year: 'numeric'
                                })}</td>
                                <td>\${new Date(booking.endTime).toLocaleString('vi-VN', {
                                    hour: '2-digit',
                                    minute: '2-digit',
                                    day: '2-digit',
                                    month: '2-digit',
                                    year: 'numeric'
                                })}</td>
                                <td><span class="status-badge \${statusClass}">\${booking.status}</span></td>
                            `;
                                    tableBody.appendChild(row);
                                });

                            } else {
                                tableBody.innerHTML = `
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 40px;">
                                    <div style="font-size: 16px; color: #6b7280;">
                                        No bookings found.
                                    </div>
                                </td>
                            </tr>
                        `;
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading bookings:', error);
                            const tableBody = document.getElementById('bookingTableBody');
                            tableBody.innerHTML = `
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 40px; color: #ef4444;">
                                <strong>Failed to load bookings:</strong> \${error.message}
                            </td>
                        </tr>
                    `;
                        });
            }

            function clearFilters() {
                document.getElementById('statusFilter').value = 'all';
                document.getElementById('fromDate').value = '';
                document.getElementById('toDate').value = '';
                document.getElementById('searchCustomer').value = '';
                document.getElementById('searchPhone').value = '';
                loadStationBookings();
            }

            function openBookingDetail(index) {
                const booking = allBookings[index];

                document.getElementById('modal-userName').textContent = booking.userFullName || 'N/A';
                document.getElementById('modal-userPhone').textContent = booking.userPhone || 'N/A';
                document.getElementById('modal-userCCCD').textContent = booking.userCCCD || 'N/A';
                document.getElementById('modal-userEmail').textContent = booking.customerEmail || 'N/A';

                document.getElementById('modal-bookingId').textContent = booking.bookingId;
                document.getElementById('modal-startTime').textContent = new Date(booking.startTime).toLocaleString();
                document.getElementById('modal-endTime').textContent = new Date(booking.endTime).toLocaleString();
                document.getElementById('modal-createdAt').textContent = new Date(booking.createdAt).toLocaleString();

                const statusClass =
                        (booking.status === 'Active' || booking.status === 'Booking') ? 'status-active' :
                        booking.status === 'Confirmed' ? 'status-confirmed' :
                        booking.status === 'Expired' ? 'status-expired' :
                        booking.status === 'System_Cancelled' ? 'status-system-cancelled' :
                        booking.status === 'Cancelled' ? 'status-cancelled' :
                        'status-cancelled';
                document.getElementById('modal-status').innerHTML = `<span class="status-badge \${statusClass}">\${booking.status}</span>`;

                document.getElementById('modal-stationName').textContent = booking.stationName || 'N/A';
                document.getElementById('modal-poleName').textContent = booking.poleName || 'N/A';
                document.getElementById('modal-connectorType').textContent = booking.connectorType || 'N/A';
                document.getElementById('modal-maxPower').textContent = (booking.maxPowerKW || 0) + ' kW';
                document.getElementById('modal-bookingFee').textContent = (booking.bookingFee || 0).toLocaleString('vi-VN') + ' VND';

                document.getElementById('bookingModal').classList.add('show');
            }

            function closeModal(event) {
                if (!event || event.target.id === 'bookingModal') {
                    document.getElementById('bookingModal').classList.remove('show');
                }
            }
        </script>
        <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    </body>
</html>
