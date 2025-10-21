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

<form method="get" action="${pageContext.request.contextPath}/MainController" class="filter-form">
    <input type="hidden" name="action" value="listIncidents"> <%-- Luôn gửi action listIncidents --%>

    <%-- Filter theo Status --%>
    <div class="filter-group">
        <label for="statusFilter"><fmt:message key="incident.filter.status"/>:</label>
        <select name="statusFilter" id="statusFilter">
            <option value="" ${empty currentStatusFilter ? 'selected' : ''}><fmt:message key="filter.option.all" /></option>
            <option value="New" ${currentStatusFilter == 'New' ? 'selected' : ''}><fmt:message key="status.incident.New"/></option>
            <option value="Pending" ${currentStatusFilter == 'Pending' ? 'selected' : ''}><fmt:message key="status.incident.Pending"/></option>
            <option value="In Progress" ${currentStatusFilter == 'In Progress' ? 'selected' : ''}><fmt:message key="status.incident.InProgress"/></option>
            <option value="Resolved" ${currentStatusFilter == 'Resolved' ? 'selected' : ''}><fmt:message key="status.incident.Resolved"/></option>
            <option value="Closed" ${currentStatusFilter == 'Closed' ? 'selected' : ''}><fmt:message key="status.incident.Closed"/></option>
            <option value="Rejected" ${currentStatusFilter == 'Rejected' ? 'selected' : ''}><fmt:message key="status.incident.Rejected"/></option>
            <option value="Inactive" ${currentStatusFilter == 'Inactive' ? 'selected' : ''}><fmt:message key="status.incident.Inactive"/></option> <%-- Thêm nếu cần --%>
        </select>
    </div>

    <%-- Filter theo Severity --%>
    <div class="filter-group">
        <label for="severityFilter"><fmt:message key="incident.filter.severity"/>:</label>
        <select name="severityFilter" id="severityFilter">
            <option value="" ${empty currentSeverityFilter ? 'selected' : ''}><fmt:message key="filter.option.all" /></option>
            <option value="Low" ${currentSeverityFilter == 'Low' ? 'selected' : ''}><fmt:message key="severity.Low"/></option>
            <option value="Medium" ${currentSeverityFilter == 'Medium' ? 'selected' : ''}><fmt:message key="severity.Medium"/></option>
            <option value="High" ${currentSeverityFilter == 'High' ? 'selected' : ''}><fmt:message key="severity.High"/></option>
            <option value="Urgent" ${currentSeverityFilter == 'Urgent' ? 'selected' : ''}><fmt:message key="severity.Urgent"/></option>
        </select>
    </div>

    <%-- Filter theo Tên Trạm (Search) --%>
    <div class="filter-group">
        <label for="searchStation"><fmt:message key="incident.filter.station"/>:</label>
        <fmt:message key="incident.filter.station.placeholder" var="stationPlaceholder"/>
        <input type="text" name="searchStation" id="searchStation" value="${currentSearchStation}" placeholder="${stationPlaceholder}">
    </div>

    <%-- Filter theo Tên Staff (Search) --%>
    <div class="filter-group">
        <label for="searchStaff"><fmt:message key="incident.filter.staff"/>:</label>
         <fmt:message key="incident.filter.staff.placeholder" var="staffPlaceholder"/>
        <input type="text" name="searchStaff" id="searchStaff" value="${currentSearchStaff}" placeholder="${staffPlaceholder}">
    </div>

    <%-- Nút Lọc và Xóa Lọc --%>
    <button type="submit" class="btn btn-primary"><fmt:message key="button.filter" /></button>
    <a href="${pageContext.request.contextPath}/MainController?action=listIncidents" class="btn btn-secondary"><fmt:message key="button.clearFilter" /></a>
</form>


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