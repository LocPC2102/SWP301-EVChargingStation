<!-- filepath: MapEV/web/evgrid-demo-staff/assets/staff-booking-management.jsp -->
<script>
    let allBookings = [];

    function loadBookings() {
        console.log('[DEBUG] Loading bookings...');
        
        fetch('<%= request.getContextPath() %>/StaffBookingController?action=getAll')
            .then(response => {
                console.log('[DEBUG] Response status:', response.status);
                if (!response.ok) {
                    throw new Error('HTTP error! status: ' + response.status);
                }
                return response.json();
            })
            .then(data => {
                console.log('[DEBUG] Response data:', data);
                
                if (data.success) {
                    allBookings = data.bookings || [];
                    console.log('[DEBUG] Total bookings:', allBookings.length);
                    updateStatistics();
                    filterAndDisplayBookings();
                } else {
                    console.error('[ERROR] Failed to load bookings:', data.message);
                    showEmptyState('Không thể tải danh sách đặt chỗ: ' + data.message);
                }
            })
            .catch(error => {
                console.error('[ERROR] Error loading bookings:', error);
                showEmptyState('Đã xảy ra lỗi khi tải dữ liệu: ' + error.message);
            });
    }
    
    // ... rest of the code ...
</script>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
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
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý đặt chỗ - EVGrid Staff</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #198754;
            --secondary-color: #6c757d;
            --success-color: #28a745;
            --warning-color: #ffc107;
            --danger-color: #dc3545;
            --info-color: #17a2b8;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color) !important;
            font-size: 1.5rem;
        }

        .main-container {
            padding: 2rem 0;
        }

        .page-header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            border: 1px solid rgba(255, 255, 255, 0.18);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .page-title {
            color: #2d3748;
            font-weight: 700;
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .page-subtitle {
            color: var(--secondary-color);
            font-size: 1.1rem;
        }

        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 12px;
            padding: 1.5rem;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            color: var(--secondary-color);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .booking-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            margin-bottom: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.18);
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .booking-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 40px rgba(0,0,0,0.15);
        }

        .booking-header {
            background: linear-gradient(135deg, var(--primary-color), #28a745);
            color: white;
            padding: 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .booking-id {
            font-weight: 700;
            font-size: 1.2rem;
        }

        .booking-status {
            padding: 0.4rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            background: rgba(255, 255, 255, 0.2);
        }

        .booking-body {
            padding: 1.5rem;
        }

        .booking-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
        }

        .detail-label {
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--secondary-color);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 0.3rem;
        }

        .detail-value {
            font-size: 1rem;
            color: #2d3748;
            font-weight: 500;
        }

        .booking-actions {
            display: flex;
            gap: 1rem;
            padding-top: 1rem;
            border-top: 1px solid #e2e8f0;
        }

        .btn-confirm {
            background: linear-gradient(135deg, var(--success-color), #20c997);
            border: none;
            color: white;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-confirm:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 15px rgba(40, 167, 69, 0.4);
        }

        .btn-reject {
            background: linear-gradient(135deg, var(--danger-color), #e74c3c);
            border: none;
            color: white;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-reject:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 15px rgba(220, 53, 69, 0.4);
        }

        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.18);
        }

        .empty-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .empty-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }

        .empty-subtitle {
            color: var(--secondary-color);
            font-size: 1rem;
        }

        .filter-section {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.18);
        }

        .back-btn {
            background: rgba(255, 255, 255, 0.9);
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            padding: 0.6rem 1.2rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .back-btn:hover {
            background: var(--primary-color);
            color: white;
            text-decoration: none;
        }

        @media (max-width: 768px) {
            .booking-header {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
            
            .booking-actions {
                flex-direction: column;
            }
            
            .stats-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="<%= request.getContextPath() %>/evgrid-demo-staff/assets/index.jsp">
                <i class="bi bi-lightning-charge-fill"></i>
                EVGrid Staff
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="bi bi-person-circle"></i>
                    <%= user.getFullName() %>
                </span>
                <a href="<%= request.getContextPath() %>/evgrid-demo-staff/assets/index.jsp" class="back-btn">
                    <i class="bi bi-arrow-left"></i> Quay lại
                </a>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container main-container">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <i class="bi bi-calendar-check"></i>
                Quản lý đặt chỗ
            </h1>
            <p class="page-subtitle">Xem và xác nhận các yêu cầu đặt chỗ từ khách hàng</p>
        </div>

        <!-- Statistics -->
        <div class="stats-cards">
            <div class="stat-card">
                <div class="stat-number text-warning" id="pendingCount">0</div>
                <div class="stat-label">Chờ xác nhận</div>
            </div>
            <div class="stat-card">
                <div class="stat-number text-success" id="confirmedCount">0</div>
                <div class="stat-label">Đã xác nhận</div>
            </div>
            <div class="stat-card">
                <div class="stat-number text-info" id="totalCount">0</div>
                <div class="stat-label">Tổng đặt chỗ</div>
            </div>
        </div>

        <!-- Filter Section -->
        <div class="filter-section">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <select class="form-select" id="statusFilter">
                        <option value="all">Tất cả trạng thái</option>
                        <option value="Active" selected>Chờ xác nhận</option>
                        <option value="Confirmed">Đã xác nhận</option>
                        <option value="Completed">Đã hoàn thành</option>
                        <option value="Cancelled">Đã hủy</option>
                    </select>
                </div>
                <div class="col-md-6 text-end">
                    <button class="btn btn-outline-primary" onclick="loadBookings()">
                        <i class="bi bi-arrow-clockwise"></i> Làm mới
                    </button>
                </div>
            </div>
        </div>

        <!-- Bookings List -->
        <div id="bookingsList">
            <!-- Bookings will be loaded here -->
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let allBookings = [];

        function loadBookings() {
            fetch('<%= request.getContextPath() %>/StaffBookingController?action=getAll')
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        allBookings = data.bookings || [];
                        updateStatistics();
                        filterAndDisplayBookings();
                    } else {
                        console.error('Failed to load bookings:', data.message);
                        showEmptyState('Không thể tải danh sách đặt chỗ');
                    }
                })
                .catch(error => {
                    console.error('Error loading bookings:', error);
                    showEmptyState('Đã xảy ra lỗi khi tải dữ liệu');
                });
        }

        function updateStatistics() {
            const pending = allBookings.filter(b => b.status === 'Active').length;
            const confirmed = allBookings.filter(b => b.status === 'Confirmed').length;
            const total = allBookings.length;

            document.getElementById('pendingCount').textContent = pending;
            document.getElementById('confirmedCount').textContent = confirmed;
            document.getElementById('totalCount').textContent = total;
        }

        function filterAndDisplayBookings() {
            const statusFilter = document.getElementById('statusFilter').value;
            let filteredBookings = allBookings;

            if (statusFilter !== 'all') {
                filteredBookings = allBookings.filter(booking => booking.status === statusFilter);
            }

            displayBookings(filteredBookings);
        }

        function displayBookings(bookings) {
            const container = document.getElementById('bookingsList');
            
            if (bookings.length === 0) {
                showEmptyState('Không có đặt chỗ nào phù hợp với bộ lọc');
                return;
            }

            let html = '';
            bookings.forEach(booking => {
                html += createBookingCard(booking);
            });

            container.innerHTML = html;
        }

        function createBookingCard(booking) {
            const startTime = new Date(booking.startTime);
            const endTime = new Date(booking.endTime);
            
            return `
                <div class="booking-card">
                    <div class="booking-header">
                        <div class="booking-id">
                            <i class="bi bi-plug"></i>
                            Đặt chỗ #${booking.bookingId.substring(0, 8)}
                        </div>
                        <div class="booking-status">
                            ${getStatusText(booking.status)}
                        </div>
                    </div>
                    <div class="booking-body">
                        <div class="booking-details">
                            <div class="detail-item">
                                <span class="detail-label">Khách hàng</span>
                                <span class="detail-value">${booking.customerName || 'N/A'}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Trạm sạc</span>
                                <span class="detail-value">${booking.stationName}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Loại cổng</span>
                                <span class="detail-value">${booking.connectorType}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Công suất</span>
                                <span class="detail-value">${booking.maxPowerKW} kW</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Thời gian bắt đầu</span>
                                <span class="detail-value">${formatDateTime(startTime)}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Thời gian kết thúc</span>
                                <span class="detail-value">${formatDateTime(endTime)}</span>
                            </div>
                        </div>
                        ${createBookingActions(booking)}
                    </div>
                </div>
            `;
        }

        function createBookingActions(booking) {
            if (booking.status === 'Active') {
                return `
                    <div class="booking-actions">
                        <button class="btn btn-confirm" onclick="confirmBooking('${booking.bookingId}')">
                            <i class="bi bi-check-circle"></i> Xác nhận & Mở khóa
                        </button>
                        <button class="btn btn-reject" onclick="rejectBooking('${booking.bookingId}')">
                            <i class="bi bi-x-circle"></i> Từ chối
                        </button>
                    </div>
                `;
            }
            return '';
        }

        function confirmBooking(bookingId) {
            if (!confirm('Xác nhận đặt chỗ này và mở khóa trạm sạc?')) {
                return;
            }

            fetch('<%= request.getContextPath() %>/StaffBookingController', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: `action=confirm&bookingId=${encodeURIComponent(bookingId)}`
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('Đặt chỗ đã được xác nhận thành công! Trạm sạc đã được mở khóa.');
                    loadBookings(); // Refresh the list
                } else {
                    alert('Xác nhận thất bại: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Đã xảy ra lỗi khi xác nhận đặt chỗ.');
            });
        }

        function rejectBooking(bookingId) {
            const reason = prompt('Lý do từ chối (tùy chọn):');
            
            if (!confirm('Từ chối đặt chỗ này? Tiền đặt cọc sẽ được hoàn lại cho khách hàng.')) {
                return;
            }

            fetch('<%= request.getContextPath() %>/StaffBookingController', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: `action=reject&bookingId=${encodeURIComponent(bookingId)}&reason=${encodeURIComponent(reason || '')}`
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('Đặt chỗ đã được từ chối. Tiền đặt cọc đã được hoàn lại.');
                    loadBookings(); // Refresh the list
                } else {
                    alert('Từ chối thất bại: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Đã xảy ra lỗi khi từ chối đặt chỗ.');
            });
        }

        function showEmptyState(message) {
            document.getElementById('bookingsList').innerHTML = `
                <div class="empty-state">
                    <div class="empty-icon">📝</div>
                    <h3 class="empty-title">Không có đặt chỗ</h3>
                    <p class="empty-subtitle">${message}</p>
                </div>
            `;
        }

        function getStatusText(status) {
            const statusMap = {
                'Active': 'Chờ xác nhận',
                'Confirmed': 'Đã xác nhận',
                'Completed': 'Đã hoàn thành',
                'Cancelled': 'Đã hủy',
                'Expired': 'Đã hết hạn'
            };
            return statusMap[status] || status;
        }

        function formatDateTime(date) {
            return date.toLocaleString('vi-VN', {
                year: 'numeric',
                month: '2-digit',
                day: '2-digit',
                hour: '2-digit',
                minute: '2-digit'
            });
        }

        // Event listeners
        document.getElementById('statusFilter').addEventListener('change', filterAndDisplayBookings);

        // Load bookings when page loads
        document.addEventListener('DOMContentLoaded', loadBookings);
    </script>
</body>
</html>