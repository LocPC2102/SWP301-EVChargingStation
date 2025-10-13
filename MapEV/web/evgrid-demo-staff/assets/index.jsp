<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="dto.User" %>
<%
    // Không khai báo lại 'session' (JSP đã có implicit 'session')
    User user = null;
    if (session != null) {
        user = (User) session.getAttribute("user");
    }
    if (user == null) {
        // Chưa đăng nhập -> chuyển đến trang login
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Dashboard - EVGrid</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #198754;
            --secondary-color: #6c757d;
            --accent-color: #0d6efd;
            --danger-color: #dc3545;
            --warning-color: #ffc107;
            --light-gray: #f8f9fa;
            --dark-gray: #343a40;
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

        .welcome-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            border: 1px solid rgba(255, 255, 255, 0.18);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .welcome-title {
            color: var(--dark-gray);
            font-weight: 700;
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .welcome-subtitle {
            color: var(--secondary-color);
            font-size: 1.1rem;
            margin-bottom: 0;
        }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }

        .feature-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 1.8rem;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-decoration: none;
            color: inherit;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 40px rgba(0,0,0,0.15);
            text-decoration: none;
            color: inherit;
        }

        .feature-icon {
            width: 64px;
            height: 64px;
            margin: 0 auto 1rem;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            color: white;
        }

        .feature-icon.booking {
            background: linear-gradient(135deg, var(--primary-color), #28a745);
        }

        .feature-icon.incident {
            background: linear-gradient(135deg, var(--warning-color), #fd7e14);
        }

        .feature-icon.logout {
            background: linear-gradient(135deg, var(--danger-color), #e74c3c);
        }

        .feature-title {
            font-weight: 600;
            font-size: 1.2rem;
            margin-bottom: 0.8rem;
            color: var(--dark-gray);
        }

        .feature-description {
            color: var(--secondary-color);
            font-size: 0.9rem;
            line-height: 1.5;
        }

        .stats-row {
            margin-top: 2rem;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 12px;
            padding: 1.5rem;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 0.5rem;
        }

        .stat-label {
            color: var(--secondary-color);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        @media (max-width: 768px) {
            .feature-grid {
                grid-template-columns: 1fr;
            }
            
            .welcome-title {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="bi bi-lightning-charge-fill"></i>
                EVGrid Staff
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="bi bi-person-circle"></i>
                    <%= user.getFullName() %>
                </span>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container main-container">
        <!-- Welcome Section -->
        <div class="welcome-card">
            <h1 class="welcome-title">
                <i class="bi bi-emoji-smile"></i>
                Chào mừng, <%= user.getFullName() %>!
            </h1>
            <p class="welcome-subtitle">Quản lý hệ thống sạc xe điện - Bảng điều khiển nhân viên</p>
        </div>

        <!-- Feature Cards -->
        <div class="feature-grid">
            <!-- Booking Management -->
            <a href="<%= request.getContextPath() %>/StaffBookingController" class="feature-card">
                <div class="feature-icon booking">
                    <i class="bi bi-calendar-check"></i>
                </div>
                <h3 class="feature-title">Quản lý đặt chỗ</h3>
                <p class="feature-description">
                    Xem và xác nhận các yêu cầu đặt chỗ của khách hàng. 
                    Mở khóa trạm sạc sau khi xác nhận.
                </p>
            </a>

            <!-- Incident Reports -->
            <a href="<%= request.getContextPath() %>/MainController?action=showReportForm" class="feature-card">
                <div class="feature-icon incident">
                    <i class="bi bi-exclamation-triangle"></i>
                </div>
                <h3 class="feature-title">Báo cáo sự cố</h3>
                <p class="feature-description">
                    Ghi nhận và xử lý các sự cố phát sinh 
                    tại các trạm sạc xe điện.
                </p>
            </a>

            <!-- Logout -->
            <a href="<%= request.getContextPath() %>/MainController?action=logout" class="feature-card">
                <div class="feature-icon logout">
                    <i class="bi bi-box-arrow-right"></i>
                </div>
                <h3 class="feature-title">Đăng xuất</h3>
                <p class="feature-description">
                    Thoát khỏi hệ thống một cách an toàn
                    và kết thúc phiên làm việc.
                </p>
            </a>
        </div>

        <!-- Quick Stats -->
        <div class="row stats-row">
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-number" id="pendingBookings">--</div>
                    <div class="stat-label">Đặt chỗ chờ xử lý</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-number" id="activeStations">--</div>
                    <div class="stat-label">Trạm đang hoạt động</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div class="stat-number" id="todayReports">--</div>
                    <div class="stat-label">Báo cáo hôm nay</div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Load dashboard statistics
        function loadDashboardStats() {
            // You can implement API calls here to load real statistics
            // For now, showing placeholder numbers
            document.getElementById('pendingBookings').textContent = '0';
            document.getElementById('activeStations').textContent = '15';
            document.getElementById('todayReports').textContent = '2';
        }

        // Load stats when page loads
        document.addEventListener('DOMContentLoaded', loadDashboardStats);
    </script>
</body>
</html>
