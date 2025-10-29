<%-- File: admin-header.jsp (Đã cập nhật toàn bộ CSS) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" />

<style>
    /* =================================
       MAIN ADMIN HEADER (Layout MỚI)
    ==================================== */
    .admin-header {
        display: flex;
        align-items: center;
        justify-content: space-between; 
        padding: 0 24px;
        height: 65px; 
        box-sizing: border-box;
        
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        z-index: 1000; 

        /* === FIX 1: ĐỔI MÀU HEADER SANG XANH LÁ NHẠT === */
        background-color: #f0fdf4; /* Màu xanh lá rất nhạt */
        color: #065f46; /* Màu chữ xanh đậm */
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.07);
        border-bottom: 1px solid #dcfce7; /* Viền xanh lá nhạt hơn */
        
        /* Chuyển đổi mượt mà */
        transition: background-color 0.3s, border-color 0.3s, box-shadow 0.3s;
    }
    
    /* === FIX 3: SỬA DARK MODE HEADER (THEO CHỦ ĐỀ KÍNH MỜ) === */
    body.dark-mode .admin-header {
        background-color: #f0fdf4; /* Lấy từ styleadmin.css */
        border-bottom: 1px solid rgba(255, 255, 255, 0.1); /* Lấy từ styleadmin.css */
        box-shadow: none; /* Tắt bóng đổ */
        backdrop-filter: blur(8px); /* Hiệu ứng kính mờ */
        color: white; /* Reset màu chữ về trắng */
    }
    .header-search { display: none; }

    /* =================================
       HEADER LEFT (Logo & Menu Toggle)
    ==================================== */
    .header-left {
        display: flex;
        align-items: center;
        gap: 16px;
    }

    
    .header-logo {
        height: 35px; 
        width: auto;
        display: block;
    }

    /* =================================
       HEADER ACTIONS (Right side)
    ==================================== */
    .header-actions {
        display: flex;
        align-items: center;
        gap: 16px; 
    }

    /* Nút icon chung (Fullscreen, Avatar) */
    .header-icon-btn {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 40px;
        height: 40px;
        border-radius: 50%;
        border: none;
        background-color: transparent;
        cursor: pointer;
        transition: background-color 0.2s, color 0.2s;
        
        /* FIX 1: Đổi màu icon sang xanh đậm */
        color: #047857;
    }
    .header-icon-btn:hover {
        background-color: rgba(6, 95, 70, 0.1); /* Nền hover xanh nhạt */
        color: #065f46;
    }
    /* FIX 3: Reset màu icon cho Dark Mode */
    body.dark-mode .header-icon-btn {
        color: rgba(0, 0, 0, 0.85);
    }
    body.dark-mode .header-icon-btn:hover {
        background-color: rgba(0, 0, 0, 0.1); 
        color: white;
    }
    
    .header-icon-btn svg {
        width: 22px;
        height: 22px;
    }
    
    /* Avatar trong header */
    .pbmit-avatar-wrapper img,
    .pbmit-avatar-wrapper div {
         /* FIX 1: Border xanh đậm */
        border: 2px solid #065f46;
    }
    /* FIX 3: Reset border avatar cho Dark Mode */
    body.dark-mode .pbmit-avatar-wrapper img,
    body.dark-mode .pbmit-avatar-wrapper div {
        border: 2px solid rgba(255, 255, 255, 0.5);
    }
    
    /* Mũi tên dropdown avatar */
    .pbmit-avatar-wrapper .pbmit-base-icon-arrow-down { 
        font-size: 12px; 
        margin-left: 4px; 
        color: #047857; /* FIX 1: Màu xanh đậm */
    }
    /* FIX 3: Reset màu mũi tên cho Dark Mode */
    body.dark-mode .pbmit-avatar-wrapper .pbmit-base-icon-arrow-down { 
        color: rgba(255, 255, 255, 0.7);
    }
    
    /* =================================
       CSS CHO ICON FULLSCREEN
    ==================================== */
    #fullscreen-toggle-btn .fullscreen-icon-exit { display: none; }
    #fullscreen-toggle-btn.fullscreen-active .fullscreen-icon-enter { display: none; }
    #fullscreen-toggle-btn.fullscreen-active .fullscreen-icon-exit { display: block; }

    /* =================================
       FIX 2: THU NHỎ NÚT GẠT SÁNG/TỐI
    ==================================== */
    .theme-switch-wrapper {
        display: flex;
        align-items: center;
        height: 40px; /* Căn giữa với các icon 40px khác */
    }
    .theme-switch {
        position: relative;
        display: inline-block;
        width: 34px;  /* Thu nhỏ */
        height: 18px; /* Thu nhỏ */
    }
    .theme-switch input { opacity: 0; width: 0; height: 0; }
    .slider {
        position: absolute;
        cursor: pointer;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background-color: #a7f3d0; /* Nền xanh lá nhạt hơn */
        transition: .3s;
        border-radius: 18px; /* Thu nhỏ */
    }
    .slider:before {
        position: absolute;
        content: "";
        height: 14px; /* Thu nhỏ */
        width: 14px;  /* Thu nhỏ */
        left: 2px;    /* Thu nhỏ */
        bottom: 2px;  /* Thu nhỏ */
        background-color: white;
        transition: .3s;
        border-radius: 50%;
        box-shadow: 0 1px 3px rgba(0,0,0,0.2);
    }
    /* BẬT (Dark Mode) */
    input:checked + .slider {
        background-color: #10b981; /* Màu xanh lá đậm khi BẬT */
    }
    input:checked + .slider:before {
        transform: translateX(16px); /* Thu nhỏ */
    }
    
    /* Nút gạt khi ở dark mode (đã có trong styleadmin.css nhưng an toàn hơn) */
    body.dark-mode .slider {
        background-color: #4a5568; 
    }
    body.dark-mode input:checked + .slider {
        background-color: #10b981; 
    }

    /* =================================
       DROPDOWN CHUNG (User)
       (CSS này sẽ dùng style từ styleadmin.css cho dropdown)
    ==================================== */
    .header-dropdown-wrapper { position: relative; }
    .header-dropdown-menu,
    .pbmit-dropdown-menu {
        position: absolute;
        top: calc(100% + 10px); 
        right: 0;
        min-width: 220px;
        /* Nền dropdown sẽ tự đổi theo Sáng/Tối (lấy từ CSS chính) */
        background-color: var(--card-bg-color);
        border: 1px solid var(--border-color);
        border-radius: 8px;
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        z-index: 100;
        overflow: hidden;
        opacity: 0;
        visibility: hidden;
        transform: translateY(-10px);
        transition: opacity 0.2s ease, transform 0.2s ease, visibility 0.2s;
    }
    .header-dropdown-wrapper.open .header-dropdown-menu,
    .pbmit-header-avatar-dropdown.open .pbmit-dropdown-menu {
        opacity: 1;
        visibility: visible;
        transform: translateY(0);
    }
    .pbmit-avatar-wrapper { cursor: pointer; }
    .pbmit-dropdown-header { padding: 16px; }
    .pbmit-user-info { display: flex; align-items: center; gap: 12px; }
    .pbmit-user-name { font-size: 15px; font-weight: 600; color: var(--text-color); margin: 0; }
    .pbmit-user-email { font-size: 13px; color: var(--text-color-secondary); margin: 0; word-break: break-all; }
    .pbmit-dropdown-divider { height: 1px; background-color: var(--border-color); margin: 0; }
    .pbmit-dropdown-body, .pbmit-dropdown-footer { padding: 8px 0; }
    .pbmit-dropdown-item { display: flex; align-items: center; gap: 10px; padding: 10px 16px; font-size: 14px; color: var(--text-color); text-decoration: none; transition: background-color 0.2s; }
    .pbmit-dropdown-item:hover { background-color: var(--hover-bg-color); }
    .pbmit-dropdown-item i { font-size: 16px; width: 20px; text-align: center; color: var(--text-color-secondary); }
    .pbmit-logout { color: #ef4444; }
    .pbmit-logout i { color: #ef4444; }
    .pbmit-logout:hover { background-color: #fee2e2; }
    
    /* Nút Sign In (nếu có) */
    .pbmit-sign-in-btn .pbmit-btn { 
        text-decoration: none; padding: 8px 16px; 
        border: 1px solid #065f46; /* FIX 1: Border xanh đậm */
        color: #065f46; /* FIX 1: Chữ xanh đậm */
        border-radius: 6px; font-weight: 500; 
        transition: background-color 0.2s, color 0.2s; 
    }
    .pbmit-sign-in-btn .pbmit-btn:hover { 
        background-color: #065f46; 
        color: white; 
    }
    .pbmit-sign-in-btn .pbmit-button-text i { margin-right: 6px; }
    
    /* Nút Sign In - Dark Mode */
    body.dark-mode .pbmit-sign-in-btn .pbmit-btn {
        border-color: white;
        color: white;
    }
    body.dark-mode .pbmit-sign-in-btn .pbmit-btn:hover {
        background-color: white;
        color: #1f2937;
    }
    
    /* Các style override dark mode khác (đã có trong file CSS chính) */
    body.dark-mode .pbmit-dropdown-item:hover { background-color: rgba(255, 255, 255, 0.1); }
    body.dark-mode .pbmit-logout:hover { background-color: rgba(239, 68, 68, 0.2); }

</style>

<header class="admin-header">
    
    <div class="header-left">

        
        <a href="/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">
            <img class="header-logo" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid Admin">
        </a>
    </div>

    <div class="header-actions">

        <fmt:message key="header.tooltip.fullscreen" var="fullscreenTitle"/>
        <button type="button" id="fullscreen-toggle-btn" class="header-icon-btn" title="${fullscreenTitle}">
            <svg class="fullscreen-icon-enter" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" d="M3.75 3.75v4.5m0-4.5h4.5m-4.5 0L9 9M3.75 20.25v-4.5m0 4.5h4.5m-4.5 0L9 15M20.25 3.75v4.5m0-4.5h-4.5m4.5 0L15 9m5.25 11.25v-4.5m0 4.5h-4.5m4.5 0L15 15" />
            </svg>
            <svg class="fullscreen-icon-exit" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" d="M9 9V4.5M9 9H4.5M9 9L4.5 4.5M9 15v4.5M9 15H4.5M9 15l-4.5 4.5M15 9V4.5M15 9h4.5M15 9l4.5-4.5M15 15v4.5M15 15h4.5M15 15l4.5 4.5" />
            </svg>
        </button>

        <fmt:message key="header.tooltip.theme" var="themeTitle"/>
        <div class="theme-switch-wrapper" title="${themeTitle}">
            <label class="theme-switch" for="theme-toggle-input">
                <input type="checkbox" id="theme-toggle-input">
                <span class="slider"></span>
            </label>
        </div>
        
        <% if (session.getAttribute("user") != null) { %>
            <div class="pbmit-header-avatar-dropdown header-dropdown-wrapper" id="user-dropdown-wrapper">
                <div class="pbmit-avatar-wrapper" data-dropdown-toggle="user-dropdown-wrapper">
                    <a class="pbmit-avatar-trigger" title="User Menu">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                <c:choose>
                                    <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                        <img src="${sessionScope.user.avatarUrl}" alt="User Avatar" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" alt="User Avatar" style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                    </c:otherwise>
                                </c:choose>
                                <div style="display: none; width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center; justify-content: center;">
                                    <i class="pbmit-base-icon-user-3" style="font-size: 20px; color: white;"></i>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div style="width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); display: flex; align-items: center; justify-content: center;">
                                    <svg width="22" height="22" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24">
                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                        <circle cx="12" cy="7" r="4"/>
                                    </svg>
                                </div>
                            </c:otherwise>
                        </c:choose>
                        <i class="pbmit-base-icon-arrow-down"></i>
                    </a>
                </div>
                
                <div class="pbmit-dropdown-menu"> 
                    <%-- Dropdown content (giữ nguyên) --%>
                    <div class="pbmit-dropdown-header">
                        <div class="pbmit-user-info">
                            <div class="pbmit-user-avatar">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                        <c:choose>
                                            <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}"><img src="${sessionScope.user.avatarUrl}" alt="User Avatar" style="width: 50px; height: 50px; border-radius: 50%; object-fit: cover;" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';"></c:when>
                                            <c:otherwise><img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" alt="User Avatar" style="width: 50px; height: 50px; border-radius: 50%; object-fit: cover;" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';"></c:otherwise>
                                        </c:choose>
                                        <div style="display: none; width: 50px; height: 50px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center; justify-content: center;"><i class="pbmit-base-icon-user-3" style="font-size: 24px; color: white;"></i></div>
                                    </c:when>
                                    <c:otherwise><div style="width: 50px; height: 50px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); display: flex; align-items: center; justify-content: center;"><i class="pbmit-base-icon-user-3" style="font-size: 24px; color: white;"></i></div></c:otherwise>
                                </c:choose>
                            </div>
                            <div class="pbmit-user-details">
                                <h4 class="pbmit-user-name">
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.fullName}">${sessionScope.user.fullName}</c:when>
                                        <c:otherwise>User</c:otherwise>
                                    </c:choose>
                                </h4>
                                <p class="pbmit-user-email">${sessionScope.user.email}</p>
                            </div>
                        </div>
                    </div>
                    <div class="pbmit-dropdown-divider"></div>
                    <div class="pbmit-dropdown-body">
                        <fmt:message key="header.profile" var="profileText"/>
                        <a href="${pageContext.request.contextPath}/ViewProfileController" class="pbmit-dropdown-item">
                            <i class="pbmit-base-icon-user-3"></i>
                            <span>${profileText}</span>
                        </a>
                    </div>
                    <div class="pbmit-dropdown-divider"></div>
                    <div class="pbmit-dropdown-footer">
                        <fmt:message key="header.logout" var="logoutText"/>
                        <form action="${pageContext.request.contextPath}/LogoutController" method="post" style="margin: 0;">
                            <button type="submit" class="pbmit-dropdown-item pbmit-logout" style="width: 100%; text-align: left; background: none; border: none; cursor: pointer;">
                                <i class="pbmit-base-icon-logout"></i>
                                <span>${logoutText}</span>
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="pbmit-sign-in-btn">
                <fmt:message key="header.signIn" var="signInText"/>
                <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/index.html">
                    <span class="pbmit-button-text">
                        <i class="pbmit-base-icon-user-3"></i> ${signInText}
                    </span>
                </a>
            </div>
        <% } %>
        
    </div>
</header>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        


        /* =================================
           2. LOGIC CHUYỂN ĐỔI SÁNG/TỐI (Giữ nguyên)
        ==================================== */
        const themeToggleInput = document.getElementById('theme-toggle-input');
        const body = document.body;

        const applyTheme = (theme) => {
            if (theme === 'dark') {
                body.classList.add('dark-mode');
            } else {
                body.classList.remove('dark-mode');
            }
        };

        const toggleTheme = () => {
            let currentTheme = localStorage.getItem('theme');
            let newTheme = (currentTheme === 'dark') ? 'light' : 'dark';
            localStorage.setItem('theme', newTheme);
            applyTheme(newTheme);
            if(themeToggleInput) {
                themeToggleInput.checked = (newTheme === 'dark');
            }
        };

        let savedTheme = localStorage.getItem('theme');
        if (!savedTheme) {
            savedTheme = window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
        }
        applyTheme(savedTheme);

        if (themeToggleInput) {
            themeToggleInput.checked = (savedTheme === 'dark');
            themeToggleInput.addEventListener('change', toggleTheme);
        }

        /* =================================
           3. LOGIC BẬT/TẮT DROPDOWN (User Dropdown) (Giữ nguyên)
        ==================================== */
        
        const dropdownToggles = document.querySelectorAll('[data-dropdown-toggle]');
        dropdownToggles.forEach(toggle => {
            toggle.addEventListener('click', function(event) {
                event.stopPropagation(); 
                const wrapperId = this.getAttribute('data-dropdown-toggle');
                const wrapper = document.getElementById(wrapperId);
                if (wrapper) {
                    closeAllDropdowns(wrapperId);
                    wrapper.classList.toggle('open');
                }
            });
        });

        const closeAllDropdowns = (exceptId = null) => {
            const allDropdownWrappers = document.querySelectorAll('.header-dropdown-wrapper');
            allDropdownWrappers.forEach(wrapper => {
                if (wrapper.id !== exceptId) {
                    wrapper.classList.remove('open');
                }
            });
        };

        window.addEventListener('click', () => closeAllDropdowns());

        const allDropdownMenus = document.querySelectorAll('.header-dropdown-menu, .pbmit-dropdown-menu');
        allDropdownMenus.forEach(menu => {
            menu.addEventListener('click', (event) => event.stopPropagation());
        });
        
        /* =================================
           4. LOGIC BẬT/TẮT FULLSCREEN (Giữ nguyên)
        ==================================== */
        const fullscreenToggleBtn = document.getElementById('fullscreen-toggle-btn');
        const docEl = document.documentElement; 

        const toggleFullScreen = () => {
            if (!document.fullscreenElement && !document.mozFullScreenElement && !document.webkitFullscreenElement && !document.msFullscreenElement) {
                if (docEl.requestFullscreen) { docEl.requestFullscreen(); }
                else if (docEl.mozRequestFullScreen) { docEl.mozRequestFullScreen(); }
                else if (docEl.webkitRequestFullscreen) { docEl.webkitRequestFullscreen(); }
                else if (docEl.msRequestFullscreen) { docEl.msRequestFullscreen(); }
            } else {
                if (document.exitFullscreen) { document.exitFullscreen(); }
                else if (document.mozCancelFullScreen) { document.mozCancelFullScreen(); }
                else if (document.webkitExitFullscreen) { document.webkitExitFullscreen(); }
                else if (document.msExitFullscreen) { document.msExitFullscreen(); }
            }
        };

        if (fullscreenToggleBtn) {
            fullscreenToggleBtn.addEventListener('click', toggleFullScreen);
        }

        const updateFullscreenIcon = () => {
            if (document.fullscreenElement || document.mozFullScreenElement || document.webkitFullscreenElement || document.msFullscreenElement) {
                fullscreenToggleBtn.classList.add('fullscreen-active');
            } else {
                fullscreenToggleBtn.classList.remove('fullscreen-active');
            }
        };

        document.addEventListener('fullscreenchange', updateFullscreenIcon);
        document.addEventListener('mozfullscreenchange', updateFullscreenIcon);
        document.addEventListener('webkitfullscreenchange', updateFullscreenIcon);
        document.addEventListener('msfullscreenchange', updateFullscreenIcon);

    });
</script>