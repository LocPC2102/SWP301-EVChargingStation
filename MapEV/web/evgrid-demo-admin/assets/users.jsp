<%-- File: /evgrid-demo-admin/assets/users.jsp (Đã dịch) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> <%-- MỚI: Thêm fmt --%>
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" /> 

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<h2><fmt:message key="userList.title" /></h2>

<form method="get" action="${pageContext.request.contextPath}/MainController" class="filter-form">
    <input type="hidden" name="action" value="manageUsers">
    <div class="filter-group">
        <label for="statusFilter"><fmt:message key="userList.filter.status" />:</label>
        <select name="statusFilter" id="statusFilter">
            <option value="" ${empty currentStatusFilter || currentStatusFilter == '' ? 'selected' : ''}><fmt:message key="filter.option.all" /></option>
            <option value="PENDING" ${currentStatusFilter == 'PENDING' ? 'selected' : ''}><fmt:message key="status.user.PENDING" /></option>
            <option value="ACTIVE" ${currentStatusFilter == 'ACTIVE' ? 'selected' : ''}><fmt:message key="status.user.ACTIVE" /></option>
            <option value="REJECTED" ${currentStatusFilter == 'REJECTED' ? 'selected' : ''}><fmt:message key="status.user.REJECTED" /></option>
            <option value="INACTIVE" ${currentStatusFilter == 'INACTIVE' ? 'selected' : ''}><fmt:message key="status.user.INACTIVE" /></option>
            <option value="BANNED" ${currentStatusFilter == 'BANNED' ? 'selected' : ''}><fmt:message key="status.user.BANNED" /></option>
        </select>
    </div>
    <div class="filter-group">
        <label for="searchTerm"><fmt:message key="userList.filter.search" />:</label>
        <fmt:message key="userList.filter.search.placeholder" var="searchPlaceholder"/>
        <input type="text" name="searchTerm" id="searchTerm" value="${currentSearchTerm}" placeholder="${searchPlaceholder}">
    </div>
    <button type="submit" class="btn btn-primary"><fmt:message key="button.filter" /></button>
    <a href="${pageContext.request.contextPath}/MainController?action=manageUsers" class="btn btn-secondary"><fmt:message key="button.clearFilter" /></a>
</form>

<c:if test="${not empty SUCCESS}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        ${SUCCESS}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    <c:remove var="SUCCESS" scope="session"/>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        ${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    <c:remove var="error" scope="session"/>
</c:if>

<div class="table-responsive">
    <table>
        <thead>
            <tr>
                <th><fmt:message key="userList.header.stt" /></th>
                <th><fmt:message key="userList.header.name" /></th>
                <th><fmt:message key="userList.header.email" /></th>
                <th><fmt:message key="userList.header.phone" /></th>
                <th><fmt:message key="userList.header.role" /></th>
                <th><fmt:message key="userList.header.wallet" /></th>
                <th><fmt:message key="userList.header.status" /></th>
                <th><fmt:message key="userList.header.action" /></th>
            </tr>
        </thead>
        <tbody>
            <c:set var="count" value="0" scope="page" />
            <c:forEach var="u" items="${users}">
                <c:if test="${u.role == 'DRIVER'}"> <%-- Chỉ hiển thị DRIVER --%>
                    <c:set var="count" value="${count + 1}" scope="page" />
                    <tr data-userid="${u.userId}" data-fullname="${u.fullName}" data-email="${u.email}" data-phone="${u.phoneNumber}" data-role="${u.role}" data-status="${u.status}">
                        <td>${count}</td>
                        <td>${u.fullName}</td>
                        <td>${u.email}</td>
                        <td>${u.phoneNumber}</td>
                        <td>${u.role}</td>
                        <td style="min-width: 100px">
                            <span class="wallet-balance-value" data-balance="${u.walletBalance}">******</span>
                            <fmt:message key="userList.tooltip.toggleBalance" var="toggleTitle"/>
                            <i class="fas fa-eye toggle-balance-visibility" style="cursor: pointer; float:right;" title="${toggleTitle}"></i>
                        </td>
                        <td>
                            <span class="status-badge ${u.status == 'ACTIVE' ? 'status-active' : u.status == 'PENDING' ? 'status-pending' : u.status == 'REJECTED' ? 'status-rejected' : u.status == 'BANNED' ? 'status-banned' : 'status-inactive'}">
                                ${u.status}
                            </span>
                        </td>
                        <td>
                            <%-- MỚI: Dịch confirmation message --%>
                            <fmt:message key="userList.confirm.delete" var="confirmUserDeleteMsg"/>
                            <form method="post" action="${pageContext.request.contextPath}/UserAdminController" style="display:inline" onsubmit="return confirm('${confirmUserDeleteMsg}');">
                                <input type="hidden" name="action" value="deleteUser" />
                                <input type="hidden" name="userId" value="${u.userId}" />
                                <button type="submit" class="btn btn-danger btn-sm btn-delete"><fmt:message key="button.delete" /></button>
                            </form>
                            <button type="button" class="btn btn-secondary btn-sm btn-detail-user"
                                    onclick="window.location.href = '${pageContext.request.contextPath}/UserAdminController?action=viewUserDetail&userId=${u.userId}'">
                                <fmt:message key="button.detail" />
                            </button>
                        </td>
                    </tr>
                </c:if>
            </c:forEach>
            <c:if test="${count == 0}">
                <tr>
                    <td colspan="8" style="text-align: center;"><fmt:message key="userList.noUsersFound" /></td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

            <style>   
    .btn-delete {
        background-color: #dc3545;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
    }
    .btn-detail-user {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
        margin-left: 5px;
    }
</style>
            
<script>
    document.addEventListener('DOMContentLoaded', function () {
        const toggleIcons = document.querySelectorAll('.toggle-balance-visibility');

        toggleIcons.forEach(icon => {
            icon.addEventListener('click', function () {
                const balanceSpan = this.parentElement.querySelector('.wallet-balance-value');
                if (!balanceSpan) return;

                const actualBalance = balanceSpan.getAttribute('data-balance');
                const isMasked = balanceSpan.textContent === '******';

                const showTitle = '<fmt:message key="userList.tooltip.showBalance"/>';
                const hideTitle = '<fmt:message key="userList.tooltip.hideBalance"/>';

                if (isMasked) {
                    try {
                        const formattedBalance = parseFloat(actualBalance).toLocaleString('vi-VN', {
                            style: 'currency',
                            currency: 'VND'
                        });
                        balanceSpan.textContent = formattedBalance;
                    } catch (e) {
                        console.error("Error formatting balance:", e);
                        balanceSpan.textContent = "Lỗi";
                    }
                    this.classList.remove('fa-eye');
                    this.classList.add('fa-eye-slash');
                    this.setAttribute('title', hideTitle); // Đặt title "Ẩn"
                } else {
                    balanceSpan.textContent = '******';
                    this.classList.remove('fa-eye-slash');
                    this.classList.add('fa-eye');
                    this.setAttribute('title', showTitle); // Đặt title "Hiện"
                }
            });
        });
    });
</script>