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
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/fe.css">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        
        <!-- Dashboard-specific styles not in fe.css -->
        <style>
            /* Enhanced battery animations */
            @keyframes batteryShine {
                0% { left: -100%; }
                100% { left: 100%; }
            }
            
            @keyframes progressFlow {
                0% { left: -100%; }
                100% { left: 100%; }
            }
            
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
            
            /* Battery enhancements */
            .battery-fill:not(.disconnected) {
                animation: batteryPulse 2s infinite;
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
            
            /* Progress bar enhancements */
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
            
            /* Card icon enhancements */
            .card-icon {
                animation: iconFloat 3s ease-in-out infinite;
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
                animation-play-state: paused;
            }
            
            /* Page header shimmer effect */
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
            
            /* Session info modal styles */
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
            
            /* QR Scanner specific styles */
            #reader {
                width: 600px !important;
                height: 450px !important;
                margin: 20px auto;
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="charging" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="main-content">
                <div class="container">
                    <!-- Page Header -->
                    <div class="page-header">
                        <div>
                            <h1>Dashboard EV Station</h1>
                            <p>Overview of your charging activities</p>
                        </div>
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
                                     data-width="${hasActiveSession && activeSession.currentSOC != null ? activeSession.currentSOC : 0}"></div>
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
                                                 data-width="${todaySession.currentSOC != null ? todaySession.currentSOC : 0}">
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
            // Set battery and progress bar widths from data attributes
            document.addEventListener('DOMContentLoaded', function() {
                // Set battery fill width
                const batteryFills = document.querySelectorAll('.battery-fill[data-width]');
                batteryFills.forEach(function(fill) {
                    const width = fill.getAttribute('data-width');
                    if (width && !isNaN(width)) {
                        fill.style.width = width + '%';
                    }
                });
                
                // Set progress bar width
                const progressBars = document.querySelectorAll('.progress-bar[data-width]');
                progressBars.forEach(function(bar) {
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
        </script>

        <!-- Auto refresh for active sessions -->
        <c:if test="${hasActiveSession}">
             <div class="refresh-indicator">
                 🔄 Automatically updates after 30 seconds
             </div>
             <script>
                 setTimeout(function () {
                     window.location.reload();
                 }, 30000);
             </script>
        </c:if>
        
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
    </body>
</html>
