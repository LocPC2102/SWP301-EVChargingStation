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
            /* Reset & Base */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background-color: #f8f9fa;
                color: #1f2937;
                overflow-x: hidden;
            }

/*             Emerald Icon Colors 
            svg:not(.sticky-logo-img svg) {
                color: #10b981;
            }*/

            i[class^="bx"],
            i[class*=" bx"] {
                color: #10b981;
            }

            /* App Container */
            .app-container {
                display: flex;
                min-height: 100vh;
                width: 100%;
            }

            /* Main Content */
            .main-content {
                flex: 1;
                margin-left: 256px;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }

            .container {
                padding: 32px;
                max-width: 1400px;
                width: 100%;
                margin: 0 auto;
            }

            /* Page Header */
            .page-header {
                margin-bottom: 32px;
            }

            .page-header h1 {
                font-size: 28px;
                font-weight: 700;
                color: #1f2937;
                margin-bottom: 8px;
            }

            .page-header p {
                font-size: 15px;
                color: #6b7280;
            }

            /* Dashboard Cards */
            .dashboard-content {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
                gap: 24px;
                margin-bottom: 32px;
            }

            .card {
                background: white;
                border-radius: 16px;
                padding: 28px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
                position: relative;
                overflow: hidden;
            }

            .card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 3px;
                background: linear-gradient(90deg, #10b981, #059669);
                opacity: 0;
                transition: opacity 0.3s ease;
            }

            .card:hover {
                box-shadow: 0 8px 24px rgba(16, 185, 129, 0.12);
                transform: translateY(-4px);
            }

            .card:hover::before {
                opacity: 1;
            }

            .card-icon {
                width: 56px;
                height: 56px;
                border-radius: 14px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 28px;
                margin-bottom: 20px;
                color: #ffffff;
                background: linear-gradient(135deg, #10b981, #059669);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            .card-icon i {
                color: #ffffff;
                font-size: 28px;
                filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.1));
            }

            .card-title {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
                margin-bottom: 12px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .card-value {
                font-size: 36px;
                font-weight: 700;
                color: #1f2937;
                margin-bottom: 8px;
                line-height: 1.2;
            }

            .card-subtitle {
                font-size: 14px;
                color: #6b7280;
                line-height: 1.6;
            }

            .card-subtitle.cost {
                color: #059669;
                font-weight: 500;
            }

            /* Battery Card */
            .battery-card {
                display: flex;
                flex-direction: column;
                align-items: center;
                text-align: center;
            }

            .battery-icon {
                width: 80px;
                height: 40px;
                border: 3px solid #10b981;
                border-radius: 6px;
                position: relative;
                margin-bottom: 20px;
                background: white;
                overflow: hidden;
            }

            .battery-icon.disconnected {
                border-color: #d1d5db;
            }

            .battery-fill {
                position: absolute;
                left: 0;
                top: 0;
                bottom: 0;
                background: linear-gradient(90deg, #10b981, #059669);
                transition: width 0.5s ease;
            }

            .battery-fill.disconnected {
                background: #e5e7eb;
            }

            .battery-tip {
                position: absolute;
                right: -8px;
                top: 50%;
                transform: translateY(-50%);
                width: 6px;
                height: 16px;
                background: #10b981;
                border-radius: 0 3px 3px 0;
            }

            .battery-tip.disconnected {
                background: #d1d5db;
            }

            .card-value.disconnected {
                color: #9ca3af;
            }

            /* Buttons */
            .btn {
                padding: 10px 24px;
                border-radius: 10px;
                border: none;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
                display: inline-flex;
                align-items: center;
                justify-content: center;
                gap: 8px;
            }

            .btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 16px rgba(16, 185, 129, 0.35);
                transform: translateY(-2px);
            }

            .controls {
                margin: 16px 0;
            }

            .time-info {
                font-size: 13px;
                color: #6b7280;
                margin-top: 12px;
                font-style: italic;
            }

            /* Charging Sessions */
            .charging-sessions {
                background: white;
                border-radius: 16px;
                padding: 28px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
            }

            .charging-sessions-header {
                margin-bottom: 24px;
            }

            .charging-sessions-header h2 {
                font-size: 20px;
                font-weight: 600;
                color: #1f2937;
            }

            .session-item {
                padding: 20px;
                background: #f9fafb;
                border-radius: 12px;
                margin-bottom: 16px;
                transition: all 0.3s ease;
                border: 1px solid #e5e7eb;
            }

            .session-item:hover {
                background: #f3f4f6;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
            }

            .session-info {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 12px;
            }

            .station-name {
                font-size: 16px;
                font-weight: 600;
                color: #1f2937;
            }

            .session-status {
                font-size: 13px;
                color: #059669;
                background: #ecfdf5;
                padding: 4px 12px;
                border-radius: 20px;
                font-weight: 500;
            }

            .progress-container {
                width: 100%;
                height: 8px;
                background: #e5e7eb;
                border-radius: 10px;
                overflow: hidden;
                margin-bottom: 8px;
            }

            .progress-bar {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #059669);
                border-radius: 10px;
                transition: width 0.5s ease;
            }

            .session-percentage {
                text-align: right;
                font-size: 14px;
                font-weight: 600;
                color: #059669;
            }

            .empty-state {
                text-align: center;
                padding: 60px 20px;
                color: #9ca3af;
            }

            .empty-state p {
                font-size: 16px;
                font-weight: 500;
                margin-bottom: 8px;
            }

            .empty-state small {
                font-size: 14px;
                color: #d1d5db;
            }

            /* Refresh Indicator - Static (no animation) */
            .refresh-indicator {
                position: fixed;
                bottom: 24px;
                right: 24px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                padding: 12px 20px;
                border-radius: 50px;
                font-size: 13px;
                font-weight: 500;
                box-shadow: 0 4px 16px rgba(16, 185, 129, 0.35);
                z-index: 999;
            }

            /* Responsive */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
                
                .dashboard-content {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 768px) {
                .container {
                    padding: 20px;
                }

                .page-header h1 {
                    font-size: 22px;
                }

                .card-value {
                    font-size: 28px;
                }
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
            // Modal functions
            function openModal(modalId) {
                document.getElementById(modalId).style.display = 'block';
            }

            function closeModal(modalId) {
                document.getElementById(modalId).style.display = 'none';
                clearErrors();
            }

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
