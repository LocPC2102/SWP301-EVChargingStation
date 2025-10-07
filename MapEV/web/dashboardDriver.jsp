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
        <title>Dashboard - EV Station</title>
        <style>
            body {
                font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                margin: 0;
                padding: 20px;
                background: #f8f9fa;
            }
            .dashboard-content {
                display: flex;
                justify-content: center;
                gap: 20px;
                max-width: 1200px;
                margin: 0 auto;
                flex-wrap: wrap;
            }
            .card {
                background: white;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                text-align: center;
                width: 250px;
                min-height: 200px;
            }
            .card-icon {
                width: 48px;
                height: 48px;
                margin: 0 auto 20px;
                background: #28a745;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 24px;
                color: white;
            }
            .card-icon.cost {
                background: #17a2b8;
            }
            .card-icon.sessions {
                background: #28a745;
            }
            .card-title {
                font-size: 14px;
                color: #666;
                margin-bottom: 5px;
            }
            .card-value {
                font-size: 32px;
                font-weight: 700;
                color: #333;
                margin-bottom: 10px;
            }
            .card-value.disconnected {
                color: #999;
            }
            .card-subtitle {
                font-size: 12px;
                color: #28a745;
                margin-top: 10px;
            }
            .card-subtitle.cost {
                color: #17a2b8;
            }
            .battery-card {
                position: relative;
            }
            .battery-icon {
                width: 60px;
                height: 30px;
                border: 2px solid #28a745;
                border-radius: 4px;
                margin: 0 auto 20px;
                position: relative;
                background: white;
            }
            .battery-icon.disconnected {
                border-color: #ccc;
            }
            .battery-fill {
                height: 100%;
                background: linear-gradient(90deg, #28a745, #20c997);
                border-radius: 2px;
                transition: width 0.5s ease;
            }
            .battery-fill.disconnected {
                background: #ccc;
                width: 0% !important;
            }
            .battery-tip {
                position: absolute;
                right: -6px;
                top: 8px;
                width: 3px;
                height: 14px;
                background: #28a745;
                border-radius: 0 2px 2px 0;
            }
            .battery-tip.disconnected {
                background: #ccc;
            }
            .controls {
                display: flex;
                gap: 15px;
                justify-content: center;
                margin-top: 20px;
            }
            .btn {
                padding: 10px 20px;
                border: 2px solid #333;
                background: white;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 600;
                transition: all 0.2s;
                text-decoration: none;
                color: #333;
            }
            .btn:hover {
                background: #333;
                color: white;
            }
            .time-info {
                font-size: 12px;
                color: #666;
                margin-top: 15px;
            }

            /* Charging sessions styles */
            .charging-sessions {
                max-width: 1200px;
                margin: 30px auto 0;
            }

            .session-item {
                background: white;
                border: 2px solid #333;
                border-radius: 8px;
                margin-bottom: 15px;
                padding: 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                min-height: 60px;
            }

            .session-info {
                display: flex;
                flex-direction: column;
                align-items: flex-start;
            }

            .station-name {
                font-size: 18px;
                font-weight: 600;
                color: #333;
                margin-bottom: 5px;
            }

            .session-percentage {
                font-size: 24px;
                font-weight: 700;
                color: #333;
            }

            .progress-container {
                flex: 1;
                margin: 0 30px;
                height: 20px;
                background: #f0f0f0;
                border-radius: 10px;
                overflow: hidden;
                position: relative;
            }

            .progress-bar {
                height: 100%;
                background: linear-gradient(90deg, #333, #555);
                border-radius: 10px;
                transition: width 0.5s ease;
            }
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

        <div class="dashboard-content">
            <!-- Lần sạc hôm nay -->
            <div class="card">
                <div class="card-icon sessions">🔌</div>
                <div class="card-title">Lần sạc hôm nay</div>
                <div class="card-value"><%= todayChargingCount %></div>
                <div class="card-subtitle">Đã hoàn thành</div>
            </div>

            <!-- Pin hiện tại -->
            <div class="card battery-card">
                <div class="battery-icon <%= !hasActiveSession ? "disconnected" : "" %>">
                    <div class="battery-fill <%= !hasActiveSession ? "disconnected" : "" %>" 
                         style="width: <%= hasActiveSession ? String.format("%.0f", activeSession.getCurrentSOC()) : "0" %>%"></div>
                    <div class="battery-tip <%= !hasActiveSession ? "disconnected" : "" %>"></div>
                </div>
                <div class="card-title">Pin hiện tại</div>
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
                    <a href="login.jsp" class="btn">Đăng nhập</a>
                    <% } %>
                    <% } %>
                </div>

                <div class="time-info">
                    <% if (hasActiveSession) { %>
                    Thời gian ước tính còn lại: <%= activeSession.getEstimatedTimeRemaining() %>
                    <% } else { %>
                    Chưa kết nối với trạm sạc
                    <% } %>
                </div>
            </div>

            <!-- Chi phí tháng này -->
            <div class="card">
                <div class="card-icon cost">💳</div>
                <div class="card-title">Chi phí tháng này</div>
                <div class="card-value"><%= currencyFormat.format(thisMonthTotalCost) %> ₫</div>
                <div class="card-subtitle cost">Hóa đơn sẽ được gửi vào cuối tháng</div>
            </div>
        </div>

        <% if (todaySessions != null && !todaySessions.isEmpty()) { %>
        <div class="charging-sessions">
            <% for (ChargingSessionDTO todaySession : todaySessions) { %>
            <div class="session-item">
                <div class="session-info">
                    <div class="station-name"><%= todaySession.getStationName() %></div>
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
        <% } %>

        <% if (hasActiveSession) { %>
        <script>
            setTimeout(function () {
                window.location.reload();
            }, 30000); // 30 seconds
        </script>
        <% } %>
    </body>
</html>