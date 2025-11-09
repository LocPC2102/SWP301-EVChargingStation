<%-- File: admin-header.jsp (Đã cập nhật toàn bộ CSS) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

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

            .header-search {
                display: none;
            }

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


            .header-icon-btn svg {
                width: 22px;
                height: 22px;
            }

            /* Avatar trong header */
            .pbmit-avatar-wrapper img {
                /*            .pbmit-avatar-wrapper div */
                /* FIX 1: Border xanh đậm */
                border: 2px solid #065f46;
            }

            /* Mũi tên dropdown avatar */
            .pbmit-avatar-wrapper .pbmit-base-icon-arrow-down {
                font-size: 12px;
                margin-left: 4px;
                color: #047857; /* FIX 1: Màu xanh đậm */
            }

            /* =================================
               STYLE CHO USER INFO (Avatar + Name + Role)
            ==================================== */
            .pbmit-avatar-trigger {
                display: flex;
                align-items: center;
                gap: 12px;
                text-decoration: none;
                cursor: pointer;
            }

            .user-info {
                display: flex;
                flex-direction: column;
                justify-content: center;
                gap: 2px;
            }

            .user-name {
                font-size: 14px;
                font-weight: 600;
                color: black;
                line-height: 1.2;
            }

            .user-role {
                font-size: 12px;
                color: #6b7280;
                /*opacity: 0.8;*/
                line-height: 1.2;
                 margin-left: auto; 
            }

            /* =================================
               CSS CHO ICON FULLSCREEN
            ==================================== */
            #fullscreen-toggle-btn .fullscreen-icon-exit {
                display: none;
            }
            #fullscreen-toggle-btn.fullscreen-active .fullscreen-icon-enter {
                display: none;
            }
            #fullscreen-toggle-btn.fullscreen-active .fullscreen-icon-exit {
                display: block;
            }
            /* =================================
               DROPDOWN CHUNG (User)
               (CSS này sẽ dùng style từ styleadmin.css cho dropdown)
            ==================================== */
            .header-dropdown-wrapper {
                position: relative;
            }
            .header-dropdown-menu,
            .pbmit-dropdown-menu {
                position: absolute;
                top: calc(100% + 10px);
                right: 0;
                min-width: 160px;
                background-color: #fff;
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
            .pbmit-avatar-wrapper {
                cursor: pointer;
            }
            .pbmit-dropdown-footer {
                padding: 8px 0;
            }
            .pbmit-dropdown-item {
                display: flex;
                align-items: center;
                gap: 10px;
                padding: 10px 16px;
                font-size: 14px;
                color: var(--text-color);
                text-decoration: none;
                transition: background-color 0.2s;
            }
            .pbmit-dropdown-item:hover {
                background-color: var(--hover-bg-color);
            }
            .pbmit-dropdown-item i {
                font-size: 16px;
                width: 20px;
                text-align: center;
                color: var(--text-color-secondary);
            }
            .pbmit-logout {
                color: #ef4444;
            }
            .pbmit-logout i {
                color: #ef4444;
            }
            .pbmit-logout:hover {
                background-color: #fee2e2;
            }

            /* Nút Sign In (nếu có) */
            .pbmit-sign-in-btn .pbmit-btn {
                text-decoration: none;
                padding: 8px 16px;
                border: 1px solid #065f46; /* FIX 1: Border xanh đậm */
                color: #065f46; /* FIX 1: Chữ xanh đậm */
                border-radius: 6px;
                font-weight: 500;
                transition: background-color 0.2s, color 0.2s;
            }
            .pbmit-sign-in-btn .pbmit-btn:hover {
                background-color: #065f46;
                color: white;
            }
            .pbmit-sign-in-btn .pbmit-button-text i {
                margin-right: 6px;
            }
            /* Toast Notification */
            .toast-container {
                position: fixed;
                top: 24px;
                right: 24px;
                z-index: 9999;
                display: flex;
                flex-direction: column;
                gap: 12px;
                pointer-events: none;
            }

            .toast {
                pointer-events: auto;
                background: white;
                border-radius: 12px;
                padding: 16px 20px;
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
                display: flex;
                align-items: center;
                gap: 12px;
                min-width: 320px;
                max-width: 400px;
                animation: slideIn 0.3s ease-out;
                border-left: 4px solid #10b981;
            }

            .toast.toast-error {
                border-left-color: #ef4444;
            }

            .toast.toast-hiding {
                animation: slideOut 0.3s ease-in forwards;
            }

            @keyframes slideIn {
                from {
                    transform: translateX(400px);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }

            @keyframes slideOut {
                from {
                    transform: translateX(0);
                    opacity: 1;
                }
                to {
                    transform: translateX(400px);
                    opacity: 0;
                }
            }

            .toast-icon {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
            }

            .toast-icon.error {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
            }

            .toast-icon svg {
                width: 20px;
                height: 20px;
                color: #059669;
            }

            .toast-icon.error svg {
                color: #dc2626;
            }

            .toast-content {
                flex: 1;
            }

            .toast-title {
                font-size: 15px;
                font-weight: 600;
                color: #1f2937;
                margin: 0 0 4px 0;
            }

            .toast-message {
                font-size: 13px;
                color: #6b7280;
                margin: 0;
            }

            .toast-close {
                width: 28px;
                height: 28px;
                border: none;
                background: #f3f4f6;
                border-radius: 6px;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.2s ease;
                flex-shrink: 0;
            }

            .toast-close:hover {
                background: #e5e7eb;
            }

            .toast-close svg {
                width: 16px;
                height: 16px;
                color: #6b7280;
            }

            .toast-progress {
                position: absolute;
                bottom: 0;
                left: 0;
                height: 3px;
                background: #10b981;
                border-radius: 0 0 12px 12px;
                animation: progress 5s linear forwards;
            }

            .toast-progress.error {
                background: #ef4444;
            }

            @keyframes progress {
                from {
                    width: 100%;
                }
                to {
                    width: 0%;
                }
            }
        </style>

        <header class="admin-header">
            <div class="header-left">
                <button type="button" id="sidebar-toggle-btn" class="header-icon-btn hide-on-pc" title="Open Menu">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>

                <a href="/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">
                    <img class="header-logo" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid Admin">
                </a>
            </div>

            <div class="header-actions">
                <button type="button" id="fullscreen-toggle-btn" class="header-icon-btn" title="${fullscreenTitle}">
                    <svg class="fullscreen-icon-enter" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M3.75 3.75v4.5m0-4.5h4.5m-4.5 0L9 9M3.75 20.25v-4.5m0 4.5h4.5m-4.5 0L9 15M20.25 3.75v4.5m0-4.5h-4.5m4.5 0L15 9m5.25 11.25v-4.5m0 4.5h-4.5m4.5 0L15 15" />
                    </svg>
                    <svg class="fullscreen-icon-exit" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M9 9V4.5M9 9H4.5M9 9L4.5 4.5M9 15v4.5M9 15H4.5M9 15l-4.5 4.5M15 9V4.5M15 9h4.5M15 9l4.5-4.5M15 15v4.5M15 15h4.5M15 15l4.5 4.5" />
                    </svg>
                </button>

                <% if (session.getAttribute("user") != null) { %>
                <div class="pbmit-header-avatar-dropdown header-dropdown-wrapper" id="user-dropdown-wrapper">
                    <div class="pbmit-avatar-wrapper" data-dropdown-toggle="user-dropdown-wrapper">
                        <a class="pbmit-avatar-trigger" title="User Menu">
                            <c:choose>
                                <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                    <c:choose>
                                        <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                            <img src="${sessionScope.user.avatarUrl}" 
                                                 alt="User Avatar" 
                                                 style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;" 
                                                 onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                                     alt="User Avatar" 
                                                     style="width: 40px; height: 40px; border-radius: 50%; object-fit: cover;" 
                                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                </c:otherwise>
                                            </c:choose>
                                        </c:when>
                                        <c:otherwise>
                                            <!-- Avatar mặc định khi KHÔNG có avatarUrl -->
                                            <div style="width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); display: flex; align-items: center; justify-content: center;">
                                                <svg width="22" height="22" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24">
                                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                                    <circle cx="12" cy="7" r="4"/>
                                                </svg>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>

                                    <!-- Hiển thị tên và vai trò -->
                                    <div class="user-info">
                                        <span class="user-name">${sessionScope.user.fullName}</span>
                                        <span class="user-role">
                                            ${fn:toUpperCase(fn:substring(sessionScope.user.role, 0, 1))}${fn:toLowerCase(fn:substring(sessionScope.user.role, 1, fn:length(sessionScope.user.role)))}
                                        </span>
                                    </div>
                                    </a>
                                    </div>

                                    <div class="pbmit-dropdown-menu">
                                        <form action="${pageContext.request.contextPath}/LogoutController" method="post" style="margin: 0;">
                                            <button type="submit" class="pbmit-dropdown-item pbmit-logout" 
                                                    style="width: 100%; text-align: left; background: none; border: none; cursor: pointer;">
                                                <i class='bx bx-log-out'></i>
                                                <span style="color: red;">Logout</span>
                                            </button>
                                        </form>
                                    </div>
                                    </div>
                                    <% } else { %>
                                    <div class="pbmit-sign-in-btn">
                                        <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/index.html">
                                            <span class="pbmit-button-text">
                                                <i class="pbmit-base-icon-user-3"></i> Sign In
                                            </span>
                                        </a>
                                    </div>
                                    <% } %>
                                    </div>
                                    </header>

                                    <!-- Toast container (global) - used by script.js ToastManager -->
                                    <div class="toast-container" id="toastContainer" aria-live="polite" aria-atomic="true"></div>

                                    <script>
                                        document.addEventListener('DOMContentLoaded', function () {
                                            /* =================================
                                             3. LOGIC BẬT/TẮT DROPDOWN (User Dropdown) (Giữ nguyên)
                                             ==================================== */

                                            const dropdownToggles = document.querySelectorAll('[data-dropdown-toggle]');
                                            dropdownToggles.forEach(toggle => {
                                                toggle.addEventListener('click', function (event) {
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
                                                    if (docEl.requestFullscreen) {
                                                        docEl.requestFullscreen();
                                                    } else if (docEl.mozRequestFullScreen) {
                                                        docEl.mozRequestFullScreen();
                                                    } else if (docEl.webkitRequestFullscreen) {
                                                        docEl.webkitRequestFullscreen();
                                                    } else if (docEl.msRequestFullscreen) {
                                                        docEl.msRequestFullscreen();
                                                    }
                                                } else {
                                                    if (document.exitFullscreen) {
                                                        document.exitFullscreen();
                                                    } else if (document.mozCancelFullScreen) {
                                                        document.mozCancelFullScreen();
                                                    } else if (document.webkitExitFullscreen) {
                                                        document.webkitExitFullscreen();
                                                    } else if (document.msExitFullscreen) {
                                                        document.msExitFullscreen();
                                                    }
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