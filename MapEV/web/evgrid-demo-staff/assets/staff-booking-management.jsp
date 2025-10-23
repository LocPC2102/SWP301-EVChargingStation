<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff-booking-management.jsp -->
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="dto.User" %>
<%
    User user = null;
    if (session != null) {
        user = (User) session.getAttribute("user");
    }
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    
    // Set active page for sidebar
    request.setAttribute("activePage", "bookings");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Booking Management - Staff Dashboard</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/css/stylestaff.css">
        <style>
            /* ✅ Modal Styles */
            .modal-overlay {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: rgba(0, 0, 0, 0.6);
                z-index: 1000;
                animation: fadeIn 0.3s ease;
            }
            
            .modal-overlay.show {
                display: flex;
                align-items: center;
                justify-content: center;
            }
            
            @keyframes fadeIn {
                from { opacity: 0; }
                to { opacity: 1; }
            }
            
            .modal-content {
                background: white;
                border-radius: 16px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
                max-width: 600px;
                width: 90%;
                max-height: 90vh;
                overflow-y: auto;
                animation: slideUp 0.3s ease;
            }
            
            @keyframes slideUp {
                from { 
                    transform: translateY(50px);
                    opacity: 0;
                }
                to { 
                    transform: translateY(0);
                    opacity: 1;
                }
            }
            
            .modal-header {
                padding: 24px;
                border-bottom: 2px solid #e5e7eb;
                display: flex;
                justify-content: space-between;
                align-items: center;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                border-radius: 16px 16px 0 0;
            }
            
            .modal-header h3 {
                margin: 0;
                font-size: 20px;
                font-weight: 700;
            }
            
            .modal-close {
                background: rgba(255, 255, 255, 0.2);
                border: none;
                color: white;
                font-size: 24px;
                width: 36px;
                height: 36px;
                border-radius: 50%;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s;
            }
            
            .modal-close:hover {
                background: rgba(255, 255, 255, 0.3);
                transform: rotate(90deg);
            }
            
            .modal-body {
                padding: 24px;
            }
            
            .detail-section {
                margin-bottom: 24px;
            }
            
            .detail-section:last-child {
                margin-bottom: 0;
            }
            
            .section-title {
                font-size: 16px;
                font-weight: 700;
                color: #111827;
                margin-bottom: 12px;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            
            .section-icon {
                font-size: 20px;
            }
            
            .detail-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 16px;
            }
            
            .detail-item {
                background: #f9fafb;
                padding: 12px;
                border-radius: 8px;
                border: 1px solid #e5e7eb;
            }
            
            .detail-item.full-width {
                grid-column: 1 / -1;
            }
            
            .detail-label {
                font-size: 12px;
                font-weight: 600;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                margin-bottom: 4px;
            }
            
            .detail-value {
                font-size: 15px;
                font-weight: 600;
                color: #111827;
            }
            
            .modal-footer {
                padding: 16px 24px;
                border-top: 1px solid #e5e7eb;
                display: flex;
                justify-content: flex-end;
                gap: 12px;
                background: #f9fafb;
                border-radius: 0 0 16px 16px;
            }
            
            /* ✅ Clickable row style */
            tbody tr {
                cursor: pointer;
                transition: all 0.2s;
            }
            
            tbody tr:hover {
                background-color: #e0e7ff !important;
                transform: scale(1.01);
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <jsp:include page="staff-sidebar.jsp" />

            <!-- Main Content -->
            <div class="main-content">
                <div class="content-wrapper">
                    <div class="content-card">
                        <h2>📅 Station Booking Management</h2>

                        <!-- Stats Section -->
                        <div class="stat-container">
                            <div class="stat-card">
                                <h4>Total Bookings</h4>
                                <p id="totalBookings">--</p>
                            </div>
                            <div class="stat-card">
                                <h4>Active Bookings</h4>
                                <p id="activeBookings">--</p>
                            </div>
                            <div class="stat-card">
                                <h4>Completed Today</h4>
                                <p id="completedToday">--</p>
                            </div>
                            <div class="stat-card">
                                <h4>Cancelled</h4>
                                <p id="cancelledBookings">--</p>
                            </div>
                        </div>

                        <!-- Table Section -->
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>No.</th>
                                        <th>Booking ID</th>
                                        <th>User Name</th>
                                        <th>Phone</th>
                                        <th>Connector Type</th>
                                        <th>Pole Name</th>
                                        <th>Start Time</th>
                                        <th>End Time</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody id="bookingTableBody">
                                    <tr>
                                        <td colspan="9" style="text-align: center; padding: 40px;">
                                            <div style="font-size: 16px; color: #6c757d;">
                                                Loading bookings...
                                            </div>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ✅ Booking Detail Modal -->
        <div id="bookingModal" class="modal-overlay" onclick="closeModal(event)">
            <div class="modal-content" onclick="event.stopPropagation()">
                <div class="modal-header">
                    <h3>📋 Booking Details</h3>
                    <button class="modal-close" onclick="closeModal()">&times;</button>
                </div>
                
                <div class="modal-body">
                    <!-- User Information -->
                    <div class="detail-section">
                        <div class="section-title">
                            <span class="section-icon">👤</span>
                            User Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item">
                                <div class="detail-label">Full Name</div>
                                <div class="detail-value" id="modal-userName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Phone Number</div>
                                <div class="detail-value" id="modal-userPhone">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">CCCD</div>
                                <div class="detail-value" id="modal-userCCCD">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Email</div>
                                <div class="detail-value" id="modal-userEmail">--</div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Booking Information -->
                    <div class="detail-section">
                        <div class="section-title">
                            <span class="section-icon">📅</span>
                            Booking Information
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item full-width">
                                <div class="detail-label">Booking ID</div>
                                <div class="detail-value" id="modal-bookingId">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Start Time</div>
                                <div class="detail-value" id="modal-startTime">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">End Time</div>
                                <div class="detail-value" id="modal-endTime">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Created At</div>
                                <div class="detail-value" id="modal-createdAt">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Status</div>
                                <div class="detail-value" id="modal-status">--</div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Station & Connector Information -->
                    <div class="detail-section">
                        <div class="section-title">
                            <span class="section-icon">⚡</span>
                            Station & Connector Details
                        </div>
                        <div class="detail-grid">
                            <div class="detail-item full-width">
                                <div class="detail-label">Station Name</div>
                                <div class="detail-value" id="modal-stationName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Pole Name</div>
                                <div class="detail-value" id="modal-poleName">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Connector Type</div>
                                <div class="detail-value" id="modal-connectorType">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Max Power</div>
                                <div class="detail-value" id="modal-maxPower">--</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Booking Fee</div>
                                <div class="detail-value" id="modal-bookingFee">--</div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="modal-footer">
                    <button class="btn btn-secondary" onclick="closeModal()">Close</button>
                </div>
            </div>
        </div>

        <script>
            let allBookings = []; // ✅ Store all bookings for modal access
            
            function loadStationBookings() {
                console.log('[DEBUG] Loading station bookings...');

                fetch('<%= request.getContextPath() %>/BookingController?action=getStationBookingsForStaff')
                    .then(response => {
                        console.log('[DEBUG] Response status:', response.status);

                        if (!response.ok) {
                            throw new Error('Failed to fetch. Status: ' + response.status);
                        }
                        return response.json();
                    })
                    .then(data => {
                        console.log('[DEBUG] Data received:', data);

                        const tableBody = document.getElementById('bookingTableBody');
                        tableBody.innerHTML = '';

                        if (data && data.success === false) {
                            tableBody.innerHTML = `
                                <tr>
                                    <td colspan="9" style="text-align: center; padding: 40px; color: #dc3545;">
                                        <strong>Error:</strong> \${data.message}
                                    </td>
                                </tr>
                            `;
                            return;
                        }

                        if (data && Array.isArray(data) && data.length > 0) {
                            allBookings = data; // ✅ Store bookings
                            
                            let activeCount = 0;
                            let completedCount = 0;
                            let cancelledCount = 0;
                            let expiredCount = 0;

                            data.forEach((booking, index) => {
                                // Count stats
                                if (booking.status === 'Active' || booking.status === 'Booking' || booking.status === 'Confirmed') {
                                    activeCount++;
                                } else if (booking.status === 'Completed') {
                                    completedCount++;
                                } else if (booking.status === 'Cancelled') {
                                    cancelledCount++;
                                } else if (booking.status === 'Expired') {
                                    expiredCount++;
                                }

                                const statusClass =
                                    (booking.status === 'Active' || booking.status === 'Booking' || booking.status === 'Confirmed') ? 'status-active' :
                                    booking.status === 'Completed' ? 'status-completed' :
                                    booking.status === 'Cancelled' ? 'status-cancelled' :
                                    'status-cancelled';

                                const row = document.createElement('tr');
                                row.onclick = () => openBookingDetail(index); // ✅ Click entire row
                                row.innerHTML = `
                                    <td>\${index + 1}</td>
                                    <td>\${booking.bookingId.substring(0, 8)}...</td>
                                    <td><strong>\${booking.userFullName || 'N/A'}</strong></td>
                                    <td>\${booking.userPhone || 'N/A'}</td>
                                    <td>\${booking.connectorType || 'N/A'}</td>
                                    <td>\${booking.poleName || 'N/A'}</td>
                                    <td>\${new Date(booking.startTime).toLocaleString()}</td>
                                    <td>\${new Date(booking.endTime).toLocaleString()}</td>
                                    <td><span class="status-badge \${statusClass}">\${booking.status}</span></td>
                                `;
                                tableBody.appendChild(row);
                            });

                            // Update stats
                            document.getElementById('totalBookings').textContent = data.length;
                            document.getElementById('activeBookings').textContent = activeCount;
                            document.getElementById('completedToday').textContent = completedCount;
                            document.getElementById('cancelledBookings').textContent = cancelledCount + expiredCount;

                        } else {
                            tableBody.innerHTML = `
                                <tr>
                                    <td colspan="9" style="text-align: center; padding: 40px;">
                                        <div style="font-size: 16px; color: #6c757d;">
                                            No bookings found for this station.
                                        </div>
                                    </td>
                                </tr>
                            `;

                            // Reset stats
                            document.getElementById('totalBookings').textContent = '0';
                            document.getElementById('activeBookings').textContent = '0';
                            document.getElementById('completedToday').textContent = '0';
                            document.getElementById('cancelledBookings').textContent = '0';
                        }
                    })
                    .catch(error => {
                        console.error('[ERROR] Loading bookings:', error);
                        const tableBody = document.getElementById('bookingTableBody');
                        tableBody.innerHTML = `
                            <tr>
                                <td colspan="9" style="text-align: center; padding: 40px; color: #dc3545;">
                                    <strong>Failed to load bookings:</strong> \${error.message}
                                </td>
                            </tr>
                        `;
                    });
            }

            // ✅ Open modal with booking details
            function openBookingDetail(index) {
                const booking = allBookings[index];
                
                // User info
                document.getElementById('modal-userName').textContent = booking.userFullName || 'N/A';
                document.getElementById('modal-userPhone').textContent = booking.userPhone || 'N/A';
                document.getElementById('modal-userCCCD').textContent = booking.userCCCD || 'N/A';
                document.getElementById('modal-userEmail').textContent = booking.customerEmail || 'N/A';
                
                // Booking info
                document.getElementById('modal-bookingId').textContent = booking.bookingId;
                document.getElementById('modal-startTime').textContent = new Date(booking.startTime).toLocaleString();
                document.getElementById('modal-endTime').textContent = new Date(booking.endTime).toLocaleString();
                document.getElementById('modal-createdAt').textContent = new Date(booking.createdAt).toLocaleString();
                
                // Status with badge
                const statusClass = 
                    (booking.status === 'Active' || booking.status === 'Booking' || booking.status === 'Confirmed') ? 'status-active' :
                    booking.status === 'Completed' ? 'status-completed' :
                    'status-cancelled';
                document.getElementById('modal-status').innerHTML = `<span class="status-badge \${statusClass}">\${booking.status}</span>`;
                
                // Station & Connector info
                document.getElementById('modal-stationName').textContent = booking.stationName || 'N/A';
                document.getElementById('modal-poleName').textContent = booking.poleName || 'N/A';
                document.getElementById('modal-connectorType').textContent = booking.connectorType || 'N/A';
                document.getElementById('modal-maxPower').textContent = (booking.maxPowerKW || 0) + ' kW';
                document.getElementById('modal-bookingFee').textContent = (booking.bookingFee || 0).toLocaleString('vi-VN') + ' VND';
                
                // Show modal
                document.getElementById('bookingModal').classList.add('show');
            }

            // ✅ Close modal
            function closeModal(event) {
                if (!event || event.target.id === 'bookingModal') {
                    document.getElementById('bookingModal').classList.remove('show');
                }
            }

            document.addEventListener('DOMContentLoaded', function () {
                console.log('[DEBUG] DOM loaded, starting to load bookings...');
                loadStationBookings();
            });
        </script>
    </body>
</html>