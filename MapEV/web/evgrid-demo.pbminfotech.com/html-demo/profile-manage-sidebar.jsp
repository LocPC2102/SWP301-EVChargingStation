<%-- 
    Document   : profile-manage-sidebar
    Created on : Oct 9, 2025, 11:33:02 AM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* Sidebar Styles */
    .sidebar {
        width: 256px;
        background: white;
        border-right: 1px solid #e5e7eb;
        display: flex;
        flex-direction: column;
        position: fixed;
        left: 0;
        top: 0;
        height: 100vh;
        z-index: 1000;
    }

    .sidebar-content {
        flex: 1;
        padding: 24px 16px;
        overflow-y: auto;
        display: flex;
        flex-direction: column;
    }

    .sidebar-content .sticky-logo-img {
        width: 140px;
        height: auto;
        margin-bottom: 32px;
        display: block;
    }

    .nav-menu {
        display: flex;
        flex-direction: column;
        gap: 6px;
        margin-bottom: 24px;
    }

    .nav-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px 16px;
        border-radius: 10px;
        color: #374151;
        text-decoration: none;
        font-size: 15px;
        font-weight: 500;
        transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        cursor: pointer;
    }

    .nav-item:hover {
        background-color: #f3f4f6;
        color: #1f2937;
        transform: translateX(4px);
    }

    .nav-item.active {
        background: linear-gradient(135deg, #ecfdf5, #d1fae5);
        color: #059669;
        font-weight: 600;
        box-shadow: 0 2px 8px rgba(16, 185, 129, 0.15);
    }

    .nav-icon {
        width: 20px;
        height: 20px;
        stroke-width: 2;
        flex-shrink: 0;
        color: #10b981;
        stroke: #10b981;
    }

    .nav-item.active .nav-icon {
        color: #059669;
        stroke: #059669;
    }

    /* Upgrade Section */
    .upgrade-section {
        margin-top: auto;
        width: 100%;
        background: linear-gradient(135deg, #d1fae5, #a7f3d0);
        border: 2px solid #10b981;
        border-radius: 16px;
        padding: 16px;
        display: flex;
        flex-direction: row;
        align-items: center;
        gap: 12px;
        text-decoration: none;
        transition: all 0.3s ease;
        position: relative;
    }

    .upgrade-section:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
    }

    .upgrade-car-image {
        width: 70px;
        height: 70px;
        object-fit: cover;
        border-radius: 12px;
        flex-shrink: 0;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    }

    .upgrade-content {
        flex: 1;
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .upgrade-title {
        color: #000000;
        font-size: 16px;
        font-weight: 600;
        line-height: 1.3;
    }

    .upgrade-button {
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        padding: 8px 16px;
        border-radius: 8px;
        font-weight: 600;
        font-size: 13px;
        border: none;
        cursor: pointer;
        transition: all 0.3s ease;
        width: 100%;
        box-shadow: 0 2px 6px rgba(16, 185, 129, 0.3);
    }

    .upgrade-button:hover {
        background: linear-gradient(135deg, #059669, #047857);
        box-shadow: 0 4px 10px rgba(16, 185, 129, 0.4);
    }

    /* Responsive */
    @media (max-width: 1024px) {
        .sidebar {
            transform: translateX(-100%);
            transition: transform 0.3s ease;
        }

        .sidebar.active {
            transform: translateX(0);
        }
    }
</style>

<div class="sidebar">
    <div class="sidebar-content">
        <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">
            <img class="sticky-logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid">
        </a>
        <nav class="nav-menu">
            <a href="${pageContext.request.contextPath}/ViewChargingController" class="nav-item ${activePage == 'charging' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                    <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                </svg>
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/ViewProfileController" class="nav-item ${activePage == 'profile' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
                Profile
            </a>    

            <a href="${pageContext.request.contextPath}/TransactionController?action=view" class="nav-item ${activePage == 'history' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path d="M3 3v5h5M3.05 13a9 9 0 1 0 1.5-5.2l-2 2H3"/>
                </svg>
                Transaction History
            </a>

            <a href="${pageContext.request.contextPath}/ChargingSessionController?action=history" class="nav-item ${activePage == 'sessions' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                Session History
            </a>
                
            <a href="${pageContext.request.contextPath}/ViewBookingHistoryController" class="nav-item ${activePage == 'bookings' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                Bookings
            </a>
        </nav>

        <a href="${pageContext.request.contextPath}/ViewSubscriptionPlans" class="upgrade-section">
            <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/car.png" alt="Electric Car" class="upgrade-car-image">
            <div class="upgrade-content">
                <button class="upgrade-button">Upgrade your plan</button>
            </div>
        </a>
    </div>
</div>
