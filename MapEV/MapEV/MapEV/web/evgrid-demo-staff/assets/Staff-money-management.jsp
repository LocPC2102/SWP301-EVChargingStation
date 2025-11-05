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
    request.setAttribute("activePage", "money");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cash Topup - Staff Dashboard</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.04);
                border: 1px solid #e5e7eb;
                transition: all 0.3s ease;
            }

            .stat-card:hover {
                box-shadow: 0 8px 24px rgba(0,0,0,0.08);
                transform: translateY(-2px);
            }

            .stat-label {
                color: #6b7280;
                font-size: 14px;
                margin-bottom: 8px;
                font-weight: 500;
            }

            .stat-value {
                color: #1f2937;
                font-size: 28px;
                font-weight: 700;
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

                    <div class="topup-section">
                        <h2 class="section-title">Cash Top-up</h2>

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
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
        <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    </body>
</html>