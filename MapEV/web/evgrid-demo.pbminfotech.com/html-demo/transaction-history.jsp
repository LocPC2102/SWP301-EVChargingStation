<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>EV Power-Transaction History</title>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        
        <style>
            /* Reset & Base */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background-color: #f8f9fa;
                color: #1f2937;
            }
            
            .app-container {
                display: flex;
                min-height: 100vh;
                width: 100%;
            }
            
            .main-content {
                flex: 1;
                margin-left: 256px;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }
            
            .content-wrapper {
                padding: 32px;
                max-width: 1400px;
                width: 100%;
                margin: 0 auto;
            }
            
            /* Messages */
            .success-msg {
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 14px;
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
                border-left: 4px solid #10b981;
            }
            
            .error-msg {
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 14px;
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
                border-left: 4px solid #ef4444;
            }
            
            /* Top Page Header (New) */
            .page-header-top {
                background: white;
                padding: 20px 32px;
                border-bottom: 1px solid #e5e7eb;
                display: flex;
                align-items: center;
                justify-content: space-between;
                position: sticky;
                top: 0;
                z-index: 100;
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
            
            .page-title-wrapper {
                display: flex;
                align-items: center;
                gap: 12px;
            }
            
            .page-title-main {
                font-size: 24px;
                font-weight: 700;
                color: #1f2937;
                margin: 0;
            }
            
            .verified-badge {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                padding: 4px 12px;
                background: #d1fae5;
                color: #065f46;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 500;
            }
            
            .verified-badge i {
                color: #10b981;
                font-size: 14px;
            }
            
            .page-header-right {
                display: flex;
                align-items: center;
                gap: 16px;
            }
            
            .find-station-btn {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 20px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 500;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }
            
            .find-station-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.35);
                transform: translateY(-2px);
            }
            
            .find-station-btn i {
                font-size: 18px;
            }
            
            .user-menu {
                position: relative;
            }
            
            .user-menu-trigger {
                display: flex;
                align-items: center;
                gap: 12px;
                padding: 8px 12px;
                border: none;
                background: white;
                border-radius: 10px;
                cursor: pointer;
                transition: all 0.3s ease;
            }
            
            .user-menu-trigger:hover {
                background: #f9fafb;
            }
            
            .user-menu-avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid #ecfdf5;
            }
            
            .user-menu-avatar.default {
                background: linear-gradient(135deg, #10b981, #059669);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
            }
            
            .user-menu-name {
                font-size: 14px;
                font-weight: 500;
                color: #1f2937;
                max-width: 150px;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }
            
            .user-menu-dropdown {
                display: none;
                position: absolute;
                top: calc(100% + 8px);
                right: 0;
                min-width: 200px;
                background: white;
                border-radius: 12px;
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
                border: 1px solid #e5e7eb;
                overflow: hidden;
                animation: dropdownFadeIn 0.2s ease;
            }
            
            .user-menu-dropdown.show {
                display: block;
            }
            
            @keyframes dropdownFadeIn {
                from {
                    opacity: 0;
                    transform: translateY(-10px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            .user-menu-item {
                display: flex;
                align-items: center;
                gap: 12px;
                padding: 12px 16px;
                border: none;
                background: white;
                width: 100%;
                text-align: left;
                font-size: 14px;
                color: #1f2937;
                cursor: pointer;
                transition: all 0.2s ease;
            }
            
            .user-menu-item:hover {
                background: #f9fafb;
            }
            
            .user-menu-item.logout {
                color: #ef4444;
                border-top: 1px solid #f3f4f6;
            }
            
            .user-menu-item.logout:hover {
                background: #fef2f2;
            }
            
            .user-menu-item i {
                font-size: 16px;
                width: 20px;
                text-align: center;
            }
            
            /* Page Header */
            .page-header {
                margin-bottom: 32px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            
            .page-title {
                font-size: 28px;
                font-weight: 700;
                color: #1f2937;
            }
            
            .balance-info {
                text-align: right;
            }
            
            .balance-label {
                font-size: 14px;
                color: #6b7280;
                margin-bottom: 4px;
            }
            
            .balance-amount {
                font-size: 24px;
                font-weight: 700;
                color: #10b981;
            }
            
            /* Filter Section */
            .filter-section {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
            }
            
            .filter-tabs {
                display: flex;
                gap: 12px;
                margin-bottom: 20px;
                flex-wrap: wrap;
            }
            
            .filter-tab {
                padding: 8px 18px;
                border: 1px solid #d1d5db;
                background: white;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                color: #6b7280;
                cursor: pointer;
                transition: all 0.3s ease;
            }
            
            .filter-tab:hover {
                background: #f9fafb;
                color: #374151;
            }
            
            .filter-tab.active {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border-color: #10b981;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }
            
            .date-filters {
                display: flex;
                align-items: center;
                gap: 12px;
                flex-wrap: wrap;
            }
            
            .date-range {
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 14px;
                color: #6b7280;
            }
            
            .date-range svg {
                color: #10b981;
                fill: #10b981;
            }
            
            .date-input {
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #374151;
                transition: all 0.3s ease;
            }
            
            .date-input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }
            
            /* Transaction Table */
            .transaction-section {
                background: white;
                border-radius: 16px;
                padding: 28px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            .transaction-table {
                width: 100%;
                border-collapse: collapse;
            }
            
            .transaction-table th {
                background: #f9fafb;
                padding: 14px 16px;
                text-align: left;
                font-size: 13px;
                font-weight: 600;
                color: #374151;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                border-bottom: 2px solid #e5e7eb;
            }
            
            .transaction-table td {
                padding: 16px;
                border-bottom: 1px solid #f3f4f6;
                font-size: 14px;
                color: #1f2937;
            }
            
            .transaction-row {
                transition: background-color 0.2s ease;
            }
            
            .transaction-row:hover {
                background-color: #f9fafb;
            }
            
            .status-badge {
                padding: 5px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                display: inline-block;
            }
            
            .status-badge.completed {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
            }
            
            .status-badge.pending {
                background: linear-gradient(135deg, #fef3c7, #fde68a);
                color: #92400e;
            }
            
            .status-badge.failed {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
            }
            
            .status-badge.cancelled {
                background: linear-gradient(135deg, #e5e7eb, #d1d5db);
                color: #374151;
            }
            
            .payment-badge {
                font-size: 13px;
                color: #6b7280;
            }
            
            .detail-btn {
                padding: 8px 16px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 13px;
                font-weight: 500;
                cursor: pointer;
                transition: all 0.3s ease;
            }
            
            .detail-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
                transform: translateY(-2px);
            }
            
            .empty-state {
                text-align: center;
                padding: 60px 20px;
                color: #9ca3af;
            }
            
            .empty-state p {
                font-size: 16px;
                font-weight: 500;
                margin-bottom: 8px;
            }
            
            .empty-state small {
                font-size: 14px;
                color: #d1d5db;
            }
            
            /* Modal */
            .modal {
                display: none;
                position: fixed;
                z-index: 2000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(4px);
            }
            
            .modal-content {
                background-color: white;
                margin: 5% auto;
                padding: 32px;
                border-radius: 16px;
                width: 90%;
                max-width: 600px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            }
            
            .close-btn {
                position: absolute;
                top: 20px;
                right: 24px;
                width: 32px;
                height: 32px;
                border: none;
                border-radius: 50%;
                background: #f3f4f6;
                color: #6b7280;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s ease;
                z-index: 10;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            }
            
            .close-btn:hover {
                background: #808080;
                color: white;
                transform: scale(1.1);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            }

            .close-btn:active {
                transform: scale(0.95);
            }

            /* Alternative modern close icon */
            .close-btn::before {
                content: '';
                position: absolute;
                width: 14px;
                height: 2px;
                background: currentColor;
                border-radius: 1px;
                transform: rotate(45deg);
            }

            .close-btn::after {
                content: '';
                position: absolute;
                width: 14px;
                height: 2px;
                background: currentColor;
                border-radius: 1px;
                transform: rotate(-45deg);
            }
            
            .modal-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 24px;
            }
            
            .modal-title {
                font-size: 20px;
                font-weight: 700;
                color: #1f2937;
            }
            
            .switch-container {
                display: flex;
                align-items: center;
            }
            
            .switch-toggle {
                position: relative;
                background: #f3f4f6;
                border-radius: 10px;
                padding: 4px;
                display: flex;
                gap: 4px;
            }
            
            .switch-slider {
                position: absolute;
                width: calc(50% - 4px);
                height: calc(100% - 8px);
                background: linear-gradient(135deg, #10b981, #059669);
                border-radius: 8px;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
                top: 4px;
                left: 4px;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }
            
            .switch-slider.bill {
                left: calc(50% + 0px);
            }
            
            .switch-option {
                padding: 8px 20px;
                background: transparent;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                color: #6b7280;
                cursor: pointer;
                transition: color 0.3s ease;
                position: relative;
                z-index: 1;
            }
            
            .switch-option.active {
                color: white;
            }
            
            .detail-content,
            .bill-content {
                display: none;
            }
            
            .detail-content.active,
            .bill-content.active {
                display: block;
                animation: fadeIn 0.3s ease;
            }
            
            @keyframes fadeIn {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }
            
            .info-grid {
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
                font-size: 13px;
                color: #6b7280;
                font-weight: 500;
            }
            
            .info-value {
                font-size: 15px;
                color: #1f2937;
                font-weight: 500;
            }
            
            .transaction-id {
                font-family: 'Courier New', monospace;
                font-size: 13px;
                color: #059669;
                background: #ecfdf5;
                padding: 4px 8px;
                border-radius: 6px;
            }
            
            .amount-highlight {
                font-size: 18px;
                font-weight: 700;
                color: #10b981;
            }
            
            .bill-summary {
                display: flex;
                flex-direction: column;
                gap: 16px;
            }
            
            .bill-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding-bottom: 16px;
                border-bottom: 1px solid #f3f4f6;
            }
            
            .bill-label {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
            }
            
            .bill-value {
                font-size: 15px;
                color: #1f2937;
                font-weight: 600;
            }
            
            .transaction-row.has-sessions {
                cursor: pointer;
                position: relative;
            }

            .transaction-row.has-sessions:hover {
                background-color: #f0f9ff;
            }

            .transaction-row.has-sessions::after {
                content: "▼";
                position: absolute;
                right: 16px;
                top: 50%;
                transform: translateY(-50%);
                color: #3b82f6;
                font-size: 12px;
                transition: transform 0.3s ease;
            }

            .transaction-row.has-sessions.expanded::after {
                transform: translateY(-50%) rotate(180deg);
            }

            .transaction-row:not(.has-sessions) {
                cursor: default;
            }

            /* Charging Payment badge style */
            .payment-badge.charge-payment {
                background: #dbeafe;
                color: #1d4ed8;
                position: relative;
            }

            /* Session content animation */
            .session-row {
                display: none;
                transition: all 0.3s ease;
            }

            /* Session content - mặc định đóng */
            .session-content {
                max-height: 0;
                overflow: hidden;
                transition: max-height 0.3s ease;
                background: #f8fafc;
                border-radius: 8px;
                margin: 8px 0;
            }

            /* Session content khi mở */
            .session-content.open {
                max-height: 1000px; /* Đủ lớn để chứa content */
                padding: 16px;
            }
            /* Table trong session content */
            .session-content table {
                width: 100%;
                border-collapse: collapse;
                margin: 0;
                background: white;
                border-radius: 6px;
                overflow: hidden;
                box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            }

            .session-content th,
            .session-content td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #e5e7eb;
            }

            .session-content th {
                background: #f9fafb;
                font-weight: 600;
                color: #374151;
                font-size: 13px;
            }

            .session-content td {
                font-size: 14px;
                color: #6b7280;
            }

            .session-content tr:last-child td {
                border-bottom: none;
            }

            .session-content tr:hover {
                background: #f9fafb;
            }
            
            /* Responsive */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
                
                .info-grid {
                    grid-template-columns: 1fr;
                }
            }
            
            @media (max-width: 768px) {
                .content-wrapper {
                    padding: 20px;
                }
                
                .page-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 16px;
                }
                
                .transaction-table {
                    font-size: 12px;
                }
                
                .transaction-table th,
                .transaction-table td {
                    padding: 10px 8px;
                }
                
                .filter-tabs {
                    gap: 8px;
                }
                
                .filter-tab {
                    font-size: 13px;
                    padding: 6px 14px;
                }
                
                .page-header-top {
                    padding: 16px;
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 12px;
                }
                
                .page-header-right {
                    width: 100%;
                    justify-content: space-between;
                }
                
                .find-station-btn span {
                    display: none;
                }
                
                .find-station-btn {
                    padding: 10px 14px;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="history" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="main-content">
                <!-- Page Header Top -->
                <div class="page-header-top">
                    <div class="page-header-left">
                        <p class="page-breadcrumb">Pages / Transaction History</p>
                        <div class="page-title-wrapper">
                            <h1 class="page-title-main">Transaction History</h1>
                            <c:if test="${sessionScope.user.status == 'ACTIVE'}">
                                <span class="verified-badge">
                                    <i class='bx bx-badge-check'></i>
                                    Verified Account
                                </span>
                            </c:if>
                        </div>
                    </div>
                    <div class="page-header-right">
                        <button type="button" class="find-station-btn" onclick="window.location.href='StationController?action=list'">
                            <i class='bx bx-map'></i>
                            <span>Find Station</span>
                        </button>
                        <div class="user-menu">
                            <button type="button" class="user-menu-trigger" onclick="toggleUserMenu()">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                        <c:choose>
                                            <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                                <img class="user-menu-avatar" src="${sessionScope.user.avatarUrl}" alt="Avatar">
                                            </c:when>
                                            <c:otherwise>
                                                <img class="user-menu-avatar" src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" alt="Avatar">
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="user-menu-avatar default">
                                            <i class='bx bx-user' style="font-size: 20px;"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <span class="user-menu-name">
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.fullName}">
                                            ${sessionScope.user.fullName}
                                        </c:when>
                                        <c:otherwise>
                                            User
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                                <i class='bx bx-chevron-down'></i>
                            </button>
                            <div class="user-menu-dropdown" id="userMenuDropdown">
                                <form action="${pageContext.request.contextPath}/LogoutController" method="post" style="margin: 0;">
                                    <button type="submit" class="user-menu-item logout">
                                        <i class='bx bx-log-out'></i>
                                        <span>Logout</span>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="content-wrapper">
                    <!-- Success/Error Messages -->
                    <c:if test="${not empty error}">
                        <div class="error-msg">${error}</div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">${SUCCESS}</div>
                    </c:if>

                    <!-- Page Header -->
                    <div class="page-header">
                        <h1 class="page-title">Transaction history</h1>
                        <div class="balance-info">
                            <p class="balance-label">Account balance</p>
                            <p class="balance-amount">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.accountBalance}">
                                        <fmt:formatNumber value="${sessionScope.accountBalance}" type="currency" currencyCode="VND"/>
                                    </c:when>
                                    <c:otherwise>
                                        1,250,000 VND
                                    </c:otherwise>
                                </c:choose>
                            </p>
                        </div>
                    </div>

                    <!-- Filters -->
                    <div class="filter-section">
                        <div class="filter-tabs">
                            <button class="filter-tab active" onclick="filterTransactions('all')">All</button>
                            <button class="filter-tab" onclick="filterTransactions('completed')">Completed</button>
                            <button class="filter-tab" onclick="filterTransactions('pending')">Pending</button>
                            <button class="filter-tab" onclick="filterTransactions('failed')">Failed</button>
                            <button class="filter-tab" onclick="filterTransactions('cancelled')">Cancelled</button>
                        </div>

                        <form id="dateFilterForm" action="TransactionController" method="get">
                            <input type="hidden" name="action" value="filterByDate">

                            <div class="date-filters">
                                <span class="date-range">
                                    <svg width="16" height="16" fill="currentColor" viewBox="0 0 24 24">
                                    <path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5
                                          c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/>
                                    </svg>
                                    From the date:
                                </span>
                                <input type="date" class="date-input" name="fromDate" id="startDate" value="${param.fromDate}">
                                <span>to</span>
                                <input type="date" class="date-input" name="toDate" id="endDate" value="${param.toDate}">
                            </div>
                        </form>
                    </div>

                    <!-- Transaction Table -->
                    <div class="transaction-section">
                        <div class="table-container">
                            <table class="transaction-table">
                                <thead>
                                    <tr>
                                        <th>Transaction Date</th>
                                        <th>Total Amount</th>
                                        <th>Wallet Balance After</th>
                                        <th>Payment Method</th>
                                        <th>Transaction Type</th>
                                        <th>Status</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty requestScope.transactions}">
                                            <c:forEach var="t" items="${requestScope.transactions}">
                                                <tr class="transaction-row
                                                    <c:if test='${t.transactionType == "CHARGE_PAYMENT" and not empty t.chargingSessions}'>has-sessions</c:if>" 
                                                    data-status="${fn:toLowerCase(t.status)}" 
                                                    <c:if test='${t.transactionType == "CHARGE_PAYMENT" and not empty t.chargingSessions}'>
                                                        onclick="toggleSessions(this, 'sessions-${t.transactionId}')"
                                                    </c:if>>
                                                    <!-- Transaction Date -->
                                                    <td><fmt:formatDate value="${t.createdAt}" pattern="dd/MM/yyyy HH:mm" /></td>

                                                    <!-- Total Amount -->
                                                    <td>
                                                        <fmt:formatNumber value="${t.amount}" type="currency" currencySymbol="₫"/>
                                                    </td>

                                                    <!-- Wallet Balance After -->
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${not empty t.walletBalanceAfter}">
                                                                <fmt:formatNumber value="${t.walletBalanceAfter}" type="currency" currencySymbol="₫"/>
                                                            </c:when>
                                                            <c:otherwise>-</c:otherwise>
                                                        </c:choose>
                                                    </td>

                                                    <!-- Payment Method -->
                                                    <td>
                                                        <span>
                                                            <c:choose>
                                                                <c:when test="${not empty t.paymentDetails}">
                                                                    <c:choose>
                                                                        <c:when test="${fn:contains(fn:toLowerCase(t.paymentDetails), 'wallet')}">Wallet</c:when>
                                                                        <c:when test="${fn:contains(fn:toLowerCase(t.paymentDetails), 'bank')}">Bank Transfer</c:when>
                                                                        <c:when test="${fn:contains(fn:toLowerCase(t.paymentDetails), 'momo')}">MoMo</c:when>
                                                                        <c:when test="${fn:contains(fn:toLowerCase(t.paymentDetails), 'vnpay')}">VNPay</c:when>
                                                                        <c:otherwise>Electronic</c:otherwise>
                                                                    </c:choose>
                                                                </c:when>
                                                                <c:otherwise>-</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>

                                                    <!-- Transaction Type -->
                                                    <td>
                                                        <span class="payment-badge <c:if test='${t.transactionType == "CHARGE_PAYMENT"}'>charge-payment</c:if>">
                                                            <c:choose>
                                                                <c:when test="${t.transactionType == 'CHARGE_PAYMENT'}">Charge Payment</c:when>
                                                                <c:when test="${t.transactionType == 'WALLET_TOPUP'}">Wallet Topup</c:when>
                                                                <c:when test="${t.transactionType == 'REFUND'}">Refund</c:when>
                                                                <c:otherwise>${t.transactionType}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>

                                                    <!-- Status -->
                                                    <td>
                                                        <span class="status-badge ${fn:toLowerCase(t.status)}">
                                                            <c:choose>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'completed'}">Completed</c:when>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'pending'}">Pending</c:when>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'failed'}">Failed</c:when>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'cancelled'}">Cancelled</c:when>
                                                                <c:otherwise>${t.status}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>

                                                    <!-- Action -->
                                                    <td>
                                                        <button type="button" class="detail-btn"
                                                                data-id="${t.transactionId}"
                                                                data-createdAt="<fmt:formatDate value='${t.createdAt}' pattern='dd/MM/yyyy HH:mm'/>"
                                                                data-amount="<fmt:formatNumber value='${t.amount}' type='currency' currencySymbol='₫'/>"
                                                                data-walletBalanceAfter="<c:choose><c:when test='${not empty t.walletBalanceAfter}'><fmt:formatNumber value='${t.walletBalanceAfter}' type='currency' currencySymbol='₫'/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                                data-walletBalanceBefore="<c:choose><c:when test='${not empty t.walletBalanceBefore}'><fmt:formatNumber value='${t.walletBalanceBefore}' type='currency' currencySymbol='₫'/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                                data-billingPeriodStartDate="<c:choose><c:when test='${not empty t.billingPeriodStartDate}'><fmt:formatDate value='${t.billingPeriodStartDate}' pattern='dd/MM/yyyy'/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                                data-billingPeriodEndDate="<c:choose><c:when test='${not empty t.billingPeriodEndDate}'><fmt:formatDate value='${t.billingPeriodEndDate}' pattern='dd/MM/yyyy'/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                                data-invoiceNumber="${not empty t.invoiceNumber ? t.invoiceNumber : '-'}"
                                                                data-paymentMethod="<c:choose>
                                                                    <c:when test='${not empty t.paymentDetails}'>
                                                                        <c:choose>
                                                                            <c:when test='${fn:contains(fn:toLowerCase(t.paymentDetails), "wallet")}'>Wallet</c:when>
                                                                            <c:when test='${fn:contains(fn:toLowerCase(t.paymentDetails), "bank")}'>Bank Transfer</c:when>
                                                                            <c:when test='${fn:contains(fn:toLowerCase(t.paymentDetails), "momo")}'>MoMo</c:when>
                                                                            <c:when test='${fn:contains(fn:toLowerCase(t.paymentDetails), "vnpay")}'>VNPay</c:when>
                                                                            <c:otherwise>Electronic</c:otherwise>
                                                                        </c:choose>
                                                                    </c:when>
                                                                    <c:otherwise>-</c:otherwise>
                                                                </c:choose>"
                                                                data-transactionType="<c:choose>
                                                                    <c:when test='${t.transactionType == "CHARGE_PAYMENT"}'>Charge Payment</c:when>
                                                                    <c:when test='${t.transactionType == "WALLET_TOPUP"}'>Wallet Topup</c:when>
                                                                    <c:when test='${t.transactionType == "REFUND"}'>Refund</c:when>
                                                                    <c:otherwise>${t.transactionType}</c:otherwise>
                                                                </c:choose>"
                                                                data-status="<c:choose>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "completed"}'>Completed</c:when>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "pending"}'>Processing</c:when>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "failed"}'>Failed</c:when>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "cancelled"}'>Cancelled</c:when>
                                                                    <c:otherwise>${t.status}</c:otherwise>
                                                                </c:choose>"
                                                                data-stationName="${t.stationName}"
                                                                data-stationAddress="${t.stationAddress}"
                                                                data-poleChargingType="${t.poleName} / ${t.chargingType}"
                                                                data-licensePlate="${t.licensePlate}"
                                                                data-vehicleInfo="${t.vehicleBrand} ${t.vehicleModel}"
                                                                data-energyDeliveredKWH="<fmt:formatNumber value='${t.energyDeliveredKWH}' type='number' minFractionDigits='2' maxFractionDigits='2'/>"
                                                                data-userFullName="${t.userFullName}"
                                                                data-companyName="${t.companyName}"
                                                                onclick="openModal(this)">
                                                            Details & Bill
                                                        </button>
                                                        <c:if test='${t.transactionType == "CHARGE_PAYMENT" and not empty t.chargingSessions}'>
                                                            <small style="display: block; color: #6b7280; font-size: 11px; margin-top: 2px;">
                                                                Click row for sessions
                                                            </small>
                                                        </c:if>
                                                    </td>
                                                </tr>
                                                <!-- Session rows - chỉ hiển thị cho CHARGE_PAYMENT -->
                                                <c:if test='${t.transactionType == "CHARGE_PAYMENT"}'>
                                                    <tr class="session-row">
                                                        <td colspan="7">
                                                            <div id="sessions-${t.transactionId}" class="session-content">
                                                                <c:choose>
                                                                    <c:when test="${not empty t.chargingSessions}">
                                                                        <table>
                                                                            <thead>
                                                                                <tr>
                                                                                    <th>Start Time</th>
                                                                                    <th>End Time</th>
                                                                                    <th>Station Name</th>
                                                                                    <th>License Plate</th>
                                                                                    <th>Energy Delivered (kWh)</th>
                                                                                    <th>Total Cost</th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                                <c:forEach var="session" items="${t.chargingSessions}">
                                                                                    <tr>
                                                                                        <td>
                                                                                            <c:choose>
                                                                                                <c:when test="${not empty session.startTime}">
                                                                                                    <fmt:formatDate value="${session.startTime}" pattern="dd/MM/yyyy HH:mm"/>
                                                                                                </c:when>
                                                                                                <c:otherwise>-</c:otherwise>
                                                                                            </c:choose>
                                                                                        </td>
                                                                                        <td>
                                                                                            <c:choose>
                                                                                                <c:when test="${not empty session.endTime}">
                                                                                                    <fmt:formatDate value="${session.endTime}" pattern="dd/MM/yyyy HH:mm"/>
                                                                                                </c:when>
                                                                                                <c:otherwise>-</c:otherwise>
                                                                                            </c:choose>
                                                                                        </td>
                                                                                        <td>${not empty session.stationName ? session.stationName : '-'}</td>
                                                                                        <td>${not empty session.licensePlate ? session.licensePlate : '-'}</td>
                                                                                        <td>
                                                                                            <fmt:formatNumber value="${session.energyDeliveredkWh}" type="number" 
                                                                                                              minFractionDigits="2" maxFractionDigits="2"/>
                                                                                        </td>
                                                                                        <td>
                                                                                            <c:choose>
                                                                                                <c:when test="${session.totalCost > 0}">
                                                                                                    <fmt:formatNumber value="${session.totalCost}" type="currency" currencySymbol="₫"/>
                                                                                                </c:when>
                                                                                                <c:otherwise>-</c:otherwise>
                                                                                            </c:choose>
                                                                                        </td>
                                                                                    </tr>
                                                                                </c:forEach>
                                                                            </tbody>
                                                                        </table>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <div style="text-align: center; padding: 20px; font-style: italic;">
                                                                            No charging sessions found for this transaction.
                                                                        </div>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </c:if>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="7" class="empty-state">
                                                    <p>No transaction data</p>
                                                    <small>Make your first electric charging transaction!</small>
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Modal popup -->
            <div id="transactionModal" class="modal">
                <div class="modal-content">
                    <button class="close-btn" onclick="closeModal()"></button>

                    <div class="modal-header">
                        <h3 class="modal-title">Chi tiết giao dịch</h3>

                        <!-- Switch Toggle -->
                        <div class="switch-container">
                            <div class="switch-toggle">
                                <div class="switch-slider" id="switchSlider"></div>
                                <button class="switch-option active" id="detailBtn" onclick="switchToDetail()">Detail</button>
                                <button class="switch-option" id="billBtn" onclick="switchToBill()">Bill</button>
                            </div>
                        </div>
                    </div>

                    <!--Detail Content-->
                    <div id="detailContent" class="detail-content active">
                        <div class="info-grid">
                            <div class="info-item">
                                <span class="info-label">Mã giao dịch</span>
                                <span class="info-value transaction-id" id="modalTransactionId">-</span>
                            </div>
                            <div class="info-item" id="modalInvoiceP">
                                <span class="info-label">Mã hóa đơn</span>
                                <span class="info-value" id="modalInvoiceNumber">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Thời gian thanh toán</span>
                                <span class="info-value" id="modalCreatedAt">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Payment Method</span>
                                <span class="info-value" id="modalPaymentMethod">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Billing Period Start</span>
                                <span class="info-value" id="modalBillingStart">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Billing Period End</span>
                                <span class="info-value" id="modalBillingEnd">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Tổng tiền</span>
                                <span class="info-value amount-highlight" id="modalAmount">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Trạng thái</span>
                                <span class="info-value" id="modalStatus">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Transaction Type</span>
                                <span class="info-value" id="modalTransactionType">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Wallet Balance Before</span>
                                <span class="info-value" id="modalWalletBefore">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Wallet Balance After</span>
                                <span class="info-value" id="modalWalletAfter">-</span>
                            </div>
                        </div>
                    </div>

                    <!-- Bill Content -->
                    <div id="billContent" class="bill-content">
                        <div class="bill-summary">
                            <div class="bill-row">
                                <span class="bill-label">Mã giao dịch</span>
                                <span class="bill-value transaction-id" id="billTransactionId">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Mã hóa đơn</span>
                                <span class="bill-value transaction-id" id="billInvoiceNumber">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Thời gian</span>
                                <span class="bill-value" id="billCreatedAt">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Phương thức thanh toán</span>
                                <span class="bill-value" id="billTransactionType">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Trạng thái</span>
                                <span class="bill-value" id="billStatus">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Tổng tiền</span>
                                <span class="bill-value amount-highlight" id="billAmount">-</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function toggleSessions(transactionRow, sessionId) {
                // Kiểm tra xem row có class has-sessions không
                if (!transactionRow.classList.contains('has-sessions')) {
                    return; // Không làm gì nếu không phải CHARGE_PAYMENT
                }

                const sessionTr = transactionRow.nextElementSibling;
                const content = document.getElementById(sessionId);

                if (sessionTr.style.display === 'table-row') {
                    sessionTr.style.display = 'none';
                    content.classList.remove('open');
                    transactionRow.classList.remove('expanded');
                    setTimeout(() => sessionTr.style.display = 'none', 300);

                } else {
                    sessionTr.style.display = 'table-row';
                    content.classList.add('open');
                    transactionRow.classList.add('expanded');
                }
            }
            //
            let timer;
            document.querySelectorAll('#startDate, #endDate').forEach(input => {
                input.addEventListener('change', function () {
                    clearTimeout(timer);
                    timer = setTimeout(() => {
                        document.getElementById('dateFilterForm').submit();
                    }, 800); // delay 0.8 giây tránh submit liên tiếp
                });
            });

            let currentView = 'detail';

            // Filter transactions
            function filterTransactions(status) {
                document.querySelectorAll('.filter-tab').forEach(tab => {
                    tab.classList.remove('active');
                });
                event.target.classList.add('active');

                const rows = document.querySelectorAll('.transaction-row');
                rows.forEach(row => {
                    const rowStatus = row.dataset.status.toLowerCase();
                    if (status === 'all' || rowStatus === status) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            }

            // Open modal
            function openModal(button) {
                console.log('Invoice Number:', button.dataset.invoiceNumber); // Debug
                console.log('All dataset:', button.dataset);
                document.getElementById("transactionModal").style.display = "block";
                switchToDetail();

                // Basic transaction info (always show)
                setInnerText("modalTransactionId", button.dataset.id);
                setInnerText("modalCreatedAt", button.dataset.createdat);
                setInnerText("modalAmount", button.dataset.amount);
                setInnerText("modalTransactionType", button.dataset.transactiontype);
                setInnerText("modalStatus", button.dataset.status);

                // Conditional fields - only show if data exists
                toggleField("modalInvoiceP", "modalInvoiceNumber", button.dataset.invoicenumber);
                toggleFieldByValue("modalPaymentMethod", button.dataset.paymentmethod);
                toggleFieldByValue("modalBillingStart", button.dataset.billingperiodstartdate);
                toggleFieldByValue("modalBillingEnd", button.dataset.billingperiodenddate);
                toggleFieldByValue("modalWalletBefore", button.dataset.walletbalancebefore);
                toggleFieldByValue("modalWalletAfter", button.dataset.walletbalanceafter);

                // Bill info
                setInnerText("billTransactionId", button.dataset.id);
                setInnerText("billCreatedAt", button.dataset.createdat);
                setInnerText("billAmount", button.dataset.amount);
                setInnerText("billStatus", button.dataset.status);
                setInnerText("billTransactionType", button.dataset.transactiontype);
                setInnerText("billInvoiceNumber", button.dataset.invoicenumber);

                // Optional fields (only show if data exists)
                toggleField("modalStationP", "modalStationName", button.dataset.stationname);
                toggleField("modalPoleP", "modalPoleChargingType", button.dataset.polechargingtype, " / ");
                toggleField("modalLicenseP", "modalLicensePlate", button.dataset.licenseplate);
                toggleField("modalKwhP", "modalEnergyDeliveredKWH", button.dataset.energydeliveredkwh);
            }

            // Helper function to toggle field visibility based on data value
            function toggleFieldByValue(elementId, data) {
                const element = document.getElementById(elementId);
                const parentElement = element.closest('.info-item');

                if (data && data.trim() !== '' && data !== '-' && data !== 'null' && data !== 'undefined') {
                    const cleanData = data.replace(/\s+/g, ' ').trim();
                    element.innerText = cleanData;
                    parentElement.style.display = "flex";
                } else {
                    parentElement.style.display = "none";
                }
            }

            function toggleField(parentId, valueId, data, excludeValue = null) {
                const parent = document.getElementById(parentId);
                const valueElement = document.getElementById(valueId);

                if (data && data.trim() !== '' && data !== '-' && data !== 'null' && data !== 'undefined' && data !== excludeValue) {
                    const cleanData = data.replace(/\s+/g, ' ').trim();
                    valueElement.innerText = cleanData;
                    parent.style.display = "flex";
                } else {
                    parent.style.display = "none";
                }
            }

            function setInnerText(id, value) {
                document.getElementById(id).innerText = (value || '-').trim();
            }

            // Close modal
            function closeModal() {
                document.getElementById("transactionModal").style.display = "none";
            }

            // Switch to detail view
            function switchToDetail() {
                currentView = 'detail';
                document.getElementById('detailBtn').classList.add('active');
                document.getElementById('billBtn').classList.remove('active');
                document.getElementById('switchSlider').classList.remove('bill');
                document.getElementById('detailContent').classList.add('active');
                document.getElementById('billContent').classList.remove('active');
            }

            // Switch to bill view
            function switchToBill() {
                currentView = 'bill';
                document.getElementById('detailBtn').classList.remove('active');
                document.getElementById('billBtn').classList.add('active');
                document.getElementById('switchSlider').classList.add('bill');
                document.getElementById('detailContent').classList.remove('active');
                document.getElementById('billContent').classList.add('active');
            }

            // Close modal when clicking outside
            window.onclick = function (event) {
                const modal = document.getElementById('transactionModal');
                if (event.target == modal) {
                    closeModal();
                }
            }
            
            // ===== USER MENU TOGGLE =====
            function toggleUserMenu() {
                const dropdown = document.getElementById('userMenuDropdown');
                dropdown.classList.toggle('show');
            }
            
            // Close dropdown when clicking outside
            document.addEventListener('click', function(event) {
                const userMenu = document.querySelector('.user-menu');
                const dropdown = document.getElementById('userMenuDropdown');
                
                if (!userMenu.contains(event.target) && dropdown.classList.contains('show')) {
                    dropdown.classList.remove('show');
                }
            });
        </script>
    </body>
</html>
