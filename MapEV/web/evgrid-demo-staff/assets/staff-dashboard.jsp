<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff-dashboard.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="dto.User" %>
<%@ page import="dto.StaffDTO" %>
<%@ page import="dao.StaffDAO" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    
    // Get staff information
    StaffDTO staff = null;
    try {
        StaffDAO staffDAO = new StaffDAO();
        String staffId = staffDAO.getStaffIdByUserId(user.getUserId());
        if (staffId != null) {
            staff = staffDAO.getByStaffId(staffId);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    request.setAttribute("activePage", "dashboard");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Dashboard - EVGrid</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/css/responsive.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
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
        
        .dashboard-container {
            max-width: 1400px;
            margin: 0 auto;
        }
        
        /* Page Header */
        .page-header-top {
            background: transparent;
            padding: 0;
            margin-bottom: 20px;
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

        /* Header Stats Cards */
        .header-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .header-stat-card {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s ease;
        }

        .header-stat-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .header-stat-info {
            flex: 1;
        }

        .header-stat-label {
            font-size: 13px;
            color: #6b7280;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .header-stat-value {
            font-size: 32px;
            font-weight: 700;
            color: #1f2937;
        }

        .header-stat-icon {
            width: 56px;
            height: 56px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
        }

        .header-stat-icon.sessions {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .header-stat-icon.revenue {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }
        
        /* Tab Navigation */
        .tab-navigation {
            display: flex;
            gap: 12px;
            margin-bottom: 24px;
            border-bottom: 2px solid #e5e7eb;
            padding-bottom: 0;
        }
        
        .tab-button {
            padding: 12px 24px;
            border: none;
            background: none;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            color: #6b7280;
            position: relative;
            transition: all 0.3s;
            border-radius: 8px 8px 0 0;
        }
        
        .tab-button:hover {
            background: #f3f4f6;
            color: #374151;
        }
        
        .tab-button.active {
            color: #10b981;
            background: white;
        }
        
        .tab-button.active::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            right: 0;
            height: 2px;
            background: #10b981;
        }

        .tab-button svg {
            width: 16px;
            height: 16px;
            margin-right: 8px;
            vertical-align: middle;
        }
        
        /* Tab Content */
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        /* Chart Section */
        .chart-section {
            background: white;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            border: 1px solid #e5e7eb;
        }
        
        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 16px;
        }
        
        .chart-header h2 {
            font-size: 18px;
            color: #1f2937;
            font-weight: 600;
        }
        
        .date-range-selector {
            display: flex;
            gap: 8px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .date-range-selector input[type="date"] {
            padding: 8px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 13px;
            font-family: 'Poppins', sans-serif;
        }
        
        .date-range-selector button {
            padding: 8px 16px;
            background: #10b981;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .date-range-selector button:hover {
            background: #059669;
        }

        .date-range-selector button svg {
            width: 14px;
            height: 14px;
        }
        
        .chart-container {
            position: relative;
            height: 350px;
        }
        
        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }
        
        .stat-box {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            border: 1px solid #e5e7eb;
        }
        
        .stat-box-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }
        
        .stat-box-header h3 {
            font-size: 13px;
            color: #6b7280;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .stat-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }
        
        .stat-icon.blue { 
            background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%); 
            color: #2563eb; 
        }
        .stat-icon.green { 
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%); 
            color: #059669; 
        }
        .stat-icon.purple { 
            background: linear-gradient(135deg, #e9d5ff 0%, #d8b4fe 100%); 
            color: #9333ea; 
        }
        
        .stat-list {
            list-style: none;
        }
        
        .stat-list li {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #f3f4f6;
        }
        
        .stat-list li:last-child {
            border-bottom: none;
        }
        
        .stat-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #4b5563;
        }

        .stat-label svg {
            width: 16px;
            height: 16px;
        }
        
        .stat-badge {
            width: 8px;
            height: 8px;
            border-radius: 50%;
        }
        
        .stat-badge.active { background: #10b981; }
        .stat-badge.completed { background: #3b82f6; }
        .stat-badge.failed { background: #ef4444; }
        .stat-badge.pending { background: #f59e0b; }
        
        .stat-value {
            font-weight: 600;
            color: #1f2937;
        }
        
        .stat-percent {
            font-size: 12px;
            color: #6b7280;
            margin-left: 4px;
        }
        
        /* Loading & Error */
        .loading {
            text-align: center;
            padding: 40px;
            color: #6b7280;
        }
        
        .loading svg {
            width: 40px;
            height: 40px;
            margin-bottom: 12px;
            color: #10b981;
            animation: spin 1s linear infinite;
        }
        
        @keyframes spin {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 16px;
            border-radius: 8px;
            text-align: center;
            font-size: 14px;
        }
        
        /* Responsive */
        @media (max-width: 1024px) {
            .main-content {
                margin-left: 0;
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        
        @media (max-width: 768px) {
            .page-title-main {
                font-size: 24px;
            }

            .header-stats {
                grid-template-columns: 1fr;
            }

            .header-stat-value {
                font-size: 28px;
            }
            
            .stats-grid {
                grid-template-columns: 1fr;
            }
            
            .date-range-selector {
                width: 100%;
            }

            .date-range-selector input[type="date"] {
                flex: 1;
                min-width: 120px;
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
            <div class="dashboard-container">
                <!-- Page Header -->
                <div class="page-header-top">
                    <div class="page-header-left">
                        <p class="page-breadcrumb">Staff / Dashboard</p>
                        <h1 class="page-title-main">Dashboard</h1>
                    </div>
                </div>

                <!-- Header Stats Cards -->
                <div class="header-stats">
                    <div class="header-stat-card">
                        <div class="header-stat-info">
                            <div class="header-stat-label">Today's Sessions</div>
                            <div class="header-stat-value" id="todaySessionsCount">-</div>
                        </div>
                        <div class="header-stat-icon sessions">
                            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" width="24" height="24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                            </svg>
                        </div>
                    </div>

                    <div class="header-stat-card">
                        <div class="header-stat-info">
                            <div class="header-stat-label">Today's Revenue</div>
                            <div class="header-stat-value" id="todayRevenueAmount">-</div>
                        </div>
                        <div class="header-stat-icon revenue">
                            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" width="24" height="24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                            </svg>
                        </div>
                    </div>
                </div>

                <!-- Tab Navigation -->
                <div class="tab-navigation">
                    <button class="tab-button active" data-tab="revenue">
                        <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 12l3-3 3 3 4-4M8 21l4-4 4 4M3 4h18M4 4h16v12a1 1 0 01-1 1H5a1 1 0 01-1-1V4z"/>
                        </svg>
                        Revenue Analytics
                    </button>
                    <button class="tab-button" data-tab="activities">
                        <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
                        </svg>
                        Activity Breakdown
                    </button>
                </div>

                <!-- Revenue Tab -->
                <div class="tab-content active" id="revenue-tab">
                    <div class="chart-section">
                        <div class="chart-header">
                            <h2>Revenue Trend</h2>
                            <div class="date-range-selector">
                                <input type="date" id="fromDate" />
                                <span style="color: #6b7280;">to</span>
                                <input type="date" id="toDate" />
                                <button onclick="loadRevenueChart()">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                    </svg>
                                    Update
                                </button>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="revenueChart"></canvas>
                        </div>
                    </div>
                </div>

                <!-- Activities Tab -->
                <div class="tab-content" id="activities-tab">
                    <div class="stats-grid">
                        <!-- Sessions by Status -->
                        <div class="stat-box">
                            <div class="stat-box-header">
                                <h3>Charging Sessions</h3>
                                <div class="stat-icon blue">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" width="20" height="20">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                    </svg>
                                </div>
                            </div>
                            <ul class="stat-list" id="sessionsByStatus">
                                <li class="loading">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                    </svg>
                                    <p>Loading...</p>
                                </li>
                            </ul>
                        </div>

                        <!-- Bookings by Status -->
                        <div class="stat-box">
                            <div class="stat-box-header">
                                <h3>Bookings</h3>
                                <div class="stat-icon green">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" width="20" height="20">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                                    </svg>
                                </div>
                            </div>
                            <ul class="stat-list" id="bookingsByStatus">
                                <li class="loading">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                    </svg>
                                    <p>Loading...</p>
                                </li>
                            </ul>
                        </div>

                        <!-- Revenue by Type -->
                        <div class="stat-box">
                            <div class="stat-box-header">
                                <h3>Revenue by Type</h3>
                                <div class="stat-icon purple">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24" width="20" height="20">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                                    </svg>
                                </div>
                            </div>
                            <ul class="stat-list" id="revenueByType">
                                <li class="loading">
                                    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                    </svg>
                                    <p>Loading...</p>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/evgrid-demo-staff/assets/js/staff-scripts.js"></script>
    <script>
        let revenueChart = null;

        // Tab switching
        document.querySelectorAll('.tab-button').forEach(button => {
            button.addEventListener('click', function () {
                document.querySelectorAll('.tab-button').forEach(b => b.classList.remove('active'));
                document.querySelectorAll('.tab-content').forEach(c => c.classList.remove('active'));

                this.classList.add('active');
                document.getElementById(this.dataset.tab + '-tab').classList.add('active');

                if (this.dataset.tab === 'activities') {
                    loadActivityStats();
                }
            });
        });

        // Initialize
        document.addEventListener('DOMContentLoaded', function () {
            const today = new Date();
            const lastWeek = new Date(today.getTime() - 6 * 24 * 60 * 60 * 1000);

            document.getElementById('toDate').valueAsDate = today;
            document.getElementById('fromDate').valueAsDate = lastWeek;

            loadTodayStats();
            loadRevenueChart();
        });

        // Load today's stats
        function loadTodayStats() {
            fetch('<%= request.getContextPath()%>/StaffDashboardController?action=getTodayStats')
                    .then(response => response.json())
                    .then(data => {
                        console.log('[DEBUG] Today stats:', data);

                        if (data.success === false) {
                            throw new Error(data.message);
                        }

                        document.getElementById('todaySessionsCount').textContent = data.totalSessions || 0;
                        document.getElementById('todayRevenueAmount').textContent =
                                (data.totalRevenue || 0).toLocaleString('vi-VN') + 'đ';
                    })
                    .catch(error => {
                        console.error('[ERROR] Loading today stats:', error);
                        document.getElementById('todaySessionsCount').textContent = '-';
                        document.getElementById('todayRevenueAmount').textContent = '-';
                    });
        }

        // Load revenue chart
        function loadRevenueChart() {
            const fromDate = document.getElementById('fromDate').value;
            const toDate = document.getElementById('toDate').value;

            if (!fromDate || !toDate) {
                alert('Please select date range');
                return;
            }

            console.log('[DEBUG] Loading revenue chart:', fromDate, 'to', toDate);

            fetch('<%= request.getContextPath()%>/StaffDashboardController?action=getRevenueChart&fromDate=' + fromDate + '&toDate=' + toDate)
                    .then(response => response.json())
                    .then(response => {
                        console.log('[DEBUG] Chart data:', response);

                        if (response.success === false) {
                            throw new Error(response.message);
                        }

                        renderRevenueChart(response.data);
                    })
                    .catch(error => {
                        console.error('[ERROR] Loading chart:', error);
                        alert('Failed to load chart: ' + error.message);
                    });
        }

        // Render chart
        function renderRevenueChart(data) {
            const ctx = document.getElementById('revenueChart').getContext('2d');

            if (revenueChart) {
                revenueChart.destroy();
            }

            const labels = data.map(d => {
                const date = new Date(d.date);
                return date.toLocaleDateString('vi-VN', {day: '2-digit', month: '2-digit'});
            });

            const revenues = data.map(d => d.revenue);
            const sessions = data.map(d => d.sessions);

            revenueChart = new Chart(ctx, {
                type: 'line',
                data: {
                    labels: labels,
                    datasets: [
                        {
                            label: 'Revenue (VND)',
                            data: revenues,
                            borderColor: '#10b981',
                            backgroundColor: 'rgba(16, 185, 129, 0.1)',
                            fill: true,
                            tension: 0.4,
                            yAxisID: 'y'
                        },
                        {
                            label: 'Sessions',
                            data: sessions,
                            borderColor: '#3b82f6',
                            backgroundColor: 'rgba(59, 130, 246, 0.1)',
                            fill: true,
                            tension: 0.4,
                            yAxisID: 'y1'
                        }
                    ]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    interaction: {
                        mode: 'index',
                        intersect: false
                    },
                    plugins: {
                        legend: {
                            position: 'top',
                            labels: {
                                font: {
                                    family: 'Poppins'
                                }
                            }
                        },
                        tooltip: {
                            callbacks: {
                                label: function (context) {
                                    let label = context.dataset.label || '';
                                    if (label) {
                                        label += ': ';
                                    }
                                    if (context.datasetIndex === 0) {
                                        label += context.parsed.y.toLocaleString('vi-VN') + ' VND';
                                    } else {
                                        label += context.parsed.y + ' sessions';
                                    }
                                    return label;
                                }
                            }
                        }
                    },
                    scales: {
                        y: {
                            type: 'linear',
                            display: true,
                            position: 'left',
                            title: {
                                display: true,
                                text: 'Revenue (VND)',
                                font: {
                                    family: 'Poppins'
                                }
                            },
                            ticks: {
                                callback: function (value) {
                                    return value.toLocaleString('vi-VN');
                                }
                            }
                        },
                        y1: {
                            type: 'linear',
                            display: true,
                            position: 'right',
                            title: {
                                display: true,
                                text: 'Sessions',
                                font: {
                                    family: 'Poppins'
                                }
                            },
                            grid: {
                                drawOnChartArea: false
                            }
                        }
                    }
                }
            });
        }

        // Load activity stats
        function loadActivityStats() {
            fetch('<%= request.getContextPath()%>/StaffDashboardController?action=getActivityStats')
                    .then(response => response.json())
                    .then(data => {
                        console.log('[DEBUG] Activity stats:', data);

                        if (data.success === false) {
                            throw new Error(data.message);
                        }

                        renderSessionsByStatus(data.sessionsByStatus);
                        renderBookingsByStatus(data.bookingsByStatus);
                        renderRevenueByType(data.revenueByType);
                    })
                    .catch(error => {
                        console.error('[ERROR] Loading activity stats:', error);

                        document.getElementById('sessionsByStatus').innerHTML =
                                '<li class="error">Failed to load data</li>';
                        document.getElementById('bookingsByStatus').innerHTML =
                                '<li class="error">Failed to load data</li>';
                        document.getElementById('revenueByType').innerHTML =
                                '<li class="error">Failed to load data</li>';
                    });
        }

        function renderSessionsByStatus(data) {
            const container = document.getElementById('sessionsByStatus');
            const total = Object.values(data).reduce((a, b) => a + b, 0);

            if (total === 0) {
                container.innerHTML = '<li style="text-align:center; color:#6b7280; padding: 20px;">No sessions today</li>';
                return;
            }

            let html = '';
            const statusMap = {
                'Active': {badge: 'active', icon: 'M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15'},
                'Completed': {badge: 'completed', icon: 'M5 13l4 4L19 7'},
                'Failed': {badge: 'failed', icon: 'M6 18L18 6M6 6l12 12'},
                'Pending': {badge: 'pending', icon: 'M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z'}
            };

            for (const [status, count] of Object.entries(data)) {
                const percent = ((count / total) * 100).toFixed(1);
                const info = statusMap[status] || {badge: 'pending', icon: 'M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z'};

                html += `
                    <li>
                        <div class="stat-label">
                            <span class="stat-badge ${info.badge}"></span>
                            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="${info.icon}"/>
                            </svg>
                            ${status}
                        </div>
                        <div>
                            <span class="stat-value">${count}</span>
                            <span class="stat-percent">(${percent}%)</span>
                        </div>
                    </li>
                `;
            }

            container.innerHTML = html;
        }

        function renderBookingsByStatus(data) {
            const container = document.getElementById('bookingsByStatus');
            const total = Object.values(data).reduce((a, b) => a + b, 0);

            if (total === 0) {
                container.innerHTML = '<li style="text-align:center; color:#6b7280; padding: 20px;">No bookings today</li>';
                return;
            }

            let html = '';
            const statusMap = {
                'Active': {badge: 'active', icon: 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z'},
                'Completed': {badge: 'completed', icon: 'M5 13l4 4L19 7'},
                'Cancelled': {badge: 'failed', icon: 'M18.364 18.364A9 9 0 005.636 5.636m12.728 12.728A9 9 0 015.636 5.636m12.728 12.728L5.636 5.636'},
                'Expired': {badge: 'failed', icon: 'M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z'}
            };

            for (const [status, count] of Object.entries(data)) {
                const percent = ((count / total) * 100).toFixed(1);
                const info = statusMap[status] || {badge: 'pending', icon: 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z'};

                html += `
                    <li>
                        <div class="stat-label">
                            <span class="stat-badge ${info.badge}"></span>
                            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="${info.icon}"/>
                            </svg>
                            ${status}
                        </div>
                        <div>
                            <span class="stat-value">${count}</span>
                            <span class="stat-percent">(${percent}%)</span>
                        </div>
                    </li>
                `;
            }

            container.innerHTML = html;
        }

        function renderRevenueByType(data) {
            const container = document.getElementById('revenueByType');

            if (!data || data.length === 0) {
                container.innerHTML = '<li style="text-align:center; color:#6b7280; padding: 20px;">No revenue data</li>';
                return;
            }

            const total = data.reduce((sum, item) => sum + item.revenue, 0);

            let html = '';
            const typeIcons = {
                'AC': 'M13 10V3L4 14h7v7l9-11h-7z',
                'DC': 'M13 10V3L4 14h7v7l9-11h-7z',
                'Fast': 'M13 10V3L4 14h7v7l9-11h-7z',
                'Slow': 'M13 10V3L4 14h7v7l9-11h-7z'
            };

            data.forEach(item => {
                const percent = total > 0 ? ((item.revenue / total) * 100).toFixed(1) : 0;
                const icon = typeIcons[item.type] || 'M13 10V3L4 14h7v7l9-11h-7z';

                html += `
                    <li>
                        <div class="stat-label">
                            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="${icon}"/>
                            </svg>
                            ${item.type}
                            <span class="stat-percent">(${item.sessions} sessions)</span>
                        </div>
                        <div>
                            <span class="stat-value">${item.revenue.toLocaleString('vi-VN')}đ</span>
                        </div>
                    </li>
                `;
            });

            container.innerHTML = html;
        }
    </script>
</body>
</html>