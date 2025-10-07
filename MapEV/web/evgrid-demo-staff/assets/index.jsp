<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="dto.User" %>
<%
    // Không khai báo lại 'session' (JSP đã có implicit 'session')
    User user = null;
    if (session != null) {
        user = (User) session.getAttribute("user");
    }
    if (user == null) {
        // Chưa đăng nhập -> chuyển đến trang login
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Home</title>
</head>
<body>
    <h2>Chào, <%= user.getFullName() %></h2>
    <p>Đây là trang staff index.</p>

    <p><a href="<%= request.getContextPath() %>/MainController?action=showReportForm">Báo cáo sự cố</a></p>
    <p><a href="<%= request.getContextPath() %>/MainController?action=logout">Đăng xuất</a></p>
</body>
</html>
