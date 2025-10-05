<%-- 
    Document   : manage-profile
    Created on : Oct 4, 2025, 6:45:13 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage Profile</title>
    </head>
    <body>
        <!--<a href="profile.jsp" class="nav-link">-->
        <a href="${pageContext.request.contextPath}/ViewProfileController" class="nav-link">
            <i class="fas fa-user"></i>
            <span>Profile</span>
        </a>  
        <br/>
        <!--<a href="vehicles.jsp" class="nav-link">-->
                    <a href="${pageContext.request.contextPath}/MainController?action=listVehicles" method="doGet" class="nav-link">

            <span>Vehicle</span>
        </a> 
    </body>
</html>
