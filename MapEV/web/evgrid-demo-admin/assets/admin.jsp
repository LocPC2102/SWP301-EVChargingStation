<%-- File: /evgrid-demo-admin/assets/admin.jsp (Đã dịch) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="admin-header.jsp" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<style>
    .form-container form {
        display: grid;
        grid-template-columns: 1fr 1fr; 
        gap: 20px 24px; 
    }

    .form-container .form-row {
        display: flex;
        flex-direction: column;
        gap: 8px; 
    }

    .form-container label {
        font-weight: 500;
        color: #4b5563;
        transition: color 0.3s;
    }

    .form-container input[type="text"],
    .form-container input[type="email"],
    .form-container input[type="password"],
    .form-container textarea {
        width: 100%; 
        padding: 10px 14px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 14px;
        box-sizing: border-box; 
        transition: background-color 0.3s, border-color 0.3s, color 0.3s, box-shadow 0.2s;
    }
    
    .form-container textarea {
        min-height: 100px;
    }

    .form-container input[type="text"]:focus,
    .form-container input[type="email"]:focus,
    .form-container input[type="password"]:focus,
    .form-container textarea:focus {
        border-color: var(--dark-accent-color); /* Dùng màu nhấn từ :root */
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
        outline: none;
    }

    .form-container .form-row button.btn-primary {
        background-color: #111827; /* Giống nút filter */
        color: white;
        border: 1px solid #111827;
        padding: 10px 20px;
        border-radius: 6px;
        cursor: pointer;
        font-weight: 500;
        font-size: 14px;
        width: 120px; /* Không để nút rộng hết cỡ */
        transition: background-color 0.2s, border-color 0.2s, filter 0.2s;
    }

    .form-container .form-row button.btn-primary:hover {
        background-color: #374151;
        border-color: #374151;
    }
    
    .message {
        padding: 15px;
        margin-bottom: 20px;
        border-radius: 6px;
        font-weight: 500;
    }
    .message.success {
        background-color: #d1fae5;
        color: #065f46;
        border: 1px solid #a7f3d0;
    }
    .message.error {
        background-color: #fee2e2;
        color: #991b1b;
        border: 1px solid #fecaca;
    }
    
    @media (max-width: 768px) {
        .form-container form {
            grid-template-columns: 1fr;
        }
    }
</style>
<div class="form-container" style="max-width: 800px; margin: 0">
    <h2>Add staff</h2>

    <c:if test="${not empty message}">
        <div class="message ${messageType == 'success' ? 'success' : 'error'}">${message}</div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/MainController">
        <input type="hidden" name="action" value="createStaff" />

        <div class="form-row">
            <label for="fullName">Fullname</label>
            <input id="fullName" name="fullName" type="text" required value="${param_fullName}" />
        </div>

        <div class="form-row">
            <label for="email">Email</label>
            <input id="email" name="email" type="email" required value="${param_email}" />
        </div>

        <div class="form-row">
            <label for="phone">Phone</label>
            <input id="phone" name="phone" type="text" required value="${param_phone}" />
        </div>

        <div class="form-row">
            <label for="password">Password</label>
            <input id="password" name="password" type="password" required />
        </div>
        
        <div class="form-row">
            <label for="stationName">Station name</label>
            <input id="stationName" name="stationName" type="text"
                   placeholder="Enter exactly station name..."
                   value="${param_stationName}" />
        </div>
        
        <div class="form-row">
            <label for="notes">Notes</label>
            <textarea id="notes" name="notes" rows="4"
                      placeholder="Add notes about this staff member...">${param_notes}</textarea>
        </div>

        <div class="form-row">
            <button class="btn btn-primary" type="submit"/>Create</button>
        </div>
    </form>
</div>