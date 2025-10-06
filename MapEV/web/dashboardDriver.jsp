<%-- filepath: web/dashboardDriver.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dto.ChargingSession, dto.User"%>
<%@page import="dao.ChargingSessionDAO"%>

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
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .dashboard-content {
            display: flex;
            justify-content: center;
            max-width: 800px;
        }
        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            text-align: center;
            width: 300px;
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
    </style>
</head>
<body>
    <%
        User loginUser = (User) session.getAttribute("user");
        List<ChargingSession> activeSessions = null;
        boolean hasActiveSession = false;
        ChargingSession activeSession = null;
        
        if (loginUser != null) {
            ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
            activeSessions = sessionDAO.getActiveSessionsByUser(loginUser.getUserId());
            
            if (activeSessions != null && !activeSessions.isEmpty()) {
                hasActiveSession = true;
                activeSession = activeSessions.get(0);
            }
        }
    %>
    
    
      
    <div class="dashboard-content">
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
    </div>
    
    <!-- Auto refresh every 30 seconds when charging -->
    <% if (hasActiveSession) { %>
        <script>
            setTimeout(function() {
                window.location.reload();
            }, 30000); // 30 seconds
        </script>
    <% } %>
</body>
</html>