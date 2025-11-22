<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    
    // Get staff status from session
    String staffStatus = (String) session.getAttribute("staffStatus");
    boolean isInactive = "Inactive".equalsIgnoreCase(staffStatus);
    
    request.setAttribute("activePage", "money");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cash Topup - Staff Dashboard</title>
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
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            .main-content {
                flex: 1;
                margin-left: 256px;
                overflow-x: hidden;
            }

            .money-container {
                padding: 24px;
                max-width: 1400px;
                margin: 0 auto;
            }

            /* Page Header Breadcrumb */
            .page-header-top {
                background: transparent;
                padding: 0;
                margin-bottom: 16px; /* Giảm margin-bottom để nhất quán */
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

            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 20px;
                margin-bottom: 30px;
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

            .topup-section {
                background: white;
                padding: 32px;
                border-radius: 16px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                border: 1px solid #e5e7eb;
                margin-bottom: 30px;
            }

            .section-title {
                font-size: 20px;
                font-weight: 600;
                margin-bottom: 24px;
                color: #1f2937;
            }

            .form-grid {
                display: grid;
                gap: 20px;
                margin-bottom: 20px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }

            .form-label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
            }

            .form-input {
                padding: 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                font-family: 'Poppins', sans-serif;
                transition: all 0.3s ease;
            }

            .form-input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            textarea.form-input {
                resize: vertical;
                min-height: 80px;
            }

            .btn {
                padding: 12px 24px;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                border: none;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                font-family: 'Poppins', sans-serif;
            }

            .btn-primary {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }

            .btn-primary:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.35);
                transform: translateY(-2px);
            }

            .btn-secondary {
                background: #f3f4f6;
                color: #374151;
                border: 1px solid #d1d5db;
            }

            .btn-secondary:hover {
                background: #e5e7eb;
                color: #1f2937;
            }

            .form-actions {
                display: flex;
                gap: 12px;
                margin-top: 20px;
            }

            .user-info-card {
                background: #f9fafb;
                padding: 24px;
                border-radius: 12px;
                margin: 20px 0;
                border: 1px solid #e5e7eb;
            }

            .user-info-card h3 {
                margin-bottom: 16px;
                font-size: 16px;
                font-weight: 600;
                color: #1f2937;
            }

            .user-info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
            }

            .info-item {
                display: flex;
                flex-direction: column;
                gap: 6px;
            }

            .info-label {
                font-size: 12px;
                color: #6b7280;
                font-weight: 500;
            }

            .info-value {
                font-size: 14px;
                font-weight: 600;
                color: #1f2937;
            }

            .status-badge {
                display: inline-block;
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                letter-spacing: 0.3px;
            }

            .status-active {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
            }

            .status-pending {
                background: linear-gradient(135deg, #fef3c7, #fde68a);
                color: #92400e;
            }

            .status-inactive {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
            }

            .history-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            .history-table th {
                background: #f9fafb;
                padding: 12px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: #6b7280;
                border-bottom: 1px solid #e5e7eb;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .history-table td {
                padding: 12px;
                font-size: 14px;
                border-bottom: 1px solid #e5e7eb;
            }

            .history-table tbody tr {
                transition: all 0.2s ease;
            }

            .history-table tbody tr:hover {
                background: #ecfdf5;
            }

            .alert {
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 14px;
                border-left: 4px solid;
            }

            .alert-success {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
                border-color: #10b981;
            }

            .alert-error {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
                border-color: #ef4444;
            }

            .alert-warning {
                background: linear-gradient(135deg, #fef3c7, #fde68a);
                color: #92400e;
                border-color: #f59e0b;
            }

            .alert-info {
                background: linear-gradient(135deg, #dbeafe, #bfdbfe);
                color: #1e40af;
                border-color: #3b82f6;
            }

            .pending-notice {
                background: #fffbeb;
                border: 2px solid #f59e0b;
                border-radius: 12px;
                padding: 20px;
                margin: 20px 0;
                display: flex;
                align-items: center;
                gap: 16px;
            }

            .pending-notice svg {
                flex-shrink: 0;
                color: #f59e0b;
            }

            .pending-notice-text {
                flex: 1;
            }

            .pending-notice-title {
                font-weight: 600;
                color: #92400e;
                margin-bottom: 6px;
                font-size: 16px;
            }

            .pending-notice-desc {
                font-size: 14px;
                color: #92400e;
                line-height: 1.6;
            }

            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
            }

            @media (max-width: 768px) {
                .money-container {
                    padding: 16px;
                }
                .stats-grid {
                    grid-template-columns: 1fr;
                }
                .user-info-grid {
                    grid-template-columns: 1fr;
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
                font-family: 'Poppins', sans-serif;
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

            .refresh-btn {
                padding: 10px 20px;
                background: linear-gradient(135deg, #ecfdf5, #d1fae5);
                color: #065f46;
                border: 1px solid #a7f3d0;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s
                    ease;
                display: flex
                    ;
                align-items: center;
                gap: 8px;
                font-size: 14px;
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
            <jsp:include page="staff-sidebar.jsp" />
            <div id="sidebar-backdrop" class="sidebar-backdrop hide-on-pc"></div>
            <div class="main-content">
                <div class="money-container">
                    <div class="page-header-top">
                        <div class="page-header-left">
                            <p class="page-breadcrumb">Staff / Cash Topup</p>
                            <h1 class="page-title-main">Cash Topup Management</h1>
                        </div>
                    </div>

                    <div class="page-separator"></div>

                    <%-- Show warning if staff is inactive --%>
                    <% if (isInactive) { %>
                        <div class="alert alert-warning">
                            <strong>Account Inactive</strong><br>
                            Your staff account is currently inactive. You cannot perform cash top-up operations.
                        </div>
                    <% } %>

                    <c:if test="${not empty sessionScope.successMessage}">
                        <div class="alert alert-success">${sessionScope.successMessage}</div>
                        <c:remove var="successMessage" scope="session"/>
                    </c:if>

                    <c:if test="${not empty sessionScope.errorMessage}">
                        <div class="alert alert-error">${sessionScope.errorMessage}</div>
                        <c:remove var="errorMessage" scope="session"/>
                    </c:if>

                    <c:if test="${not empty sessionScope.warningMessage}">
                        <div class="alert alert-warning">${sessionScope.warningMessage}</div>
                        <c:remove var="warningMessage" scope="session"/>
                    </c:if>


                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon">
                                <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
                                </svg>
                            </div>
                            <div class="stat-info">
                                <h3>Number of Top-ups Today</h3>
                                <p>${todayTopupCount != null ? todayTopupCount : 0}</p>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon">
                                <svg width="28" height="28" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                </svg>
                            </div>
                            <div class="stat-info">
                                <h3>Today's Total Top-ups</h3>
                                <p>
                                    <fmt:formatNumber value="${todayTotalAmount != null ? todayTotalAmount : 0}" 
                                                      pattern="#,##0" /> VND
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="topup-section">
                        <h2 class="section-title">Cash Top-up</h2>

                        <form action="${pageContext.request.contextPath}/CashTopupController" method="POST">
                            <input type="hidden" name="action" value="findUser">

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">CCCD Number<span style="color: red;">*</span></label>
                                    <div style="display: flex; gap: 12px;">
                                        <input type="text" name="cccd" class="form-input" 
                                               placeholder="Enter CCCD number" 
                                               <%= isInactive ? "disabled" : "required" %>
                                               value="${sessionScope.foundUser != null ? sessionScope.foundUser.cccd : ''}">
                                        <button type="submit" class="btn btn-secondary" 
                                                <%= isInactive ? "disabled style='opacity: 0.5; cursor: not-allowed;'" : "" %>
                                                <%= isInactive ? "onclick='event.preventDefault(); alert(\"Your account is inactive. You cannot search for users.\"); return false;'" : "" %>>
                                            Search
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </form>

                        <c:if test="${not empty sessionScope.foundUser}">
                            <div class="user-info-card">
                                <h3 style="margin-bottom: 16px; font-size: 16px; font-weight: 600;">User Details</h3>
                                <div class="user-info-grid">
                                    <div class="info-item">
                                        <span class="info-label">Full Name</span>
                                        <span class="info-value">${sessionScope.foundUser.fullName}</span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Email</span>
                                        <span class="info-value">${sessionScope.foundUser.email}</span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Phone Number</span>
                                        <span class="info-value">${sessionScope.foundUser.phoneNumber}</span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Current Balance</span>
                                        <span class="info-value" style="color: #10B981;">
                                            <fmt:formatNumber value="${sessionScope.foundUser.walletBalance}" pattern="#,##0" /> VND
                                        </span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Account Status</span>
                                        <span class="info-value">
                                            <c:choose>
                                                <c:when test="${fn:toLowerCase(sessionScope.foundUser.status) == 'active'}">
                                                    <span class="status-badge status-active">Active</span>
                                                </c:when>
                                                <c:when test="${fn:toLowerCase(sessionScope.foundUser.status) == 'pending'}">
                                                    <span class="status-badge status-pending">Pending</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge status-inactive">${sessionScope.foundUser.status}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <c:choose>
                                <c:when test="${fn:toLowerCase(sessionScope.foundUser.status) == 'pending'}">
                                    <div class="pending-notice">
                                        <svg width="24" height="24" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/>
                                        </svg>
                                        <div class="pending-notice-text">
                                            <div class="pending-notice-title">The account is currently in a Pending status</div>
                                            <div class="pending-notice-desc">
                                                You cannot top up an account with a "Pending" status. 
                                                Please contact the administrator to activate your account.
                                            </div>
                                        </div>
                                    </div>
                                </c:when>
                                <c:when test="${fn:toLowerCase(sessionScope.foundUser.status) != 'active'}">
                                    <div class="alert alert-error">
                                        <strong>Inactive Account</strong><br>
                                        You cannot top up an account with an "${sessionScope.foundUser.status}" status .
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <form action="${pageContext.request.contextPath}/CashTopupController" method="POST" id="topupForm"
                                          onsubmit="return confirm('Confirm top-up for ${sessionScope.foundUser.fullName}?');">
                                        <input type="hidden" name="action" value="processTopup">
                                        <input type="hidden" name="userId" value="${sessionScope.foundUser.userId}">

                                        <div class="form-grid">
                                            <div class="form-group">
                                                <label class="form-label">Top-up Amount (VND) <span style="color: red;">*</span></label>
                                                <input type="text" name="amount" id="topupAmount" class="form-input" 
                                                       placeholder="Enter Amount" min="10000" step="1000" required>
                                            </div>

                                            <div class="form-group">
                                                <label class="form-label">Ghi chú</label>
                                                <textarea name="note" class="form-input" rows="3" 
                                                          placeholder="Additional Note (optional)"></textarea>
                                            </div>
                                        </div>

                                        <div style="display: flex; gap: 12px; margin-top: 20px;">
                                            <button type="submit" class="btn btn-primary"> Confirm Top-up</button>
                                            <a href="${pageContext.request.contextPath}/CashTopupController" class="btn btn-secondary">Hủy</a>
                                        </div>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </c:if>
                    </div>
                    <!-- Filter Section -->
                    <div class="filter-section">
                        <form id="filterForm">
                            <div class="filter-grid">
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
                                    <label>CCCD Number</label>
                                    <input type="text" id="searchCCCD" name="searchCCCD" placeholder="Search by CCCD...">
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
                    <div class="topup-section">
                        <div class="section-header" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                            <h2 class="section-title" style="margin: 0;">
                                <svg width="20" height="20" fill="none" stroke="currentColor" viewBox="0 0 24 24" style="display: inline-block; vertical-align: middle; margin-right: 8px;">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                </svg>
                                Top-up History
                            </h2>
                            <button class="refresh-btn" onclick="loadTopupHistory()">
                                <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                </svg>
                                Refresh
                            </button>
                        </div>

                        <c:choose>
                            <c:when test="${empty topupHistory}">
                                <div id="historyTableContainer">
                                    <p style="text-align: center; color: #6B7280; padding: 40px;">
                                        No top-up transactions found
                                    </p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div id="historyTableContainer">
                                    <table class="history-table">
                                        <thead>
                                            <tr>
                                                <th>Time</th>
                                                <th>Full Name</th>
                                                <th>CCCD Number</th>
                                                <th>Amount</th>
                                                <th>Balance Before</th>
                                                <th>Balance After</th>
                                            </tr>
                                        <thead>
                                        <tbody>
                                            <c:forEach items="${topupHistory}" var="record">
                                                <tr>
                                                    <td>
                                                        <fmt:formatDate value="${record.createdAt}" pattern="HH:mm:ss dd/MM/yyyy"/>
                                                    </td>
                                                    <td>${record.userFullName}</td>
                                                    <td>${record.userCCCD}</td>
                                                    <td style="color: #10B981; font-weight: 600;">
                                                        +<fmt:formatNumber value="${record.amount}" pattern="#,##0"/> VND
                                                    </td>
                                                    <td><fmt:formatNumber value="${record.balanceBefore}" pattern="#,##0"/> VND</td>
                                                    <td style="font-weight: 600;">
                                                        <fmt:formatNumber value="${record.balanceAfter}" pattern="#,##0"/> VND
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>    
                                    </table>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
            <script>
                // Load history on page load and filter form submit
                document.addEventListener('DOMContentLoaded', function () {
                    const filterForm = document.getElementById('filterForm');
                    if (filterForm) {
                        filterForm.addEventListener('submit', function (e) {
                            e.preventDefault();
                            loadTopupHistory();
                        });
                    }
                });

                function loadTopupHistory() {
                    console.log('[DEBUG] Loading filtered topup history...');

                    const fromDate = document.getElementById('fromDate').value;
                    const toDate = document.getElementById('toDate').value;
                    const searchCustomer = document.getElementById('searchCustomer').value;
                    const searchCCCD = document.getElementById('searchCCCD').value;

                    const params = new URLSearchParams({
                        action: 'getFilteredHistory',
                        fromDate: fromDate,
                        toDate: toDate,
                        searchCustomer: searchCustomer,
                        searchCCCD: searchCCCD
                    });

                    console.log('[DEBUG] Params:', params.toString());

                    fetch('<%= request.getContextPath()%>/CashTopupController?' + params)
                            .then(response => {
                                console.log('[DEBUG] Response status:', response.status);
                                if (!response.ok) {
                                    throw new Error('HTTP error! Status: ' + response.status);
                                }
                                return response.json();
                            })
                            .then(data => {
                                console.log('[DEBUG] Data received:', data);

                                const container = document.getElementById('historyTableContainer');

                                if (data && Array.isArray(data) && data.length > 0) {
                                    let tableHTML = `
                            <table class="history-table">
                                <thead>
                                    <tr>
                                        <th>Time</th>
                                        <th>Full Name</th>
                                        <th>CCCD Number</th>
                                        <th>Amount</th>
                                        <th>Balance Before</th>
                                        <th>Balance After</th>
                                    </tr>
                                </thead>
                                <tbody>
                        `;

                                    data.forEach(record => {
                                        tableHTML += `
                                <tr>
                                    <td>\${new Date(record.createdAt).toLocaleString('vi-VN', {
                                        hour: '2-digit',
                                        minute: '2-digit',
                                        second: '2-digit',
                                        day: '2-digit',
                                        month: '2-digit',
                                        year: 'numeric'
                                    })}</td>
                                    <td>\${record.userFullName}</td>
                                    <td>\${record.userCCCD}</td>
                                    <td style="color: #10B981; font-weight: 600;">
                                        +\${record.amount.toLocaleString('vi-VN')} VND
                                    </td>
                                    <td>\${record.balanceBefore.toLocaleString('vi-VN')} VND</td>
                                    <td style="font-weight: 600;">
                                        \${record.balanceAfter.toLocaleString('vi-VN')} VND
                                    </td>
                                </tr>
                            `;
                                    });

                                    tableHTML += `
                                </tbody>
                            </table>
                        `;

                                    container.innerHTML = tableHTML;

                                    console.log('[DEBUG] Table rendered with ' + data.length + ' records');

                                } else if (data && data.success === false) {
                                    // Error response
                                    container.innerHTML = `
                            <p style="text-align: center; color: #ef4444; padding: 40px;">
                                <strong>Error:</strong> \${data.message}
                            </p>
                        `;
                                } else {
                                    // No data found
                                    container.innerHTML = `
                            <p style="text-align: center; color: #6B7280; padding: 40px;">
                                <svg width="48" height="48" fill="none" stroke="currentColor" viewBox="0 0 24 24" style="margin: 0 auto 16px; display: block; opacity: 0.5;">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"/>
                                </svg>
                                No top-up transactions found
                            </p>
                        `;
                                }
                            })
                            .catch(error => {
                                console.error('[ERROR] Loading history:', error);

                                const container = document.getElementById('historyTableContainer');
                                container.innerHTML = `
                        <p style="text-align: center; color: #ef4444; padding: 40px;">
                            <strong>Failed to load history:</strong><br>
                            \${error.message}
                        </p>
                    `;
                            });
                }

                function clearFilters() {
                    console.log('[DEBUG] Clearing filters...');

                    document.getElementById('fromDate').value = '';
                    document.getElementById('toDate').value = '';
                    document.getElementById('searchCustomer').value = '';
                    document.getElementById('searchCCCD').value = '';

                    // Reload without filters (shows today's data)
                    window.location.href = '<%= request.getContextPath()%>/CashTopupController';
                }

                // Format currency helper
                function formatCurrency(amount) {
                    return new Intl.NumberFormat('vi-VN').format(Math.round(amount));
                }
            </script>
            <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    </body>
</html>