<%-- File: /evgrid-demo-admin/assets/admin-sidebar.jsp (Đã XÓA Logo) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
        <style>
            .sidebar-content {
                padding: 24px;
                /* THÊM: Đẩy menu xuống dưới header */
                padding-top: 80px;
            }

            /* ĐÃ XÓA .logo-img */

            .nav-menu {
                display: flex;
                flex-direction: column;
                gap: 4px;
                padding: 0;
                list-style: none;
                margin: 30px 0 0 0 ;
            }

            .nav-icon {
                width: 20px;
                height: 20px;
                flex-shrink: 0;
            }
            .sidebar-close-btn {
                position: absolute;
                top: 10px;
                right: 16px;
                z-index: 10;
                /* Tái sử dụng style .header-icon-btn từ header */
                display: none; /* Sẽ được @media 'hide-on-pc' bật lại */
                align-items: center;
                justify-content: center;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                border: none;
                background-color: transparent;
                cursor: pointer;
                transition: background-color 0.2s, color 0.2s;
                color: #6b7280; /* Màu icon xám */
            }
            .sidebar-close-btn:hover {
                background-color: rgba(0, 0, 0, 0.05);
                color: #111827;
            }
            .sidebar-close-btn svg {
                width: 24px;
                height: 24px;
            }
            body.dark-mode .sidebar-close-btn {
                color: #8b949e;
            }
            body.dark-mode .sidebar-close-btn:hover {
                background-color: rgba(255, 255, 255, 0.1);
                color: #f0f6fc;
            }
        </style>
        <div class="sidebar">
            <div class="sidebar-content">
                <button type="button" id="sidebar-close-btn" class="sidebar-close-btn hide-on-pc" title="Close Menu">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
                    </svg>
                </button>



              
                <ul class="nav-menu">
                    <li class="nav-item ${activePage == 'dashboard' ? 'active' : ''}">
                        <a href="">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
                            <fmt:message key="sidebar.dashboard" />
                        </a>
                    </li>
                    <li class="nav-item ${activePage == 'addStaff' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/MainController?action=showAddStaff">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="8.5" cy="7" r="4"/><line x1="20" y1="8" x2="20" y2="14"/><line x1="23" y1="11" x2="17" y2="11"/></svg>
                            <fmt:message key="sidebar.addStaff" />
                        </a>
                    </li>
                    <li class="nav-item ${activePage == 'stations' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/MainController?action=manageStations">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M12 22s-8-4.5-8-11.8A8 8 0 0 1 12 2a8 8 0 0 1 8 8.2c0 7.3-8 11.8-8 11.8z"/><circle cx="12" cy="10" r="3"/></svg>
                            <fmt:message key="sidebar.station" />
                        </a>
                    </li>

                    <li class="nav-item ${activePage == 'users' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/MainController?action=manageUsers">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                            <fmt:message key="sidebar.manageUsers" />
                        </a>
                    </li>

                    <li class="nav-item ${activePage == 'staff' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/MainController?action=manageStaff">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                            <fmt:message key="sidebar.manageStaff" />
                        </a>
                    </li>
                    <li class="nav-item ${activePage == 'incidents' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/MainController?action=listIncidents">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                            <fmt:message key="sidebar.manageIncidents" />
                        </a>
                    </li>

                    <li class="nav-item ${activePage == 'subscription' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/SubscriptionAdminController?action=list">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" 
                                      d="M5 4h14a2 2 0 0 1 2 2v3H3V6a2 2 0 0 1 2-2z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" 
                                      d="M3 10h18v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-8z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" 
                                      d="M8 14h8m-8 4h5"/>
                            </svg>
                            <span>Manage Subscriptions</span>
                        </a>
                    </li>
                    <li class="nav-item ${activePage == 'vehicleTemplates' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/VehicleTemplateController?action=view">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                      d="M9 17a2 2 0 1 1-4 0 2 2 0 0 1 4 0zM19 17a2 2 0 1 1-4 0 2 2 0 0 1 4 0z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                      d="M5 17H3.5A1.5 1.5 0 0 1 2 15.5v-4.667a1 1 0 0 1 .553-.894l2-1A1 1 0 0 1 5 8.833V17zM19 17h1.5a1.5 1.5 0 0 0 1.5-1.5v-4.667a1 1 0 0 0-.553-.894l-2-1A1 1 0 0 0 19 8.833V17z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                      d="M5 8.833V7a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2v1.833M5 17h14"/>
                            </svg>
                            <span>Vehicle Templates</span>
                        </a>
                    </li>
                    <li class="nav-item ${activePage == 'settings' ? 'active' : ''}">
                        <a href="${pageContext.request.contextPath}/MainController?action=viewSettings">
                            <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06-.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                            <fmt:message key="sidebar.settings" />
                        </a>
                    </li>
                </ul>
            </div>
        </div>