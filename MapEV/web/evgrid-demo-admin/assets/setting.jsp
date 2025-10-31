<%-- File: /evgrid-demo-admin/assets/setting.jsp (ĐÃ SỬA) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%-- Thêm thư viện 'core' --%>
<%@ include file="admin-header.jsp" %>
<%--
    LƯU Ý: 2 dòng <fmt:setLocale> và <fmt:setBundle> này
    đã có trong file admin-dashboard.jsp (file layout chính) 
    nên không cần thêm ở đây nữa, nhưng nếu bạn muốn file này
    chạy độc lập, hãy giữ chúng.
--%>
<fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<%-- Dịch tiêu đề --%>
<h2><fmt:message key="settings.title" /></h2>

<%-- Phần Giao diện (Appearance) --%>
<div class="setting-section">
    <h4>🎨 <fmt:message key="settings.appearance" /></h4>
    <div class="setting-item">
        <span class="setting-label"><fmt:message key="settings.enableDarkMode" /></span>
        <label class="theme-switch">
            <input type="checkbox" id="theme-toggle">
            <span class="slider"></span>
        </label>
    </div>
</div>

<%-- 
============================================================
== KHỐI CHUYỂN ĐỔI NGÔN NGỮ (ĐÃ THAY THẾ) ==
============================================================
--%>
<div class="setting-section" style="margin-top: 20px; border-top: 1px solid #e5e7eb; padding-top: 20px;">
    <h4>🌐 <fmt:message key="settings.language" /></h4>
    <div class="setting-item">
        <span class="setting-label"><fmt:message key="settings.selectLanguage" /></span>
        
        <%-- Khối chuyển đổi ngôn ngữ kiểu nút (Giống hình ảnh) --%>
        <div class="lang-switcher">
            
            <%-- 1. Lấy ngôn ngữ hiện tại (ví dụ: 'vi' hoặc 'en') --%>
            <c:set var="currentLang" value="${sessionScope.currentLocale.language}" />

            <%-- 2. Tạo URL cho Tiếng Việt (VI) --%>
            <c:url var="url_vi" value="/MainController">
                <c:param name="action" value="viewSettings" />
                <c:param name="lang" value="vi" />
            </c:url>
            <%-- Thêm class 'lang-active' nếu đang là tiếng Việt --%>
            <a href="${url_vi}" class="lang-btn ${currentLang == 'vi' ? 'lang-active' : ''}">VI</a>

            <%-- Dấu gạch chéo --%>
            <span class="lang-separator">/</span>

            <%-- 4. Tạo URL cho Tiếng Anh (EN) --%>
            <c:url var="url_en" value="/MainController">
                <c:param name="action" value="viewSettings" />
                <c:param name="lang" value="en" />
            </c:url>
            <%-- Thêm class 'lang-active' nếu đang là tiếng Anh --%>
            <a href="${url_en}" class="lang-btn ${currentLang == 'en' ? 'lang-active' : ''}">EN</a>
            
        </div>
    </div>
</div>

<style>
    .setting-item {
        /* Căn chỉnh nhãn và nút chuyển đổi thẳng hàng */
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    .lang-switcher {
        display: flex;
        align-items: center;
        gap: 8px; /* Khoảng cách giữa các phần tử */
        font-size: 16px;
        font-weight: 500;
    }
    .lang-separator {
        color: #9ca3af; /* Màu xám cho dấu / */
        font-weight: 300;
        margin: 0 -4px; /* Giảm khoảng cách 2 bên dấu / */
    }
    .lang-btn {
        text-decoration: none;
        padding: 6px 12px;
        border-radius: 6px;
        border: 1px solid white; 
        color: #4b5563; 
        background-color: transparent;
        transition: all 0.2s ease;
    }
    
    .lang-btn.lang-active {
        background-color: white; 
        color: #111827;
        border: 1px solid #4b5563; 
        box-shadow: 0 1px 2px rgba(0,0,0,0.05);
    }
    
    .lang-btn:not(.lang-active):hover {
        background-color: #f3f4f6; /* Hiệu ứng hover cho nút inactive */
    }
    
    body.dark-mode .lang-separator {
        color: #555;
    }
    body.dark-mode .lang-btn {
        color: #c9d1d9; /* Inactive: Chữ sáng */
        border: 1px solid #c9d1d9; /* Inactive: Viền sáng */
        background-color: transparent;
    }
    body.dark-mode .lang-btn.lang-active {
        background-color: white; /* Active: Vẫn là nền trắng */
        color: #111827; /* Active: Chữ đen */
        border: 1px solid white; 
    }
    body.dark-mode .lang-btn:not(.lang-active):hover {
        background-color: rgba(255, 255, 255, 0.1);
    }
</style>