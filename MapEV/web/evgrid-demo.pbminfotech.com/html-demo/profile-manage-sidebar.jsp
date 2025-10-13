<%-- 
    Document   : profile-manage-sidebar
    Created on : Oct 9, 2025, 11:33:02 AM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/fe.css">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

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
        </nav>
    </div>
</div>
