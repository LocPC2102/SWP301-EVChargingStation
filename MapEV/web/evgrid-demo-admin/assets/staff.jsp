<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<h2>Danh sách Staff</h2>
<table>
    <tr>
        <th>StaffId</th>
        <th>StationId</th>
        <th>FullName</th>
        <th>Salary</th>
        <th>CashHandledToday</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
    <c:forEach var="s" items="${staffs}">
        <tr data-staffid="${s.staffId}" data-stationid="${s.stationId}" data-fullname="${s.fullName}" data-salary="${s.salary}" data-cashhandledtoday="${s.cashHandledToday}" data-status="${s.status}">
            <td>${s.staffId}</td>
            <td>${s.stationId}</td>
            <td>${s.fullName}</td>
            <td>${s.salary}</td>
            <td>${s.cashHandledToday}</td>
            <td>${s.status}</td>
            <td>
                <form method="post" action="${pageContext.request.contextPath}/StaffController" style="display:inline">
                    <input type="hidden" name="action" value="deleteStaff" />
                    <input type="hidden" name="staffId" value="${s.staffId}" />
                    <button type="submit">Delete</button>
                </form>
                <button type="button" class="btn-detail-staff">Detail</button>
            </td>
        </tr>
    </c:forEach>
</table>
