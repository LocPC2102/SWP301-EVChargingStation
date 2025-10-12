<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h2>List incidents</h2>
<table>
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
    <c:forEach var="i" items="${incidents}">
        <tr data-incidentid="${i.incidentId}" data-connectorid="${i.connectorId}" data-poleid="${i.poleId}" data-type="${i.incidentType}" data-severity="${i.severity}" data-description="${i.description}" data-reportedby="${i.reportedByStaffId}" data-status="${i.status}" data-createdat="${i.createdAt}">
            <td>${i.incidentId}</td>
            <td>${i.connectorId}</td>
            <td>${i.poleId}</td>
            <td>${i.incidentType}</td>
            <td>${i.severity}</td>
            <td>${i.description}</td>
            <td>${i.reportedByStaffId}</td>
            <td>${i.status}</td>
            <td>${i.createdAt}</td>
            <td>
                <form method="post" action="${pageContext.request.contextPath}/MainController" style="display:inline">
                    <input type="hidden" name="action" value="deleteIncident" />
                    <input type="hidden" name="incidentId" value="${i.incidentId}" />
                    <button type="submit">Delete</button>
                </form>
                <button type="button" class="btn-detail-incident">Detail</button>
            </td>
        </tr>
    </c:forEach>
</table>
