<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List, dto.Incident" %>
<%
List<Incident> incidents = (List<Incident>) request.getAttribute("incidents");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <title>Admin - Incidents</title>
    </head>
    <body>
        <h2>Danh sách incidents</h2>
        <table border="1" cellspacing="0" cellpadding="4">
            <tr>
                <th>Id</th>
                <th>ConnectorId</th>
                <th>PoleId</th>
                <th>Type</th>
                <th>Severity</th>
                <th>Description</th>
                <th>ReportedBy</th>
                <th>Status</th>
                <th>CreatedAt</th>
                <th>Hành động</th>
            </tr>
                <% if (incidents != null) {
                    for (Incident i : incidents) { %>
            <tr>
                <td><%= i.getIncidentId() %></td>
                <td><%= i.getConnectorId() %></td>
                <td><%= i.getPoleId() %></td>
                <td><%= i.getIncidentType() %></td>
                <td><%= i.getSeverity() %></td>
                <td><%= i.getDescription() %></td>
                <td><%= i.getReportedByStaffId() %></td>
                <td><%= i.getStatus() %></td>
                <td><%= i.getCreatedAt() %></td>
                <td>
                    <form method="post" action="<%= request.getContextPath() %>/MainController">
                        <input type="hidden" name="action" value="updateIncidentStatus" />
                        <input type="hidden" name="incidentId" value="<%= i.getIncidentId() %>" />
                        <select name="newStatus">
                            <option value="In Progress">In Progress</option>
                            <option value="Resolved">Resolved</option>
                            <option value="Rejected">Rejected</option>
                        </select>
                        <button type="submit">Cập nhật</button>
                    </form>
                </td>
            </tr>
                    <% }
                } %>
        </table>
    </body>
</html>