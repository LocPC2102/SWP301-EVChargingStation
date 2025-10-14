<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>EV Power-Transaction History</title>
        <style>
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                margin: 0;
                padding: 0;
                color: #333;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* Main Content */
            .main-content {
                flex: 1;
                padding: 32px;
            }

            .content-wrapper {
                max-width: 1152px;
                margin: 0 auto;
            }

            /* Messages */
            .success-msg {
                background: #d1fae5;
                border: 1px solid #a7f3d0;
                color: #065f46;
                padding: 12px 16px;
                border-radius: 8px;
                margin-bottom: 24px;
            }

            .error-msg {
                background: #fee2e2;
                border: 1px solid #fca5a5;
                color: #991b1b;
                padding: 12px 16px;
                border-radius: 8px;
                margin-bottom: 24px;
            }

            /* Page Header */
            .page-header {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                display: flex;
                align-items: center;
                justify-content: space-between;
            }

            .page-title {
                margin: 0;
                font-size: 24px;
                font-weight: 600;
                color: #111827;
            }

            .balance-info {
                text-align: right;
            }

            .balance-label {
                color: #6b7280;
                font-size: 14px;
                margin: 0 0 4px 0;
            }

            .balance-amount {
                font-size: 20px;
                font-weight: 600;
                color: #111827;
                margin: 0;
            }

            /* Filters */
            .filter-section {
                background: white;
                border-radius: 16px;
                padding: 20px 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            .filter-tabs {
                display: flex;
                gap: 8px;
                margin-bottom: 20px;
            }

            .filter-tab {
                padding: 8px 16px;
                border: none;
                border-radius: 8px;
                background: transparent;
                color: #6b7280;
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                transition: all 0.2s;
            }

            .filter-tab.active {
                background: #000;
                color: white;
            }

            .filter-tab:hover:not(.active) {
                background: #f3f4f6;
            }

            .date-filters {
                display: flex;
                align-items: center;
                gap: 16px;
            }

            .date-range {
                display: flex;
                align-items: center;
                gap: 8px;
                color: #6b7280;
                font-size: 14px;
            }

            .date-input {
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #374151;
            }

            /* Transaction Table */
            .transaction-section {
                background: white;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            .transaction-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 16px;
            }

            .transaction-table th {
                background: #f9fafb;
                padding: 12px 16px;
                text-align: left;
                font-size: 14px;
                font-weight: 600;
                color: #374151;
                border-bottom: 1px solid #e5e7eb;
            }

            .transaction-table td {
                padding: 16px;
                border-bottom: 1px solid #f3f4f6;
                font-size: 14px;
                color: #374151;
            }

            .transaction-table tr:hover {
                background: #f9fafb;
            }

            /* Status badges */
            .status-badge {
                padding: 4px 12px;
                border-radius: 16px;
                font-size: 12px;
                font-weight: 500;
                text-transform: capitalize;
            }

            .status-badge.completed {
                color: #10b981;
            }

            .status-badge.pending {
                color: #f59e0b;
            }

            .status-badge.failed {
                color: #ef4444;
            }

            .status-badge.cancelled {
                color: #8b5cf6;
            }

            /* Payment method badges */
            .payment-badge {
                padding: 4px 8px;
                border-radius: 6px;
                font-size: 12px;
                font-weight: 500;
                background: #e0e7ff;
                color: #3730a3;
            }

            /* Detail button */
            .detail-btn {
                background: transparent;
                border: none;
                color: #3b82f6;
                font-size: 14px;
                font-weight: 500;
                cursor: pointer;
                text-decoration: underline;
                transition: color 0.2s;
            }

            .detail-btn:hover {
                color: #2563eb;
            }

            /* Modal styles */
            .modal {
                display: none;
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0,0,0,0.6);
                transition: opacity 0.3s ease;
            }

            .modal-content {
                background-color: white;
                margin: 4% auto;
                padding: 32px;
                border-radius: 16px;
                width: 600px;
                max-width: 90%;
                box-shadow: 0 20px 48px rgba(0,0,0,0.2);
                position: relative;
                max-height: 80vh;
                overflow-y: auto;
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
                margin-bottom: 24px;
            }

            .modal-title {
                font-size: 20px;
                font-weight: 600;
                color: #111827;
                margin: 0 0 16px 0;
            }

            /* Switch Toggle */
            .switch-container {
                display: flex;
                align-items: center;
                justify-content: center;
                margin-bottom: 24px;
            }

            .switch-toggle {
                display: flex;
                background: #f3f4f6;
                border-radius: 25px;
                padding: 4px;
                position: relative;
                width: 200px;
            }

            .switch-option {
                flex: 1;
                padding: 8px 16px;
                text-align: center;
                border-radius: 20px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 500;
                color: #6b7280;
                transition: all 0.3s ease;
                z-index: 2;
                position: relative;
                border: none;
                background: transparent;
            }

            .switch-option.active {
                color: white;
            }

            .switch-slider {
                position: absolute;
                top: 4px;
                left: 4px;
                width: calc(50% - 4px);
                height: calc(100% - 8px);
                background: linear-gradient(135deg, #374151, #111827);
                border-radius: 20px;
                transition: transform 0.3s ease;
                z-index: 1;
            }

            .switch-slider.bill {
                transform: translateX(100%);
            }

            /* Detail/Bill content */
            .detail-content, .bill-content {
                display: none;
            }

            .detail-content.active, .bill-content.active {
                display: block;
            }

            .info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
                margin-bottom: 20px;
            }

            .info-item {
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 16px;
                display: flex;
                flex-direction: column;
                gap: 8px;
                transition: all 0.2s ease;
            }

            .info-item:hover {
                border-color: #cbd5e1;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            }

            .info-label {
                font-size: 12px;
                color: #64748b;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                margin-bottom: 4px;
            }

            .info-value {
                font-size: 16px;
                color: #1e293b;
                font-weight: 600;
                word-break: break-all;
                line-height: 1.4;
            }

            .amount-highlight {
                color: #059669;
                font-size: 20px;
                font-weight: 700;
            }

            .transaction-id {
                font-family: 'Courier New', monospace;
                color: #3730a3;
                padding: 6px 0px;
                font-size: 13px;
                font-weight: 600;
            }

            /* Status styling in modal */
            .info-value.status-completed {
                color: #059669;
                background: #d1fae5;
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 14px;
                text-align: center;
                font-weight: 600;
            }

            .info-value.status-pending {
                color: #d97706;
                background: #fef3c7;
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 14px;
                text-align: center;
                font-weight: 600;
            }

            .info-value.status-failed {
                color: #dc2626;
                background: #fee2e2;
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 14px;
                text-align: center;
                font-weight: 600;
            }

            .info-item.full-width {
                grid-column: span 2;
            }

            .info-item.highlight {
                background: linear-gradient(135deg, #f0f9ff, #e0f2fe);
                border-color: #0284c7;
            }

            /* Bill specific styles */
            .bill-summary {
                background: linear-gradient(135deg, #f8fafc, #f1f5f9);
                border: 2px solid #e2e8f0;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            .bill-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 12px 0;
                border-bottom: 1px solid #e2e8f0;
            }

            .bill-row:last-child {
                border-bottom: 2px solid #059669;
                font-weight: 700;
                font-size: 18px;
                color: #059669;
                background: #f0fdf4;
                margin: 8px -24px -24px -24px;
                padding: 16px 24px;
                border-radius: 0 0 16px 16px;
            }

            .bill-label {
                color: #64748b;
                font-size: 14px;
                font-weight: 600;
            }

            .bill-value {
                color: #1e293b;
                font-weight: 600;
                font-size: 15px;
            }

            .bill-value.transaction-id {
                font-family: 'Courier New', monospace;
                background: #e0e7ff;
                color: #3730a3;
                padding: 4px 8px;
                border-radius: 6px;
                font-size: 12px;
            }

            .empty-state {
                text-align: center;
                font-style: italic;
                color: #6b7280;
                padding: 40px 0;
                font-size: 16px;
            }

            /* Responsive */
            @media (max-width: 768px) {
                .app-container {
                    flex-direction: column;
                }

                .sidebar {
                    width: 100%;
                }

                .info-grid {
                    grid-template-columns: 1fr;
                    gap: 16px;
                }

                .info-item.full-width {
                    grid-column: span 1;
                }

                .modal-content {
                    margin: 20px auto;
                    padding: 20px;
                }

                .bill-summary {
                    padding: 20px;
                }

                .bill-row:last-child {
                    margin: 8px -20px -20px -20px;
                    padding: 16px 20px;
                }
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

        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="main-content">
                <div class="content-wrapper">
                    <!--<a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="back-btn">← Back</a>-->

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

            function setInnerText(id, value) {
                document.getElementById(id).innerText = (value || '-').trim();
            }
        </script>
    </body>
</html>