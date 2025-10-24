<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\Staff-money-management.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cash Topup - Staff Dashboard</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background: #f3f4f6;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            .main-content {
                flex: 1;
                overflow-x: hidden;
            }

            .money-container {
                padding: 24px;
                max-width: 1400px;
                margin: 0 auto;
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
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            }

            .stat-label {
                color: #6B7280;
                font-size: 14px;
                margin-bottom: 8px;
            }

            .stat-value {
                color: #111827;
                font-size: 28px;
                font-weight: 700;
            }

            .topup-section {
                background: white;
                padding: 32px;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                margin-bottom: 30px;
            }

            .section-title {
                font-size: 20px;
                font-weight: 600;
                margin-bottom: 24px;
                color: #111827;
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
                border: 1px solid #D1D5DB;
                border-radius: 8px;
                font-size: 14px;
            }

            .form-input:focus {
                outline: none;
                border-color: #10B981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .btn {
                padding: 12px 24px;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                cursor: pointer;
                border: none;
                transition: all 0.2s;
                text-decoration: none;
                display: inline-block;
            }

            .btn-primary {
                background: #10B981;
                color: white;
            }

            .btn-primary:hover {
                background: #059669;
            }

            .btn-secondary {
                background: #6B7280;
                color: white;
            }

            .btn-secondary:hover {
                background: #4B5563;
            }

            .btn-disabled {
                background: #D1D5DB;
                color: #9CA3AF;
                cursor: not-allowed;
            }

            .btn-disabled:hover {
                background: #D1D5DB;
            }

            .user-info-card {
                background: #F3F4F6;
                padding: 20px;
                border-radius: 8px;
                margin: 20px 0;
            }

            .user-info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
            }

            .info-item {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .info-label {
                font-size: 12px;
                color: #6B7280;
            }

            .info-value {
                font-size: 14px;
                font-weight: 500;
                color: #111827;
            }

            .status-badge {
                display: inline-block;
                padding: 4px 12px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: 600;
            }

            .status-active {
                background: #D1FAE5;
                color: #065F46;
            }

            .status-pending {
                background: #FEF3C7;
                color: #92400E;
            }

            .status-inactive {
                background: #FEE2E2;
                color: #991B1B;
            }

            .history-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            .history-table th {
                background: #F9FAFB;
                padding: 12px;
                text-align: left;
                font-size: 12px;
                font-weight: 600;
                color: #6B7280;
                border-bottom: 1px solid #E5E7EB;
            }

            .history-table td {
                padding: 12px;
                font-size: 14px;
                border-bottom: 1px solid #E5E7EB;
            }

            .history-table tbody tr:hover {
                background: #F9FAFB;
            }

            .alert {
                padding: 12px 16px;
                border-radius: 8px;
                margin-bottom: 20px;
                font-size: 14px;
            }

            .alert-success {
                background: #D1FAE5;
                color: #065F46;
                border: 1px solid #10B981;
            }

            .alert-error {
                background: #FEE2E2;
                color: #991B1B;
                border: 1px solid #EF4444;
            }

            .alert-warning {
                background: #FEF3C7;
                color: #92400E;
                border: 1px solid #F59E0B;
            }

            .alert-info {
                background: #DBEAFE;
                color: #1E40AF;
                border: 1px solid #3B82F6;
            }

            .pending-notice {
                background: #FFF7ED;
                border: 2px solid #F59E0B;
                border-radius: 8px;
                padding: 16px;
                margin: 20px 0;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .pending-notice svg {
                flex-shrink: 0;
                color: #F59E0B;
            }

            .pending-notice-text {
                flex: 1;
            }

            .pending-notice-title {
                font-weight: 600;
                color: #92400E;
                margin-bottom: 4px;
            }

            .pending-notice-desc {
                font-size: 14px;
                color: #92400E;
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <jsp:include page="staff-sidebar.jsp" />

            <!-- Main Content -->
            <div class="main-content">
                <div class="money-container">
                    <!-- Success/Error Messages -->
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

                    <!-- Statistics -->
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-label">Number of Top-ups Today</div>
                            <div class="stat-value">${todayTopupCount != null ? todayTopupCount : 0}</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Today’s Total Top-ups</div>
                            <div class="stat-value">
                                <fmt:formatNumber value="${todayTotalAmount != null ? todayTotalAmount : 0}" 
                                                  pattern="#,##0" /> VND
                            </div>
                        </div>
                    </div>

                    <!-- Topup Form -->
                    <div class="topup-section">
                        <h2 class="section-title">Cash Top-up</h2>

                        <!-- Find User Form -->
                        <form action="${pageContext.request.contextPath}/CashTopupController" method="POST">
                            <input type="hidden" name="action" value="findUser">

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">CCCD Number<span style="color: red;">*</span></label>
                                    <div style="display: flex; gap: 12px;">
                                        <input type="text" name="cccd" class="form-input" 
                                               placeholder="Enter CCCD number" required 
                                               value="${sessionScope.foundUser != null ? sessionScope.foundUser.cccd : ''}">
                                        <button type="submit" class="btn btn-secondary">Search</button>
                                    </div>
                                </div>
                            </div>
                        </form>

                        <!-- User Info & Topup Form (shown when user is found) -->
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
                                                <c:when test="${sessionScope.foundUser.status == 'Active'}">
                                                    <span class="status-badge status-active">Active</span>
                                                </c:when>
                                                <c:when test="${sessionScope.foundUser.status == 'Pending'}">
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

                            <!-- Check if user status is Pending -->
                            <c:choose>
                                <c:when test="${sessionScope.foundUser.status == 'Pending'}">
                                    <!-- Pending Notice -->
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
                                <c:when test="${sessionScope.foundUser.status != 'Active'}">
                                    <!-- Inactive Notice -->
                                    <div class="alert alert-error">
                                        <strong>Inactive Account</strong><br>
                                        You cannot top up an account with an "${sessionScope.foundUser.status}" status .
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <!-- Topup Form (Only show if Active) -->
                                    <form action="${pageContext.request.contextPath}/CashTopupController" method="POST" 
                                          onsubmit="return confirm('Confirm top-up for ${sessionScope.foundUser.fullName}?');">
                                        <input type="hidden" name="action" value="processTopup">
                                        <input type="hidden" name="userId" value="${sessionScope.foundUser.userId}">

                                        <div class="form-grid">
                                            <div class="form-group">
                                                <label class="form-label">Top-up Amount (VND) <span style="color: red;">*</span></label>
                                                <input type="number" name="amount" class="form-input" 
                                                       placeholder="Enter Amount" min="1000" step="1000" required>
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

                    <!-- History -->
                    <div class="topup-section">
                        <h2 class="section-title">Today's Top-up History</h2>

                        <c:choose>
                            <c:when test="${empty topupHistory}">
                                <p style="text-align: center; color: #6B7280; padding: 40px;">
                                    No top-up transactions today
                                </p>
                            </c:when>
                            <c:otherwise>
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
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>