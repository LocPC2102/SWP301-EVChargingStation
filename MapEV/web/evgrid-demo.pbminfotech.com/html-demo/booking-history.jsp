<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Booking History - EVGrid</title>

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
                color: #333;
            }

            /* ===== FIX: Match sidebar width from profile-manage-sidebar.jsp ===== */
            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* ===== MAIN CONTENT - ADD LEFT MARGIN FOR SIDEBAR ===== */
            .main-content {
                flex: 1;
                margin-left: 256px; /* Match sidebar width */
                display: flex;
                flex-direction: column;
                min-height: 100vh;
                margin-top: 80px;
            }

            .content-wrapper {
                padding: 32px;
                max-width: 1152px;
                width: 100%;
                margin: 0 auto;
            }

            /* ===== TOP PAGE HEADER (STICKY) ===== */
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

            /* ===== PAGE HEADER ===== */
            .page-header {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .page-header h1 {
                margin: 0 0 4px 0;
                font-size: 30px;
                font-weight: 600;
                color: #111827;
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .page-subtitle {
                color: #6b7280;
                font-size: 14px;
                margin: 4px 0 0 0;
            }

            /* ===== BOOKING CARDS ===== */
            .booking-section {
                background: white;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .booking-card {
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 16px;
                background: #f9fafb;
                border-left: 5px solid #10b981;
                transition: all 0.2s;
            }

            .booking-card:hover {
                box-shadow: 0 8px 24px rgba(0,0,0,0.12);
                transform: translateY(-2px);
            }

            .booking-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                padding-bottom: 16px;
                border-bottom: 1px solid #e5e7eb;
            }

            .booking-id {
                font-weight: 600;
                color: #111827;
                font-size: 18px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .booking-status {
                padding: 6px 14px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                text-transform: capitalize;
            }

            .status-active {
                background: linear-gradient(135deg, #ecfdf5, #d1fae5);
                color: #059669;
                border: 1px solid #10b981;
            }
            .status-confirmed {
                background: #fef3c7;
                color: #92400e;
                border: 1px solid #fbbf24;
            }
            .status-completed {
                background: #d1fae5;
                color: #065f46;
                border: 1px solid #10b981;
            }
            .status-cancelled {
                background: #fee2e2;
                color: #991b1b;
                border: 1px solid #ef4444;
            }
            .status-expired {
                background: #fff3cd;
                color: #856404;
                border: 1px solid #ffc107;
            }

            .booking-details {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
                margin-bottom: 16px;
            }

            .detail-item {
                display: flex;
                flex-direction: column;
            }

            .detail-label {
                font-size: 12px;
                font-weight: 600;
                color: #6b7280;
                margin-bottom: 6px;
                display: flex;
                align-items: center;
                gap: 6px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .detail-value {
                font-size: 15px;
                color: #111827;
                font-weight: 500;
            }

            .booking-actions {
                display: flex;
                gap: 12px;
                margin-top: 16px;
                padding-top: 16px;
                border-top: 1px solid #e5e7eb;
            }

            .action-btn {
                padding: 10px 20px;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s;
            }

            .btn-cancel {
                background: #dc2626;
                color: white;
            }

            .btn-cancel:hover {
                background: #b91c1c;
                transform: scale(1.02);
            }

            /* ===== EMPTY STATE ===== */
            .no-bookings {
                text-align: center;
                padding: 80px 40px;
                background: white;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .empty-icon {
                font-size: 80px;
                margin-bottom: 24px;
                opacity: 0.7;
            }

            .empty-title {
                font-size: 24px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 12px;
            }

            .empty-text {
                color: #6b7280;
                font-size: 16px;
                line-height: 1.6;
                margin-bottom: 24px;
            }

            .empty-text a {
                color: #10b981;
                text-decoration: none;
                font-weight: 600;
                border-bottom: 2px solid #10b981;
                transition: all 0.2s;
            }

            .empty-text a:hover {
                color: #059669;
                border-bottom-color: #059669;
            }

            /* ===== SUCCESS/ERROR MESSAGES ===== */
            .success-msg {
                background: #d1fae5;
                border: 1px solid #a7f3d0;
                color: #065f46;
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 24px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: 500;
            }

            .error-msg {
                background: #fee2e2;
                border: 1px solid #fca5a5;
                color: #991b1b;
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 24px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: 500;
            }

            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    width: 100%;
                    padding: 0;
                }

                .content-wrapper {
                    padding: 24px;
                }

                .booking-details {
                    grid-template-columns: repeat(2, 1fr);
                }
            }

            @media (max-width: 768px) {
                .content-wrapper {
                    padding: 20px;
                }

                .booking-details {
                    grid-template-columns: 1fr;
                }

                .booking-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 12px;
                }

                .page-header h1 {
                    font-size: 24px;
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
        <fmt:setLocale value="vi_VN" />
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="bookings" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>
            <c:set var="pageTitle" value="Booking History" scope="request"/>
            <%@ include file="profile-manage-header.jsp" %>
            <!-- Main Content -->
            <div class="main-content">
                <!-- Page Header Top (Sticky) -->
                <div class="page-header-top">
                    <div class="page-header-left">
                        <p class="page-breadcrumb">Pages / Booking History</p>
                        <div class="page-title-wrapper">
                            <h1 class="page-title-main">Booking History</h1>
                            <c:if test="${sessionScope.user.status == 'ACTIVE'}">
                                <span class="verified-badge">
                                    <i class='bx bx-badge-check'></i>
                                    Verified Account
                                </span>
                            </c:if>
                        </div>
                    </div>
                    <div class="page-header-right">
                        <button type="button" class="find-station-btn" onclick="window.location.href = 'map.jsp'">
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
                        <div class="error-msg">
                            <svg width="20" height="20" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z"/>
                            </svg>
                            ${error}
                        </div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">
                            <svg width="20" height="20" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/>
                            </svg>
                            ${SUCCESS}
                        </div>
                        <c:remove var="SUCCESS" scope="session"/>
                    </c:if>

                    <!-- Page Header -->
                    <div class="page-header">
                        <h1>
                            <svg width="28" height="28" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <rect x="3" y="4" width="18" height="18" rx="2" ry="2"/>
                            <line x1="16" y1="2" x2="16" y2="6"/>
                            <line x1="8" y1="2" x2="8" y2="6"/>
                            <line x1="3" y1="10" x2="21" y2="10"/>
                            </svg>
                            Booking History
                        </h1>
                        <p class="page-subtitle">Track all your EV charging station bookings</p>
                    </div>

                    <!-- Bookings Section -->
                    <div class="booking-section">
                        <c:choose>
                            <c:when test="${not empty bookings}">
                                <c:forEach var="booking" items="${bookings}">
                                    <div class="booking-card">
                                        <div class="booking-header">
                                            <div class="booking-id">
                                                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                <path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                                                </svg>
                                                Booking #${booking.bookingId.substring(0, 8).toUpperCase()}
                                            </div>
                                            <span class="booking-status status-${booking.status.toLowerCase()}">
                                                ${booking.status}
                                            </span>
                                        </div>

                                        <div class="booking-details">
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                                                    <circle cx="12" cy="10" r="3"/>
                                                    </svg>
                                                    Station
                                                </span>
                                                <span class="detail-value">${booking.stationName}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <rect x="3" y="8" width="18" height="12" rx="2"/>
                                                    <path d="M7 8V6a3 3 0 0 1 6 0v2"/>
                                                    </svg>
                                                    Pole
                                                </span>
                                                <span class="detail-value">${booking.poleName}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/>
                                                    </svg>
                                                    Connector Type
                                                </span>
                                                <span class="detail-value">${booking.connectorType}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/>
                                                    </svg>
                                                    Power Rating
                                                </span>
                                                <span class="detail-value">${booking.maxPowerKW} kW</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polyline points="12 6 12 12 16 14"/>
                                                    </svg>
                                                    Start Time
                                                </span>
                                                <span class="detail-value">
                                                    <fmt:formatDate value="${booking.startTime}" pattern="dd/MM/yyyy HH:mm" />
                                                </span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polyline points="12 6 12 12 16 14"/>
                                                    </svg>
                                                    End Time
                                                </span>
                                                <span class="detail-value">
                                                    <fmt:formatDate value="${booking.endTime}" pattern="dd/MM/yyyy HH:mm" />
                                                </span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <line x1="12" y1="1" x2="12" y2="23"/>
                                                    <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/>
                                                    </svg>
                                                    Booking Fee
                                                </span>
                                                <span class="detail-value" style="color: #10b981; font-weight: 600;">
                                                    <fmt:formatNumber value="${booking.bookingFee}" pattern="#,###" /> VND
                                                </span>
                                            </div>
                                        </div>

                                        <c:if test="${booking.status == 'Active'}">
                                            <div class="booking-actions">
                                                <button class="action-btn btn-cancel" onclick="cancelBooking('${booking.bookingId}')">
                                                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <line x1="18" y1="6" x2="6" y2="18"/>
                                                    <line x1="6" y1="6" x2="18" y2="18"/>
                                                    </svg>
                                                    Cancel Booking
                                                </button>
                                            </div>
                                        </c:if>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="no-bookings">
                                    <div class="empty-icon">📅</div>
                                    <h2 class="empty-title">No Bookings Yet</h2>
                                    <p class="empty-text">
                                        You haven't made any bookings yet.<br>
                                        <a href="${pageContext.request.contextPath}/map.jsp">
                                            Find a charging station
                                        </a> to get started!
                                    </p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function toggleUserMenu() {
                const dropdown = document.getElementById('userMenuDropdown');
                dropdown.classList.toggle('show');
            }

            // Close dropdown when clicking outside
            window.addEventListener('click', function (e) {
                if (!e.target.matches('.user-menu-trigger') && !e.target.closest('.user-menu-trigger')) {
                    const dropdown = document.getElementById('userMenuDropdown');
                    if (dropdown && dropdown.classList.contains('show')) {
                        dropdown.classList.remove('show');
                    }
                }
            });

            function cancelBooking(bookingId) {
                if (confirm('⚠️ Are you sure you want to cancel this booking?\n\nYour booking fee (15.000 VND) will be lost.')) {
                    fetch('${pageContext.request.contextPath}/BookingController', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded',
                        },
                        body: 'action=cancel&bookingId=' + encodeURIComponent(bookingId)
                    })
                            .then(response => response.json())
                            .then(data => {
                                if (data.success) {
                                    alert('✅ Booking cancelled successfully!');
                                    location.reload();
                                } else {
                                    alert('❌ Cancellation failed: ' + data.message);
                                }
                            })
                            .catch(error => {
                                console.error('Error:', error);
                                alert('❌ An error occurred while cancelling your booking.');
                            });
                }
            }

            // Auto-refresh every 30 seconds to check for expired bookings
            setInterval(() => {
                location.reload();
            }, 30000);
        </script>
    </body>
</html>
