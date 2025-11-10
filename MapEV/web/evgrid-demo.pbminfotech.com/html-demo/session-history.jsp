<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="dao.ChargingSessionDAO"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Charging History - EV Station</title>
        <!-- Boxicons CSS -->
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'> 
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                color: #111827;
                line-height: 1.6;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            .main-content {
                flex: 1;
                margin-left: 256px;
                padding: 32px;
                background: #f9f9f9;
                margin-top: 80px;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
            }

            /* ===== PAGE HEADER ===== */
            .page-header {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .page-header h1 {
                margin: 0 0 8px 0;
                font-size: 28px;
                font-weight: 700;
                color: #111827;
            }

            .page-header p {
                margin: 0;
                font-size: 14px;
                color: #6b7280;
            }

            /* ===== DATE FILTER ===== */
            .date-filter {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .filter-header {
                display: flex;
                align-items: center;
                gap: 12px;
                margin-bottom: 16px;
            }

            .filter-header h3 {
                font-size: 18px;
                font-weight: 600;
                color: #111827;
            }

            .filter-controls {
                display: flex;
                gap: 16px;
                align-items: center;
                flex-wrap: wrap;
            }

            .date-input-group {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .date-input-group label {
                font-size: 12px;
                font-weight: 500;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .date-input {
                padding: 10px 14px;
                border: 2px solid #e5e7eb;
                border-radius: 8px;
                font-size: 14px;
                color: #111827;
                background: white;
                transition: border-color 0.2s;
            }

            .date-input:focus {
                outline: none;
                border-color: #10b981;
            }

            .btn-filter {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 20px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                white-space: nowrap;
                margin-top: 18px;
            }

            .btn-filter:hover {
                background: linear-gradient(135deg, #059669, #047857);
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            .btn-clear {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 20px;
                background: #f3f4f6;
                color: #374151;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.2s;
                text-decoration: none;
                white-space: nowrap;
                margin-top: 18px;
            }

            .btn-clear:hover {
                background: #e5e7eb;
            }

            /* ===== STATISTICS CARDS ===== */
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr); /* Chỉ 3 cột thay vì 4 */
                gap: 20px;
                margin-bottom: 32px;
            }

            .stat-card {
                background: white;
                padding: 24px;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                text-align: center;
            }

            .stat-value {
                font-size: 32px;
                font-weight: 700;
                color: #10b981;
                margin-bottom: 8px;
            }

            .stat-label {
                font-size: 14px;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                font-weight: 500;
            }

            /* ===== SESSION LIST ===== */
            .session-list {
                background: white;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                overflow: hidden;
            }

            .session-list-header {
                padding: 24px;
                border-bottom: 1px solid #e5e7eb;
                background: #f8fafc;
            }

            .session-list-header h2 {
                font-size: 20px;
                font-weight: 600;
                color: #111827;
            }

            .session-item {
                padding: 24px;
                border-bottom: 1px solid #f3f4f6;
                transition: background-color 0.2s;
            }

            .session-item:hover {
                background-color: #f9fafb;
            }

            .session-item:last-child {
                border-bottom: none;
            }

            .session-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 12px;
            }

            .session-title {
                font-size: 18px;
                font-weight: 600;
                color: #111827;
            }

            .session-status {
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .status-completed {
                background: #d1fae5;
                color: #065f46;
            }

            .status-active {
                background: #dbeafe;
                color: #1e40af;
            }

            .session-details {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
                color: #6b7280;
                font-size: 14px;
            }

            .detail-item {
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .detail-item i {
                color: #10b981;
                font-size: 16px;
            }

            /* ===== EMPTY STATE ===== */
            .empty-state {
                text-align: center;
                padding: 60px 20px;
                color: #6b7280;
            }

            .empty-state i {
                font-size: 64px;
                margin-bottom: 16px;
                color: #d1d5db;
            }

            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    margin-top: 140px;
                }

                .stats-grid {
                    grid-template-columns: 1fr;
                }

                .session-details {
                    grid-template-columns: 1fr;
                }

                .filter-controls {
                    flex-direction: column;
                    align-items: stretch;
                }
            }

            @media (max-width: 768px) {
                .stats-grid {
                    grid-template-columns: 1fr;
                }
                .session-details {
                    grid-template-columns: 1fr; /* [Source 1165] */
                }

                .filter-controls {
                    flex-direction: column; /* [Source 1166] */
                    align-items: stretch;
                }
            }
            /* Toast Notification */
            .toast-container {
                position: fixed;
                top: 24px;
                right: 24px;
                z-index: 9999;
                display: flex;
                flex-direction: column;
                gap: 12px;
                pointer-events: none;
            }

            .toast {
                pointer-events: auto;
                background: rgba(255, 255, 255, 0.8); /* Màu trắng với độ trong suốt 80% */
                backdrop-filter: blur(10px); /* Làm mờ nền phía sau */
                border-radius: 12px;
                padding: 16px 20px;
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
                display: flex;
                align-items: center;
                gap: 12px;
                min-width: 320px;
                max-width: 400px;
                animation: slideIn 0.3s ease-out;
                border-left: 4px solid #10b981;
            }

            .toast.toast-error {
                border-left-color: #ef4444;
            }

            .toast.toast-hiding {
                animation: slideOut 0.3s ease-in forwards;
            }

            @keyframes slideIn {
                from {
                    transform: translateX(400px);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }

            @keyframes slideOut {
                from {
                    transform: translateX(0);
                    opacity: 1;
                }
                to {
                    transform: translateX(400px);
                    opacity: 0;
                }
            }

            .toast-icon {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
            }

            .toast-icon.error {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
            }

            .toast-icon svg {
                width: 20px;
                height: 20px;
                color: #059669;
            }

            .toast-icon.error svg {
                color: #dc2626;
            }

            .toast-content {
                flex: 1;
            }

            .toast-title {
                font-size: 15px;
                font-weight: 600;
                color: #1f2937;
                margin: 0 0 4px 0;
            }

            .toast-message {
                font-size: 13px;
                color: #6b7280;
                margin: 0;
            }

            .toast-close {
                width: 28px;
                height: 28px;
                border: none;
                background: #f3f4f6;
                border-radius: 6px;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.2s ease;
                flex-shrink: 0;
            }

            .toast-close:hover {
                background: #e5e7eb;
            }

            .toast-close svg {
                width: 16px;
                height: 16px;
                color: #6b7280;
            }

            .toast-progress {
                position: absolute;
                bottom: 0;
                left: 0;
                height: 3px;
                background: #10b981;
                border-radius: 0 0 12px 12px;
                animation: progress 8s linear forwards;
            }

            .toast-progress.error {
                background: #ef4444;
            }

            @keyframes progress {
                from {
                    width: 100%;
                }
                to {
                    width: 0%;
                }
            }

            /* Pagination Styles */
            .pagination-container {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-top: 24px;
                padding: 20px 0;
                border-top: 1px solid #e5e7eb;
                flex-wrap: wrap;
                gap: 16px;
                background: white;
                border-radius: 0 0 16px 16px;
                padding: 24px;
            }

            .pagination-info {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
            }

            .pagination-controls {
                display: flex;
                gap: 8px;
                align-items: center;
            }

            .page-btn {
                min-width: 40px;
                height: 40px;
                display: flex;
                align-items: center;
                justify-content: center;
                border: 1px solid #d1d5db;
                background: white;
                color: #374151;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                text-decoration: none;
                transition: all 0.3s ease;
                cursor: pointer;
                padding: 0 12px;
            }

            .page-btn:hover {
                background: #f9fafb;
                border-color: #10b981;
                color: #10b981;
            }

            .page-btn.active {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border-color: #10b981;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }

            .page-btn i {
                font-size: 18px;
            }

            .jump-to-page {
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .jump-to-page span {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
            }

            .jump-to-page input {
                width: 60px;
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                text-align: center;
            }

            .jump-to-page input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .jump-btn {
                padding: 8px 16px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .jump-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }
        </style>
    </head>
    <body>
        <div class="toast-container" id="toastContainer"></div>
        <fmt:setLocale value="vi_VN" />
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="sessions" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>
            <c:set var="pageTitle" value="Session History" scope="request"/>
            <%@ include file="profile-manage-header.jsp" %>
            <!-- Main Content -->
            <div class="main-content">
                <div class="container">
                    <!-- Date Filter -->
                    <div class="date-filter">
                        <div class="filter-header">
                            <i class='bx bx-filter'></i>
                            <h3>Filter by Date Range</h3>
                        </div>
                        <form method="GET" action="ChargingSessionController" class="filter-controls">
                            <input type="hidden" name="action" value="history">

                            <div class="date-input-group">
                                <label for="startDate">From Date</label>
                                <input type="date" id="startDate" name="startDate" class="date-input" 
                                       value="${param.startDate}">
                            </div>

                            <div class="date-input-group">
                                <label for="endDate">To Date</label>
                                <input type="date" id="endDate" name="endDate" class="date-input" 
                                       value="${param.endDate}">
                            </div>

                            <button type="submit" class="btn-filter">
                                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                <path d="M22 3H2l8 9.46V19l4 2v-8.54L22 3z"/>
                                </svg> 
                                Filter
                            </button>

                            <button type="button" class="btn-clear" onclick="clearFilter()">
                                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                <line x1="18" y1="6" x2="6" y2="18"/>
                                <line x1="6" y1="6" x2="18" y2="18"/>
                                </svg> 
                                Clear
                            </button>
                        </form>
                    </div>

                    <!-- Statistics -->
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-value">${totalSessions}</div>
                            <div class="stat-label">Total Sessions</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-value">
                                <fmt:formatNumber value="${totalEnergyConsumed}" pattern="#,##0.0" /> kWh
                            </div>
                            <div class="stat-label">Total Energy</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-value">
                                <fmt:formatNumber value="${totalAmountSpent}" pattern="#,##0" /> VND
                            </div>
                            <div class="stat-label">Total Cost</div>
                        </div>
                    </div>

                    <!-- Session List -->
                    <div class="session-list">
                        <div class="session-list-header">
                            <h2>
                                <c:choose>
                                    <c:when test="${not empty param.startDate and not empty param.endDate}">
                                        Charging Sessions 
                                        (<fmt:parseDate value="${param.startDate}" pattern="yyyy-MM-dd" var="startDateParsed"/>
                                        <fmt:formatDate value="${startDateParsed}" pattern="dd/MM/yyyy"/> - 
                                        <fmt:parseDate value="${param.endDate}" pattern="yyyy-MM-dd" var="endDateParsed"/>
                                        <fmt:formatDate value="${endDateParsed}" pattern="dd/MM/yyyy"/>)
                                    </c:when>
                                    <c:otherwise>
                                        All Charging Sessions
                                    </c:otherwise>
                                </c:choose>
                            </h2>
                        </div>

                        <c:choose>
                            <c:when test="${not empty allSessions}">
                                <c:forEach var="session" items="${allSessions}">
                                    <div class="session-item">
                                        <div class="session-header">
                                            <div class="session-title">
                                                ${session.stationName} - ${session.poleName}
                                            </div>
                                            <div class="session-status ${session.status == 'Completed' ? 'status-completed' : 'status-active'}">
                                                ${session.status == 'Completed' ? 'Completed' : 'Active'}
                                            </div>
                                        </div>

                                        <div class="session-details">
                                            <div class="detail-item">
                                                <i class='bx bx-car'></i>
                                                <span>${session.vehicleName} (${session.licensePlate})</span>
                                            </div>
                                            <div class="detail-item">
                                                <i class='bx bx-plug'></i>
                                                <span>${session.connectorType}</span>
                                            </div>
                                            <div class="detail-item">
                                                <i class='bx bx-time'></i>
                                                <span>
                                                    <fmt:formatDate value="${session.startTime}" pattern="dd/MM/yyyy HH:mm" />
                                                    <c:if test="${session.endTime != null}">
                                                        - <fmt:formatDate value="${session.endTime}" pattern="HH:mm" />
                                                    </c:if>
                                                </span>
                                            </div>
                                            <div class="detail-item">
                                                <i class='bx bx-battery'></i>
                                                <span><fmt:formatNumber value="${session.energyDeliveredKWH}" pattern="#,##0.00" /> kWh</span>
                                            </div>
                                            <div class="detail-item">
                                                <i class='bx bx-money'></i>
                                                <span><fmt:formatNumber value="${session.totalCost}" pattern="#,###" /> VND</span>
                                            </div>
                                            <div class="detail-item">
                                                <i class='bx bx-hourglass'></i>
                                                <span>${session.chargingDuration}</span>
                                            </div>
                                            <div class="detail-item">
                                                <i class='bx bx-dollar'></i>
                                                <span><fmt:formatNumber value="${session.appliedPricePerKWH}" pattern="#,###" /> VND/kWh</span>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="empty-state">
                                    <i class='bx bx-battery-low'></i>
                                    <h3>No Charging History Found</h3>
                                    <c:choose>
                                        <c:when test="${not empty param.startDate or not empty param.endDate}">
                                            <p>No charging sessions found in the selected date range.</p>
                                        </c:when>
                                        <c:otherwise>
                                            <p>You haven't started any charging sessions yet. Start charging to view your history here.</p>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <div class="pagination-container">
                            <div class="pagination-info">
                                Showing page ${currentPage} of ${totalPages} 
                                (${totalSessions} total sessions)
                            </div>

                            <div class="pagination-controls">
                                <!-- Build base URL -->
                                <c:choose>
                                    <c:when test="${isFiltered eq true and not empty startDate and not empty endDate}">
                                        <c:set var="baseUrl" value="ChargingSessionController?action=history&startDate=${startDate}&endDate=${endDate}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="baseUrl" value="ChargingSessionController?action=history" />
                                    </c:otherwise>
                                </c:choose>

                                <!-- First Page -->
                                <c:if test="${currentPage > 1}">
                                    <a href="${baseUrl}&page=1" class="page-btn">
                                        <i class='bx bx-chevrons-left'></i>
                                    </a>
                                </c:if>

                                <!-- Previous Page -->
                                <c:if test="${currentPage > 1}">
                                    <a href="${baseUrl}&page=${currentPage - 1}" class="page-btn">
                                        <i class='bx bx-chevron-left'></i>
                                    </a>
                                </c:if>

                                <!-- Page Numbers -->
                                <c:forEach begin="${currentPage - 2 < 1 ? 1 : currentPage - 2}" 
                                           end="${currentPage + 2 > totalPages ? totalPages : currentPage + 2}" 
                                           var="i">
                                    <a href="${baseUrl}&page=${i}" 
                                       class="page-btn ${i == currentPage ? 'active' : ''}">
                                        ${i}
                                    </a>
                                </c:forEach>

                                <!-- Next Page -->
                                <c:if test="${currentPage < totalPages}">
                                    <a href="${baseUrl}&page=${currentPage + 1}" class="page-btn">
                                        <i class='bx bx-chevron-right'></i>
                                    </a>
                                </c:if>

                                <!-- Last Page -->
                                <c:if test="${currentPage < totalPages}">
                                    <a href="${baseUrl}&page=${totalPages}" class="page-btn">
                                        <i class='bx bx-chevrons-right'></i>
                                    </a>
                                </c:if>
                            </div>

                            <!-- Jump to Page -->
                            <div class="jump-to-page">
                                <span>Go to page:</span>
                                <input type="number" 
                                       id="jumpPageInput" 
                                       min="1" 
                                       max="${totalPages}" 
                                       value="${currentPage}"
                                       onkeypress="if (event.key === 'Enter')
                                                   jumpToPage()">
                                <button onclick="jumpToPage()" class="jump-btn">Go</button>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>

        <script>
            function clearFilter() {
                // Clear form and reload without parameters
                window.location.href = 'ChargingSessionController?action=history';
            }

            // Set default dates on page load
            document.addEventListener('DOMContentLoaded', function () {
                const startDateInput = document.getElementById('startDate');
                const endDateInput = document.getElementById('endDate');

                // If no dates are set, set default to last 30 days
                if (!startDateInput.value && !endDateInput.value) {
                    const today = new Date();
                    const thirtyDaysAgo = new Date(today.getTime() - (30 * 24 * 60 * 60 * 1000));

                    endDateInput.value = today.toISOString().split('T')[0];
                    startDateInput.value = thirtyDaysAgo.toISOString().split('T')[0];
                }
            });
        </script>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Check for success/error messages from the server
            <c:if test="${not empty SUCCESS}">
                showToast('Success', '${SUCCESS}', 'success');
            </c:if>
            <c:if test="${not empty ERROR}">
                showToast('Error', '${ERROR}', 'error');
            </c:if>
            });

            function showToast(title, message, type = 'success') {
                const container = document.getElementById('toastContainer');
                const toastId = 'toast-' + Date.now();

                const toast = document.createElement('div');
                toast.className = 'toast' + (type === 'error' ? ' toast-error' : '');
                toast.id = toastId;
                toast.style.position = 'relative';
                const iconSvg = type === 'success'
                        ? '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 13l4 4L19 7"/></svg>'
                        : '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>';
                toast.innerHTML =
                        '<div class="toast-icon ' + (type === 'error' ? 'error' : '') + '">' +
                        iconSvg +
                        '</div>' +
                        '<div class="toast-content">' +
                        '<p class="toast-title">' + title + '</p>' +
                        (message ? '<p class="toast-message">' + message + '</p>' : '') +
                        '</div>' +
                        '<button type="button" class="toast-close" onclick="hideToast(\'' + toastId + '\')">' +
                        '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24">' +
                        '<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>' +
                        '</svg>' +
                        '</button>' +
                        '<div class="toast-progress ' + (type === 'error' ? 'error' : '') + '"></div>';
                container.appendChild(toast);

                // Auto hide after 5 seconds
                setTimeout(function () {
                    hideToast(toastId);
                }, 8000);

            }

            function hideToast(toastId) {
                const toast = document.getElementById(toastId);
                if (toast) {
                    toast.classList.add('toast-hiding');
                    setTimeout(() => {
                        toast.remove();
                    }, 300);
                }
            }

        </script>
        <script>
            function clearFilter() {
                window.location.href = 'ChargingSessionController?action=history';
            }

            // Jump to specific page
            function jumpToPage() {
                const input = document.getElementById('jumpPageInput');
                const page = parseInt(input.value);
                const maxPage = ${totalPages};

                if (page >= 1 && page <= maxPage) {
                    const isFiltered = ${not empty isFiltered and isFiltered};
                    const startDate = '${not empty startDate ? startDate : ""}';
                    const endDate = '${not empty endDate ? endDate : ""}';

                    let url = 'ChargingSessionController?action=history';

                    if (isFiltered && startDate && endDate) {
                        url += '&startDate=' + startDate + '&endDate=' + endDate;
                    }

                    url += '&page=' + page;
                    window.location.href = url;
                } else {
                    showToast('Invalid Page', 'Please enter a page number between 1 and ' + maxPage, 'error');
                }
            }

            // Set default dates on page load
            document.addEventListener('DOMContentLoaded', function () {
                const startDateInput = document.getElementById('startDate');
                const endDateInput = document.getElementById('endDate');

                // If no dates are set, don't set default (show all sessions)
            });
        </script>
    </body>
</html>