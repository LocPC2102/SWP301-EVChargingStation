<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (!"STAFF".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Dashboard</title>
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
    <h2>Welcome Staff: <%= user.getFullName() %></h2>
    <a href="LogoutServlet">Logout</a>
    <hr>

    <h3>Staff Functions</h3>
    <ul>
        <li><a href="#">Process On-site Payments</a></li>
        <li><a href="#">Record Vehicle Transactions</a></li>
        <li><a href="#">Monitor Stations & Report Issues</a></li>
    </ul>
</body>
</html>
