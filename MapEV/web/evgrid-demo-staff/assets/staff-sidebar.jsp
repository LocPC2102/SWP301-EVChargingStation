<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/css/responsive.css">
    <style>
        /* Sidebar Styles */
        .sidebar {
            width: 256px;
            background: white;
            border-right: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            z-index: 1000;
        }

        .sidebar-content {
            flex: 1;
            padding: 24px 16px;
            overflow-y: auto;
        }

        .sidebar-content .logo-img {
            width: 140px;
            height: auto;
            margin-bottom: 32px;
            display: block;
        }

        .nav-menu {
            display: flex;
            flex-direction: column;
            gap: 6px;
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .nav-item {
            list-style: none;
        }

        .nav-item a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: 10px;
            color: #374151;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
            cursor: pointer;
        }

        .nav-item a:hover {
            background-color: #f3f4f6;
            color: #1f2937;
            transform: translateX(4px);
        }

        .nav-item.active a {
            background: linear-gradient(135deg, #ecfdf5, #d1fae5);
            color: #059669;
            font-weight: 600;
            box-shadow: 0 2px 8px rgba(16, 185, 129, 0.15);
        }

        .nav-icon {
            width: 20px;
            height: 20px;
            stroke-width: 2;
            flex-shrink: 0;
            color: #10b981;
            stroke: #10b981;
        }

        .nav-item.active .nav-icon {
            color: #059669;
            stroke: #059669;
        }

        /* Logout specific styling */
        .nav-item:last-child {
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid #e5e7eb;
        }

        .nav-item:last-child a {
            color: #ef4444;
        }

        .nav-item:last-child .nav-icon {
            color: #ef4444;
            stroke: #ef4444;
        }

        .nav-item:last-child a:hover {
            background: linear-gradient(135deg, #fee2e2, #fecaca);
            color: #dc2626;
        }

        .nav-item:last-child a:hover .nav-icon {
            color: #dc2626;
            stroke: #dc2626;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s ease;
            }

            .sidebar.open {
                transform: translateX(0);
            }
        }
        .sidebar-close-btn {
            position: absolute;
            top: 10px;
            right: 16px;
            z-index: 10;

            /* Chỉ hiển thị trên mobile/tablet */
            display: none;

            /* Style cơ bản */
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            border: none;
            background-color: transparent;
            cursor: pointer;
            transition: background-color 0.2s, color 0.2s;
            color: #6b7280;
        }
        .sidebar-close-btn:hover {
            background-color: #f3f4f6;
            color: #10b981;
        }
        .sidebar-close-btn svg {
            width: 24px;
            height: 24px;
        }
    </style>

    <div class="sidebar" id="staff-sidebar">
        <div class="sidebar-content">

            <button type="button" id="staff-sidebar-close" class="sidebar-close-btn hide-on-pc" title="Close Menu">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
                </svg>
            </button>
            <a href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">
                <img class="logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid Staff">
            </a>

            <ul class="nav-menu">
                <li class="nav-item ${activePage == 'dashboard' ? 'active' : ''}">
                    <a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff-dashboard.jsp">
                        <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <rect x="3" y="3" width="7" height="7"/>
                            <rect x="14" y="3" width="7" height="7"/>
                            <rect x="14" y="14" width="7" height="7"/>
                            <rect x="3" y="14" width="7" height="7"/>
                        </svg>
                        Dashboard
                    </a>
                </li>

                <li class="nav-item ${activePage == 'bookings' ? 'active' : ''}">
                    <a href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/staff-booking-management.jsp">
                        <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"/>
                        </svg>
                        Booking Management
                    </a>
                </li>


                <li class="nav-item ${activePage == 'charging-history' ? 'active' : ''}">
                    <a href="${pageContext.request.contextPath}/StaffChargingHistoryController">
                        <svg class="nav-icon" width="20" height="20" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                        </svg>
                        Charging History
                    </a>
                </li>        


                <li class="nav-item ${activePage == 'poles' ? 'active' : ''}">
                    <a href="${pageContext.request.contextPath}/PoleConnectorController">
                        <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <rect x="6" y="4" width="8" height="16" rx="1" stroke-width="2"/>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                  d="M10 10l-2 3h3l-2 3M14 7h4v10M18 7v4l2-2"/>
                        </svg>
                        Poles & Connectors
                    </a>
                </li> 

                <li class="nav-item ${activePage == 'money' ? 'active' : ''}">
                    <a href="${pageContext.request.contextPath}/CashTopupController">
                        <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                        Cash Topup
                    </a>
                </li>




                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/MainController?action=logout">
                        <svg class="nav-icon" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"/>
                        </svg>
                        Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>