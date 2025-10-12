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
    <h1>Admin Dashboard</h1>
    <a href="<%= request.getContextPath() %>/MainController?action=showAddStaff">Phân quyền staff</a><br/>
    </body>
</html>
