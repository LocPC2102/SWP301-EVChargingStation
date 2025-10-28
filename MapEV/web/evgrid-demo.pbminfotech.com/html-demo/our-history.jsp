<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!doctype html>
<html class="no-js" lang="en">

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/our-history.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:02 GMT -->

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Our History – Evgrid Demo1 HTML Template</title>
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

    <body>
        <!-- Page Wrapper -->
        <div class="page-wrapper" id="page">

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
                                                    <svg class="qodef-svg--close qodef-m" xmlns="http://www.w3.org/2000/svg" width="20.163" height="20.163" viewBox="0 0 26.163 26.163">
                                                    <rect width="36" height="1" transform="translate(0.707) rotate(45)"></rect>
                                                    <rect width="36" height="1" transform="translate(0 25.456) rotate(-45)"></rect>
                                                    </svg>
                                                </span>
                                                <ul class="navigation clearfix">
                                                    <li class="">
                                                        <a href="index-2.jsp">Home</a>
                                                    </li>
                                                    <li class="dropdown active">
                                                        <a href="about-us.jsp">About us</a>
                                                        <ul>
                                                            <li class="active"><a href="our-history.jsp">Our History</a></li>
                                                            <li><a href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans</a></li>
                                                            <li><a href="faq.jsp">Faq</a></li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="services.jsp">Services</a>
                                                        <ul>
                                                            <li><a href="services.jsp">Services</a></li>
                                                            <li><a href="service-details.jsp">Service Detail</a></li>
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
                                    <h1 class="pbmit-tbar-title">Our History</h1>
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
                                    <span><span class="post-root post post-post current-item">Our History</span></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Title Bar End-->

            <!-- Page Content -->
            <div class="page-content">

                <!-- Ihbox Start -->
                <section class="ihbox-section-one ihbox-ele section-md">
                    <div class="container">
                        <div class="ihbox-contant">
                            <div class="row">
                                <div class="col-md-6 col-xl-3">
                                    <div class="ihbox-inner">
                                        <div class="pbmit-ihbox-style-4 pbmit-ihbox">
                                            <div class="pbmit-ihbox-box">
                                                <div class="pbmit-ihbox-icon">
                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-image">
                                                        <img src="images/homepage-1/ihbox/icon-img-01.png" alt="">
                                                    </div>
                                                </div>
                                                <h2 class="pbmit-element-title">High Quality <br>Charger</h2>
                                                <div class="pbmit-heading-desc">We offer smart, safe and innovative<br>
                                                    charging solutions</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6 col-xl-3">
                                    <div class="ihbox-inner">
                                        <div class="pbmit-ihbox-style-4 pbmit-ihbox">
                                            <div class="pbmit-ihbox-box">
                                                <div class="pbmit-ihbox-icon">
                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-image">
                                                        <img src="images/homepage-1/ihbox/icon-img-02.png" alt="">
                                                    </div>
                                                </div>
                                                <h2 class="pbmit-element-title">Quick <br>Installations</h2>
                                                <div class="pbmit-heading-desc">improving accessibility to the <br>future of
                                                    mobility!</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6 col-xl-3">
                                    <div class="ihbox-inner">
                                        <div class="pbmit-ihbox-style-4 pbmit-ihbox">
                                            <div class="pbmit-ihbox-box">
                                                <div class="pbmit-ihbox-icon">
                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-image">
                                                        <img src="images/homepage-1/ihbox/icon-img-03.png" alt="">
                                                    </div>
                                                </div>
                                                <h2 class="pbmit-element-title">Accessories <br>Store</h2>
                                                <div class="pbmit-heading-desc">we’re raising the bar of the EV <br>charging
                                                    ecosystem</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6 col-xl-3">
                                    <div class="ihbox-inner">
                                        <div class="pbmit-ihbox-style-4 pbmit-ihbox">
                                            <div class="pbmit-ihbox-box">
                                                <div class="pbmit-ihbox-icon">
                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-image">
                                                        <img src="images/homepage-1/ihbox/icon-img-04.png" alt="">
                                                    </div>
                                                </div>
                                                <h2 class="pbmit-element-title">Renewable<br>Energy</h2>
                                                <div class="pbmit-heading-desc">Developing next-generation <br>electric
                                                    vehicle chargers</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Ihbox end -->

                <!-- History -->
                <section class="section-md pbmit-element-timeline-style-1 pbmit-bg-color-blackish">
                    <div class="container">
                        <div class="pbmit-header-area">
                            <div class="pbmit-heading-subheading animation-style2">
                                <h4 class="pbmit-subtitle">History</h4>
                                <h2 class="pbmit-title">Our History</h2>
                            </div>
                            <div class="history-wrapper">
                                <div class="history-swiper-arrow d-inline-flex flex-row-reverse"></div>
                            </div>
                        </div>
                    </div>
                    <div class="swiper-slider" data-arrows-class="history-swiper-arrow" data-loop="false"
                         data-autoplay="false" data-dots="false" data-arrows="true" data-columns="4" data-margin="30"
                         data-effect="slide">
                        <div class="swiper-wrapper">
                            <div class="pbmit-timeline-wrapper pbmit-slide-even swiper-slide">
                                <!-- Slide1 -->
                                <div class="pbmit-same-height steps-media pbmit-feature-image">
                                    <img src="images/our-history/timeline-01.jpg" class="img-fluid" alt="">
                                </div>
                                <div class="steps-dot">
                                    <span class="steps-dot-line"></span>
                                    <span class="dot"></span>
                                </div>
                                <div class="pbmit-same-height steps-content_wrap">
                                    <p class="pbmit-timeline-year">2012</p>
                                    <h3 class="pbmit-timeline-title">Started Make Vehicle</h3>
                                    <p class="pbmit-timeline-desc">Developed our first charging prototypes and started collaboration with automakers</p>
                                </div>
                            </div>
                            <div class="pbmit-timeline-wrapper swiper-slide">
                                <!-- Slide2 -->
                                <div class="pbmit-same-height steps-media pbmit-feature-image">
                                    <img src="images/our-history/timeline-02.jpg" class="img-fluid" alt="">
                                </div>
                                <div class="steps-dot">
                                    <span class="steps-dot-line"></span>
                                    <span class="dot"></span>
                                </div>
                                <div class="pbmit-same-height steps-content_wrap">
                                    <p class="pbmit-timeline-year">2015</p>
                                    <h3 class="pbmit-timeline-title">Become a Leading</h3>
                                    <p class="pbmit-timeline-desc">Became a trusted supplier of charging infrastructure to automotive partners and commercial clients</p>
                                </div>
                            </div>
                            <div class="pbmit-timeline-wrapper pbmit-slide-even swiper-slide">
                                <!-- Slide3 -->
                                <div class="pbmit-same-height steps-media pbmit-feature-image">
                                    <img src="images/our-history/timeline-03.jpg" class="img-fluid" alt="">
                                </div>
                                <div class="steps-dot">
                                    <span class="steps-dot-line"></span>
                                    <span class="dot"></span>
                                </div>
                                <div class="pbmit-same-height steps-content_wrap">
                                    <p class="pbmit-timeline-year">2017</p>
                                    <h3 class="pbmit-timeline-title">Partnership With Global</h3>
                                    <p class="pbmit-timeline-desc">Partnered with international OEMs and energy providers to scale deployment and payment integration</p>
                                </div>
                            </div>
                            <div class="pbmit-timeline-wrapper swiper-slide">
                                <!-- Slide4 -->
                                <div class="pbmit-same-height steps-media pbmit-feature-image">
                                    <img src="images/our-history/timeline-04.jpg" class="img-fluid" alt="">
                                </div>
                                <div class="steps-dot">
                                    <span class="steps-dot-line"></span>
                                    <span class="dot"></span>
                                </div>
                                <div class="pbmit-same-height steps-content_wrap">
                                    <p class="pbmit-timeline-year">2021</p>
                                    <h3 class="pbmit-timeline-title">High Level Success</h3>
                                    <p class="pbmit-timeline-desc">Deployed large commercial networks and launched smart fleet charging & management solutions</p>
                                </div>
                            </div>
                            <div class="pbmit-timeline-wrapper pbmit-slide-even swiper-slide">
                                <!-- Slide5 -->
                                <div class="pbmit-same-height steps-media pbmit-feature-image">
                                    <img src="images/our-history/timeline-05.png" class="img-fluid" alt="">
                                </div>
                                <div class="steps-dot">
                                    <span class="steps-dot-line"></span>
                                    <span class="dot"></span>
                                </div>
                                <div class="pbmit-same-height steps-content_wrap">
                                    <p class="pbmit-timeline-year">2022</p>
                                    <h3 class="pbmit-timeline-title">Future of ev awards</h3>
                                    <p class="pbmit-timeline-desc">Recognized with industry awards for charging innovation and large-scale deployments</p>
                                </div>
                            </div>
                            <div class="pbmit-timeline-wrapper swiper-slide">
                                <!-- Slide6 -->
                                <div class="pbmit-same-height steps-media pbmit-feature-image">
                                    <img src="images/our-history/timeline-06.jpg" class="img-fluid" alt="">
                                </div>
                                <div class="steps-dot">
                                    <span class="steps-dot-line"></span>
                                    <span class="dot"></span>
                                </div>
                                <div class="pbmit-same-height steps-content_wrap">
                                    <p class="pbmit-timeline-year">2023</p>
                                    <h3 class="pbmit-timeline-title">Make Future Car</h3>
                                    <p class="pbmit-timeline-desc">Partnered with automakers to deliver factory-integrated charging solutions</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- History End -->

                <!-- Blog Start -->
                <section class="blog-section-two section-md">
                    <div class="blog-wrap">
                        <div class="container">
                            <div class="pbmit-ele-header-align-center">
                                <div class="pbmit-heading-subheading text-center animation-style2">
                                    <h4 class="pbmit-subtitle"> Smart EV Charging Stations</h4>
                                    <h2 class="pbmit-title">Latest Posts & Articles</h2>
                                </div>
                            </div>
                            <div class="row">
                                <div class="swiper-slider" data-autoplay="true" data-loop="true" data-dots="false"
                                     data-arrows="false" data-columns="4" data-margin="30" data-effect="slide">
                                    <div class="swiper-wrapper">
                                        <!-- Slide1 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-blog-style-1">
                                                <div class="post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-featured-container">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-2/blog/blog-img-01.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.jsp">How to Avoid EV Charger
                                                                    High Temperatures</a>
                                                            </h3>
                                                            <div class="pbmit-date-wraper d-flex align-items-center">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">July 7, 2024</span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span
                                                                        class="pbmit-post-author"><span>By</span>evgridpbm</span>
                                                                </div>
                                                            </div>
                                                            <div class="pbminfotech-box-desc">
                                                                Makes sense: The average American has spent their life
                                                                driving around in gas-powered car, filling…
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </article>
                                        </div>
                                        <!-- Slide2 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-blog-style-1">
                                                <div class="post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-featured-container">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-2/blog/blog-img-02.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.jsp">Top EV Charging Station
                                                                    Companies in 2024</a>
                                                            </h3>
                                                            <div class="pbmit-date-wraper d-flex align-items-center">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">July 7, 2024</span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span
                                                                        class="pbmit-post-author"><span>By</span>evgridpbm</span>
                                                                </div>
                                                            </div>
                                                            <div class="pbminfotech-box-desc">
                                                                Makes sense: The average American has spent their life
                                                                driving around in gas-powered car, filling…
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </article>
                                        </div>
                                        <!-- Slide3 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-blog-style-1">
                                                <div class="post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-featured-container">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-2/blog/blog-img-03.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.jsp">Electric Vehicle
                                                                    Charging: Solutions & Strategies</a>
                                                            </h3>
                                                            <div class="pbmit-date-wraper d-flex align-items-center">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">July 7, 2024</span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span
                                                                        class="pbmit-post-author"><span>By</span>evgridpbm</span>
                                                                </div>
                                                            </div>
                                                            <div class="pbminfotech-box-desc">
                                                                Makes sense: The average American has spent their life
                                                                driving around in gas-powered car, filling…
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </article>
                                        </div>
                                        <!-- Slide4 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-blog-style-1">
                                                <div class="post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-featured-container">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-2/blog/blog-img-04.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.jsp">Energy resources and
                                                                    smart energy management</a>
                                                            </h3>
                                                            <div class="pbmit-date-wraper d-flex align-items-center">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">July 7, 2024</span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span
                                                                        class="pbmit-post-author"><span>By</span>evgridpbm</span>
                                                                </div>
                                                            </div>
                                                            <div class="pbminfotech-box-desc">
                                                                Makes sense: The average American has spent their life
                                                                driving around in gas-powered car, filling…
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </article>
                                        </div>
                                        <!-- Slide5 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-blog-style-1">
                                                <div class="post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-featured-container">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-2/blog/blog-img-05.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.jsp">How impacts EV
                                                                    Cybersecurity build your branded</a>
                                                            </h3>
                                                            <div class="pbmit-date-wraper d-flex align-items-center">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">July 7, 2024</span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span
                                                                        class="pbmit-post-author"><span>By</span>evgridpbm</span>
                                                                </div>
                                                            </div>
                                                            <div class="pbminfotech-box-desc">
                                                                Makes sense: The average American has spent their life
                                                                driving around in gas-powered car, filling…
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </article>
                                        </div>
                                        <!-- Slide6 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-blog-style-1">
                                                <div class="post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-featured-container">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-2/blog/blog-img-06.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.jsp">Vehicle Motor
                                                                    Controllers: A Beginner’s Guide</a>
                                                            </h3>
                                                            <div class="pbmit-date-wraper d-flex align-items-center">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">July 7, 2024</span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span
                                                                        class="pbmit-post-author"><span>By</span>evgridpbm</span>
                                                                </div>
                                                            </div>
                                                            <div class="pbminfotech-box-desc">
                                                                Makes sense: The average American has spent their life
                                                                driving around in gas-powered car, filling…
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </article>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Blog End -->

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
                            d.innerHTML = "window.__CF$cv$params={r:'98094c99d9c54e66',t:'MTc1ODExOTQwMi4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                data-cf-beacon='{"rayId":"98094c99d9c54e66","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}'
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

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/our-history.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:06 GMT -->

</html>