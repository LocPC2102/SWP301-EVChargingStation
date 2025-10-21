<%-- File: /evgrid-demo-admin/assets/incident.jsp (Đã dịch) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<%-- MỚI: Dịch tiêu đề --%>
<h2><fmt:message key="incident.list.title" /></h2>

<c:set var="stt" value="0" />

<table>
    <thead> <%-- Nên dùng thead --%>
        <tr>
            <th><fmt:message key="incident.list.header.stt" /></th>
            <th><fmt:message key="incident.list.header.type" /></th>
            <th><fmt:message key="incident.list.header.severity" /></th>
            <th><fmt:message key="incident.list.header.description" /></th>
            <th><fmt:message key="incident.list.header.station" /></th>
            <th><fmt:message key="incident.list.header.staff" /></th>
            <th><fmt:message key="incident.list.header.status" /></th>
            <th><fmt:message key="incident.list.header.action" /></th>
        </tr>
    </thead>
    <tbody> <%-- Nên dùng tbody --%>
        <c:forEach var="i" items="${incidents}">
            <c:set var="stt" value="${stt + 1}" />
            
            <tr data-incidentid="${i.incidentId}" data-connectorid="${i.connectorId}" data-poleid="${i.poleId}" 
                data-type="${i.incidentType}" data-severity="${i.severity}" data-description="${i.description}" 
                data-reportedby="${i.reportedByStaffId}" data-status="${i.status}" data-createdat="${i.createdAt}">
                
                <td>${stt}</td>
                <td>${i.incidentType}</td>
                <td>${i.severity}</td>
                <td>${i.description}</td>
                <td>${i.stationName}</td>
                <td>${i.staffName}</td>
                <td>
                    <c:set var="currentStatus" value="${i.status}" />
                    <span class="status-badge ${
                            currentStatus == 'New' ? 'status-new' :
                            currentStatus == 'Pending' ? 'status-pending' :
                            currentStatus == 'In Progress' ? 'status-pending' :
                            currentStatus == 'Resolved' ? 'status-resolved' :
                            currentStatus == 'Closed' ? 'status-resolved' :
                            currentStatus == 'Rejected' ? 'status-rejected' :
                            'status-inactive'}"> 
                        ${currentStatus}
                    </span>
                </td>
                
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/MainController" style="display:inline">
                        <input type="hidden" name="action" value="deleteIncident" />
                        <input type="hidden" name="incidentId" value="${i.incidentId}" />
                        <button type="submit" class="btn-delete"><fmt:message key="button.delete" /></button>
                    </form>
                    <button type="button" class="btn-detail-incident"><fmt:message key="button.detail" /></button>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
        
<style>   
    .btn-delete {
        background-color: #dc3545;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
    }
    .btn-detail-incident {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
        margin-left: 5px;
    }
</style>