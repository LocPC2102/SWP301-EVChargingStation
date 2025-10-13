<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\build\web\evgrid-demo.pbminfotech.com\html-demo\booking-history.jsp -->

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking History - EVGrid</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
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
        
        .app-container {
            display: flex;
            min-height: 100vh;
        }
        
        /* ===== MAIN CONTENT ===== */
        .main-content {
            flex: 1;
            padding: 32px;
        }
        
        .content-wrapper {
            max-width: 1152px;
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
            border-left: 5px solid #198754;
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
            padding: 4px 12px;
            border-radius: 16px;
            font-size: 12px;
            font-weight: 500;
            text-transform: capitalize;
        }
        
        .status-active { 
            background: #dbeafe;
            color: #1e40af;
        }
        .status-confirmed { 
            background: #fef3c7;
            color: #92400e;
        }
        .status-completed { 
            background: #d1fae5;
            color: #065f46;
        }
        .status-cancelled { 
            background: #fee2e2;
            color: #991b1b;
        }
        .status-expired { 
            background: #fff3cd;
            color: #856404;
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
            font-weight: 500;
            color: #6b7280;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        
        .detail-value {
            font-size: 14px;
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
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }
        
        .btn-cancel {
            background: #991b1b;
            color: white;
        }
        
        .btn-cancel:hover {
            background: #7f1d1d;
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
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
            border-bottom: 1px solid #2563eb;
            transition: all 0.2s;
        }
        
        .empty-text a:hover {
            color: #1e40af;
            border-bottom-color: #1e40af;
        }
        
        /* ===== SUCCESS/ERROR MESSAGES ===== */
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
        
        /* ===== RESPONSIVE ===== */
        @media (max-width: 768px) {
            .app-container {
                flex-direction: column;
            }
            
            .main-content {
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
        }
    </style>
</head>
<body>
    <div class="app-container">
        <!-- Sidebar -->
        <%@ include file="profile-manage-sidebar.jsp" %>

        <!-- Main Content -->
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
                    <h1>
                        <svg width="24" height="24" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/>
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
                                            <svg width="20" height="20" fill="currentColor" viewBox="0 0 24 24">
                                                <path d="M20 6h-2.18c.11-.31.18-.65.18-1a2.996 2.996 0 0 0-5.5-1.65l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2zm-5-2c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zM9 4c.55 0 1 .45 1 1s-.45 1-1 1-1-.45-1-1 .45-1 1-1zm11 15H4v-2h16v2zm0-5H4V8h5.08L7 10.83 8.62 12 11 8.76l1-1.36 1 1.36L15.38 12 17 10.83 14.92 8H20v6z"/>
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
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z"/>
                                                </svg>
                                                Station
                                            </span>
                                            <span class="detail-value">${booking.stationName}</span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <path d="M20 6h-2.18c.11-.31.18-.65.18-1a2.996 2.996 0 0 0-5.5-1.65l-.5.67-.5-.68C10.96 2.54 10.05 2 9 2 7.34 2 6 3.34 6 5c0 .35.07.69.18 1H4c-1.11 0-1.99.89-1.99 2L2 19c0 1.11.89 2 2 2h16c1.11 0 2-.89 2-2V8c0-1.11-.89-2-2-2z"/>
                                                </svg>
                                                Pole
                                            </span>
                                            <span class="detail-value">${booking.poleName}</span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <path d="M13 0L9 7h4v17l4-7h-4V0z"/>
                                                </svg>
                                                Connector Type
                                            </span>
                                            <span class="detail-value">${booking.connectorType}</span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <path d="M15.5 1h-8C6.12 1 5 2.12 5 3.5v17C5 21.88 6.12 23 7.5 23h8c1.38 0 2.5-1.12 2.5-2.5v-17C18 2.12 16.88 1 15.5 1z"/>
                                                </svg>
                                                Power Rating
                                            </span>
                                            <span class="detail-value">${booking.maxPowerKW} kW</span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polyline points="12,6 12,12 16,14"/>
                                                </svg>
                                                Start Time
                                            </span>
                                            <span class="detail-value">
                                                <fmt:formatDate value="${booking.startTime}" pattern="dd/MM/yyyy HH:mm" />
                                            </span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polyline points="12,6 12,12 16,14"/>
                                                </svg>
                                                End Time
                                            </span>
                                            <span class="detail-value">
                                                <fmt:formatDate value="${booking.endTime}" pattern="dd/MM/yyyy HH:mm" />
                                            </span>
                                        </div>
                                        <div class="detail-item">
                                            <span class="detail-label">
                                                <svg width="12" height="12" fill="currentColor" viewBox="0 0 24 24">
                                                    <path d="M11.8 10.9c-2.27-.59-3-1.2-3-2.15 0-1.09 1.01-1.85 2.7-1.85 1.78 0 2.44.85 2.5 2.1h2.21c-.07-1.72-1.12-3.3-3.21-3.81V3h-3v2.16c-1.94.42-3.5 1.68-3.5 3.61 0 2.31 1.91 3.46 4.7 4.13 2.5.6 3 1.48 3 2.41 0 .69-.49 1.79-2.7 1.79-2.06 0-2.87-.92-2.98-2.1h-2.2c.12 2.19 1.76 3.42 3.68 3.83V21h3v-2.15c1.95-.37 3.5-1.5 3.5-3.55 0-2.84-2.43-3.81-4.7-4.4z"/>
                                                </svg>
                                                Booking Fee
                                            </span>
                                            <span class="detail-value" style="color: #065f46; font-weight: 600;">
                                                <fmt:formatNumber value="${booking.bookingFee}" pattern="#,###" /> VND
                                            </span>
                                        </div>
                                    </div>
                                    
                                    <c:if test="${booking.status == 'Active'}">
                                        <div class="booking-actions">
                                            <button class="action-btn btn-cancel" onclick="cancelBooking('${booking.bookingId}')">
                                                <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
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
                                <div class="empty-icon">📱</div>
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

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        function cancelBooking(bookingId) {
            if (confirm('Are you sure you want to cancel this booking?\n\nYour booking fee (15,000 VND) will be lost.')) {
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
                        alert('Booking cancelled successfully!');
                        location.reload();
                    } else {
                        alert('Cancellation failed: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('An error occurred while cancelling your booking.');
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