<%-- 
    Document   : profile-manage-sidebar
    Created on : Oct 9, 2025, 11:33:02 AM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    .logo-img,
    .sticky-logo-img {
        width: 140px;         
        height: auto;       
        display: block;    
        margin: 0 auto 24px;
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
        text-decoration: none;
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

            <a href="${pageContext.request.contextPath}/ViewTransactionController" class="nav-item ${activePage == 'history' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path d="M3 3v5h5M3.05 13a9 9 0 1 0 1.5-5.2l-2 2H3"/>
                </svg>
                Transaction History
            </a>

            <a href="${pageContext.request.contextPath}/ViewBookingHistoryController" class="nav-item ${activePage == 'bookings' ? 'active' : ''}">
                <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                Bookings
            </a>

        </nav>
    </div>
</div>

