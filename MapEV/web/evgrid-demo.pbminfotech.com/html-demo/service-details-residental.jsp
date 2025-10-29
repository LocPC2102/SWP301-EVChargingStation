<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!doctype html>
<html class="no-js" lang="en">

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/service-details.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:13 GMT -->

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Home Charging – Evgrid Demo1 HTML Template</title>
        <meta name="robots" content="noindex, follow">
        <meta name="description" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
        <!-- Favicon -->
        <link rel="shortcut icon" type="image/x-icon" href="images/fevicon.png">
        <!-- CSS
             ============================================ -->
        <!-- Bootstrap CSS -->
        <link rel="stylesheet" href="css/bootstrap.min.css">
        <!-- Fontawesome -->
        <link rel="stylesheet" href="css/fontawesome.css">
        <!-- Flaticon -->
        <link rel="stylesheet" href="css/flaticon.css">
        <!-- Base Icons -->
        <link rel="stylesheet" href="css/pbminfotech-base-icons.css">
        <!-- Themify Icons -->
        <link rel="stylesheet" href="css/themify-icons.css">
        <!-- Slick -->
        <link rel="stylesheet" href="css/swiper.min.css">
        <!-- Magnific -->
        <link rel="stylesheet" href="css/magnific-popup.css">
        <!-- AOS -->
        <link rel="stylesheet" href="css/aos.css">
        <!-- Shortcode CSS -->
        <link rel="stylesheet" href="css/shortcode.css">
        <!-- Base CSS -->
        <link rel="stylesheet" href="css/base.css">
        <!-- Style CSS -->
        <link rel="stylesheet" href="css/style.css">
        <!-- Responsive CSS -->
        <link rel="stylesheet" href="css/responsive.css">
        
        <!-- Custom Avatar Dropdown CSS -->
        <style>
            .pbmit-header-avatar-dropdown {
                position: relative;
                margin-left: 15px;
            }

            .pbmit-avatar-wrapper {
                position: relative;
            }

            .pbmit-avatar-trigger {
                display: flex;
                align-items: center;
                text-decoration: none;
                transition: all 0.3s ease;
            }

            .pbmit-avatar-trigger:hover {
                opacity: 0.8;
            }

            .pbmit-avatar-trigger i {
                margin-left: 8px;
                font-size: 12px;
                color: #fff;
                transition: transform 0.3s ease;
            }

            .pbmit-avatar-trigger.active i {
                transform: rotate(180deg);
            }
            
            .pbmit-avatar-trigger img {
                width: 50px !important; /* Tăng kích thước chiều rộng */
                height: 50px !important; /* Tăng kích thước chiều cao */
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid rgba(255, 255, 255, 0.5); /* Border mờ */
                box-shadow:
                    0 0 8px rgba(255, 255, 255, 0.5), /* Ánh sáng bên ngoài */
                    inset 0 0 8px rgba(255, 255, 255, 0.3); /* Hiệu ứng viền bên trong */
                transition: all 0.3s ease;
                cursor: pointer; /* Thêm con trỏ khi hover */
                margin-right: 15px;
            }

            .pbmit-avatar-trigger img:hover {
                transform: scale(1.05); /* Hiệu ứng phóng to nhẹ khi hover */
                box-shadow:
                    0 0 12px rgba(255, 255, 255, 0.7), /* Tăng ánh sáng bên ngoài khi hover */
                    inset 0 0 12px rgba(255, 255, 255, 0.5); /* Tăng hiệu ứng viền bên trong khi hover */
            }

            .pbmit-dropdown-menu {
                position: absolute;
                top: 100%;
                right: 0;
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
                min-width: 280px;
                opacity: 0;
                visibility: hidden;
                transform: translateY(-10px);
                transition: all 0.3s ease;
                z-index: 1000;
                margin-top: 10px;
                overflow: hidden;
            }

            .pbmit-dropdown-menu.show {
                opacity: 1;
                visibility: visible;
                transform: translateY(0);
            }

            .pbmit-dropdown-header {
                padding: 20px;
                background: #f8f9fa;
                border-bottom: 1px solid #e9ecef;
            }

            .pbmit-user-info {
                display: flex;
                align-items: center;
            }

            .pbmit-user-avatar {
                margin-right: 12px;
            }

            .pbmit-user-details h4 {
                margin: 0 0 4px 0;
                font-size: 16px;
                font-weight: 600;
                color: #2c3e50;
            }

            .pbmit-user-details p {
                margin: 0;
                font-size: 14px;
                color: #6c757d;
            }

            .pbmit-dropdown-divider {
                height: 1px;
                background: #e9ecef;
                margin: 0;
            }

            .pbmit-dropdown-body {
                padding: 8px 0;
            }

            .pbmit-dropdown-footer {
                padding: 8px 0;
            }

            .pbmit-dropdown-item {
                display: flex;
                align-items: center;
                padding: 12px 20px;
                color: #495057;
                text-decoration: none;
                transition: all 0.2s ease;
                font-size: 14px;
            }

            .pbmit-dropdown-item:hover {
                background: #f8f9fa;
                color: #2c3e50;
            }

            .pbmit-dropdown-item i {
                margin-right: 12px;
                font-size: 16px;
                width: 20px;
                text-align: center;
            }

            .pbmit-dropdown-item.pbmit-logout {
                color: #dc3545;
            }

            .pbmit-dropdown-item.pbmit-logout:hover {
                background: #f8d7da;
                color: #721c24;
            }

            /* Responsive */
            @media (max-width: 768px) {
                .pbmit-dropdown-menu {
                    right: -50px;
                    min-width: 250px;
                }
            }
        </style>
    </head>

    <body class="pbmit-bg-color-light">
        <!-- Page Wrapper -->
        <div class="page-wrapper pbmit-bg-color-light">

            <!-- Header Main Area -->
            <header class="site-header header-style-1">
                <div class="pbmit-header-overlay">
                    <div class="site-header-menu">
                        <div class="container-fluid">
                            <div class="pbmit-header-content d-flex justify-content-between align-items-center">
                                <div class="pbmit-logo-menuarea d-flex justify-content-between align-items-center">
                                    <div class="site-branding">
                                        <h1 class="site-title">
                                            <a href="index-2.jsp">
                                                <img class="logo-img" src="images/logo-white.svg" alt="EVgrid">
                                                <img class="sticky-logo-img" src="images/logo.svg" alt="EVgrid">
                                            </a>
                                        </h1>
                                    </div>
                                </div>
                                <div class="site-navigation">
                                    <nav class="main-menu navbar-expand-xl navbar-light">
                                        <div class="navbar-header">
                                            <!-- Toggle Button -->
                                            <button class="navbar-toggler" type="button">
                                                <i class="pbmit-base-icon-menu-1"></i>
                                            </button>
                                        </div>
                                        <div class="pbmit-mobile-menu-bg"></div>
                                        <div class="collapse navbar-collapse clearfix show" id="pbmit-menu">
                                            <div class="pbmit-menu-wrap">
                                                <span class="closepanel">
                                                    <svg class="qodef-svg--close qodef-m" xmlns="http://www.w3.org/2000/svg"
                                                         width="20.163" height="20.163" viewBox="0 0 26.163 26.163">
                                                    <rect width="36" height="1" transform="translate(0.707) rotate(45)">
                                                    </rect>
                                                    <rect width="36" height="1"
                                                          transform="translate(0 25.456) rotate(-45)"></rect>
                                                    </svg>
                                                </span>
                                                <ul class="navigation clearfix">
                                                    <li class="">
                                                        <a href="index-2.jsp">Home</a>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="about-us.jsp">About us</a>
                                                        <ul>
                                                            <li><a href="our-history.jsp">Our History</a></li>
                                                            <li><a href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans</a></li>
                                                            <li><a href="faq.jsp">Faq</a></li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown active">
                                                        <a href="services.jsp">Services</a>
                                                        <ul>
                                                            <li><a href="services.jsp">Services</a></li>
                                                            <li class="active"><a href="service-details.jsp">Service
                                                                    Detail</a></li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="portfolio-m-grid-wide.jsp">Portfolio</a>
                                                        <ul>
                                                            <li class="">
                                                                <a href="portfolio-grid-col-3.jsp">EV Charging station</a>
                                                            </li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="blog-sortable-grid-view.jsp">Blogs</a>
                                                        <ul>
                                                            <li class="dropdown">
                                                                <a href="#">Vietnam blogs</a>
                                                                <ul>
                                                                    <li><a href="blog-classic.jsp">Overview</a></li>
                                                                    <li><a href="blog-single-details.jsp">Detail</a>
                                                                    </li>
                                                                </ul>
                                                            </li>
                                                            <li class="dropdown">
                                                                <a href="#">World blogs</a>
                                                                <ul>
                                                                    <li><a href="blog-classic.jsp">Overview</a></li>
                                                                    <li><a href="blog-single-details.jsp">Detail</a>
                                                                    </li>
                                                                </ul>
                                                            </li>
                                                        </ul>
                                                    </li>
                                                    <li><a href="contact-us.jsp">Contact Us</a></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </nav>
                                </div>
                                <div class="pbmit-right-box d-flex align-items-center">
                                    <!-- Check if user is logged in -->
                                    <% if (session.getAttribute("user") != null) { %>
                                    <!-- Logged in user - Show avatar dropdown -->
                                    <div class="pbmit-header-avatar-dropdown">
                                        <div class="pbmit-avatar-wrapper">
                                            <div class="pbmit-avatar-trigger" title="User Menu">
                                                <!-- Hiển thị avatar với logic đồng bộ -->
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
                                                        <!-- Fallback icon nếu ảnh không load được -->
                                                        <div style="display: none; width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center; justify-content: center;">
                                                            <i class="pbmit-base-icon-user-3" style="font-size: 20px; color: white;"></i>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <!-- Default avatar icon nếu chưa có ảnh -->
                                                        <div style="width: 50px; height: 50px; border-radius: 50%;
                                                             background: linear-gradient(135deg, #10b981, #059669);
                                                             display: flex; align-items: center; justify-content: center;
                                                             border: 2px solid rgba(255, 255, 255, 0.5); /* Border mờ */
                                                             box-shadow: 0 0 8px rgba(16, 185, 129, 0.5), /* Ánh sáng bên ngoài màu xanh */
                                                             inset 0 0 8px rgba(16, 185, 129, 0.3); /* Hiệu ứng viền bên trong màu xanh */
                                                             margin-right: 15px;
                                                             cursor: pointer;">
                                                            <svg width="32" height="32" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24">
                                                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                                            <circle cx="12" cy="7" r="4"/>
                                                            </svg>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                                <!--<i class="pbmit-base-icon-arrow-down"></i>-->
                                            </div>
                                        </div>
                                        <div class="pbmit-dropdown-menu">
                                            <div class="pbmit-dropdown-header">
                                                <div class="pbmit-user-info">
                                                    <div class="pbmit-user-avatar">
                                                        <!-- Avatar trong dropdown cũng đồng bộ -->
                                                        <c:choose>
                                                            <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                                                <c:choose>
                                                                    <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                                                        <img src="${sessionScope.user.avatarUrl}" 
                                                                             alt="User Avatar" 
                                                                             style="width: 50px; height: 50px; border-radius: 50%; object-fit: cover;"
                                                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                                                             alt="User Avatar" 
                                                                             style="width: 50px; height: 50px; border-radius: 50%; object-fit: cover;"
                                                                             onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                                    </c:otherwise>
                                                                </c:choose>
                                                                <!-- Fallback icon -->
                                                                <div style="display: none; width: 50px; height: 50px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center; justify-content: center;">
                                                                    <i class="pbmit-base-icon-user-3" style="font-size: 24px; color: white;"></i>
                                                                </div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div style="width: 40px; height: 40px; border-radius: 50%;
                                                                     background: linear-gradient(135deg, #10b981, #059669);
                                                                     display: flex; align-items: center; justify-content: center;">
                                                                    <svg width="22" height="22" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24">
                                                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                                                    <circle cx="12" cy="7" r="4"/>
                                                                    </svg>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                    <div class="pbmit-user-details">
                                                        <h4 class="pbmit-user-name">
                                                            <c:choose>
                                                                <c:when test="${not empty sessionScope.user.fullName}">
                                                                    ${sessionScope.user.fullName}
                                                                </c:when>
                                                                <c:otherwise>
                                                                    User
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </h4>
                                                        <p class="pbmit-user-email">${sessionScope.user.email}</p>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pbmit-dropdown-divider"></div>
                                            <div class="pbmit-dropdown-body">
                                                <a href="${pageContext.request.contextPath}/ViewProfileController" class="pbmit-dropdown-item">
                                                    <i class="pbmit-base-icon-user-3"></i>
                                                    <span>Profile manage</span>
                                                </a>
                                            </div>
                                            <div class="pbmit-dropdown-divider"></div>
                                            <div class="pbmit-dropdown-footer">
                                                <form action="${pageContext.request.contextPath}/LogoutController" method="post" style="margin: 0;">
                                                    <button type="submit" class="pbmit-dropdown-item pbmit-logout" style="width: 100%; text-align: left; background: none; border: none; cursor: pointer;">
                                                        <i class="pbmit-base-icon-logout"></i>
                                                        <span>Logout</span>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                    <% } else { %>
                                    <!-- Not logged in - Show Sign In button -->
                                    <div class="pbmit-sign-in-btn">
                                        <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/index.html">
                                            <span class="pbmit-button-text">
                                                <i class="pbmit-base-icon-user-3"></i> Sign In
                                            </span>
                                        </a>
                                    </div>
                                    <% } %>

                                    <div class="pbmit-header-search-btn">
                                        <a href="#" title="Search">
                                            <i class="pbmit-base-icon-search-1"></i>
                                        </a>
                                    </div>
                                    <div class="pbmit-button-box-second">
                                        <a class="pbmit-btn " href="http://localhost:8084/MapEV/map.jsp">
                                            <span class="pbmit-button-text">Find Station</span>
                                            <span class="pbmit-button-icon-wrapper">
                                                <span class="pbmit-button-icon">
                                                    <i class="pbmit-base-icon-black-arrow-1"></i>
                                                </span>
                                            </span>
                                        </a>
                                        <div class="pbmit-sticky-corner  pbmit-top-right-corner">
                                            <svg width="20" height="20" viewBox="0 0 20 20" fill=""
                                                 xmlns="http://www.w3.org/2000/svg">
                                            <path d="M20 20V0C20 16 16 20 0 20H20Z" fill="red"></path>
                                            </svg>
                                        </div>
                                        <div class="pbmit-sticky-corner pbmit-bottom-left-corner">
                                            <svg width="20" height="20" viewBox="0 0 20 20" fill="none"
                                                 xmlns="http://www.w3.org/2000/svg">
                                            <path d="M20 20V0C20 12 12 20 0 20H20Z" fill="red"></path>
                                            </svg>
                                        </div>
                                    </div>
                                </div>
                        </div>
                    </div>
                </div>
            </header>
            <!-- Header Main Area End Here -->

            <!-- Title Bar -->
            <div class="pbmit-title-bar-wrapper">
                <div class="container">
                    <div class="pbmit-title-bar-content">
                        <div class="pbmit-title-bar-content-inner">
                            <div class="pbmit-tbar">
                                <div class="pbmit-tbar-inner container">
                                    <h1 class="pbmit-tbar-title">Residential Promises</h1>
                                </div>
                            </div>
                            <div class="pbmit-breadcrumb">
                                <div class="pbmit-breadcrumb-inner">
                                    <span>
                                        <a title="" href="index-2.jsp" class="home"><span>Evgrid</span></a>
                                    </span>
                                    <span class="sep">
                                        <i class="pbmit-base-icon-angle-right"></i>
                                    </span>
                                    <span>
                                        <a title="" href="services.jsp" class="home"><span>Services</span></a>
                                    </span>
                                    <span class="sep">
                                        <i class="pbmit-base-icon-angle-right"></i>
                                    </span>
                                    <span><span class="post-root post post-post current-item">Residential Promises</span></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Title Bar End-->

            <!-- Page Content -->
            <div class="page-content">

                <!-- Service Details -->
                <section class="site-content service-details">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-12 col-xl-9 service-left-col">
                                <div class="pbmit-entry-content">
                                    <div class="pbmit-service_content">
                                        <div class="pbmit-heading animation-style2">
                                            <h3 class="pbmit-title mb-3">Smart EV Charging Solutions for Residential
                                                Premises</h3>
                                        </div>
                                        <p class="pbmit-firstletter">
                                            Residential premises are rapidly adopting EV charging solutions to meet the
                                            growing demand from
                                            residents and tenants. Installing reliable and user-friendly charging points not
                                            only increases
                                            property value but also promotes <span class="pbmit-global-color">sustainable
                                                living</span>.
                                            Whether it’s a single-family home, apartment, or condominium, having a
                                            <span class="pbmit-global-color">dedicated EV charging station</span> ensures
                                            convenience, safety,
                                            and accessibility for all residents.
                                        </p>

                                        <div class="service-contant">
                                            <div class="row">
                                                <div class="col-md-4">
                                                    <div class="pbmit-ihbox-style-1">
                                                        <div class="pbmit-ihbox-headingicon">
                                                            <div class="pbmit-ihbox-icon">
                                                                <div
                                                                    class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                                    <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                                        <i
                                                                            class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="pbmit-ihbox-contents">
                                                                <h2 class="pbmit-element-title">Private Parking</h2>
                                                                <div class="pbmit-heading-desc">EV chargers installed in
                                                                    private garages or reserved parking spots for maximum
                                                                    convenience.</div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="col-md-4">
                                                    <div class="pbmit-ihbox-style-1">
                                                        <div class="pbmit-ihbox-headingicon">
                                                            <div class="pbmit-ihbox-icon">
                                                                <div
                                                                    class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                                    <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                                        <i
                                                                            class="pbmit-evgrid-icon pbmit-evgrid-icon-place"></i>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="pbmit-ihbox-contents">
                                                                <h2 class="pbmit-element-title">Shared Facilities</h2>
                                                                <div class="pbmit-heading-desc">Charging points in apartment
                                                                    complexes and condominiums with easy access for
                                                                    residents.</div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="col-md-4">
                                                    <div class="pbmit-ihbox-style-1">
                                                        <div class="pbmit-ihbox-headingicon">
                                                            <div class="pbmit-ihbox-icon">
                                                                <div
                                                                    class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                                    <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                                        <i
                                                                            class="pbmit-evgrid-icon pbmit-evgrid-icon-plug"></i>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="pbmit-ihbox-contents">
                                                                <h2 class="pbmit-element-title">Smart Management</h2>
                                                                <div class="pbmit-heading-desc">Monitor energy usage and
                                                                    manage charging schedules through connected smart
                                                                    systems.</div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="service-wrap">
                                            <div class="row">
                                                <div class="col-md-12 col-xl-6">
                                                    <div class="service-single-img-first"></div>
                                                </div>
                                                <div class="col-md-12 col-xl-6">
                                                    <div class="service-wrapper">
                                                        <div class="pbmit-heading">
                                                            <h3 class="pbmit-title">Reliable charging for every household
                                                            </h3>
                                                        </div>
                                                        <p>Our solutions are designed to provide safe, fast, and convenient
                                                            charging for residents in all types of housing environments.</p>
                                                        <ul class="list-group list-group-borderless">
                                                            <li class="list-group-item">
                                                                <span class="pbmit-icon-list-text">Compatible with all major
                                                                    EV brands</span>
                                                            </li>
                                                            <li class="list-group-item">
                                                                <span class="pbmit-icon-list-text">Easy-to-use mobile app
                                                                    for monitoring</span>
                                                            </li>
                                                            <li class="list-group-item">
                                                                <span class="pbmit-icon-list-text">24/7 customer
                                                                    support</span>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="service-detail-widget mt-4">
                                            <div class="row">
                                                <div class="col-md-12 col-xl-6">
                                                    <div class="service-detail-widget-wrap">
                                                        <div class="pbmit-heading">
                                                            <h3 class="pbmit-title">Supporting green communities</h3>
                                                        </div>
                                                        <p>By installing EV charging in residential premises, communities
                                                            encourage sustainable practices and contribute to a cleaner
                                                            environment.</p>
                                                        <ul class="list-group list-group-borderless">
                                                            <li class="list-group-item">
                                                                <span class="pbmit-icon-list-text">Eco-friendly lifestyle
                                                                    support</span>
                                                            </li>
                                                            <li class="list-group-item">
                                                                <span class="pbmit-icon-list-text">Boosts property appeal
                                                                    and value</span>
                                                            </li>
                                                            <li class="list-group-item">
                                                                <span class="pbmit-icon-list-text">Shared charging for
                                                                    multi-unit housing</span>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="col-md-12 col-xl-6">
                                                    <div class="service-single-img-second"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- FAQ -->
                                    <div class="service-contants mt-5">
                                        <div class="pbmit-heading animation-style2">
                                            <h3 class="pbmit-title mb-3">Frequently Asked Questions</h3>
                                        </div>
                                        <div class="accordion" id="accordionExample1">
                                            <div class="accordion-item active">
                                                <h2 class="accordion-header" id="heading1">
                                                    <button class="accordion-button" type="button" data-bs-toggle="collapse"
                                                            data-bs-target="#collapse1" aria-expanded="false"
                                                            aria-controls="collapse1">
                                                        <span class="pbmit-accordion-title">
                                                            Can I install an EV charger in my apartment building?
                                                        </span>
                                                        <span class="pbmit-accordion-icon pbmit-accordion-icon-right">
                                                            <span class="pbmit-accordion-icon-closed">
                                                                <i class="pbmit-base-icon-up-open-big"></i>
                                                            </span>
                                                            <span class="pbmit-accordion-icon-opened">
                                                                <i class="pbmit-base-icon-down-open-big"></i>
                                                            </span>
                                                        </span>
                                                    </button>
                                                </h2>
                                                <div id="collapse1" class="accordion-collapse collapse show"
                                                     aria-labelledby="heading1" data-bs-parent="#accordionExample1">
                                                    <div class="accordion-body">
                                                        Yes, with the approval of your property management, chargers can be
                                                        installed in shared or dedicated parking spaces.
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="accordion-item">
                                                <h2 class="accordion-header" id="heading2">
                                                    <button class="accordion-button collapsed" type="button"
                                                            data-bs-toggle="collapse" data-bs-target="#collapse2"
                                                            aria-expanded="false" aria-controls="collapse2">
                                                        <span class="pbmit-accordion-title">
                                                            What type of charger is recommended for residential use?
                                                        </span>
                                                        <span class="pbmit-accordion-icon pbmit-accordion-icon-right">
                                                            <span class="pbmit-accordion-icon-closed">
                                                                <i class="pbmit-base-icon-up-open-big"></i>
                                                            </span>
                                                            <span class="pbmit-accordion-icon-opened">
                                                                <i class="pbmit-base-icon-down-open-big"></i>
                                                            </span>
                                                        </span>
                                                    </button>
                                                </h2>
                                                <div id="collapse2" class="accordion-collapse collapse"
                                                     aria-labelledby="heading2" data-bs-parent="#accordionExample1">
                                                    <div class="accordion-body">
                                                        Level 2 chargers are most common for residential premises as they
                                                        balance speed, efficiency, and cost.
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="accordion-item">
                                                <h2 class="accordion-header" id="heading3">
                                                    <button class="accordion-button collapsed" type="button"
                                                            data-bs-toggle="collapse" data-bs-target="#collapse3"
                                                            aria-expanded="false" aria-controls="collapse3">
                                                        <span class="pbmit-accordion-title">
                                                            Does EV charging increase electricity bills significantly?
                                                        </span>
                                                        <span class="pbmit-accordion-icon pbmit-accordion-icon-right">
                                                            <span class="pbmit-accordion-icon-closed">
                                                                <i class="pbmit-base-icon-up-open-big"></i>
                                                            </span>
                                                            <span class="pbmit-accordion-icon-opened">
                                                                <i class="pbmit-base-icon-down-open-big"></i>
                                                            </span>
                                                        </span>
                                                    </button>
                                                </h2>
                                                <div id="collapse3" class="accordion-collapse collapse"
                                                     aria-labelledby="heading3" data-bs-parent="#accordionExample1">
                                                    <div class="accordion-body">
                                                        While bills may increase, smart charging systems allow users to
                                                        charge during off-peak hours to save on costs.
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="accordion-item">
                                                <h2 class="accordion-header" id="heading4">
                                                    <button class="accordion-button collapsed" type="button"
                                                            data-bs-toggle="collapse" data-bs-target="#collapse4"
                                                            aria-expanded="false" aria-controls="collapse4">
                                                        <span class="pbmit-accordion-title">
                                                            Is the installation process complicated?
                                                        </span>
                                                        <span class="pbmit-accordion-icon pbmit-accordion-icon-right">
                                                            <span class="pbmit-accordion-icon-closed">
                                                                <i class="pbmit-base-icon-up-open-big"></i>
                                                            </span>
                                                            <span class="pbmit-accordion-icon-opened">
                                                                <i class="pbmit-base-icon-down-open-big"></i>
                                                            </span>
                                                        </span>
                                                    </button>
                                                </h2>
                                                <div id="collapse4" class="accordion-collapse collapse"
                                                     aria-labelledby="heading4" data-bs-parent="#accordionExample1">
                                                    <div class="accordion-body">
                                                        No, certified technicians can complete the installation quickly and
                                                        safely with minimal disruption to residents.
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- End FAQ -->
                                </div>
                            </div>

                            <div class="col-md-12 col-xl-3 service-right-col sidebar">
                                <aside class="service-sidebar">
                                    <aside class="widget post-list">
                                        <h2 class="widget-title">Posts</h2>
                                        <div class="all-post-list">
                                            <ul>
                                                <li><a href="service-details.jsp"> Home Charging </a>
                                                </li>
                                                <li class="post-active"><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-residental.jsp"> Residential Premises</a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-retail.jsp"> Retail & Hospitality</a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-commercial.jsp"> Commercial Area </a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-detail-public.jsp"> Public Stations </a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-E.jsp"> E-Commerce </a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-Ev.jsp"> Ev Component</a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-potential.jsp"> Potential Buyers </a></li>
                                                <li><a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/service-details-component.jsp"> Component Battery </a></li>
                                            </ul>
                                        </div>
                                    </aside>
                                    <aside class="widget pbmit-download-info">
                                        <h2 class="widget-title">Company profile</h2>
                                        <div class="textwidget">
                                            <div class="download">
                                                <div class="item-download">
                                                    <a href="#" target="_blank" rel="noopener noreferrer">
                                                        <div class="pbmit-download-content">
                                                            <div class="pbmit-download-wrap">
                                                                <i class="pbmit-base-icon-pdf"></i>
                                                                <div class="pbmit-title-wrap">
                                                                    <h3 class="pbmit-download-title">Residential Solutions
                                                                        Guide</h3>
                                                                    <span>Brochure</span>
                                                                </div>
                                                            </div>
                                                            <span class="pbmit-download-item">
                                                                <i
                                                                    class="pbminfotech-base-icons pbmit-righticon pbmit-base-icon-download"></i>
                                                            </span>
                                                        </div>
                                                    </a>
                                                </div>
                                                <div class="item-download">
                                                    <a href="#" target="_blank" rel="noopener noreferrer">
                                                        <div class="pbmit-download-content">
                                                            <div class="pbmit-download-wrap">
                                                                <i class="pbmit-base-icon-file"></i>
                                                                <div class="pbmit-title-wrap">
                                                                    <h3 class="pbmit-download-title">Technical
                                                                        Specifications</h3>
                                                                    <span>Datasheet</span>
                                                                </div>
                                                            </div>
                                                            <span class="pbmit-download-item">
                                                                <i
                                                                    class="pbminfotech-base-icons pbmit-righticon pbmit-base-icon-download"></i>
                                                            </span>
                                                        </div>
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </aside>
                                    <aside class="widget pbmit-service-ad">
                                        <div class="textwidget">
                                            <div class="pbmit-service-ads">
                                                <h3 class="pbmit-ads-title">Need a Residential Charging Solution?</h3>
                                                <div class="pbmit-ads-desc">
                                                    <a href="tel:+(123)-1234-567-8901">
                                                        <i class="pbmit-base-icon-telephone-call"></i>+(123) 1234-567-8901
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </aside>
                                </aside>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Service Details End -->


            </div>
            <!-- Page Content End -->

            <!-- footer -->
            <footer class="site-footer"></footer>
            <script>
                fetch('footer.jsp?v=' + new Date().getTime()) 
                    .then(response => response.text())
                    .then(data => {
                        document.querySelector('.site-footer').innerHTML = data;
                    })
                    .catch(error => console.error('Error loading footer:', error));
            </script>
            <!-- footer End -->

        </div>
        <!-- Page Wrapper End -->

        <!-- Search Box Start Here -->
        <div class="pbmit-search-overlay">
            <div class="pbmit-icon-close">
                <svg class="qodef-svg--close qodef-m" xmlns="http://www.w3.org/2000/svg" width="28.163" height="28.163"
                     viewBox="0 0 26.163 26.163">
                <rect width="36" height="1" transform="translate(0.707) rotate(45)"></rect>
                <rect width="36" height="1" transform="translate(0 25.456) rotate(-45)"></rect>
                </svg>
            </div>
            <div class="pbmit-search-outer">
                <form class="pbmit-site-searchform">
                    <input type="search" class="form-control field searchform-s" name="s" placeholder="Search …">
                    <button type="submit"></button>
                </form>
            </div>
        </div>
        <!-- Search Box End Here -->

        <!-- Scroll To Top -->
        <div class="pbmit-progress-wrap">
            <svg class="pbmit-progress-circle svg-content" width="100%" height="100%" viewBox="-1 -1 102 102">
            <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98"></path>
            </svg>
        </div>
        <!-- Scroll To Top End -->

        <!-- JS
            ============================================ -->
        <!-- jQuery JS -->
        <script src="js/jquery.min.js"></script>
        <!-- Popper JS -->
        <script src="js/popper.min.js"></script>
        <!-- Bootstrap JS -->
        <script src="js/bootstrap.min.js"></script>
        <!-- jquery Waypoints JS -->
        <script src="js/jquery.waypoints.min.js"></script>
        <!-- jquery Appear JS -->
        <script src="js/jquery.appear.js"></script>
        <!-- Numinate JS -->
        <script src="js/numinate.min.js"></script>
        <!-- Slick JS -->
        <script src="js/swiper.min.js"></script>
        <!-- Magnific JS -->
        <script src="js/jquery.magnific-popup.min.js"></script>
        <!-- Circle Progress JS -->
        <script src="js/circle-progress.js"></script>
        <!-- countdown JS -->
        <script src="js/jquery.countdown.min.js"></script>
        <!-- AOS -->
        <script src="js/aos.js"></script>
        <!-- GSAP -->
        <script src='js/gsap.js'></script>
        <!-- Scroll Trigger -->
        <script src='js/ScrollTrigger.js'></script>
        <!-- Split Text -->
        <script src='js/SplitText.js'></script>
        <!-- Magnetic -->
        <script src='js/magnetic.js'></script>
        <!-- GSAP Animation -->
        <script src='js/gsap-animation.js'></script>
        <!-- Theia Sticky -->
        <script src='js/theia-sticky-sidebar.js'></script>
        <!-- Scripts JS -->
        <script src="js/scripts.js"></script>

        <script>(function () {
                function c() {
                    var b = a.contentDocument || a.contentWindow.document;
                    if (b) {
                        var d = b.createElement('script');
                        d.innerHTML = "window.__CF$cv$params={r:'98094ca93aec4e66',t:'MTc1ODExOTQwNS4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
                        b.getElementsByTagName('head')[0].appendChild(d)
                    }
                }
                if (document.body) {
                    var a = document.createElement('iframe');
                    a.height = 1;
                    a.width = 1;
                    a.style.position = 'absolute';
                    a.style.top = 0;
                    a.style.left = 0;
                    a.style.border = 'none';
                    a.style.visibility = 'hidden';
                    document.body.appendChild(a);
                    if ('loading' !== document.readyState)
                        c();
                    else if (window.addEventListener)
                        document.addEventListener('DOMContentLoaded', c);
                    else {
                        var e = document.onreadystatechange || function () { };
                        document.onreadystatechange = function (b) {
                            e(b);
                            'loading' !== document.readyState && (document.onreadystatechange = e, c())
                        }
                    }
                }
            })();</script>
        <script defer
                src="https://static.cloudflareinsights.com/beacon.min.js/vcd15cbe7772f49c399c6a5babf22c1241717689176015"
                integrity="sha512-ZpsOmlRQV6y907TI0dKBHq9Md29nnaEIPlkf84rnaERnq6zvWvPUqr2ft8M1aS28oN72PdrCzSjY4U6VaAw1EQ=="
                data-cf-beacon='{"rayId":"98094ca93aec4e66","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}'
        crossorigin="anonymous"></script>
        <!-- Avatar Dropdown JavaScript -->
        <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        const avatarTrigger = document.querySelector('.pbmit-avatar-trigger');
                        const dropdownMenu = document.querySelector('.pbmit-dropdown-menu');

                        if (avatarTrigger && dropdownMenu) {
                            // Toggle dropdown on click
                            avatarTrigger.addEventListener('click', function (e) {
                                e.preventDefault();
                                e.stopPropagation();

                                // Toggle dropdown
                                dropdownMenu.classList.toggle('show');
                                avatarTrigger.classList.toggle('active');
                            });

                            // Close dropdown when clicking outside
                            document.addEventListener('click', function (e) {
                                if (!avatarTrigger.contains(e.target) && !dropdownMenu.contains(e.target)) {
                                    dropdownMenu.classList.remove('show');
                                    avatarTrigger.classList.remove('active');
                                }
                            });

                            // Close dropdown on escape key
                            document.addEventListener('keydown', function (e) {
                                if (e.key === 'Escape') {
                                    dropdownMenu.classList.remove('show');
                                    avatarTrigger.classList.remove('active');
                                }
                            });

                            // Handle dropdown item clicks
                            const dropdownItems = document.querySelectorAll('.pbmit-dropdown-item');
                            dropdownItems.forEach(function (item) {
                                item.addEventListener('click', function (e) {
                                    // Add your custom logic here for each menu item
                                    const itemText = this.querySelector('span').textContent;

                                    switch (itemText) {
                                        case 'Xem thông tin tài khoản':
                                            console.log('Navigate to account info');
                                            // window.location.href = 'account-info.jsp';
                                            break;
                                        case 'Hồ sơ driver':
                                            console.log('Navigate to driver profile');
                                            // window.location.href = 'driver-profile.jsp';
                                            break;
                                        case 'Cài đặt':
                                            console.log('Navigate to settings');
                                            // window.location.href = 'settings.jsp';
                                            break;
                                        case 'Trợ giúp':
                                            console.log('Navigate to help');
                                            // window.location.href = 'help.jsp';
                                            break;
                                        case 'Đăng xuất':
                                            console.log('Logout user');
                                            // Add logout logic here
                                            // window.location.href = 'logout.jsp';
                                            break;
                                    }

                                    // Close dropdown after click
                                    dropdownMenu.classList.remove('show');
                                    avatarTrigger.classList.remove('active');
                                });
                            });
                        }
                    });
        </script>
    </body>

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/service-details.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:13 GMT -->

</html>