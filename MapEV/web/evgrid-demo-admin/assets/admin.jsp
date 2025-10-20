<%-- File: /evgrid-demo-admin/assets/admin.jsp (Đã dịch) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 

 <fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" /> 

<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<div class="form-container" style="max-width: 800px; margin: 0 auto;">
    <h2><fmt:message key="addStaff.title" /></h2>

    <c:if test="${not empty message}">
        <div class="message ${messageType == 'success' ? 'success' : 'error'}">${message}</div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/MainController">
        <input type="hidden" name="action" value="createStaff" />

        <div class="form-row">
            <label for="fullName"><fmt:message key="addStaff.label.fullName" /></label>
            <input id="fullName" name="fullName" type="text" required value="${param_fullName}" />
        </div>

        <div class="form-row">
            <label for="email"><fmt:message key="addStaff.label.email" /></label>
            <input id="email" name="email" type="email" required value="${param_email}" />
        </div>

        <div class="form-row">
            <label for="phone"><fmt:message key="addStaff.label.phone" /></label>
            <input id="phone" name="phone" type="text" required value="${param_phone}" />
        </div>

        <div class="form-row">
            <label for="password"><fmt:message key="addStaff.label.password" /></label>
            <input id="password" name="password" type="password" required />
        </div>

        <div class="form-row">
            <label for="stationName"><fmt:message key="addStaff.label.station" /></label>
            <%-- MỚI: Dịch placeholder --%>
            <fmt:message key="addStaff.placeholder.station" var="stationPlaceholder" />
            <input id="stationName" name="stationName" type="text"
                   placeholder="${stationPlaceholder}"
                   value="${param_stationName}" />
        </div>
        
        <div class="form-row">
            <label for="notes"><fmt:message key="addStaff.label.notes" /></label>
            <%-- MỚI: Dịch placeholder --%>
            <fmt:message key="addStaff.placeholder.notes" var="notesPlaceholder" />
            <textarea id="notes" name="notes" rows="4"
                      placeholder="${notesPlaceholder}">${param_notes}</textarea>
        </div>

        <div class="form-row">
            <button class="btn btn-primary" type="submit"><fmt:message key="addStaff.button.create" /></button>
        </div>
    </form>
</div>