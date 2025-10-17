<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">

<div class="form-container" style="max-width: 800px; margin: 0 auto;">
    <h2>Thêm tài khoản Staff mới</h2>

    <c:if test="${not empty message}">
        <div class="message ${messageType == 'success' ? 'success' : 'error'}">${message}</div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/MainController">
        <input type="hidden" name="action" value="createStaff" />

        <div class="form-row">
            <label for="fullName">Họ và tên</label>
            <input id="fullName" name="fullName" type="text" required value="${param.fullName}" />
        </div>

        <div class="form-row">
            <label for="email">Email</label>
            <input id="email" name="email" type="email" required value="${param.email}" />
        </div>

        <div class="form-row">
            <label for="phone">Số điện thoại</label>
            <input id="phone" name="phone" type="text" required value="${param.phone}" />
        </div>

        <div class="form-row">
            <label for="password">Mật khẩu</label>
            <input id="password" name="password" type="password" required />
        </div>

        <div class="form-row">
            <label for="salary">Lương (VND) - tùy chọn</label>
            <input id="salary" name="salary" type="number" step="0.01" value="${param.salary}" />
        </div>

        <div class="form-row">
            <label for="stationId">Gán trạm (StationId) - tùy chọn</label>
            <input id="stationId" name="stationId" type="text" placeholder="UUID của trạm, để trống nếu không gán" value="${param.stationId}" />
        </div>

        <div class="form-row">
            <button class="btn btn-primary" type="submit">Tạo Staff</button>
        </div>
    </form>
</div>