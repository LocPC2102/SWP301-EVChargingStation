<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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

            .modal {
                display: none;
                position: fixed;
                z-index: 9999;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0, 0, 0, 0.6);
                justify-content: center;
                align-items: center;
            }
            .modal-content {
                background: #fff;
                padding: 30px;
                border-radius: 16px;
                text-align: center;
                box-shadow: 0 4px 20px rgba(0,0,0,0.4);
                animation: fadeIn 0.3s ease;
                width: 90%;
                max-width: 900px;
            }
            #reader {
                width: 600px !important;
                height: 450px !important;
                margin: 20px auto;
            }
            .close-btn {
                float: right;
                font-size: 22px;
                cursor: pointer;
            }

            .session-info-modal {
                max-width: 500px;
                width: 90%;
            }

            .session-info-modal h3 {
                color: #10b981;
                margin-bottom: 2rem;
                font-size: 1.5rem;
                text-align: center;
                border-bottom: 2px solid #10b981;
                padding-bottom: 1rem;
            }

            .session-summary {
                display: flex;
                flex-direction: column;
                gap: 1rem;
                margin-bottom: 2rem;
            }

            .summary-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 1rem;
                background: linear-gradient(135deg, #f8fafc, #f1f5f9);
                border-radius: 12px;
                border-left: 4px solid #10b981;
                transition: all 0.3s ease;
            }

            .summary-item:hover {
                transform: translateX(4px);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);
            }

            .summary-item.total-duration {
                background: linear-gradient(135deg, #10b981, #34d399);
                color: white;
                font-weight: 600;
                border-left: 4px solid #059669;
            }

            .summary-label {
                font-weight: 500;
                color: #374151;
                font-size: 0.9rem;
            }

            .total-duration .summary-label {
                color: white;
            }

            .summary-value {
                font-weight: 700;
                color: #111827;
                font-size: 1rem;
                text-align: right;
            }

            .total-duration .summary-value {
                color: white;
            }

            .modal-actions {
                display: flex;
                justify-content: center;
                gap: 1rem;
                margin-top: 1.5rem;
            }

            .btn-primary {
                background: linear-gradient(135deg, #10b981, #34d399);
                border: none;
                padding: 0.75rem 2rem;
                color: white;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .btn-primary:hover {
                background: linear-gradient(135deg, #059669, #10b981);
                transform: translateY(-2px);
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
                0%, 100% {
                    opacity: 1;
                    transform: scale(1);
                }
                50% {
                    opacity: 0.8;
                    transform: scale(1.02);
                }
            }

            .battery-fill:not(.disconnected) {
                animation: batteryPulse 2s infinite;
            }

            @keyframes batteryShine {
                0% {
                    left: -100%;
                }
                100% {
                    left: 100%;
                }
            }

            @keyframes progressFlow {
                0% {
                    left: -100%;
                }
                100% {
                    left: 100%;
                }
            }

            @keyframes iconFloat {
                0%, 100% {
                    transform: translateY(0px);
                }
                50% {
                    transform: translateY(-6px);
                }
            }

            @keyframes iconGlow {
                0%, 100% {
                    transform: rotate(0deg);
                }
                100% {
                    transform: rotate(360deg);
                }
            }

            @keyframes shimmer {
                0% {
                    left: -100%;
                }
                100% {
                    left: 100%;
                }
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

            .card:nth-child(1) {
                animation-delay: 0.1s;
            }
            .card:nth-child(2) {
                animation-delay: 0.2s;
            }
            .card:nth-child(3) {
                animation-delay: 0.3s;
            }

            .session-item {
                animation: fadeInUp 0.6s ease-out;
            }

            .session-item:nth-child(1) {
                animation-delay: 0.4s;
            }
            .session-item:nth-child(2) {
                animation-delay: 0.5s;
            }
            .session-item:nth-child(3) {
                animation-delay: 0.6s;
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <%@ include file="profile-manage-sidebar.jsp" %>


            <div class="main-content">
                <div class="container">
                    <!-- Page Header -->
                    <div class="page-header">
                        <!--<h1>Dashboard EV Station</h1>-->
                        <h1><c:out value="${activeSession.sessionId}"/></h1>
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
                            <div class="card-value">${todayChargingCount}</div>
                            <div class="card-subtitle">Completed</div>
                        </div>

                        <!-- Pin hiện tại -->
                        <div class="card battery-card">
                            <div class="battery-icon ${!hasActiveSession ? 'disconnected' : ''}">
                                <div class="battery-fill ${!hasActiveSession ? 'disconnected' : ''}"
                                     style="width: ${hasActiveSession ? activeSession.currentSOC : 0}%"></div>
                                <div class="battery-tip ${!hasActiveSession ? 'disconnected' : ''}"></div>
                            </div>

                            <div class="card-title">Current battery</div>
                            <div class="card-value ${!hasActiveSession ? 'disconnected' : ''}">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        <fmt:formatNumber value="${activeSession.currentSOC}" type="number" maxFractionDigits="0" />%
                                    </c:when>
                                    <c:otherwise>--</c:otherwise>
                                </c:choose>
                            </div>

                            <div class="controls">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        <!-- Đang sạc - hiển thị nút Stop -->
                                        <form action="ChargingSessionController" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="stopSession">
                                            <input type="hidden" name="sessionId" value="${activeSession.sessionId}">
                                            <button id="stop-btn" type="submit" class="btn">Stop</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user}">
                                                <form>
                                                    <button type="button" class="btn" id="startBtn">Quét QR để bắt đầu sạc</button>
                                                </form>

                                            </c:when>
                                            <c:otherwise>
                                                <a href="index.html" class="btn">Login</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="time-info">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        Estimated remaining time: ${activeSession.estimatedTimeRemaining}
                                    </c:when>
                                    <c:otherwise>
                                        Not connected to the charging station
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Chi phí tháng này -->
                        <div class="card">
                            <div class="card-icon cost">
                                <i class='bx bxs-wallet'></i>
                            </div>
                            <div class="card-title">Expenses for this month</div>
                            <div class="card-value">${thisMonthTotalCost} ₫</div>
                            <div class="card-subtitle cost">
                                The invoice will be sent at the end of the month.
                            </div>
                        </div>
                    </div>

                    <!-- Charging Sessions Today -->
                    <c:choose>
                        <c:when test="${not empty todaySessions}">
                            <div class="charging-sessions">
                                <div class="charging-sessions-header">
                                    <h2>Today's charging sessions</h2>
                                </div>

                                <c:forEach var="todaySession" items="${todaySessions}">
                                    <div class="session-item">
                                        <div class="session-info">
                                            <div class="station-name">${todaySession.stationName}</div>
                                            <div class="session-status">${todaySession.status}</div>
                                        </div>

                                        <div class="progress-container">
                                            <div class="progress-bar"
                                                 style="width: ${todaySession.currentSOC}%">
                                            </div>
                                        </div>

                                        <div class="session-percentage">
                                            <fmt:formatNumber value="${todaySession.currentSOC}" type="number" maxFractionDigits="0" />%
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="charging-sessions">
                                <div class="empty-state">
                                    <p>There has been no charging session today</p>
                                    <small>Let's start your first charging session!</small>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
        <!-- Modal quét QR -->
        <div id="qrModal" class="modal">
            <div class="modal-content">
                <span id="closeModal" class="close-btn">&times;</span>
                <h3>Quét mã QR</h3>
                <div id="reader"></div>
            </div>
            <!--style="width:350px; margin:auto;"-->
        </div>

        <script src="https://unpkg.com/html5-qrcode"></script>
        <script>
            let html5QrCode = null;

            function parseQrDataCompact(qrText) {
                const parts = qrText.trim().split("|");
                if (parts.length < 3) {
                    throw new Error("QR thiếu dữ liệu hoặc sai định dạng (cần 3 phần).");
                }
                return {
                    stationId: parts[0].trim(),
                    poleId: parts[1].trim(),
                    connectorId: parts[2].trim()
                };
            }

            function onScanSuccess(decodedText) {
                console.log("QR data:", decodedText);
                try {
                    const data = parseQrDataCompact(decodedText);
                    const {stationId, poleId, connectorId} = data;
                    console.log("Data", stationId, poleId, connectorId);
                    // Sau đó mới dừng camera và đóng modal
                    if (html5QrCode) {
                        html5QrCode.stop().then(() => {
                            document.getElementById("qrModal").style.display = "none";
                            document.getElementById("reader").innerHTML = "";
                            console.log("Camera stopped successfully");
                            startQRChargingSession(stationId, poleId, connectorId);
                        }).catch(err => {
                            console.error("Không thể dừng quét:", err);
                            document.getElementById("qrModal").style.display = "none";
                        });
                    }

                } catch (e) {
                    alert("Mã QR không đúng định dạng:\n" + e.message + "\nNội dung: " + decodedText);
                }
            }

            function startQRChargingSession(stationId, poleId, connectorId) {
                console.log("Redirecting to servlet via form.submit()...");

                // 1. Tạo form ẩn
                const form = document.createElement("form");
                form.method = "POST";

                form.action = `ChargingSessionController`;

                // 2. Thêm các input ẩn
                const params = {
                    action: 'startQRSession',
                    stationId: stationId,
                    poleId: poleId,
                    connectorId: connectorId
                };

                for (const key in params) {
                    const input = document.createElement("input");
                    input.type = "hidden";
                    input.name = key;
                    input.value = params[key];
                    form.appendChild(input);
                }

                // 3. Thêm form vào body và submit
                document.body.appendChild(form);
                form.submit();
            }

            function onScanError(errorMessage) {
                // Bỏ qua lỗi nhỏ
            }

            // Khi bấm nút "Quét QR"
            document.getElementById("startBtn").addEventListener("click", () => {
                console.log("Mở modal quét QR...");
                document.getElementById("qrModal").style.display = "flex";

                if (!html5QrCode) {
                    html5QrCode = new Html5Qrcode("reader");
                }

                html5QrCode.start(
                        {facingMode: "environment"},
                        {
                            fps: 10,
                            qrbox: {width: 400, height: 400}
                        },
                        onScanSuccess,
                        onScanError
                        ).catch(err => {
                    console.error("Lỗi khi bật camera:", err);
                    alert("Không thể bật camera. Hãy kiểm tra quyền truy cập.");
                });
            });

            // Khi bấm nút đóng (×)
            document.getElementById("closeModal").addEventListener("click", () => {
                if (html5QrCode) {
                    html5QrCode.stop().then(() => {
                        document.getElementById("reader").innerHTML = "";
                        document.getElementById("qrModal").style.display = "none";
                    });
                } else {
                    document.getElementById("qrModal").style.display = "none";
                }
            });

            document.getElementById('stop-btn').onclick = () => openModal('sessionInfoModal');
            // Modal functions
            function openModal(modalId) {
                document.getElementById(modalId).style.display = 'block';
            }

            function closeModal(modalId) {
                document.getElementById(modalId).style.display = 'none';
                clearErrors();
            }
        </script>

        <script>
            function updateBatteryAndSessionInfo() {
                console.log('Fetching session info update...');
                fetch('getActiveSessionInfo')
                        .then(res => {
                            console.log('Response status:', res.status);
                            if (!res.ok) {
                                throw new Error('Network response was not ok');
                            }
                            return res.json();
                        })
                        .then(data => {
                            console.log('Session data received:', data);

                            // Get all battery elements
                            const batteryIcon = document.querySelector('.battery-card .battery-icon');
                            const batteryFill = document.querySelector('.battery-card .battery-fill');
                            const batteryTip = document.querySelector('.battery-card .battery-tip');
                            const batteryValue = document.querySelector('.battery-card .card-value');
                            const timeInfo = document.querySelector('.time-info');

                            if (data.hasActiveSession && data.SOC !== null) {
                                // Has active session - update all elements
                                if (batteryFill && batteryValue && batteryIcon && batteryTip) {
                                    // Remove disconnected classes
                                    batteryFill.classList.remove('disconnected');
                                    batteryIcon.classList.remove('disconnected');
                                    batteryTip.classList.remove('disconnected');
                                    batteryValue.classList.remove('disconnected');

                                    // Update values
                                    batteryFill.style.width = data.SOC + '%';
                                    batteryValue.textContent = Math.round(data.SOC) + '%';

                                    console.log('SOC updated to:', Math.round(data.SOC) + '%');
                                }

                                // Update estimated time remaining
                                if (timeInfo) {
                                    timeInfo.textContent = 'Estimated remaining time: ' + data.estimatedTimeRemaining;
                                    console.log('Time remaining updated to:', data.estimatedTimeRemaining);
                                }

                            } else {
                                // No active session
                                if (batteryFill && batteryValue && batteryIcon && batteryTip) {
                                    // Add disconnected classes
                                    batteryFill.classList.add('disconnected');
                                    batteryIcon.classList.add('disconnected');
                                    batteryTip.classList.add('disconnected');
                                    batteryValue.classList.add('disconnected');

                                    batteryFill.style.width = '0%';
                                    batteryValue.textContent = '--';
                                }

                                // Update time info
                                if (timeInfo) {
                                    timeInfo.textContent = data.estimatedTimeRemaining;
                                }

                                console.log('No active session - set to disconnected');
                            }
                        })
                        .catch(err => {
                            console.error('Error fetching session info:', err);
                        });
            }

            // Start updating immediately and then every 3 seconds
            updateBatteryAndSessionInfo();
            setInterval(updateBatteryAndSessionInfo, 3000);
        </script>



    <script>
    function showLoadingAndRedirect(stationId, poleId, connectorId) {
        // Show loading overlay
        const overlay = document.createElement('div');
        overlay.id = 'charging-overlay';
        overlay.style.cssText = 'position:fixed;top:0;left:0;width:100%;height:100%;background:linear-gradient(135deg, #667eea 0%, #764ba2 100%);display:flex;flex-direction:column;align-items:center;justify-content:center;z-index:10000;';
        
        overlay.innerHTML = `
            <div style="text-align:center;color:white;">
                <div style="font-size:80px;margin-bottom:20px;animation:pulse 1.5s ease-in-out infinite;">⚡</div>
                <div style="font-size:24px;font-weight:600;margin-bottom:10px;">Starting Charging Session</div>
                <div style="font-size:14px;opacity:0.9;">Connecting to charging station...</div>
                <div style="margin-top:20px;">
                    <div class="spinner"></div>
                </div>
            </div>
            <style>
                @keyframes pulse {
                    0%, 100% { transform: scale(1); opacity: 1; }
                    50% { transform: scale(1.1); opacity: 0.8; }
                }
                .spinner {
                    border: 4px solid rgba(255,255,255,0.3);
                    border-top: 4px solid white;
                    border-radius: 50%;
                    width: 40px;
                    height: 40px;
                    animation: spin 1s linear infinite;
                    margin: 0 auto;
                }
                @keyframes spin {
                    0% { transform: rotate(0deg); }
                    100% { transform: rotate(360deg); }
                }
            </style>
        `;
        
        document.body.appendChild(overlay);

        // Use AJAX to start session
        const formData = new FormData();
        formData.append('action', 'startQRSession');
        formData.append('stationId', stationId);
        formData.append('poleId', poleId);
        formData.append('connectorId', connectorId);

        fetch('ChargingSessionController', {
            method: 'POST',
            body: formData
        })
        .then(response => {
            if (response.redirected) {
                // Server sent redirect - follow it
                console.log("[INFO] Redirecting to:", response.url);
                window.location.href = response.url;
            } else {
                return response.text();
            }
        })
        .then(text => {
            if (text) {
                // Handle error response
                document.body.removeChild(overlay);
                
                // Check if it's a script response
                if (text.includes('<script>')) {
                    const tempDiv = document.createElement('div');
                    tempDiv.innerHTML = text;
                    const scriptContent = tempDiv.querySelector('script');
                    if (scriptContent) {
                        eval(scriptContent.textContent);
                    }
                } else {
                    alert('Error starting charging session');
                    window.location.href = 'evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp';
                }
            }
        })
        .catch(error => {
            console.error('[ERROR] AJAX error:', error);
            document.body.removeChild(overlay);
            alert('⚠ Connection error. Please try again.');
            window.location.href = 'evgrid-demo.pbminfotech.com/html-demo/dashboardDriver.jsp';
        });
    }
</script>
    </body>
</html>