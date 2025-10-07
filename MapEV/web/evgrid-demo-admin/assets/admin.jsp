<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm Staff - Admin</title>
    <style>
        /* CSS nhẹ cho form */
        .form-container { max-width:600px; margin:20px auto; padding:16px; border:1px solid #ddd; border-radius:6px; }
        .form-row { margin-bottom:12px; }
        label { display:block; margin-bottom:6px; font-weight:600; }
        input[type=text], input[type=email], input[type=password], input[type=number] {
            width:100%; padding:8px; box-sizing:border-box;
        }
        .btn { padding:8px 14px; border:none; border-radius:4px; cursor:pointer;}
        .btn-primary { background:#2d89ef; color:white; }
        .message { padding:10px; border-radius:4px; margin-bottom:12px; }
        .success { background:#e6f4ea; color:#0a7b3d; border:1px solid #cdebd6;}
        .error { background:#fdecea; color:#8a1f11; border:1px solid #f5c6c5;}
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Thêm tài khoản Staff</h2>

        <c:if test="${not empty message}">
            <div class="message ${messageType == 'success' ? 'success' : 'error'}">${message}</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/MainController">
            <!-- MainController sẽ forward đến AddStaffController khi action=createStaff -->
            <input type="hidden" name="action" value="createStaff" />

            <div class="form-row">
                <label for="fullName">Họ và tên</label>
                <input id="fullName" name="fullName" type="text" required />
            </div>

            <div class="form-row">
                <label for="email">Email</label>
                <input id="email" name="email" type="email" required />
            </div>

            <div class="form-row">
                <label for="phone">Số điện thoại</label>
                <input id="phone" name="phone" type="text" required />
            </div>

            <div class="form-row">
                <label for="password">Mật khẩu</label>
                <input id="password" name="password" type="password" required />
            </div>

            <div class="form-row">
                <label for="salary">Lương (VND) - tùy chọn</label>
                <input id="salary" name="salary" type="number" step="0.01" />
            </div>

            <div class="form-row">
                <label for="stationId">Gán trạm (StationId) - tùy chọn</label>
                <input id="stationId" name="stationId" type="text" placeholder="UUID của trạm, để trống nếu không gán" />
            </div>

            <div class="form-row">
                <button class="btn btn-primary" type="submit">Tạo Staff</button>
            </div>
        </form>

        <p><a href="MainController?action=adminDashboard">Quay lại Dashboard</a></p>
    </div>
</body>
</html>
