<%-- 
    Document   : index
    Created on : Oct 6, 2025, 9:05:09 PM
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <a href="admin.jsp">Phan quyen staff</a><br/>
        <a href="staff.jsp">Quản lí Staff</a><br/>
        <a href="user.jsp">Quản lí User</a><br/>
        <a href="<%= request.getContextPath() %>/MainController?action=listIncidents">Xem Danh Sách Incidents</a>
    </body>
</html>
