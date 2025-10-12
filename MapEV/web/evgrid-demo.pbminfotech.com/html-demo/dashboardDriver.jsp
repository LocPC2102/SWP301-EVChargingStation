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
                                        <form action="chargingSession" method="post" style="display:inline;">
                                            <input type="hidden" name="action" value="stopSession">
                                            <input type="hidden" name="sessionId" value="${activeSession.sessionId}">
                                            <button type="submit" class="btn">Stop</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user}">
                                                <form action="chargingSession" method="post" style="display:inline;">
                                                    <input type="hidden" name="action" value="startRandomSession">
                                                    <button type="submit" class="btn">Start</button>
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
                                                 style="width: ${todaySession.chargedPercentage}%"></div>
                                        </div>

                                        <div class="session-percentage">
                                            ${todaySession.chargedPercentageFormatted}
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
    </body>
</html>
