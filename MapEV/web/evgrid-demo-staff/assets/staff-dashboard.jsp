<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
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
    try {
        StaffDAO staffDAO = new StaffDAO();
        String staffId = staffDAO.getStaffIdByUserId(user.getUserId());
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
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
        
        /* Page Header Breadcrumb */
        .page-header-top {
            background: transparent;
            padding: 0;
            margin-bottom: 20px; /* THAY ĐỔI: Tăng từ 16px lên 20px */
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
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 24px;
            margin-bottom: 32px;
        }
        
        .info-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border: 1px solid #e5e7eb;
            transition: all 0.3s ease;
        }
        
        .info-card:hover {
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
            transform: translateY(-2px);
        }
        
        .info-card-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 16px;
        }
        
        .info-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            background: linear-gradient(135deg, #10b981, #059669);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
        }
        
        .info-icon.station {
            background: linear-gradient(135deg, #059669, #047857);
        }
        
        .info-icon.status {
            background: linear-gradient(135deg, #34d399, #10b981);
        }
        
        .info-card-title {
            font-size: 14px;
            font-weight: 600;
            color: #6b7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .info-card-value {
            font-size: 24px;
            font-weight: 700;
            color: #1f2937;
            margin-top: 8px;
        }
        
        .info-detail {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f3f4f6;
        }
        
        .info-detail:last-child {
            border-bottom: none;
        }
        
        .info-label {
            font-weight: 500;
            color: #6b7280;
            font-size: 14px;
        }
        
        .info-value {
            font-weight: 600;
            color: #1f2937;
            font-size: 14px;
        }
        
        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }
        
        .status-active {
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #065f46;
        }
        
        .status-inactive {
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            color: #991b1b;
        }
        
        .stats-section {
            background: white;
            padding: 32px;
            border-radius: 16px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            border: 1px solid #e5e7eb;
            margin-bottom: 32px;
        }
        
        .section-title {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 24px;
            color: #1f2937;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
        }
        
        .stat-card {
            background: #f9fafb;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            border: 1px solid #e5e7eb;
            transition: all 0.3s ease;
        }
        
        .stat-card:hover {
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            transform: translateY(-2px);
        }
        
        .stat-card h4 {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 8px;
            font-weight: 500;
        }
        
        .stat-card p {
            font-size: 28px;
            font-weight: 700;
            color: #1f2937;
        }
        
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 16px;
        }
        
        .action-button {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 20px;
            background: white;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            text-decoration: none;
            color: #374151;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .action-button:hover {
            border-color: #10b981;
            background: #ecfdf5;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
        }
        
        .action-icon {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            flex-shrink: 0;
        }
        
        .action-icon.booking {
            background: linear-gradient(135deg, #10b981, #059669);
        }
        
        .action-icon.incident {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }
        
        .action-icon.money {
            background: linear-gradient(135deg, #10b981, #059669);
        }
        
        .action-content {
            flex: 1;
        }
        
        .action-title {
            font-size: 16px;
            margin-bottom: 4px;
            color: #1f2937;
        }
        
        .action-desc {
            font-size: 13px;
            color: #6b7280;
            font-weight: 400;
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
            .info-grid,
            .stats-grid {
                grid-template-columns: 1fr;
            }
            .quick-actions {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="app-container">
        <jsp:include page="staff-sidebar.jsp" />
        
        <div class="main-content">
            <div class="dashboard-container">
                <div class="page-header-top">
                    <div class="page-header-left">
                        <p class="page-breadcrumb">Staff / Dashboard</p>
                        <h1 class="page-title-main">Dashboard</h1>
                    </div>
                </div>
                
                <div class="page-separator"></div>

                <div class="info-grid">
                    <div class="info-card">
                        <div class="info-card-header">
                            <div class="info-icon profile">
                                <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                                </svg>
                            </div>
                            <h3 class="info-card-title">Profile Information</h3>
                        </div>
                        <div class="info-card-value"><%= user.getFullName() %></div>
                        <div style="margin-top: 16px;">
                            <div class="info-detail">
                                <span class="info-label">Email</span>
                                <span class="info-value"><%= user.getEmail() != null ? user.getEmail() : "N/A" %></span>
                            </div>
                            <div class="info-detail">
                                <span class="info-label">Phone</span>
                                <span class="info-value"><%= user.getPhoneNumber() != null ? user.getPhoneNumber() : "N/A" %></span>
                            </div>
                            <div class="info-detail">
                                <span class="info-label">Role</span>
                                <span class="info-value">Staff Member</span>
                            </div>
                        </div>
                    </div>

                    <div class="info-card">
                        <div class="info-card-header">
                            <div class="info-icon station">
                                <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                                </svg>
                            </div>
                            <h3 class="info-card-title">Assigned Station</h3>
                        </div>
                        <div class="info-card-value">
                            <%= staff != null && staff.getStationName() != null ? staff.getStationName() : "Not Assigned" %>
                        </div>
                        <div style="margin-top: 16px;">
                            <div class="info-detail">
                                <span class="info-label">Station ID</span>
                                <span class="info-value">
                                    <%= staff != null && staff.getStationId() != null ? staff.getStationId().substring(0, 8) + "..." : "N/A" %>
                                </span>
                            </div>
                            <div class="info-detail">
                                <span class="info-label">Cash Handled Today</span>
                                <span class="info-value">
                                    <%= staff != null && staff.getCashHandledToday() != null ? 
                                    String.format("%,.0f VND", staff.getCashHandledToday()) : "0 VND" %>
                                </span>
                            </div>
                        </div>
                    </div>

                    <div class="info-card">
                        <div class="info-card-header">
                            <div class="info-icon status">
                                <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                </svg>
                            </div>
                            <h3 class="info-card-title">Work Status</h3>
                        </div>
                        <div class="info-card-value">
                            <% if (staff != null && staff.getStatus() != null) { %>
                            <span class="status-badge <%= staff.getStatus().equals("Active") ? "status-active" : "status-inactive" %>">
                                <%= staff.getStatus() %>
                            </span>
                            <% } else { %>
                            <span class="status-badge status-inactive">Unknown</span>
                            <% } %>
                        </div>
                        <div style="margin-top: 16px;">
                            <div class="info-detail">
                                <span class="info-label">Staff ID</span>
                                <span class="info-value">
                                    <%= staff != null && staff.getStaffId() != null ? staff.getStaffId().substring(0, 8) + "..." : "N/A" %>
                                </span>
                            </div>
                            <div class="info-detail">
                                <span class="info-label">Notes</span>
                                <span class="info-value">
                                    <%= staff != null && staff.getNotes() != null && !staff.getNotes().isEmpty() ? 
                                    (staff.getNotes().length() > 20 ? staff.getNotes().substring(0, 20) + "..." : staff.getNotes()) : "No notes" %>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                </div> </div> </div> <script>
        // Placeholder IDs used in the original script, assuming they exist elsewhere
        // or need to be added if these stats are desired on the dashboard itself.
        // For now, these lines will cause errors if elements with these IDs don't exist.
        /* function loadDashboardStats() {
            // Initialize all counters - Assuming these IDs exist in the HTML
            // document.getElementById('totalBookings').textContent = '0'; 
            // document.getElementById('activeBookings').textContent = '0';
            // document.getElementById('completedToday').textContent = '0';
            // document.getElementById('cashTopups').textContent = '0'; 
            // document.getElementById('headerActiveBookings').textContent = '0'; 
            // document.getElementById('headerActiveChargers').textContent = '0'; 

            // Fetch booking statistics
            fetch('<%= request.getContextPath() %>/BookingController?action=getStationBookingsForStaff')
                .then(response => {
                    if (!response.ok) throw new Error('Network response was not ok');
                    return response.json();
                })
                .then(data => {
                    if (data && Array.isArray(data)) {
                        let activeCount = 0;
                        let completedCount = 0;
                        
                        data.forEach(booking => {
                            if (booking.status === 'Active' || booking.status === 'Booking') {
                                activeCount++;
                            }
                            if (booking.status === 'Completed') {
                                // Consider checking if completion date is today
                                completedCount++;
                            }
                        });
                        
                        // Update relevant elements if they exist
                        // if(document.getElementById('totalBookings')) document.getElementById('totalBookings').textContent = data.length;
                        // if(document.getElementById('activeBookings')) document.getElementById('activeBookings').textContent = activeCount;
                        // if(document.getElementById('completedToday')) document.getElementById('completedToday').textContent = completedCount;
                        // if(document.getElementById('headerActiveBookings')) document.getElementById('headerActiveBookings').textContent = activeCount;
                    }
                })
                .catch(error => {
                    console.error('Could not load booking statistics:', error);
                });
            
            // Simulate charger stats 
            // setTimeout(() => {
            //     if(document.getElementById('headerActiveChargers')) document.getElementById('headerActiveChargers').textContent = Math.floor(Math.random() * 5 + 3); 
            // }, 500);

             // Add fetch logic for cash topups if needed
             // fetch('.../CashTopupController?action=getTodayStats') ...
        }

        document.addEventListener('DOMContentLoaded', function() {
            // loadDashboardStats(); 
            // setInterval(loadDashboardStats, 30000); // Auto-refresh
        });
        */
    </script>
</body>
</html>