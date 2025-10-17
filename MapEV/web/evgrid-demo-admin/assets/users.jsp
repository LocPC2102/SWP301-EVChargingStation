<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<h2>Danh sách Users</h2>
<table>
    <tr><th>UserId</th>
        <th>FullName</th>
        <th>Email</th>
        <th>Phone</th>
        <th>Role</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
    <c:forEach var="u" items="${users}">
        <c:if test="${u.role == 'DRIVER'}">
            <tr data-userid="${u.userId}" data-fullname="${u.fullName}" data-email="${u.email}" data-phone="${u.phoneNumber}" data-role="${u.role}" data-status="${u.status}">
                <td>${u.userId}</td>
                <td>${u.fullName}</td>
                <td>${u.email}</td>
                <td>${u.phoneNumber}</td>
                <td>${u.role}</td>
                <td>${u.status}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/UserAdminController" style="display:inline">
                        <input type="hidden" name="action" value="deleteUser" />
                        <input type="hidden" name="userId" value="${u.userId}" />
                        <button type="submit">Delete</button>
                    </form>
                    <button type="button" class="btn btn-secondary" 
                            onclick="window.location.href='${pageContext.request.contextPath}/UserAdminController?action=viewUserDetail&userId=${u.userId}'">
                        Detail
                    </button>
                </td>
            </tr>
        </c:if>
    </c:forEach>
</table>