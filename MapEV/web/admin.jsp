<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
        return;
    }

    if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body { font-family: Arial; margin: 20px; }
        h2 { color: #333; }
        ul { list-style: none; padding: 0; }
        li { margin: 8px 0; }
        a { text-decoration: none; color: #0066cc; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <h2>Welcome Admin: <%= user.getFullName() %></h2>
    <a href="LogoutServlet">Logout</a>
    <hr>

    <h3>Admin Functions</h3>
    <ul>
        <li><a href="#">Manage Stations & Charging Points</a></li>
        <li><a href="#">Manage Users & Service Packages</a></li>
        <li><a href="#">Assign Staff Permissions</a></li>
        <li><a href="#">Reports & Statistics</a></li>
    </ul>
</body>
</html>
