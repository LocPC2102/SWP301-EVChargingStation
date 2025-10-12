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
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/fe.css">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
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
