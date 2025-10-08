<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dto.ChargingSessionDTO, dto.User"%>
<%@page import="dao.ChargingSessionDAO"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard - EV Station</title>
        
        <!-- Boxicons CSS -->
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        
        <style>
            body {
                font-family: "Segoe UI", sans-serif;
                background: #ffffff;
                margin: 0;
                padding: 0;
                color: #111827;
                line-height: 1.6;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* Sidebar Styles */
            .sidebar {
                width: 256px;
                background: white;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            .sidebar-content {
                padding: 24px;
            }

            .sidebar h2 {
                font-size: 20px;
                font-weight: 600;
                margin-bottom: 32px;
                color: #374151;
            }

            .nav-menu {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .nav-item {
                width: 100%;
                padding: 12px;
                border: none;
                border-radius: 8px;
                background: transparent;
                color: #374151;
                cursor: pointer;
                text-align: left;
                display: flex;
                align-items: center;
                gap: 12px;
                font-size: 14px;
                transition: all 0.2s;
                text-decoration: none;
            }

            .nav-item:hover {
                background: #f3f4f6;
            }

            .nav-item.active {
                background: #111827;
                color: white;
            }

            .nav-icon {
                width: 20px;
                height: 20px;
                flex-shrink: 0;
            }

            .main-content {
                flex: 1;
                padding: 32px;
                background: #f9f9f9;
            }
            
            .back-btn {
                display: inline-block;
                padding: 8px 16px;
                margin-bottom: 24px;
                background: #6b7280;
                color: white;
                border: none;
                border-radius: 8px;
                text-decoration: none;
                font-size: 14px;
                cursor: pointer;
                transition: background 0.2s;
            }

            .back-btn:hover {
                background: #4b5563;
            }
            
            .container {
                max-width: 1200px;
                margin: 0 auto;
            }

            .page-header {
                background: linear-gradient(135deg, rgba(255, 255, 255, 0.9) 0%, rgba(255, 255, 255, 0.7) 100%);
                backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 1.5rem;
                padding: 2rem;
                margin-bottom: 2rem;
                box-shadow: 
                    0 8px 32px rgba(0, 0, 0, 0.1),
                    0 2px 8px rgba(0, 0, 0, 0.05);
                text-align: center;
                position: relative;
                overflow: hidden;
            }

            .page-header::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.4), transparent);
                animation: shimmer 2s infinite;
            }

            .page-header h1 {
                margin: 0 0 0.5rem 0;
                font-size: 1.875rem;
                font-weight: 600;
                color: #111827;
            }

            .page-header p {
                margin: 0;
                font-size: 0.875rem;
                color: #6b7280;
            }

            .dashboard-content {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 1.5rem;
                margin-bottom: 2rem;
            }

            .card {
                background: linear-gradient(135deg, rgba(255, 255, 255, 0.95) 0%, rgba(255, 255, 255, 0.8) 100%);
                backdrop-filter: blur(20px);
                border: 1px solid rgba(255, 255, 255, 0.3);
                padding: 2rem;
                border-radius: 1.5rem;
                box-shadow: 
                    0 8px 32px rgba(0, 0, 0, 0.1),
                    0 2px 8px rgba(0, 0, 0, 0.05);
                text-align: center;
                min-height: 220px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                position: relative;
                overflow: hidden;
            }

            .card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 2px;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                transform: scaleX(0);
                transition: transform 0.3s ease;
            }

            .card:hover {
                transform: translateY(-8px) scale(1.02);
                box-shadow: 
                    0 20px 40px rgba(0, 0, 0, 0.15),
                    0 8px 16px rgba(0, 0, 0, 0.1),
                    0 0 0 1px rgba(255, 255, 255, 0.5);
            }

            .card:hover::before {
                transform: scaleX(1);
            }

            .card-icon {
                width: 70px;
                height: 70px;
                margin: 0 auto 1.5rem;
                background: linear-gradient(135deg, #10b981, #34d399);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 32px;
                color: white;
                box-shadow: 
                    0 8px 20px rgba(16, 185, 129, 0.4),
                    0 4px 8px rgba(16, 185, 129, 0.2);
                position: relative;
                transition: all 0.3s ease;
                animation: iconFloat 3s ease-in-out infinite;
            }
            
            .card-icon i {
                color: white;
                font-size: 36px;
                line-height: 1;
            }

            .card-icon::before {
                content: '';
                position: absolute;
                top: -2px;
                left: -2px;
                right: -2px;
                bottom: -2px;
                background: linear-gradient(45deg, #10b981, #34d399, #6ee7b7, #34d399, #10b981);
                border-radius: 50%;
                z-index: -1;
                animation: iconGlow 2s linear infinite;
                opacity: 0.7;
            }

            .card:hover .card-icon {
                transform: scale(1.1) rotate(10deg);
                animation-play-state: paused;
            }

            .card-title {
                font-size: 0.875rem;
                color: #6b7280;
                margin-bottom: 0.75rem;
                text-transform: uppercase;
                letter-spacing: 0.05em;
                font-weight: 500;
            }

            .card-value {
                font-size: 2.5rem;
                font-weight: 800;
                background: linear-gradient(135deg, #111827, #374151);
                -webkit-background-clip: text;
                background-clip: text;
                -webkit-text-fill-color: transparent;
                margin-bottom: 0.75rem;
                line-height: 1;
                transition: all 0.3s ease;
            }

            .card:hover .card-value {
                transform: scale(1.05);
                background: linear-gradient(135deg, #10b981, #34d399);
                -webkit-background-clip: text;
                background-clip: text;
                -webkit-text-fill-color: transparent;
            }

            .card-value.disconnected {
                color: #9ca3af;
            }

            .card-subtitle {
                font-size: 0.75rem;
                color: #10b981;
                margin-top: 0.75rem;
                font-weight: 500;
            }

            .battery-card {
                position: relative;
            }

            .battery-icon {
                width: 90px;
                height: 45px;
                border: 3px solid #10b981;
                border-radius: 8px;
                margin: 0 auto 1.5rem;
                position: relative;
                background: linear-gradient(135deg, rgba(255, 255, 255, 0.9), rgba(240, 253, 244, 0.8));
                box-shadow: 
                    0 4px 12px rgba(16, 185, 129, 0.3),
                    inset 0 2px 4px rgba(255, 255, 255, 0.8);
                transition: all 0.3s ease;
            }

            .battery-card:hover .battery-icon {
                transform: scale(1.05);
                box-shadow: 
                    0 8px 20px rgba(16, 185, 129, 0.4),
                    inset 0 2px 4px rgba(255, 255, 255, 0.9);
            }

            .battery-icon.disconnected {
                border-color: #d1d5db;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            }

            .battery-fill {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                border-radius: 5px;
                transition: width 0.5s ease;
                box-shadow: 
                    inset 0 2px 4px rgba(255, 255, 255, 0.4),
                    0 0 10px rgba(16, 185, 129, 0.3);
                position: relative;
                overflow: hidden;
            }

            .battery-fill::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.6), transparent);
                animation: batteryShine 2s infinite;
            }

            .battery-fill.disconnected {
                background: #e5e7eb;
                width: 0% !important;
            }

            .battery-tip {
                position: absolute;
                right: -8px;
                top: 12px;
                width: 4px;
                height: 16px;
                background: #10b981;
                border-radius: 0 2px 2px 0;
                box-shadow: 0 1px 3px rgba(16, 185, 129, 0.3);
            }

            .battery-tip.disconnected {
                background: #d1d5db;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            }

            .controls {
                display: flex;
                gap: 1rem;
                justify-content: center;
                margin-top: 1.5rem;
            }

            .btn {
                padding: 0.875rem 2rem;
                border: 2px solid transparent;
                background: linear-gradient(135deg, #111827, #374151);
                border-radius: 50px;
                cursor: pointer;
                font-size: 0.875rem;
                font-weight: 600;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                text-decoration: none;
                color: white;
                min-width: 100px;
                position: relative;
                overflow: hidden;
                box-shadow: 
                    0 4px 15px rgba(17, 24, 39, 0.2),
                    0 2px 4px rgba(17, 24, 39, 0.1);
            }

            .btn::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
                transition: left 0.5s ease;
            }

            .btn:hover {
                transform: translateY(-3px) scale(1.05);
                box-shadow: 
                    0 8px 25px rgba(17, 24, 39, 0.3),
                    0 4px 10px rgba(17, 24, 39, 0.2);
                background: linear-gradient(135deg, #10b981, #34d399);
            }

            .btn:hover::before {
                left: 100%;
            }

            .btn:active {
                transform: translateY(-1px) scale(1.02);
            }

            .time-info {
                font-size: 0.75rem;
                color: #6b7280;
                margin-top: 1rem;
                font-style: italic;
            }

            /* Charging sessions styles */
            .charging-sessions {
                margin-top: 2rem;
            }

            .charging-sessions-header {
                background: white;
                border-radius: 1rem;
                padding: 1.5rem;
                margin-bottom: 1.5rem;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            }

            .charging-sessions-header h2 {
                margin: 0;
                font-size: 1.25rem;
                font-weight: 600;
                color: #111827;
            }

            .session-item {
                background: linear-gradient(135deg, rgba(255, 255, 255, 0.95) 0%, rgba(255, 255, 255, 0.8) 100%);
                backdrop-filter: blur(20px);
                border: 2px solid rgba(255, 255, 255, 0.3);
                border-radius: 1rem;
                margin-bottom: 1.5rem;
                padding: 2rem;
                display: flex;
                justify-content: space-between;
                align-items: center;
                min-height: 90px;
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                box-shadow: 
                    0 4px 12px rgba(0, 0, 0, 0.1),
                    0 2px 4px rgba(0, 0, 0, 0.05);
                position: relative;
                overflow: hidden;
            }

            .session-item::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 3px;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                transform: scaleX(0);
                transition: transform 0.3s ease;
            }

            .session-item:hover {
                transform: translateY(-4px) scale(1.01);
                box-shadow: 
                    0 12px 25px rgba(0, 0, 0, 0.15),
                    0 4px 10px rgba(0, 0, 0, 0.1),
                    0 0 0 1px rgba(255, 255, 255, 0.5);
                border-color: rgba(16, 185, 129, 0.5);
            }

            .session-item:hover::before {
                transform: scaleX(1);
            }

            .session-info {
                display: flex;
                flex-direction: column;
                align-items: flex-start;
            }

            .station-name {
                font-size: 1.125rem;
                font-weight: 600;
                color: #111827;
                margin-bottom: 0.25rem;
            }

            .session-status {
                font-size: 0.75rem;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.05em;
                font-weight: 500;
            }

            .session-percentage {
                font-size: 1.875rem;
                font-weight: 700;
                color: #111827;
                min-width: 80px;
                text-align: right;
            }

            .progress-container {
                flex: 1;
                margin: 0 2rem;
                height: 24px;
                background: #f3f4f6;
                border-radius: 12px;
                overflow: hidden;
                position: relative;
                box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
            }

            .progress-bar {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                border-radius: 12px;
                transition: width 0.8s cubic-bezier(0.4, 0, 0.2, 1);
                position: relative;
                box-shadow: 
                    0 2px 8px rgba(16, 185, 129, 0.4),
                    inset 0 1px 0 rgba(255, 255, 255, 0.5);
                overflow: hidden;
            }

            .progress-bar::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.6), transparent);
                animation: progressFlow 2s infinite;
            }

            .progress-bar::after {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 50%;
                background: linear-gradient(90deg, rgba(255,255,255,0.4), rgba(255,255,255,0.2));
                border-radius: 12px 12px 0 0;
            }

            /* Empty state */
            .empty-state {
                background: white;
                border-radius: 1rem;
                padding: 3rem 2rem;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
                text-align: center;
                color: #6b7280;
            }

            .empty-state p {
                margin: 0 0 0.5rem 0;
                font-size: 1rem;
                color: #111827;
                font-weight: 500;
            }

            .empty-state small {
                font-size: 0.875rem;
                color: #6b7280;
            }

            /* Auto refresh indicator */
            .refresh-indicator {
                position: fixed;
                top: 1rem;
                right: 1rem;
                background: rgba(16, 185, 129, 0.9);
                color: white;
                padding: 0.5rem 1rem;
                border-radius: 0.5rem;
                font-size: 0.75rem;
                font-weight: 500;
                z-index: 1000;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            /* Responsive */
            @media (max-width: 768px) {
                .app-container {
                    flex-direction: column;
                }

                .sidebar {
                    width: 100%;
                }

                .main-content {
                    padding: 1rem;
                }

                .dashboard-content {
                    grid-template-columns: 1fr;
                    gap: 1rem;
                }

                .card {
                    padding: 1.5rem;
                    min-height: 160px;
                }

                .card-icon {
                    width: 48px;
                    height: 48px;
                    font-size: 24px;
                    margin-bottom: 1rem;
                }

                .card-value {
                    font-size: 1.875rem;
                }

                .battery-icon {
                    width: 60px;
                    height: 30px;
                }

                .session-item {
                    flex-direction: column;
                    align-items: stretch;
                    gap: 1rem;
                    padding: 1rem;
                }

                .progress-container {
                    margin: 0;
                    order: 2;
                }

                .session-info {
                    align-items: center;
                    text-align: center;
                    order: 1;
                }

                .session-percentage {
                    text-align: center;
                    order: 3;
                    min-width: auto;
                }

                .controls {
                    flex-direction: column;
                    gap: 0.75rem;
                }

                .btn {
                    padding: 0.75rem;
                }
            }

            /* Enhanced Animations */
            @keyframes batteryPulse {
                0%, 100% { opacity: 1; transform: scale(1); }
                50% { opacity: 0.8; transform: scale(1.02); }
            }

            .battery-fill:not(.disconnected) {
                animation: batteryPulse 2s infinite;
            }

            @keyframes batteryShine {
                0% { left: -100%; }
                100% { left: 100%; }
            }

            @keyframes progressFlow {
                0% { left: -100%; }
                100% { left: 100%; }
            }

            @keyframes iconFloat {
                0%, 100% { transform: translateY(0px); }
                50% { transform: translateY(-6px); }
            }

            @keyframes iconGlow {
                0%, 100% { transform: rotate(0deg); }
                100% { transform: rotate(360deg); }
            }

            @keyframes shimmer {
                0% { left: -100%; }
                100% { left: 100%; }
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .container {
                animation: fadeInUp 0.8s ease-out;
            }

            .card {
                animation: fadeInUp 0.8s ease-out;
            }

            .card:nth-child(1) { animation-delay: 0.1s; }
            .card:nth-child(2) { animation-delay: 0.2s; }
            .card:nth-child(3) { animation-delay: 0.3s; }

            .session-item {
                animation: fadeInUp 0.6s ease-out;
            }

            .session-item:nth-child(1) { animation-delay: 0.4s; }
            .session-item:nth-child(2) { animation-delay: 0.5s; }
            .session-item:nth-child(3) { animation-delay: 0.6s; }
        </style>
    </head>
    <body>
        <%
            User loginUser = (User) session.getAttribute("user");
            List<ChargingSessionDTO> activeSessions = null;
            List<ChargingSessionDTO> todaySessions = null;
            boolean hasActiveSession = false;
            ChargingSessionDTO activeSession = null;
            int todayChargingCount = 0;
            double thisMonthTotalCost = 0.0;
        
            if (loginUser != null) {
                ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
                activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
                todaySessions = sessionDAO.getTodayChargingSessions(loginUser.getUserId());
            
                if (activeSessions != null && !activeSessions.isEmpty()) {
                    hasActiveSession = true;
                    activeSession = activeSessions.get(0);
                }            
                todayChargingCount = sessionDAO.getTodayChargingCount(loginUser.getUserId());
                thisMonthTotalCost = sessionDAO.getThisMonthTotalCost(loginUser.getUserId());
            }
        
            NumberFormat currencyFormat = NumberFormat.getInstance(new Locale("vi", "VN"));
        %>

        <div class="app-container">
            <!-- Sidebar -->
            <div class="sidebar">
                <div class="sidebar-content">
                    <h2>EV Station</h2>
                    <nav class="nav-menu">
                        <a href="${pageContext.request.contextPath}/dashboardDriver.jsp" class="nav-item active">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                            <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                            </svg>
                            Dashboard
                        </a> 
                        <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/profile.jsp" class="nav-item">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                            <circle cx="12" cy="7" r="4"/>
                            </svg>
                            Profile
                        </a> 
                        <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/transaction-history.jsp" class="nav-item">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M3 3v5h5M3.05 13a9 9 0 1 0 1.5-5.2l-2 2H3"/>
                            </svg>
                            History
                        </a>
                    </nav>
                </div>
            </div>

            <div class="main-content">
                <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="back-btn">← Back</a>
                <div class="container">
                    <!-- Page Header -->
                    <div class="page-header">
                        <h1>Dashboard EV Station</h1>
                        <p>Overview of your charging activities</p>
                    </div>

                    <!-- Dashboard Cards -->
                    <div class="dashboard-content">
                        <!-- Lần sạc hôm nay -->
                        <div class="card">
                            <div class="card-icon sessions">
                                <i class='bx bxs-ev-station'></i>
                            </div>
                            <div class="card-title">Number of charges today</div>
                            <div class="card-value"><%= todayChargingCount %></div>
                            <div class="card-subtitle">Completed</div>
                        </div>

                        <!-- Pin hiện tại -->
                        <div class="card battery-card">
                            <div class="battery-icon <%= !hasActiveSession ? "disconnected" : "" %>">
                                <div class="battery-fill <%= !hasActiveSession ? "disconnected" : "" %>" 
                                     style="width: <%= hasActiveSession ? String.format("%.0f", activeSession.getCurrentSOC()) : "0" %>%"></div>
                                <div class="battery-tip <%= !hasActiveSession ? "disconnected" : "" %>"></div>
                            </div>
                            <div class="card-title">Current battery</div>
                            <div class="card-value <%= !hasActiveSession ? "disconnected" : "" %>">
                                <%= hasActiveSession ? String.format("%.0f", activeSession.getCurrentSOC()) + "%" : "--" %>
                            </div>

                            <div class="controls">
                                <% if (hasActiveSession) { %>
                                <!-- Đang sạc - hiển thị nút Stop -->
                                <form action="chargingSession" method="post" style="display: inline;">
                                    <input type="hidden" name="action" value="stopSession">
                                    <input type="hidden" name="sessionId" value="<%= activeSession.getSessionId() %>">
                                    <button type="submit" class="btn">Stop</button>
                                </form>
                                <% } else { %>
                                <!-- Không có phiên sạc - hiển thị nút Start -->
                                <% if (loginUser != null) { %>
                                <form action="chargingSession" method="post" style="display: inline;">
                                    <input type="hidden" name="action" value="startRandomSession">
                                    <button type="submit" class="btn">Start</button>
                                </form>
                                <% } else { %>
                                <a href="index.html" class="btn">Login</a>
                                <% } %>
                                <% } %>
                            </div>

                            <div class="time-info">
                                <% if (hasActiveSession) { %>
                                Estimated remaining time: <%= activeSession.getEstimatedTimeRemaining() %>
                                <% } else { %>
                                Not connected to the charging station
                                <% } %>
                            </div>
                        </div>

                        <!-- Chi phí tháng này -->
                        <div class="card">
                            <div class="card-icon cost">
                                <i class='bx bxs-wallet'></i>
                            </div>
                            <div class="card-title">Expenses for this month</div>
                            <div class="card-value"><%= currencyFormat.format(thisMonthTotalCost) %> ₫</div>
                            <div class="card-subtitle cost">The invoice will be sent at the end of the month.</div>
                        </div>
                    </div>

                    <!-- Charging Sessions Today -->
                    <% if (todaySessions != null && !todaySessions.isEmpty()) { %>
                    <div class="charging-sessions">
                        <div class="charging-sessions-header">
                            <h2>Today's charging session</h2>
                        </div>
                        
                        <% for (ChargingSessionDTO todaySession : todaySessions) { %>
                        <div class="session-item">
                            <div class="session-info">
                                <div class="station-name"><%= todaySession.getStationName() %></div>
                                <div class="session-status"><%= todaySession.getStatus() %></div>
                            </div>

                            <div class="progress-container">
                                <div class="progress-bar" style="width: <%= todaySession.getChargedPercentage() %>%"></div>
                            </div>

                            <div class="session-percentage">
                                <%= todaySession.getChargedPercentageFormatted() %>
                            </div>
                        </div>
                        <% } %>
                    </div>
                    <% } else { %>
                    <div class="charging-sessions">
                        <div class="empty-state">
                            <p>There has been no charging session today</p>
                            <small>Let's start your first charging session!</small>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>

        <!-- Auto refresh for active sessions -->
        <% if (hasActiveSession) { %>
        <div class="refresh-indicator">
            🔄 Automatically updates after 30 seconds
        </div>
        <script>
            setTimeout(function () {
                window.location.reload();
            }, 30000); // 30 seconds
        </script>
        <% } %>
    </body>
</html>