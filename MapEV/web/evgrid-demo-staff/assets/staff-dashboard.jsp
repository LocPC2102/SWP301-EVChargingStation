<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff-dashboard.jsp -->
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
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background: #f3f4f6;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            .main-content {
                flex: 1;
                overflow-x: hidden;
                padding: 24px;
            }

            .dashboard-container {
                max-width: 1400px;
                margin: 0 auto;
            }

            /* Welcome Section */
            .welcome-section {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                padding: 40px;
                border-radius: 16px;
                margin-bottom: 32px;
                box-shadow: 0 8px 24px rgba(102, 126, 234, 0.3);
            }

            .welcome-title {
                font-size: 32px;
                font-weight: 700;
                margin-bottom: 8px;
            }

            .welcome-subtitle {
                font-size: 18px;
                opacity: 0.9;
            }

            /* Info Cards Grid */
            .info-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 24px;
                margin-bottom: 32px;
            }

            .info-card {
                background: white;
                border-radius: 12px;
                padding: 24px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                border: 1px solid #e5e7eb;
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
            }

            .info-icon.profile {
                background: linear-gradient(135deg, #667eea, #764ba2);
            }

            .info-icon.station {
                background: linear-gradient(135deg, #f093fb, #f5576c);
            }

            .info-icon.status {
                background: linear-gradient(135deg, #4facfe, #00f2fe);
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
                color: #111827;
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
                color: #111827;
                font-size: 14px;
            }

            .status-badge {
                padding: 4px 12px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: 600;
                display: inline-block;
            }

            .status-active {
                background: #D1FAE5;
                color: #065F46;
            }

            .status-inactive {
                background: #FEE2E2;
                color: #991B1B;
            }

            /* Statistics Cards */
            .stats-section {
                background: white;
                padding: 32px;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                margin-bottom: 32px;
            }

            .section-title {
                font-size: 20px;
                font-weight: 600;
                margin-bottom: 24px;
                color: #111827;
            }

            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
            }

            .stat-card {
                background: #f9fafb;
                padding: 20px;
                border-radius: 8px;
                text-align: center;
            }

            .stat-card h4 {
                font-size: 14px;
                color: #6b7280;
                margin-bottom: 8px;
            }

            .stat-card p {
                font-size: 28px;
                font-weight: 700;
                color: #111827;
            }

        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <jsp:include page="staff-sidebar.jsp" />

            <!-- Main Content -->
            <div class="main-content">
                <div class="dashboard-container">
                    <!-- Welcome Section -->
                    <div class="welcome-section">
                        <h1 class="welcome-title">👋 Welcome, <%= user.getFullName() %>!</h1>
                        <p class="welcome-subtitle">Staff Dashboard - EV Charging Station Management</p>
                    </div>

                    <!-- Staff Information Cards -->
                    <div class="info-grid">
                        <!-- Profile Info -->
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

                        <!-- Station Info -->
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

                        <!-- Status Info -->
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

                                    
                </div>
            </div>
        </div>


    </body>
</html>