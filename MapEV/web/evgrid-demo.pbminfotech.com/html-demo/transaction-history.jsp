<%-- 
    Document   : transaction-history
    Created on : Oct 6, 2025, 6:52:34 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>EV Power-Transaction History</title>
    </head>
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

        /* Main Content */
        .main-content {
            flex: 1;
            padding: 32px;
        }

        .content-wrapper {
            max-width: 1152px;
            margin: 0 auto;
        }

        /* Back Button */
        .back-btn {
            display: inline-block;
            padding: 8px 16px;
            margin-bottom: 24px;
            background: #6b7280;
            color: white;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .back-btn:hover {
            background: #4b5563;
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
            /*background: #10b981;*/
            color: #10b981;
        }

        .status-badge.pending {
            /*background: transparent;*/
            color: #f59e0b;
        }

        .status-badge.failed {
            /*background: transparent;*/
            color: #ef4444;
        }

        .status-badge.cancelled {
            /*background: transparent;*/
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
            top: 16px;
            right: 24px;
            font-size: 24px;
            font-weight: bold;
            color: #9ca3af;
            cursor: pointer;
            transition: color 0.2s;
        }

        .close-btn:hover {
            color: #6b7280;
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
            /*background: #f8fafc;*/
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
            /*white-space: nowrap;*/
        }

        .amount-highlight {
            color: #059669;
            font-size: 20px;
            font-weight: 700;
        }

        .transaction-id {
            font-family: 'Courier New', monospace;
            /*background: #e0e7ff;*/
            color: #3730a3;
            padding: 6px 0px;
            /*border-radius: 6px;*/
            font-size: 13px;
            font-weight: 600;
            /*border: 1px solid #c7d2fe;*/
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

        /* Special styling for full-width items */
        .info-item.full-width {
            grid-column: span 2;
        }

        .info-item.highlight {
            background: linear-gradient(135deg, #f0f9ff, #e0f2fe);
            border-color: #0284c7;
        }

        /* Bill specific styles - Updated */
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

        /* Responsive updates */
        @media (max-width: 768px) {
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
    </style>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <div class="sidebar">
                <div class="sidebar-content">
                    <h2>EV Station</h2>
                    <nav class="nav-menu">
                        <button class="nav-item" onclick="setCurrentPage('dashboard')">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                            <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                            </svg>
                            Dashboard
                        </button>
                        <button class="nav-item active" onclick="setCurrentPage('history')">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M3 3v5h5M3.05 13a9 9 0 1 0 1.5-5.2l-2 2H3"/>
                            </svg>
                            Lịch sử
                        </button>
                        <button class="nav-item" onclick="setCurrentPage('profile')">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                            <circle cx="12" cy="7" r="4"/>
                            </svg>
                            Hồ sơ
                        </button>
                    </nav>
                </div>
            </div>

            <div class="main-content">
                <div class="content-wrapper">
                    <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="back-btn">← Back</a>

                    <!-- Success/Error Messages -->
                    <c:if test="${not empty error}">
                        <div class="error-msg">${error}</div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">${SUCCESS}</div>
                    </c:if>

                    <!-- Page Header -->
                    <div class="page-header">
                        <h1 class="page-title">Lịch sử giao dịch</h1>
                        <div class="balance-info">
                            <p class="balance-label">Số dư tài khoản</p>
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
                            <button class="filter-tab active" onclick="filterTransactions('all')">Tất cả</button>
                            <button class="filter-tab" onclick="filterTransactions('completed')">Hoàn thành</button>
                            <button class="filter-tab" onclick="filterTransactions('pending')">Đang xử lý</button>
                            <button class="filter-tab" onclick="filterTransactions('failed')">Thất bại</button>
                            <button class="filter-tab" onclick="filterTransactions('cancelled')">Đã hủy</button>
                        </div>

                        <div class="date-filters">
                            <span class="date-range">
                                <svg width="16" height="16" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/>
                                </svg>
                                Từ ngày:
                            </span>
                            <input type="date" class="date-input" id="startDate" value="2024-10-01">
                            <span>đến</span>
                            <input type="date" class="date-input" id="endDate" value="2024-10-06">
                        </div>
                    </div>

                    <!-- Transaction Table -->
                    <div class="transaction-section">
                        <div class="table-container">

                            <table class="transaction-table">
                                <thead>
                                    <tr>
                                        <th>Thời gian</th>
                                        <th>Trạm sạc</th>
                                        <th>KWh</th>
                                        <th>Tổng tiền</th>
                                        <th>Trạng thái</th>
                                        <th>Phương thức thanh toán</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.transactions}">
                                            <c:forEach var="t" items="${sessionScope.transactions}">
                                                <tr class="transaction-row" data-status="${t.status}">
                                                    <!--Time--> 
                                                    <td><fmt:formatDate value="${t.createdAt}" pattern="dd/MM/yyyy HH:mm" /></td>

                                                    <!--Station Name-->
                                                    <td>
                                                        <c:if test="${not empty t.stationName}">
                                                            <c:out value="${t.stationName}" />
                                                        </c:if>
                                                    </td>

                                                    <!--KWH Consumed-->
                                                    <td>
                                                        <c:if test="${not empty t.energyDeliveredKWH}">
                                                            <fmt:formatNumber value="${t.energyDeliveredKWH}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
                                                        </c:if>
                                                    </td>


                                                    <!--Total Amount-->
                                                    <td>
                                                        <fmt:formatNumber value="${t.amount}" type="currency" currencySymbol="₫"/>
                                                    </td>

                                                    <!--Status-->
                                                    <td>
<!--                                                <span class="status-badge ${t.status}">
                                                        <c:choose>
                                                            <c:when test="${transaction.status == 'completed'}">Hoàn thành</c:when>
                                                            <c:when test="${transaction.status == 'pending'}">Đang xử lý</c:when>
                                                            <c:when test="${transaction.status == 'failed'}">Thất bại</c:when>
                                                            <c:when test="${transaction.status == 'cancelled'}">Đã hủy</c:when>
                                                            <c:otherwise>${transaction.status}</c:otherwise>
                                                        </c:choose>
                                                    </span>-->

                                                        <span class="status-badge ${fn:toLowerCase(t.status)}">
                                                            <c:choose>
                                                                <c:when test="${t.status == 'COMPLETED'}">Hoàn thành</c:when>
                                                                <c:when test="${t.status == 'PENDING'}">Đang xử lý</c:when>
                                                                <c:when test="${t.status == 'FAILED'}">Thất bại</c:when>
                                                                <c:when test="${t.status == 'CANCELLED'}">Đã hủy</c:when>
                                                                <c:otherwise>${t.status}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>

                                                    <!--Transaction Type-->
                                                    <td>
                                                        <span class="payment-badge">
                                                            <c:choose>
                                                                <c:when test="${t.transactionType == 'CHARGE_PAYMENT'}">Charge payment</c:when>
                                                                <c:when test="${t.transactionType == 'WALLET_TOPUP'}">Wallet topup</c:when>
                                                                <c:when test="${t.transactionType == 'REFUND'}">Refund</c:when>
                                                                <c:otherwise>-</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>

                                                    <!-- Action -->
                                                    <td>
                                                        <form action="TransactionDetailsServlet" method="get">
                                                            <input type="hidden" name="transactionId" value="${t.transactionId}" />
                                                            <button type="button" class="detail-btn"
                                                                    data-id="${t.transactionId}"
                                                                    data-createdAt="<fmt:formatDate value='${t.createdAt}' pattern='dd/MM/yyyy HH:mm'/>"
                                                                    data-stationName="${t.stationName}"
                                                                    data-poleChargingType="${t.poleName} / ${t.chargingType}"
                                                                    data-licensePlate="${t.licensePlate}"
                                                                    data-energyDeliveredKWH="${t.energyDeliveredKWH}"
                                                                    data-amount="<fmt:formatNumber value='${t.amount}' type='currency' currencySymbol='₫'/>"
                                                                    data-status="<c:choose>
                                                                        <c:when test='${t.status == "COMPLETED"}'>Hoàn thành</c:when>
                                                                        <c:when test='${t.status == "PENDING"}'>Đang xử lý</c:when>
                                                                        <c:when test='${t.status == "FAILED"}'>Thất bại</c:when>
                                                                        <c:when test='${t.status == "CANCELLED"}'>Đã hủy</c:when>
                                                                        <c:otherwise>${t.status}</c:otherwise>
                                                                    </c:choose>"
                                                                    data-transactionType="<c:choose>
                                                                        <c:when test='${t.transactionType == "CHARGE_PAYMENT"}'>Charge payment</c:when>
                                                                        <c:when test='${t.transactionType == "WALLET_TOPUP"}'>Wallet topup</c:when>
                                                                        <c:when test='${t.transactionType == "REFUND"}'>Refund</c:when>
                                                                        <c:otherwise>-</c:otherwise>
                                                                    </c:choose>"
                                                                    onclick="openModal(this)">
                                                                Details & Bill
                                                            </button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="7" class="empty-state">
                                                    <p>Không có dữ liệu giao dịch</p>
                                                    <small>Hãy thực hiện giao dịch sạc điện đầu tiên của bạn!</small>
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

                    <!-- Close button -->
                    <!--<span style="position:absolute; top:10px; right:15px; cursor:pointer;" onclick="closeModal()">X</span>-->
                    <button class="close-btn" onclick="closeModal()">&times;</button>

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

                    <!-- Detail Content -->
                    <div id="detailContent" class="detail-content active">
                        <div class="info-grid">
                            <div class="info-item">
                                <span class="info-label">Mã giao dịch</span>
                                <span class="info-value transaction-id" id="modalTransactionId">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Thời gian</span>
                                <span class="info-value" id="modalCreatedAt">-</span>
                            </div>
                            <div class="info-item" id="modalStationP">
                                <span class="info-label">Trạm sạc</span>
                                <span class="info-value" id="modalStationName">-</span>
                            </div>
                            <div class="info-item" id="modalPoleP">
                                <span class="info-label">Cổng/Loại sạc</span>
                                <span class="info-value" id="modalPoleChargingType">-</span>
                            </div>
                            <div class="info-item" id="modalLicenseP">
                                <span class="info-label">Biển số xe</span>
                                <span class="info-value" id="modalLicensePlate">-</span>
                            </div>
                            <div class="info-item" id="modalKwhP">
                                <span class="info-label">kWh sạc được</span>
                                <span class="info-value" id="modalEnergyDeliveredKWH">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Tổng tiền</span>
                                <span class="info-value amount-highlight" id="modalAmount">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Trạng thái</span>
                                <span class="info-value" id="modalStatus">-</span>
                            </div>
                            <div class="info-item" style="grid-column: span 2;">
                                <span class="info-label">Phương thức thanh toán</span>
                                <span class="info-value" id="modalTransactionType">-</span>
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

            <script>
                // Current page state
                let currentPage = 'history';
                let currentView = 'detail';

                // Set current page
                function setCurrentPage(page) {
                    currentPage = page;

                    // Update navigation active state
                    document.querySelectorAll('.nav-item').forEach(item => {
                        item.classList.remove('active');
                    });

                    // Set active item
                    const navItems = document.querySelectorAll('.nav-item');
                    if (page === 'dashboard')
                        navItems[0].classList.add('active');
                    else if (page === 'history')
                        navItems[1].classList.add('active');
                    else if (page === 'profile')
                        navItems[2].classList.add('active');
                }

                // Filter transactions
                function filterTransactions(status) {
                    // Update filter tabs
                    document.querySelectorAll('.filter-tab').forEach(tab => {
                        tab.classList.remove('active');
                    });
                    event.target.classList.add('active');

                    // Filter table rows
//                    const rows = document.querySelectorAll('.transaction-row');
//                    rows.forEach(row => {
//                        if (status === 'all' || row.dataset.status === status) {
//                            row.style.display = '';
//                        } else {
//                            row.style.display = 'none';
//                        }
//                    });
                    rows.forEach(row => {
                        const rowStatus = row.dataset.status.toLowerCase(); // COMPELTED → completed
                        if (status === 'all' || rowStatus === status) {
                            row.style.display = '';
                        } else {
                            row.style.display = 'none';
                        }
                    });
                }

                // Open modal - giữ nguyên logic cũ
                function openModal(button) {
                    document.getElementById("transactionModal").style.display = "block";

                    // Reset to detail view
                    switchToDetail();

                    // Populate detail view
                    setInnerText("modalTransactionId", button.dataset.id);
                    setInnerText("modalCreatedAt", button.dataset.createdat);
                    setInnerText("modalAmount", button.dataset.amount);
                    setInnerText("modalTransactionType", button.dataset.transactiontype);
                    setInnerText("modalStatus", button.dataset.status);

                    // Status with styling
//                    const statusElement = document.getElementById("modalStatus");
//                    const status = button.dataset.status || '-';
//                    statusElement.innerText = status.trim();
//
//                    // Remove existing status classes
//                    statusElement.classList.remove('status-completed', 'status-pending', 'status-failed');
//
//                    // Add appropriate status class
//                    if (status.includes('Completed')) {
//                        statusElement.classList.add('status-completed');
//                    } else if (status.includes('Pending')) {
//                        statusElement.classList.add('status-pending');
//                    } else if (status.includes('Failed')) {
//                        statusElement.classList.add('status-failed');
//                    }

                    // Populate bill view
//                    document.getElementById("billTransactionId").innerText = button.dataset.id || '-';
//                    document.getElementById("billCreatedAt").innerText = button.dataset.createdat || '-';
//                    document.getElementById("billAmount").innerText = button.dataset.amount || '-';
//                    document.getElementById("billStatus").innerText = status;
//                    document.getElementById("billTransactionType").innerText = button.dataset.transactiontype || '-';
                    setInnerText("billTransactionId", button.dataset.id);
                    setInnerText("billCreatedAt", button.dataset.createdat);
                    setInnerText("billAmount", button.dataset.amount);
                    setInnerText("billStatus", button.dataset.status);
                    setInnerText("billTransactionType", button.dataset.transactiontype);

                    // Handle conditional fields - giữ nguyên logic cũ
                    toggleField("modalStationP", "modalStationName", button.dataset.stationname);
                    toggleField("modalPoleP", "modalPoleChargingType", button.dataset.polechargingtype, " / ");
                    toggleField("modalLicenseP", "modalLicensePlate", button.dataset.licenseplate);
                    toggleField("modalKwhP", "modalEnergyDeliveredKWH", button.dataset.energydeliveredkwh);
                }

                function toggleField(parentId, valueId, data, excludeValue = null) {
                    const parent = document.getElementById(parentId);
                    const valueElement = document.getElementById(valueId);

                    if (data && data.trim() !== '' && data !== excludeValue) {
                        valueElement.innerText = data;
                        parent.style.display = "flex";
                    } else {
                        parent.style.display = "none";
                }
                }

                // Close modal
                function closeModal() {
                    document.getElementById("transactionModal").style.display = "none";
                }

                // Switch to detail view
                function switchToDetail() {
                    currentView = 'detail';

                    // Update switch UI
                    document.getElementById('detailBtn').classList.add('active');
                    document.getElementById('billBtn').classList.remove('active');
                    document.getElementById('switchSlider').classList.remove('bill');

                    // Update content
                    document.getElementById('detailContent').classList.add('active');
                    document.getElementById('billContent').classList.remove('active');
                }

                // Switch to bill view
                function switchToBill() {
                    currentView = 'bill';

                    // Update switch UI
                    document.getElementById('detailBtn').classList.remove('active');
                    document.getElementById('billBtn').classList.add('active');
                    document.getElementById('switchSlider').classList.add('bill');

                    // Update content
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
