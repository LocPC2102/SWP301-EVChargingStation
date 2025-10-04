<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Liên kết Email với Facebook</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f7f7f7; }
        .container { max-width: 400px; margin: 40px auto; background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h2 { text-align: center; margin-bottom: 24px; }
        .form-group { margin-bottom: 16px; }
        label { display: block; margin-bottom: 8px; }
        input[type="text"], input[type="email"] { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; padding: 10px; background: #007bff; color: #fff; border: none; border-radius: 4px; font-size: 16px; }
        .error { color: red; margin-bottom: 12px; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Liên kết Email với Facebook</h2>
        <form action="facebook-link-email" method="post">
            <div class="form-group">
                <label for="email">Email của bạn <span style="color:red">*</span></label>
                <input type="email" id="email" name="email" placeholder="Nhập email của bạn">
            </div>
            <input type="hidden" name="facebookId" value="${param.facebookId}">
            <input type="hidden" name="name" value="${param.name}">
            <input type="hidden" name="avatarUrl" value="${param.avatarUrl}">
            <button type="submit">Liên kết & Đăng nhập</button>
        
        </form>
        <form action="login.jsp" method="get" style="margin-top:16px;">
            <button type="submit" style="background:#dc3545;">Quay về trang đăng nhập</button>
        </form>
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>
    </div>
</body>
</html>
