<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="dto.User" %>
<%
    // Không khai báo lại 'session' vì JSP đã có implicit object 'session'
    User user = null;
    if (session != null) user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Staff - Báo cáo sự cố</title>
    </head>
    <body>
        <h2>Báo cáo sự cố</h2>

        <% if (request.getAttribute("msg") != null) { %>
        <div style="color: green"><%= request.getAttribute("msg") %></div>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/MainController">
            <input type="hidden" name="action" value="submitIncident" />

            <label>ConnectorId (UUID):</label><br>
            <input type="text" name="connectorId" required /><br><br>

            <label>PoleId (UUID):</label><br>
            <input type="text" name="poleId" required /><br><br>

            <label>Loại sự cố:</label><br>
            <select name="incidentType">
                <option value="MALFUNCTION">MALFUNCTION</option>
                <option value="STATUS_CHANGE">STATUS_CHANGE</option>
                <option value="MAINTENANCE">MAINTENANCE</option>
                <option value="GAS_LEAK">GAS_LEAK</option>
                <option value="OVERHEAT">OVERHEAT</option>
            </select><br><br>

            <label>Mức độ:</label><br>
            <select name="severity">
                <option value="Low">Low</option>
                <option value="Medium" selected>Medium</option>
                <option value="High">High</option>
                <option value="Urgent">Urgent</option>
            </select><br><br>

            <label>Mô tả chi tiết:</label><br>
            <textarea name="description" rows="6" cols="60" required></textarea><br><br>

            <button type="submit">Gửi báo cáo</button>
        </form>

    </body>
</html>
