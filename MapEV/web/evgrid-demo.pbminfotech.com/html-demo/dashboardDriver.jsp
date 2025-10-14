<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\build\web\evgrid-demo.pbminfotech.com\html-demo\dashboardDriver.jsp -->
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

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
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                color: #111827;
                line-height: 1.6;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* ===== MAIN CONTENT ===== */
            .main-content {
                flex: 1;
                margin-left: 256px; /* Width of sidebar */
                padding: 32px;
                background: #f9f9f9;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
                animation: fadeInUp 0.8s ease-out;
            }

            /* ===== PAGE HEADER ===== */
            .page-header {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                text-align: center;
            }

            .page-header h1 {
                margin: 0 0 8px 0;
                font-size: 30px;
                font-weight: 600;
                color: #111827;
            }

            .page-header p {
                margin: 0;
                font-size: 14px;
                color: #6b7280;
            }

            /* ===== DASHBOARD CARDS ===== */
            .dashboard-content {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
                gap: 24px;
                margin-bottom: 32px;
            }

            .card {
                background: white;
                padding: 32px;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                text-align: center;
                min-height: 280px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                transition: all 0.3s ease;
                border: 1px solid #e5e7eb;
            }

            .card:hover {
                transform: translateY(-4px);
                box-shadow: 0 12px 24px rgba(0,0,0,0.15);
            }

            .card-icon {
                width: 80px;
                height: 80px;
                margin: 0 auto 24px;
                background: linear-gradient(135deg, #10b981, #34d399);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
                transition: all 0.3s ease;
            }

            .card-icon i {
                color: white;
                font-size: 40px;
            }

            .card:hover .card-icon {
                transform: scale(1.1);
            }

            .card-title {
                font-size: 14px;
                color: #6b7280;
                margin-bottom: 12px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                font-weight: 500;
            }

            .card-value {
                font-size: 48px;
                font-weight: 700;
                color: #111827;
                margin-bottom: 12px;
                line-height: 1;
            }

            .card-value.disconnected {
                color: #9ca3af;
            }

            .card-subtitle {
                font-size: 12px;
                color: #10b981;
                margin-top: 12px;
                font-weight: 500;
            }

            /* ===== BATTERY CARD ===== */
            .battery-card {
                position: relative;
            }

            .battery-icon {
                width: 100px;
                height: 50px;
                border: 3px solid #10b981;
                border-radius: 8px;
                margin: 0 auto 24px;
                position: relative;
                background: white;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
                transition: all 0.3s ease;
            }

            .battery-icon.disconnected {
                border-color: #d1d5db;
            }

            .battery-fill {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                border-radius: 5px;
                transition: width 0.5s ease;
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
                top: 50%;
                transform: translateY(-50%);
                width: 4px;
                height: 20px;
                background: #10b981;
                border-radius: 0 2px 2px 0;
            }

            .battery-tip.disconnected {
                background: #d1d5db;
            }

            /* ===== CONTROLS ===== */
            .controls {
                display: flex;
                gap: 16px;
                justify-content: center;
                margin-top: 24px;
                width: 100%;
            }

            .btn {
                padding: 14px 32px;
                border: none;
                background: linear-gradient(135deg, #10b981, #34d399);
                color: white;
                border-radius: 12px;
                cursor: pointer;
                font-size: 15px;
                font-weight: 600;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-block;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            .btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(16, 185, 129, 0.4);
            }

            .time-info {
                font-size: 12px;
                color: #6b7280;
                margin-top: 16px;
                font-style: italic;
            }

            /* ===== CHARGING SESSIONS ===== */
            .charging-sessions {
                margin-top: 32px;
            }

            .charging-sessions-header {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .charging-sessions-header h2 {
                margin: 0;
                font-size: 24px;
                font-weight: 600;
                color: #111827;
            }

            .session-item {
                background: white;
                border-radius: 16px;
                margin-bottom: 20px;
                padding: 24px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                border-left: 4px solid #10b981;
                transition: all 0.3s ease;
            }

            .session-item:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            }

            .session-info {
                display: flex;
                flex-direction: column;
                align-items: flex-start;
            }

            .station-name {
                font-size: 18px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 4px;
            }

            .session-status {
                font-size: 12px;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                font-weight: 500;
            }

            .progress-container {
                flex: 1;
                margin: 0 32px;
                height: 28px;
                background: #f3f4f6;
                border-radius: 14px;
                overflow: hidden;
                position: relative;
            }

            .progress-bar {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                border-radius: 14px;
                transition: width 0.8s ease;
                position: relative;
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

            .session-percentage {
                font-size: 28px;
                font-weight: 700;
                color: #111827;
                min-width: 100px;
                text-align: right;
            }

            /* ===== EMPTY STATE ===== */
            .empty-state {
                background: white;
                border-radius: 16px;
                padding: 60px 40px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                text-align: center;
            }

            .empty-state p {
                margin: 0 0 8px 0;
                font-size: 18px;
                color: #111827;
                font-weight: 600;
            }

            .empty-state small {
                font-size: 14px;
                color: #6b7280;
            }

            /* ===== MODAL ===== */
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
                background: white;
                padding: 32px;
                border-radius: 16px;
                text-align: center;
                box-shadow: 0 20px 60px rgba(0,0,0,0.3);
                animation: fadeIn 0.3s ease;
                width: 90%;
                max-width: 600px;
            }
            
            .modal-content h3 {
                font-size: 24px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 24px;
            }
            
            #reader {
                width: 100% !important;
                height: 400px !important;
                margin: 20px auto;
            }
            
            .close-btn {
                float: right;
                font-size: 28px;
                font-weight: bold;
                color: #6b7280;
                cursor: pointer;
                line-height: 1;
                transition: color 0.2s;
            }
            
            .close-btn:hover {
                color: #111827;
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
            /* Responsive */

            /* ===== ANIMATIONS ===== */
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

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: scale(0.9);
                }
                to {
                    opacity: 1;
                    transform: scale(1);
                }
            }

            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    padding: 20px;
                }

                .dashboard-content {
                    grid-template-columns: 1fr;
                }
                
                .session-item {
                    flex-direction: column;
                    align-items: stretch;
                    gap: 16px;
                }
                
                .progress-container {
                    margin: 0;
                }
                
                .session-info,
                .session-percentage {
                    text-align: center;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="charging" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>

            <!-- Main Content -->
            <div class="main-content">
                <div class="container">
                    <!-- Page Header -->
                    <div class="page-header">
                        <h1>
                            <c:choose>
                                <c:when test="${not empty activeSession.sessionId}">
                                    ${activeSession.sessionId}
                                </c:when>
                                <c:otherwise>
                                    Dashboard - EV Station
                                </c:otherwise>
                            </c:choose>
                        </h1>
                        <p>Overview of your charging activities</p>
                    </div>

                    <!-- Dashboard Cards -->
                    <div class="dashboard-content">
                        <!-- Number of charges today -->
                        <div class="card">
                            <div class="card-icon sessions">
                                <i class='bx bxs-ev-station'></i>
                            </div>
                            <div class="card-title">Number of charges today</div>
                            <div class="card-value">${todayChargingCount}</div>
                            <div class="card-subtitle">Completed</div>
                        </div>

                        <!-- Current battery -->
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
                                        <form action="ChargingSessionController" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="stopSession">
                                            <input type="hidden" name="sessionId" value="${activeSession.sessionId}">
                                            <button type="submit" class="btn">Stop Charging</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user}">
                                                <button type="button" class="btn" id="startBtn">
                                                    <i class='bx bx-qr-scan'></i> Scan QR to Start
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="login.jsp" class="btn">Login to Charge</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="time-info">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        Estimated time remaining: ${activeSession.estimatedTimeRemaining}
                                    </c:when>
                                    <c:otherwise>
                                        Not connected to charging station
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Monthly expenses -->
                        <div class="card">
                            <div class="card-icon cost">
                                <i class='bx bxs-wallet'></i>
                            </div>
                            <div class="card-title">Expenses for this month</div>
                            <div class="card-value">${thisMonthTotalCost} ₫</div>
                            <div class="card-subtitle">
                                Invoice sent at month end
                            </div>
                        </div>
                    </div>

                    <!-- Charging Sessions Today -->
                    <div class="charging-sessions">
                        <c:choose>
                            <c:when test="${not empty todaySessions}">
                                <div class="charging-sessions-header">
                                    <h2>Today's Charging Sessions</h2>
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
                            </c:when>
                            <c:otherwise>
                                <div class="empty-state">
                                    <p>No charging sessions today</p>
                                    <small>Start your first charging session!</small>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>

        <!-- QR Scanner Modal -->
        <div id="qrModal" class="modal">
            <div class="modal-content">
                <span id="closeModal" class="close-btn">&times;</span>
                <h3>Scan QR Code</h3>
                <div id="reader"></div>
            </div>
        </div>

        <script src="https://unpkg.com/html5-qrcode"></script>
        <script>
            // Set battery and progress bar widths from data attributes
            document.addEventListener('DOMContentLoaded', function () {
                // Set battery fill width
                const batteryFills = document.querySelectorAll('.battery-fill[data-width]');
                batteryFills.forEach(function (fill) {
                    const width = fill.getAttribute('data-width');
                    if (width && !isNaN(width)) {
                        fill.style.width = width + '%';
                    }
                });

                // Set progress bar width
                const progressBars = document.querySelectorAll('.progress-bar[data-width]');
                progressBars.forEach(function (bar) {
                    const width = bar.getAttribute('data-width');
                    if (width && !isNaN(width)) {
                        bar.style.width = width + '%';
                    }
                });
            });
        </script>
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
                            console.error("Cannot stop scanner:", err);
                            document.getElementById("qrModal").style.display = "none";
                        });
                    }
                } catch (e) {
                    alert("Invalid QR code format:\\n" + e.message);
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
                        qrbox: {width: 300, height: 300}
                    },
                    onScanSuccess,
                    onScanError
                ).catch(err => {
                    console.error("Camera error:", err);
                    alert("Cannot access camera. Please check permissions.");
                });
            });

            // Close modal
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

            updateBatteryAndSessionInfo();
            setInterval(updateBatteryAndSessionInfo, 3000);
        </script>
    </body>
</html>