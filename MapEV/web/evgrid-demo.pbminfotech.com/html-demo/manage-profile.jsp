<%-- filepath: web/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <div class="container">
            <a href="${pageContext.request.contextPath}/profile.jsp" class="menu-item">
                <span>Hồ sơ</span></br>
            </a>
            <a href="${pageContext.request.contextPath}/vehicles.jsp" class="menu-item">
                <span>Vehicle</span></br>
            </a>
            <a href="${pageContext.request.contextPath}/dashboardDriver.jsp" class="menu-item">
                <span>Dashboard</span></br>
            </a>
        </div>
    </body>
</html>