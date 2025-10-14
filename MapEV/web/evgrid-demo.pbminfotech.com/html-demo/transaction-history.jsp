<%-- 
    Document   : transaction-history.jsp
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
                color: #9ca3af;
                float: right;
                font-size: 28px;
                font-weight: bold;
                cursor: pointer;
                transition: color 0.3s ease;
                line-height: 1;
            }
            
            .close-btn:hover {
                color: #1f2937;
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
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="history" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="main-content">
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
                            <button class="filter-tab" onclick="filterTransactions('pending')">Processing</button>
                            <button class="filter-tab" onclick="filterTransactions('failed')">Failure</button>
                            <button class="filter-tab" onclick="filterTransactions('cancelled')">Cancelled</button>
                        </div>

                        <div class="date-filters">
                            <span class="date-range">
                                <svg width="16" height="16" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/>
                                </svg>
                                From the date:
                            </span>
                            <input type="date" class="date-input" id="startDate" value="2024-10-01">
                            <span>to</span>
                            <input type="date" class="date-input" id="endDate" value="2024-10-06">
                        </div>
                    </div>

                    <!-- Transaction Table -->
                    <div class="transaction-section">
                        <div class="table-container">
                            <table class="transaction-table">
                                <thead>
                                    <tr>
                                        <th>Time</th>
                                        <th>Station</th>
                                        <th>KWh</th>
                                        <th>Total amount</th>
                                        <th>Status</th>
                                        <th>Payment method</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.transactions}">
                                            <c:forEach var="t" items="${sessionScope.transactions}">
                                                <tr class="transaction-row" data-status="${fn:toLowerCase(t.status)}">
                                                    <td><fmt:formatDate value="${t.createdAt}" pattern="dd/MM/yyyy HH:mm" /></td>
                                                    <td>
                                                        <c:if test="${not empty t.stationName}">
                                                            <c:out value="${t.stationName}" />
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <c:if test="${not empty t.energyDeliveredKWH}">
                                                            <fmt:formatNumber value="${t.energyDeliveredKWH}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <fmt:formatNumber value="${t.amount}" type="currency" currencySymbol="₫"/>
                                                    </td>
                                                    <td>
                                                        <span class="status-badge ${fn:toLowerCase(t.status)}">
                                                            <c:choose>
                                                                <c:when test="${t.status == 'COMPLETED'}">Completed</c:when>
                                                                <c:when test="${t.status == 'PENDING'}">Processing</c:when>
                                                                <c:when test="${t.status == 'FAILED'}">Failure</c:when>
                                                                <c:when test="${t.status == 'CANCELLED'}">Cancelled</c:when>
                                                                <c:otherwise>${t.status}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>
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
                                                                        <c:when test='${t.status == "COMPLETED"}'>Completed</c:when>
                                                                        <c:when test='${t.status == "PENDING"}'>Processing</c:when>
                                                                        <c:when test='${t.status == "FAILED"}'>Failure</c:when>
                                                                        <c:when test='${t.status == "CANCELLED"}'>Cancelled</c:when>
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
        </div>

        <script>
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
                document.getElementById("transactionModal").style.display = "block";
                switchToDetail();

                setInnerText("modalTransactionId", button.dataset.id);
                setInnerText("modalCreatedAt", button.dataset.createdat);
                setInnerText("modalAmount", button.dataset.amount);
                setInnerText("modalTransactionType", button.dataset.transactiontype);
                setInnerText("modalStatus", button.dataset.status);

                setInnerText("billTransactionId", button.dataset.id);
                setInnerText("billCreatedAt", button.dataset.createdat);
                setInnerText("billAmount", button.dataset.amount);
                setInnerText("billStatus", button.dataset.status);
                setInnerText("billTransactionType", button.dataset.transactiontype);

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
