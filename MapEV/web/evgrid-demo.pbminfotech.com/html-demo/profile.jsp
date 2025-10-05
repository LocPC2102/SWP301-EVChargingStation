<%-- 
    Document   : index.jsp
    Created on : Oct 4, 2025, 6:46:00 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Thông tin người dùng</title>
        <style>
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f2f2f2;
                padding: 40px;
            }

            .avatar-info {
                display: flex;
                align-items: center;
                gap: 15px;
                background: #fff;
                padding: 15px;
                border-radius: 12px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
                width: fit-content;
                margin-bottom: 25px;
            }

            .avatar-info img {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid #ddd;
            }

            .avatar-text h3 {
                margin: 0;
                font-size: 20px;
                color: #333;
            }

            .avatar-text p {
                margin: 4px 0;
                color: #666;
            }

            .member-since {
                font-size: 14px;
                color: #888;
            }

            .info-form {
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
                width: 400px;
            }

            .info-form h2 {
                margin-bottom: 15px;
                color: #333;
            }

            .info-form label {
                display: block;
                font-weight: 500;
                margin-top: 10px;
                margin-bottom: 5px;
                color: #444;
            }

            .info-form input {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }

            .info-form button {
                margin-top: 15px;
                width: 100%;
                padding: 10px;
                background: #007bff;
                color: white;
                border: none;
                border-radius: 6px;
                font-size: 15px;
                cursor: pointer;
            }

            .info-form button:hover {
                background: #0056b3;
            }
        </style>
    </head>
    <body>

        <!-- Khu vực hiển thị avatar -->
        <div class="avatar-info">
            <c:choose>
                <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                    <c:choose>
                        <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                            <img src="${sessionScope.user.avatarUrl}" 
                                 alt="Avatar người dùng" 
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                 alt="Avatar người dùng" 
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png'" />
                        </c:otherwise>
                    </c:choose>
                </c:when>
                <c:otherwise>
                    <!--<img src="images/avtar/default-avt.jpg" alt=""/>-->
                    <!--<img src="${pageContext.request.contextPath}/images/default-avt-2.png" alt="Avatar người dùng"/>-->
                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/default-avt-2.png"
                         alt="Avatar người dùng" />

                </c:otherwise>
            </c:choose>

            <div class="avatar-text">
                <!--<h3>${sessionScope.user.userId}</h3>-->
                <h3>${sessionScope.user.fullName}</h3>
                <p>${sessionScope.user.email}</p>

                <c:if test="${not empty subscription}"> 
                    <p><strong>${subscription.planName}</strong></p> 
                </c:if> 
                <span class="member-since">
                    Thành viên từ 
                    <fmt:formatDate value="${sessionScope.user.createdAt}" pattern="dd/MM/yyyy" />
                </span>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="error-message">${error}</div>
        </c:if>

        <c:if test="${not empty SUCCESS}">
            <div class="success-message">${SUCCESS}</div>
        </c:if>

        <!-- Form Thông tin cá nhân -->
        <form id="profileForm" action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="updateUserInfo">
            <input type="hidden" name="userId" value="${sessionScope.user.userId}">

            <h3>Thông tin cá nhân</h3>
            <div>
                <label>Họ và Tên:</label><br>
                <input type="text" name="fullName" value="${sessionScope.user.fullName}" disabled>
            </div>

            <div>
                <label>Email:</label><br>
                <input type="email" name="email" value="${sessionScope.user.email}" disabled>
            </div>

            <div>
                <label>Số điện thoại:</label><br>
                <input type="text" name="phoneNumber" value="${sessionScope.user.phoneNumber}" disabled>
            </div>

            <br>

            <button type="button" id="editBtn">Chỉnh sửa</button>
            <button type="submit" id="updateBtn" style="display:none;">Cập nhật thông tin</button>
            <button type="button" id="cancelBtn" style="display:none;">Hủy</button>
        </form>

        <script>
            const form = document.getElementById('profileForm');
            const editBtn = document.getElementById('editBtn');
            const updateBtn = document.getElementById('updateBtn');
            const cancelBtn = document.getElementById('cancelBtn');
            const inputs = form.querySelectorAll('input');

            // Khi bấm "Chỉnh sửa"
            editBtn.addEventListener('click', () => {
                inputs.forEach(input => {
                    // Giữ nguyên email không cho sửa
                    if (input.name !== 'email') {
                        input.disabled = false;
                    }
                });
                editBtn.style.display = 'none';
                updateBtn.style.display = 'inline';
                cancelBtn.style.display = 'inline';
            });
            // Khi bấm "Hủy"
            cancelBtn.addEventListener('click', () => {
                inputs.forEach(input => {
                    input.value = input.defaultValue; // reset về giá trị ban đầu
                    input.disabled = true;
                });
                editBtn.style.display = 'inline';
                updateBtn.style.display = 'none';
                cancelBtn.style.display = 'none';
            });
        </script>
    </body>
</html>
