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
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
            padding: 24px;
        }
        
        .content-wrapper {
            max-width: 1600px;
            margin: 0 auto;
        }
        
        .content-card {
            background: white;
            padding: 32px;
            border-radius: 16px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            border: 1px solid #e5e7eb;
        }
        
        .content-card h2 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 24px;
            color: #1f2937;
        }
        
        /* Stats Section */
        .stat-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 32px;
        }
        
        .stat-card {
            background: linear-gradient(135deg, #f9fafb, #ffffff);
            padding: 24px;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
            transition: all 0.3s ease;
        }
        
        .stat-card:hover {
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
            transform: translateY(-2px);
            border-color: #10b981;
        }
        
        .stat-card h4 {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 8px;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .stat-card p {
            font-size: 32px;
            font-weight: 700;
            color: #1f2937;
            background: linear-gradient(135deg, #10b981, #059669);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        /* Table Section */
        .table-responsive {
            overflow-x: auto;
            margin-top: 24px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        
        table thead {
            background: linear-gradient(135deg, #f9fafb, #ffffff);
            border-bottom: 2px solid #e5e7eb;
        }
        
        table th {
            padding: 16px 12px;
            text-align: left;
            font-size: 12px;
            font-weight: 600;
            color: #6b7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        table td {
            padding: 16px 12px;
            font-size: 14px;
            border-bottom: 1px solid #f3f4f6;
            color: #374151;
        }
        
        table tbody tr {
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        table tbody tr:hover {
            background: linear-gradient(135deg, #ecfdf5, #d1fae5);
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            letter-spacing: 0.3px;
        }
        
        .status-active {
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #065f46;
        }
        
        .status-completed {
            background: linear-gradient(135deg, #dbeafe, #bfdbfe);
            color: #1e40af;
        }
        
        .status-cancelled {
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            color: #991b1b;
        }
        
        /* Modal Styles */
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(4px);
            z-index: 1000;
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        
        .modal-overlay.show {
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 1;
        }
        
        .modal-content {
            background: white;
            border-radius: 20px;
            width: 90%;
            max-width: 800px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: modalSlideIn 0.3s ease;
        }
        
        @keyframes modalSlideIn {
            from {
                transform: translateY(-20px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
        
        .modal-header {
            padding: 24px 32px;
            border-bottom: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            border-radius: 20px 20px 0 0;
        }
        
        .modal-header h3 {
            font-size: 20px;
            font-weight: 600;
        }
        
        .modal-close {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            font-size: 24px;
            color: white;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .modal-close:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: rotate(90deg);
        }
        
        .modal-body {
            padding: 32px;
        }
        
        .detail-section {
            margin-bottom: 28px;
            padding-bottom: 28px;
            border-bottom: 1px solid #e5e7eb;
        }
        
        .detail-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }
        
        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: #1f2937;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .section-icon {
            font-size: 20px;
        }
        
        .detail-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        
        .detail-item {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }
        
        .detail-item.full-width {
            grid-column: 1 / -1;
        }
        
        .detail-label {
            font-size: 12px;
            font-weight: 500;
            color: #6b7280;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .detail-value {
            font-size: 14px;
            font-weight: 600;
            color: #1f2937;
        }
        
        .modal-footer {
            padding: 20px 32px;
            border-top: 1px solid #e5e7eb;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            background: #f9fafb;
            border-radius: 0 0 20px 20px;
        }
        
        .btn {
            padding: 12px 24px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            border: none;
            transition: all 0.3s ease;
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
        
        /* Responsive */
        @media (max-width: 1024px) {
            .main-content {
                margin-left: 0;
            }
        }
        
        @media (max-width: 768px) {
            .main-content {
                padding: 16px;
            }
            
            .content-card {
                padding: 20px;
            }
            
            .stat-container {
                grid-template-columns: 1fr;
            }
            
            .detail-grid {
                grid-template-columns: 1fr;
            }
            
            .modal-content {
                width: 95%;
                max-height: 95vh;
            }
            
            .modal-header,
            .modal-body,
            .modal-footer {
                padding: 20px;
            }
            
            table {
                font-size: 12px;
            }
            
            table th,
            table td {
                padding: 10px 8px;
            }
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
                                        <div style="font-size: 16px; color: #6b7280;">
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

    <!-- Booking Detail Modal -->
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
        let allBookings = [];
        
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
                                <td colspan="9" style="text-align: center; padding: 40px; color: #ef4444;">
                                    <strong>Error:</strong> \${data.message}
                                </td>
                            </tr>
                        `;
                        return;
                    }

                    if (data && Array.isArray(data) && data.length > 0) {
                        allBookings = data;
                        
                        let activeCount = 0;
                        let completedCount = 0;
                        let cancelledCount = 0;
                        let expiredCount = 0;

                        data.forEach((booking, index) => {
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
                            row.onclick = () => openBookingDetail(index);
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

                        document.getElementById('totalBookings').textContent = data.length;
                        document.getElementById('activeBookings').textContent = activeCount;
                        document.getElementById('completedToday').textContent = completedCount;
                        document.getElementById('cancelledBookings').textContent = cancelledCount + expiredCount;

                    } else {
                        tableBody.innerHTML = `
                            <tr>
                                <td colspan="9" style="text-align: center; padding: 40px;">
                                    <div style="font-size: 16px; color: #6b7280;">
                                        No bookings found for this station.
                                    </div>
                                </td>
                            </tr>
                        `;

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
                            <td colspan="9" style="text-align: center; padding: 40px; color: #ef4444;">
                                <strong>Failed to load bookings:</strong> \${error.message}
                            </td>
                        </tr>
                    `;
                });
        }

        function openBookingDetail(index) {
            const booking = allBookings[index];
            
            document.getElementById('modal-userName').textContent = booking.userFullName || 'N/A';
            document.getElementById('modal-userPhone').textContent = booking.userPhone || 'N/A';
            document.getElementById('modal-userCCCD').textContent = booking.userCCCD || 'N/A';
            document.getElementById('modal-userEmail').textContent = booking.customerEmail || 'N/A';
            
            document.getElementById('modal-bookingId').textContent = booking.bookingId;
            document.getElementById('modal-startTime').textContent = new Date(booking.startTime).toLocaleString();
            document.getElementById('modal-endTime').textContent = new Date(booking.endTime).toLocaleString();
            document.getElementById('modal-createdAt').textContent = new Date(booking.createdAt).toLocaleString();
            
            const statusClass = 
                (booking.status === 'Active' || booking.status === 'Booking' || booking.status === 'Confirmed') ? 'status-active' :
                booking.status === 'Completed' ? 'status-completed' :
                'status-cancelled';
            document.getElementById('modal-status').innerHTML = `<span class="status-badge \${statusClass}">\${booking.status}</span>`;
            
            document.getElementById('modal-stationName').textContent = booking.stationName || 'N/A';
            document.getElementById('modal-poleName').textContent = booking.poleName || 'N/A';
            document.getElementById('modal-connectorType').textContent = booking.connectorType || 'N/A';
            document.getElementById('modal-maxPower').textContent = (booking.maxPowerKW || 0) + ' kW';
            document.getElementById('modal-bookingFee').textContent = (booking.bookingFee || 0).toLocaleString('vi-VN') + ' VND';
            
            document.getElementById('bookingModal').classList.add('show');
        }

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
