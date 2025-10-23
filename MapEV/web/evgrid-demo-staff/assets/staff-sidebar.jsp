<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff-sidebar.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<style>
    .sidebar {
        width: 256px;
        background: white;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        flex-shrink: 0;
    }
    .sidebar-content {
        padding: 24px;
    }
    .logo-img {
        width: 140px; 
        height: auto; 
        display: block; 
        margin: 0 auto 32px;
    }
    .nav-menu {
        display: flex; 
        flex-direction: column; 
        gap: 4px; 
        padding: 0; 
        list-style: none; 
        margin: 0;
    }
    .nav-item a {
        display: flex; 
        align-items: center; 
        gap: 12px;
        padding: 12px; 
        border-radius: 8px;
        background: transparent; 
        color: #374151;
        cursor: pointer; 
        text-decoration: none;
        font-size: 14px; 
        font-weight: 500;
        transition: all 0.2s;
    }
    .nav-item a:hover {
        background: #f3f4f6;
    }
    .nav-item.active a {
        background: #111827;
        color: white;
    }
    .nav-icon {
        width: 20px; 
        height: 20px; 
        flex-shrink: 0;
    }
</style>

<div class="sidebar">
    <div class="sidebar-content">
        <a href="/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">
            <img class="logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid Staff">
        </a>
        
        <ul class="nav-menu">
            <li class="nav-item ${activePage == 'dashboard' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff-dashboard.jsp">
                    <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <rect x="3" y="3" width="7" height="7"/>
                        <rect x="14" y="3" width="7" height="7"/>
                        <rect x="14" y="14" width="7" height="7"/>
                        <rect x="3" y="14" width="7" height="7"/>
                    </svg>
                    Dashboard
                </a>
            </li>
            
            <li class="nav-item ${activePage == 'bookings' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff-booking-management.jsp">
                    <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"/>
                    </svg>
                    Booking Management
                </a>
            </li>
            
            <li class="nav-item ${activePage == 'incidents' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff.jsp">
                    <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/>
                        <line x1="12" y1="9" x2="12" y2="13"/>
                        <line x1="12" y1="17" x2="12.01" y2="17"/>
                    </svg>
                    Report Incident
                </a>
            </li>
            
            <li class="nav-item ${activePage == 'money' ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/CashTopupController">
                    <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                    </svg>
                    Cash topup
                </a>
            </li>
            
            <li class="nav-item">
                <a href="${pageContext.request.contextPath}/MainController?action=logout">
                    <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"/>
                    </svg>
                    Logout
                </a>
            </li>
        </ul>
    </div>
</div>