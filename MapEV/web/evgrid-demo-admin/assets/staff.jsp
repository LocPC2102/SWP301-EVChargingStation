<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" /> 
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<h2><fmt:message key="staffList.title" /></h2>

<form method="get" action="${pageContext.request.contextPath}/MainController" class="filter-form">
    <input type="hidden" name="action" value="manageStaff">

    <div class="filter-group">
        <label for="statusFilter"><fmt:message key="staffList.filter.status" />:</label>
        <select name="statusFilter" id="statusFilter">
            <option value="" ${empty currentStatusFilter ? 'selected' : ''}><fmt:message key="filter.option.all" /></option>
            <option value="Active" ${currentStatusFilter == 'Active' ? 'selected' : ''}><fmt:message key="status.active" /></option>
            <option value="OnLeave" ${currentStatusFilter == 'OnLeave' ? 'selected' : ''}><fmt:message key="status.onLeave" /></option>
            <option value="Resigned" ${currentStatusFilter == 'Resigned' ? 'selected' : ''}><fmt:message key="status.resigned" /></option>
            <option value="Suspended" ${currentStatusFilter == 'Suspended' ? 'selected' : ''}><fmt:message key="status.suspended" /></option>
        </select>
    </div>

    <div class="filter-group">
        <label for="cashFilter"><fmt:message key="staffList.filter.cash" />:</label>
        <select name="cashFilter" id="cashFilter">
            <option value="" ${empty currentCashFilter ? 'selected' : ''}><fmt:message key="filter.option.all" /></option>
            <option value="hasCash" ${currentCashFilter == 'hasCash' ? 'selected' : ''}><fmt:message key="staffList.filter.cash.processed" /></option>
            <option value="noCash" ${currentCashFilter == 'noCash' ? 'selected' : ''}><fmt:message key="staffList.filter.cash.notProcessed" /></option>
        </select>
    </div>

    <div class="filter-group">
        <label for="searchName"><fmt:message key="staffList.filter.name" />:</label>
        <fmt:message key="staffList.filter.name.placeholder" var="namePlaceholder"/>
        <input type="text" name="searchName" id="searchName" value="${currentSearchName}" placeholder="${namePlaceholder}">
    </div>

    <button type="submit" class="btn-primary" style="padding: 5px 10px; border-radius: 4px; border: none; cursor: pointer;"><fmt:message key="button.filter" /></button>
    <a href="${pageContext.request.contextPath}/MainController?action=manageStaff" class="btn-secondary" style="padding: 5px 10px; border-radius: 4px; text-decoration: none; margin-left: 5px;"><fmt:message key="button.clearFilter" /></a>
</form>


<table>
    <thead>
        <tr>
            <th><fmt:message key="staffList.header.stt" /></th>
            <th><fmt:message key="staffList.header.station" /></th>
            <th><fmt:message key="staffList.header.name" /></th>
            <th><fmt:message key="staffList.header.cash" /></th>
            <th><fmt:message key="staffList.header.status" /></th>
            <th><fmt:message key="staffList.header.action" /></th>
        </tr>
    </thead>
    <tbody>
        <c:set var="count" value="0" scope="page"/>
        <c:forEach var="s" items="${staffs}">
            <c:set var="count" value="${count + 1}" scope="page"/>
            <tr data-staffid="${s.staffId}" data-stationid="${s.stationId}" data-userid="${s.userId}"
                data-fullname="${s.fullName}" data-cashhandledtoday="${s.cashHandledToday}"
                data-status="${s.status}" data-stationname="${s.stationName}" data-notes="${s.notes}">

                <td>${count}</td>
                <td>
                    <c:choose>
                        <c:when test="${not empty s.stationName}">
                            ${s.stationName}
                        </c:when>
                        <c:otherwise>
                            <span style="color: grey;"><fmt:message key="staffList.station.notAssigned" /></span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${s.fullName}</td>
                <td>${s.cashHandledToday}</td>
                <td>
                    <c:set var="currentStatus" value="${not empty s.status ? s.status : 'UNKNOWN'}"/>
                    <span class="status-badge ${currentStatus == 'Active' ? 'status-active' : 
                                                currentStatus == 'OnLeave' ? 'status-onleave' : 
                                                currentStatus == 'Resigned' ? 'status-resigned' : 
                                                currentStatus == 'Suspended' ? 'status-suspended' : 
                                                'status-inactive'}"> 
                        <c:choose>
                            <c:when test="${currentStatus == 'UNKNOWN'}">
                                (Chưa rõ)
                            </c:when>
                            <c:otherwise>
                                ${currentStatus}
                            </c:otherwise>
                        </c:choose>
                    </span>
                </td>
                <td>
                    <fmt:message key="staffList.confirm.delete" var="confirmDeleteMsg"/>
                    <form method="post" action="${pageContext.request.contextPath}/StaffController" style="display:inline"
                          onsubmit="return confirm('${confirmDeleteMsg}');">
                        <input type="hidden" name="action" value="deleteStaff" />
                        <input type="hidden" name="staffId" value="${s.staffId}" />
                        <input type="hidden" name="userIdToDelete" value="${s.userId}" />
                        <button type="submit" class="btn-delete"><fmt:message key="button.delete" /></button>
                    </form>
                    <button type="button" class="btn-detail-staff"><fmt:message key="button.detail" /></button>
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
        .btn-detail-staff{
            background-color: #007bff;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
            border-radius: 4px;
            margin-left: 5px;
        }
</style>