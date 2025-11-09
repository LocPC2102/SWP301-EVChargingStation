<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="dto.User" %>
<%@ page import="dto.StaffDTO" %>
<%@ page import="dao.StaffDAO" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    
    // Get staff information
    StaffDTO staff = null;
    String staffId = null;
    try {
        StaffDAO staffDAO = new StaffDAO();
        staffId = staffDAO.getStaffIdByUserId(user.getUserId());
        if (staffId != null) {
            staff = staffDAO.getByStaffId(staffId);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    request.setAttribute("activePage", "dashboard");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Staff Dashboard - EVGrid</title>
        <!--<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">-->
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

            .dashboard-container {
                max-width: 1400px;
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

            /* Staff Information Card */
            .staff-info-card {
                background: linear-gradient(135deg, #10b981, #059669);
                padding: 40px;
                border-radius: 20px;
                display: flex;
                align-items: center;
                gap: 32px;
                box-shadow: 0 8px 24px rgba(16, 185, 129, 0.25);
                margin-bottom: 40px;
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            .staff-avatar {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background: rgba(255, 255, 255, 0.2);
                backdrop-filter: blur(10px);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                flex-shrink: 0;
                border: 4px solid rgba(255, 255, 255, 0.3);
            }

            .staff-details {
                flex: 1;
                color: white;
            }

            .staff-name {
                font-size: 32px;
                font-weight: 700;
                margin: 0 0 8px 0;
                color: white;
            }

            .staff-role-id {
                font-size: 16px;
                margin: 0 0 20px 0;
                color: rgba(255, 255, 255, 0.9);
                font-weight: 500;
                display: flex;
                align-items: center;
                gap: 12px;
                flex-wrap: wrap;
            }

            .staff-role-id svg {
                display: inline-block;
                vertical-align: middle;
            }

            .staff-id-badge {
                padding: 6px 14px;
                background: rgba(255, 255, 255, 0.25);
                border: 1px solid rgba(255, 255, 255, 0.4);
                border-radius: 20px;
                font-size: 13px;
                font-weight: 600;
                letter-spacing: 0.3px;
                display: inline-flex;
                align-items: center;
                gap: 6px;
            }

            .staff-meta {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
            }

            .staff-meta-item {
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 14px;
                color: rgba(255, 255, 255, 0.95);
                padding: 10px 16px;
                background: rgba(255, 255, 255, 0.15);
                backdrop-filter: blur(10px);
                border-radius: 8px;
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            .staff-meta-item svg {
                flex-shrink: 0;
                opacity: 0.9;
            }

            /* Status Badge */
            .status-badge {
                padding: 6px 14px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                display: inline-block;
                text-transform: uppercase;
                letter-spacing: 0.3px;
            }

            .status-active {
                background: rgba(255, 255, 255, 0.25);
                color: white;
                border: 1px solid rgba(255, 255, 255, 0.4);
            }

            .status-inactive {
                background: rgba(239, 68, 68, 0.2);
                color: white;
                border: 1px solid rgba(239, 68, 68, 0.4);
            }

            /* Section Header */
            .section-header {
                margin: 40px 0 20px 0;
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

            /* Stats Grid */
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 20px;
                margin-bottom: 32px;
            }

            .stat-card {
                background: white;
                padding: 24px;
                border-radius: 16px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
                border: 1px solid #e5e7eb;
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
                width: 100%;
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

            /* Responsive */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
            }

            @media (max-width: 768px) {
                .page-title-main {
                    font-size: 24px;
                }

                .staff-info-card {
                    flex-direction: column;
                    align-items: center;
                    text-align: center;
                    padding: 32px 24px;
                }

                .staff-role-id {
                    justify-content: center;
                }

                .staff-meta {
                    grid-template-columns: 1fr;
                }

                .staff-meta-item {
                    justify-content: center;
                }

                .stats-grid {
                    grid-template-columns: 1fr;
                }

                .stat-info p {
                    font-size: 24px;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Mobile Header -->
            <div class="staff-mobile-header hide-on-pc">
                <button type="button" id="staff-sidebar-toggle" class="staff-hamburger-btn" title="Open Menu">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>
            </div>

            <!-- Sidebar -->
            <jsp:include page="staff-sidebar.jsp" />
            <div id="sidebar-backdrop" class="sidebar-backdrop hide-on-pc"></div>

            <!-- Main Content -->
            <div class="main-content">
                <div class="dashboard-container">
                    <!-- Page Header -->
                    <div class="page-header-top">
                        <div class="page-header-left">
                            <p class="page-breadcrumb">Staff / Dashboard</p>
                            <h1 class="page-title-main">Dashboard</h1>
                        </div>
                    </div>

                    <div class="page-separator"></div>

                    <!-- Staff Information Card -->
                    <div class="staff-info-card">
                        <div class="staff-avatar">
                            <svg width="64" height="64" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                            </svg>
                        </div>
                        <div class="staff-details">
                            <h2 class="staff-name"><%= user.getFullName() %></h2>
                            <div class="staff-role-id">
                                <span>
                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                                    </svg>
                                    Staff Member
                                </span>
                                <span class="staff-id-badge">
                                    <svg width="14" height="14" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H5a2 2 0 00-2 2v9a2 2 0 002 2h14a2 2 0 002-2V8a2 2 0 00-2-2h-5m-4 0V5a2 2 0 114 0v1m-4 0a2 2 0 104 0m-5 8a2 2 0 100-4 2 2 0 000 4zm0 0c1.306 0 2.417.835 2.83 2M9 14a3.001 3.001 0 00-2.83 2M15 11h3m-3 4h2"/>
                                    </svg>
                                    ID: <%= staffId != null ? staffId : "N/A" %>
                                </span>
                            </div>
                            <div class="staff-meta">
                                <div class="staff-meta-item">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                                    </svg>
                                    <%= user.getEmail() != null ? user.getEmail() : "N/A" %>
                                </div>
                                <div class="staff-meta-item">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"/>
                                    </svg>
                                    <%= user.getPhoneNumber() != null ? user.getPhoneNumber() : "N/A" %>
                                </div>
                                <div class="staff-meta-item">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                                    </svg>
                                    <%= staff != null && staff.getStationName() != null ? staff.getStationName() : "Not Assigned" %>
                                </div>
                                <div class="staff-meta-item">
                                    <% if (staff != null && staff.getStatus() != null) { %>
                                    <span class="status-badge <%= staff.getStatus().equals("Active") ? "status-active" : "status-inactive" %>">
                                        <%= staff.getStatus() %>
                                    </span>
                                    <% } else { %>
                                    <span class="status-badge status-inactive">Unknown</span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Station Statistics -->
                    <div class="section-header">
                        <h2 class="section-title">
                            <svg width="20" height="20" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
                            </svg>
                            Station Overview
                        </h2>
                    </div>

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
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Total Revenue</h3>
                                    <p id="totalRevenue">0 VND</p>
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
                                    <h3>Total Energy</h3>
                                    <p id="totalEnergy">0 kWh</p>
                                </div>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 3v2m6-2v2M9 19v2m6-2v2M5 9H3m2 6H3m18-6h-2m2 6h-2M7 19h10a2 2 0 002-2V7a2 2 0 00-2-2H7a2 2 0 00-2 2v10a2 2 0 002 2zM9 9h6v6H9V9z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>Currently Charging</h3>
                                    <p id="activeConnectors">0</p>
                                </div>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-header">
                                <div class="stat-icon">
                                    <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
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
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z"/>
                                    </svg>
                                </div>
                                <div class="stat-info">
                                    <h3>My Total Cash Top-Up</h3>
                                    <p id="myTotalCashTopUp">0 VND</p>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <script>
            // ✅ Load ALL TIME stats
            function loadDashboardStats() {
                console.log('[DEBUG] Loading dashboard stats...');

                // 1. Load Charging History stats
                const chargingParams = new URLSearchParams({
                    action: 'getStationChargingHistory',
                    statusFilter: 'all',
                    fromDate: '',
                    toDate: '',
                    searchDriver: '',
                    searchVehicle: ''
                });

                fetch('<%= request.getContextPath()%>/StaffChargingHistoryController?' + chargingParams)
                        .then(response => {
                            if (!response.ok) {
                                throw new Error('Failed to fetch. Status: ' + response.status);
                            }
                            return response.json();
                        })
                        .then(data => {
                            console.log('[DEBUG] Charging sessions data:', data);

                            if (data.success === false) {
                                console.error('[ERROR]', data.message);
                                document.getElementById('totalSessions').textContent = '0';
                                document.getElementById('totalRevenue').textContent = '0 VND';
                                document.getElementById('totalEnergy').textContent = '0 kWh';
                                return;
                            }

                            if (data.sessions && data.sessions.length > 0) {
                                let totalSessions = data.sessions.length;
                                let totalRevenue = 0;
                                let totalEnergy = 0;

                                data.sessions.forEach(session => {
                                    if (session.status === 'Completed') {
                                        totalRevenue += session.totalCost || 0;
                                        totalEnergy += session.energyDeliveredKWH || 0;
                                    }
                                });

                                document.getElementById('totalSessions').textContent = totalSessions;
                                document.getElementById('totalRevenue').textContent = formatCurrency(Math.round(totalRevenue)) + ' VND';
                                document.getElementById('totalEnergy').textContent = totalEnergy.toFixed(2) + ' kWh';
                            } else {
                                document.getElementById('totalSessions').textContent = '0';
                                document.getElementById('totalRevenue').textContent = '0 VND';
                                document.getElementById('totalEnergy').textContent = '0 kWh';
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading charging stats:', error);
                            document.getElementById('totalSessions').textContent = '0';
                            document.getElementById('totalRevenue').textContent = '0 VND';
                            document.getElementById('totalEnergy').textContent = '0 kWh';
                        });

                // 2. Load Booking stats
                const bookingParams = new URLSearchParams({
                    action: 'getStationBookingsForStaff',
                    statusFilter: 'all',
                    fromDate: '',
                    toDate: '',
                    searchCustomer: '',
                    searchPhone: ''
                });

                fetch('<%= request.getContextPath()%>/BookingController?' + bookingParams)
                        .then(response => {
                            if (!response.ok)
                                throw new Error('Failed to fetch. Status: ' + response.status);
                            return response.json();
                        })
                        .then(data => {
                            console.log('[DEBUG] Bookings data:', data);

                            if (data && data.success === false) {
                                console.warn('[WARN] Booking data failed:', data.message);
                                document.getElementById('totalBookings').textContent = '0';
                                return;
                            }

                            if (data && Array.isArray(data) && data.length > 0) {
                                document.getElementById('totalBookings').textContent = data.length;
                            } else {
                                document.getElementById('totalBookings').textContent = '0';
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading booking stats:', error);
                            document.getElementById('totalBookings').textContent = '0';
                        });

                // 3. Load Connector stats - ✅ FIXED: Gọi API giống pole-connector-management.jsp
                fetch('<%= request.getContextPath()%>/PoleConnectorController?action=getConnectorStats')
                        .then(response => response.json())
                        .then(data => {
                            console.log('[DEBUG] Connector stats:', data);
                            if (data.success && data.stats) {
                                document.getElementById('activeConnectors').textContent = data.stats.chargingCount || 0;
                            } else {
                                document.getElementById('activeConnectors').textContent = '0';
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading connector stats:', error);
                            document.getElementById('activeConnectors').textContent = '0';
                        });

                // 4. Load Cash Top-up stats
                fetch('<%= request.getContextPath()%>/CashTopupController?action=getMyTotalTopup')
                        .then(response => response.json())
                        .then(data => {
                            console.log('[DEBUG] Cash topup stats:', data);
                            if (data.success && data.totalAmount !== undefined) {
                                document.getElementById('myTotalCashTopUp').textContent =
                                        formatCurrency(Math.round(data.totalAmount)) + ' VND';
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Loading cash topup stats:', error);
                            document.getElementById('myTotalCashTopUp').textContent = '0 VND';
                        });
            }

            function formatCurrency(amount) {
                return new Intl.NumberFormat('vi-VN').format(Math.round(amount));
            }

            // Load stats on page load
            document.addEventListener('DOMContentLoaded', function () {
                loadDashboardStats();
            });
        </script>
        <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    </body>
</html>