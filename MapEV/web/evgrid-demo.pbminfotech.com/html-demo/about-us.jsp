<%-- 
    Document   : about-us
    Created on : Oct 16, 2025, 8:01:44 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!doctype html>
<html class="no-js" lang="en">

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/about-us.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:02 GMT -->
    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>About Us – Evgrid Demo1 HTML Template</title>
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
        <div class="page-wrapper about-us">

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
                                                            <li><a href="our-history.jsp">Our History</a></li>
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
                                    <h1 class="pbmit-tbar-title">About Us</h1>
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
                                    <span><span class="post-root post post-post current-item">About Us</span></span>
                                </div>
                            </div>
                        </div>
                    </div> 
                </div> 
            </div>
            <!-- Title Bar End-->

            <!-- Page Content -->
            <div class="page-content">

                <!-- Tab Start --> 
                <section class="tab-section-one section-md">
                    <div class="tab-wrap">
                        <div class="container">
                            <div class="row pbmit-posts-wrapper">
                                <div class="pbmit-left-col col-md-6">
                                    <div class="tab-image"></div>
                                </div>
                                <div class="pbmit-contentbox col-md-6">
                                    <div class="pbmit-heading-subheading animation-style4">
                                        <h4 class="pbmit-subtitle">
                                            Smart EV Charging Stations
                                        </h4>
                                        <h2 class="pbmit-title">Charging solutions for all businesses & EV drivers.</h2>
                                        <div class="pbmit-heading-desc">
                                            We’ve been helping <span>cities, utilities, automakers, EVSE suppliers<br> and commercial businesses</span> take advantage of clean energy<br> benefits that smart charging infrastructure affords.
                                        </div>
                                    </div>
                                    <div class="pbmit-tab">
                                        <ul class="nav nav-tabs" role="tablist">
                                            <li class="nav-item" role="presentation">
                                                <a class="nav-link active" data-bs-toggle="tab" href="#tab-2-1" aria-selected="true" role="tab"> 
                                                    <span> Our Mission</span>
                                                </a>	
                                            </li>
                                            <li class="nav-item" role="presentation"> 
                                                <a class="nav-link" data-bs-toggle="tab" href="#tab-2-2" aria-selected="false" role="tab" tabindex="-1"> 
                                                    <span>Our Vision</span>
                                                </a>
                                            </li>
                                            <li class="nav-item" role="presentation">
                                                <a class="nav-link" data-bs-toggle="tab" href="#tab-2-3" aria-selected="false" role="tab" tabindex="-1"> 
                                                    <span>Our Value</span>
                                                </a>
                                            </li>
                                        </ul>
                                        <div class="tab-content">
                                            <div class="tab-pane show active" id="tab-2-1" role="tabpanel">
                                                <div class="pbmit-column-inner">
                                                    <div class="pbmit-tab-content-inner">
                                                        <div class="row pbmit-tab-contents">
                                                            <div class="col-md-6">
                                                                <div class="pbmit-tab-inner-image">
                                                                    <div class="pbmit-tab-image-wrap">
                                                                        <div class="pbmit-tab-icon">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-battery"></i>
                                                                        </div>
                                                                        <img src="images/homepage-1/tab-img-02.jpg" class="img-fluid" alt="">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="pbmit-tab-inner-content">
                                                                    <ul>
                                                                        <li>Different EV vehicle categories and manufacturers</li>
                                                                        <li>Developing and Testing for Sustainable Energy</li>
                                                                        <li>Future-Proof Your Development with Solutions</li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="tab-pane" id="tab-2-2" role="tabpanel">
                                                <div class="pbmit-column-inner">
                                                    <div class="pbmit-tab-content-inner">
                                                        <div class="row pbmit-tab-contents">
                                                            <div class="col-md-6">
                                                                <div class="pbmit-tab-inner-image">
                                                                    <div class="pbmit-tab-image-wrap">
                                                                        <div class="pbmit-tab-icon">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-electric-station"></i>
                                                                        </div>
                                                                        <img src="images/homepage-1/tab-img-03.jpg" class="img-fluid" alt="">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <div class="pbmit-tab-inner-content">
                                                                    <ul>
                                                                        <li>Developing and Testing for Sustainable Energy</li>
                                                                        <li>Future-Proof Your Development with Solutions</li>
                                                                        <li>Different EV vehicle categories and manufacturers</li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="tab-pane" id="tab-2-3" role="tabpanel">
                                                <div class="pbmit-column-inner">
                                                    <div class="pbmit-tab-content-inner">
                                                        <div class="row pbmit-tab-contents">
                                                            <div class="col-md-6">
                                                                <div class="pbmit-tab-inner-image">
                                                                    <div class="pbmit-tab-image-wrap">
                                                                        <div class="pbmit-tab-icon">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-renewable-energy"></i>
                                                                        </div>
                                                                        <img src="images/homepage-1/tab-img-04.jpg" class="img-fluid" alt="">
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <ul class="list-group list-group-borderless">
                                                                    <li class="list-group-item">
                                                                        <span class="pbmit-icon-list-text">Different EV vehicle categories and manufacturers</span>
                                                                    </li>
                                                                    <li class="list-group-item">						
                                                                        <span class="pbmit-icon-list-text">Developing and Testing for Sustainable Energy</span>
                                                                    </li>
                                                                    <li class="list-group-item">
                                                                        <span class="pbmit-icon-list-text">Future-Proof Your Development with Solutions</span>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <a class="pbmit-btn " href="#">
                                        <span class="pbmit-button-text">Get Started</span>	
                                        <span class="pbmit-button-icon-wrapper">
                                            <span class="pbmit-button-icon">
                                                <i class="pbmit-base-icon-black-arrow-1"></i>		
                                            </span>
                                        </span>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Tab end --> 

                <!-- Fid Start --> 
                <section class="fid-section-three fid-ele section-lgb">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-6 col-xl-3">
                                <div class="fid-wrap">
                                    <div class="pbminfotech-ele-fid-style-6">
                                        <div class="pbmit-fld-contents">
                                            <h4 class="pbmit-fid-inner">
                                                <span class="pbmit-fid-before"><span>#</span></span>
                                                <span class="pbmit-number-rotate" data-appear-animation="animateDigits" data-from="0" data-to="1" data-interval="1" data-before="" data-before-style="" data-after="" data-after-style="">1</span>
                                                <span class="pbmit-fid"></span>
                                            </h4>
                                            <div class="pbmit-fid-icon-title">		
                                                <span class="pbmit-fid-title">top leader in worldwide<br> Saas industry</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 col-xl-3">
                                <div class="fid-wrap">
                                    <div class="pbminfotech-ele-fid-style-6">
                                        <div class="pbmit-fld-contents">
                                            <h4 class="pbmit-fid-inner">
                                                <span class="pbmit-fid-before"></span>
                                                <span class="pbmit-number-rotate" data-appear-animation="animateDigits" data-from="0" data-to="400" data-interval="5" data-before="" data-before-style="" data-after="" data-after-style="">400</span>
                                                <span class="pbmit-fid"><span>+</span></span>
                                            </h4>
                                            <div class="pbmit-fid-icon-title">		
                                                <span class="pbmit-fid-title">Cities serviced with our<br>installation and maintenance</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 col-xl-3">
                                <div class="fid-wrap">
                                    <div class="pbminfotech-ele-fid-style-6">
                                        <div class="pbmit-fld-contents">
                                            <h4 class="pbmit-fid-inner">
                                                <span class="pbmit-fid-before"></span>
                                                <span class="pbmit-number-rotate" data-appear-animation="animateDigits" data-from="0" data-to="12" data-interval="5" data-before="" data-before-style="" data-after="" data-after-style="">12</span>
                                                <span class="pbmit-fid"><span>+</span></span>
                                            </h4>
                                            <div class="pbmit-fid-icon-title">		
                                                <span class="pbmit-fid-title">years of experience in<br>the business</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 col-xl-3">
                                <div class="fid-wrap">
                                    <div class="pbminfotech-ele-fid-style-6">
                                        <div class="pbmit-fld-contents">
                                            <h4 class="pbmit-fid-inner">
                                                <span class="pbmit-fid-before"></span>
                                                <span class="pbmit-number-rotate" data-appear-animation="animateDigits" data-from="0" data-to="90" data-interval="5" data-before="" data-before-style="" data-after="" data-after-style="">90</span>
                                                <span class="pbmit-fid"><span>%</span></span>
                                            </h4>
                                            <div class="pbmit-fid-icon-title">		
                                                <span class="pbmit-fid-title">average rating<br> review score</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>	
                    </div>
                </section>
                <!-- Fid End -->

                <!-- Team Start --> 
                <section class="team-section-three section-md">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-12 col-xl-6">
                                <div class="team-wrap">
                                    <div class="pbmit-heading-subheading animation-style2">
                                        <h4 class="pbmit-subtitle">
                                            Our charging  Solution
                                        </h4>
                                        <h2 class="pbmit-title">An award-winning media intelligence solution</h2>
                                        <div class="pbmit-heading-desc">
                                            EV Charging mobile app to provide EV owner the convenience of locating charging stations on aerial map, getting updates on charging We have solutions for Residential, Housing and Individual.
                                        </div>
                                    </div>
                                    <div class="progressbar">
                                        <span class="progress-label">Home station</span>
                                        <div class="progress progress-lg progress-percent-bg">
                                            <div class="progress-bar aos-init aos-animate" data-aos="slide-right" data-aos-delay="200" data-aos-duration="1000" data-aos-easing="ease-in-out" role="progressbar" aria-valuenow="85" aria-valuemin="0" aria-valuemax="100" style="width:85%">
                                            </div>
                                            <span class="progress-percent">85%</span>
                                        </div>
                                    </div>
                                    <div class="progressbar">
                                        <span class="progress-label">Commercial Systems</span>
                                        <div class="progress progress-lg progress-percent-bg">
                                            <div class="progress-bar aos-init aos-animate" data-aos="slide-right" data-aos-delay="200" data-aos-duration="1000" data-aos-easing="ease-in-out" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100" style="width:90%">
                                            </div>
                                            <span class="progress-percent">90%</span>
                                        </div>
                                    </div>
                                    <div class="progressbar">
                                        <span class="progress-label">Public Charger</span>
                                        <div class="progress progress-lg progress-percent-bg">
                                            <div class="progress-bar aos-init aos-animate" data-aos="slide-right" data-aos-delay="200" data-aos-duration="1000" data-aos-easing="ease-in-out" role="progressbar" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100" style="width:75%">
                                            </div>
                                            <span class="progress-percent">75%</span>
                                        </div>
                                    </div>
                                    <div class="team-widget">
                                        <div class="pbmit-ihbox-style-5">
                                            <div class="pbmit-ihbox-box">
                                                <div class="pbmit-ihbox-icon">
                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                        <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-phone"></i>
                                                        </div>
                                                    </div>
                                                </div>	
                                                <div class="pbmit-ihbox-contents">
                                                    <div class="pbmit-heading-desc">Do you have any questions?</div>		
                                                    <h2 class="pbmit-element-title">
                                                        <a href="tel:1-800-222-000">
                                                            <span class="pbmit-button-text">1-800-222-000</span>
                                                        </a>
                                                    </h2>	
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12 col-xl-6">
                                <div class="team-contant">
                                    <div class="row">
                                        <article class="pbmit-team-style-2 col-md-6">
                                            <div class="pbminfotech-post-item">
                                                <div class="pbmit-featured-wrap">
                                                    <div class="pbmit-featured-inner">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-3/team/team-01.jpg" alt="">
                                                            </div>
                                                        </div>		
                                                    </div>
                                                    <div class="pbmit-team-btn">
                                                        <a class="pbmit-team-text" href="#">
                                                            <i class=" pbmit-base-icon-share-2"></i>
                                                        </a>
                                                        <div class="pbminfotech-box-social-links">
                                                            <ul class="pbmit-social-links pbmit-team-social-links">
                                                                <li class="pbmit-social-li pbmit-social-facebook">
                                                                    <a href="#" title="Facebook" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-facebook-app-symbol"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                                <li class="pbmit-social-li pbmit-social-twitter">
                                                                    <a href="#" title="Twitter" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-twitter-2"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                                <li class="pbmit-social-li pbmit-social-instagram">
                                                                    <a href="#" title="Instagram" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-instagram"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                                <li class="pbmit-social-li pbmit-social-youtube">
                                                                    <a href="#" title="Youtube" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-youtube-play"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                            </ul>			
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="pbminfotech-box-content">
                                                    <div class="pbminfotech-box-content-inner">
                                                        <div class="pbminfotech-box-team-position">Founder</div>
                                                        <h3 class="pbmit-team-title">
                                                            <a href="team-member-details.jsp">Jane Brown</a>
                                                        </h3>
                                                    </div>
                                                </div>
                                            </div>
                                        </article>
                                        <article class="pbmit-team-style-2 col-md-6">
                                            <div class="pbminfotech-post-item">
                                                <div class="pbmit-featured-wrap">
                                                    <div class="pbmit-featured-inner">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-3/team/team-02.jpg" alt="">
                                                            </div>
                                                        </div>		
                                                    </div>
                                                    <div class="pbmit-team-btn">
                                                        <a class="pbmit-team-text" href="#">
                                                            <i class=" pbmit-base-icon-share-2"></i>
                                                        </a>
                                                        <div class="pbminfotech-box-social-links">
                                                            <ul class="pbmit-social-links pbmit-team-social-links">
                                                                <li class="pbmit-social-li pbmit-social-facebook">
                                                                    <a href="#" title="Facebook" target="_blank">
                                                                        <span>
                                                                            <i class=" pbmit-base-icon-facebook-app-symbol"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                                <li class="pbmit-social-li pbmit-social-twitter">
                                                                    <a href="#" title="Twitter" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-twitter-2"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                                <li class="pbmit-social-li pbmit-social-instagram">
                                                                    <a href="#" title="Instagram" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-instagram"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                                <li class="pbmit-social-li pbmit-social-youtube">
                                                                    <a href="#" title="Youtube" target="_blank">
                                                                        <span>
                                                                            <i class="pbmit-base-icon-youtube-play"></i>
                                                                        </span>
                                                                    </a>
                                                                </li>
                                                            </ul>			
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="pbminfotech-box-content">
                                                    <div class="pbminfotech-box-content-inner">
                                                        <div class="pbminfotech-box-team-position">Manager</div>
                                                        <h3 class="pbmit-team-title">
                                                            <a href="team-member-details.jsp">Becky Linch</a>
                                                        </h3>
                                                    </div>
                                                </div>
                                            </div>
                                        </article>	
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Team End -->

                <!-- Client Start -->
                <section class="client-section-three section-lgb">
                    <div class="client-wrap">
                        <div class="container-fluid">
                            <div class="pbmit-ele-header-align-center">
                                <div class="pbmit-heading-subheading  text-center animation-style2">
                                    <h4 class="pbmit-subtitle">Compatible EV brands</h4>
                                    <h2 class="pbmit-title">electric cars</h2>
                                </div>
                            </div>
                            <div class="swiper-slider" data-autoplay="true" data-loop="true" data-dots="false" data-arrows="false" data-columns="6" data-margin="15" data-effect="slide">
                                <div class="swiper-wrapper">
                                    <!-- Slide1 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-ele-client pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-01.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-01.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                    <!-- Slide2 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-02.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-02.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>	
                                    </div>
                                    <!-- Slide3 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-03.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-03.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                    <!-- Slide4 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-04.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-04.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>	
                                    </div>
                                    <!-- Slide5 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-05.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-05.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                    <!-- Slide6 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-06.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-06.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                    <!-- Slide7 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img">
                                                        <img src="images/homepage-3/client/client-logo-07.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-07.png" alt="">
                                                        </div>
                                                    </div>			
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                    <!-- Slide8 -->
                                    <div class="swiper-slide">
                                        <article class="pbmit-client-style-1">
                                            <div class="pbmit-border-wrapper">
                                                <div class="pbmit-client-wrapper pbmit-client-with-hover-img">		
                                                    <div class="pbmit-client-hover-img"> 
                                                        <img src="images/homepage-3/client/client-logo-08.png" alt="">
                                                    </div>
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-3/client/client-logo-08.png" alt="">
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
                </section>
                <!-- Client End -->


                <!-- Testimonial Start -->
                <section class="testimonial-section-three section-lgx pbmit-testimonial-style-2">
                    <div class="container pbmit-col-stretched-yes pbmit-col-right">
                        <div class="pbmit-col-stretched-right">
                            <div class="row">
                                <div class="pbmit-testimonialbox-left col-xl-4 col-lg-12 pbmit-column">
                                    <div class="pbmit-testimonial-header-area">
                                        <div class="pbmit-heading-subheading animation-style2">
                                            <h4 class="pbmit-subtitle">
                                                Feedback
                                            </h4>
                                            <h2 class="pbmit-title">Hear from <br> clients.</h2>
                                        </div>
                                    </div>
                                </div>
                                <div class="pbmit-testimonialbox-right col-xl-8 col-lg-12 pbmit-column">
                                    <div class="swiper-slider" data-arrows-class="testimonial-swiper-arrow" data-autoplay="true" data-loop="true" data-dots="false" data-arrows="true" data-columns="2.4" data-margin="30" data-effect="slide">
                                        <div class="swiper-wrapper">
                                            <!-- Slide1 -->
                                            <div class="swiper-slide">
                                                <article class="pbmit-testimonial-style-2">
                                                    <div class="pbminfotech-post-item">
                                                        <div class="pbminfotech-box-content">
                                                            <div class="pbminfotech-box-content-inner">
                                                                <div class="pbminfotech-box-star-ratings">
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                </div>			
                                                                <blockquote class="pbminfotech-testimonial-text">
                                                                    <p>“Passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which evenhtly believable.</p>
                                                                </blockquote>
                                                                <div class="pbminfotech-box-author">
                                                                    <h3 class="pbminfotech-box-title">Hoang Loc</h3>
                                                                    <div class="pbminfotech-testimonial-detail">Ceo &amp; Founder</div>
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="110.26" height="119.26" viewBox="0 0 110.26 119.26">
                                                            <path d="M108.1,119.16c-.26-8.6.74-17.23-2.14-25.7-3.74-11-11.48-17.58-22.09-21.22a143.36,143.36,0,0,0-15.71-4.77c-13.36-2.91-20.41-12-24.85-24-2.92-7.91-4.26-16.4-8.89-23.69A35.27,35.27,0,0,0,10,3.33C6.74,2.74,3.4,2.54.1,2.16c-.61-3.08,1.73-2,3-2,13.17-.06,26.33,0,39.5,0,21.5,0,43,0,64.5-.06,2.5,0,3.07.56,3.06,3.06-.09,37.67,0,75.33-.09,113C110.07,117.43,111.19,119.77,108.1,119.16Z"></path>
                                                            </svg>
                                                        </div>
                                                    </div>
                                                </article>	
                                            </div>
                                            <!-- Slide2 -->
                                            <div class="swiper-slide">
                                                <article class="pbmit-testimonial-style-2">
                                                    <div class="pbminfotech-post-item">
                                                        <div class="pbminfotech-box-content">
                                                            <div class="pbminfotech-box-content-inner">
                                                                <div class="pbminfotech-box-star-ratings">
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1"></i>
                                                                </div>			
                                                                <blockquote class="pbminfotech-testimonial-text">
                                                                    <p>“Passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which evenhtly believable.</p>
                                                                </blockquote>
                                                                <div class="pbminfotech-box-author">
                                                                    <h3 class="pbminfotech-box-title">Dylan Wang</h3>
                                                                    <div class="pbminfotech-testimonial-detail">Manager</div>
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="110.26" height="119.26" viewBox="0 0 110.26 119.26">
                                                            <path d="M108.1,119.16c-.26-8.6.74-17.23-2.14-25.7-3.74-11-11.48-17.58-22.09-21.22a143.36,143.36,0,0,0-15.71-4.77c-13.36-2.91-20.41-12-24.85-24-2.92-7.91-4.26-16.4-8.89-23.69A35.27,35.27,0,0,0,10,3.33C6.74,2.74,3.4,2.54.1,2.16c-.61-3.08,1.73-2,3-2,13.17-.06,26.33,0,39.5,0,21.5,0,43,0,64.5-.06,2.5,0,3.07.56,3.06,3.06-.09,37.67,0,75.33-.09,113C110.07,117.43,111.19,119.77,108.1,119.16Z"></path>
                                                            </svg>
                                                        </div>
                                                    </div>
                                                </article>	
                                            </div>
                                            <!-- Slide3 -->
                                            <div class="swiper-slide">
                                                <article class="pbmit-testimonial-style-2">
                                                    <div class="pbminfotech-post-item">
                                                        <div class="pbminfotech-box-content">
                                                            <div class="pbminfotech-box-content-inner">
                                                                <div class="pbminfotech-box-star-ratings">
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                </div>			
                                                                <blockquote class="pbminfotech-testimonial-text">
                                                                    <p>“Passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which evenhtly believable.</p>
                                                                </blockquote>
                                                                <div class="pbminfotech-box-author">
                                                                    <h3 class="pbminfotech-box-title">Naomi Violet</h3>
                                                                    <div class="pbminfotech-testimonial-detail">Manager</div>
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="110.26" height="119.26" viewBox="0 0 110.26 119.26">
                                                            <path d="M108.1,119.16c-.26-8.6.74-17.23-2.14-25.7-3.74-11-11.48-17.58-22.09-21.22a143.36,143.36,0,0,0-15.71-4.77c-13.36-2.91-20.41-12-24.85-24-2.92-7.91-4.26-16.4-8.89-23.69A35.27,35.27,0,0,0,10,3.33C6.74,2.74,3.4,2.54.1,2.16c-.61-3.08,1.73-2,3-2,13.17-.06,26.33,0,39.5,0,21.5,0,43,0,64.5-.06,2.5,0,3.07.56,3.06,3.06-.09,37.67,0,75.33-.09,113C110.07,117.43,111.19,119.77,108.1,119.16Z"></path>
                                                            </svg>
                                                        </div>
                                                    </div>
                                                </article>
                                            </div>
                                            <!-- Slide4 -->
                                            <div class="swiper-slide">
                                                <article class="pbmit-testimonial-style-2">
                                                    <div class="pbminfotech-post-item">
                                                        <div class="pbminfotech-box-content">
                                                            <div class="pbminfotech-box-content-inner">
                                                                <div class="pbminfotech-box-star-ratings">
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                </div>			
                                                                <blockquote class="pbminfotech-testimonial-text">
                                                                    <p>“Passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which evenhtly believable.</p>
                                                                </blockquote>
                                                                <div class="pbminfotech-box-author">
                                                                    <h3 class="pbminfotech-box-title">Parsons William</h3>
                                                                    <div class="pbminfotech-testimonial-detail">Co Founder</div>
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="110.26" height="119.26" viewBox="0 0 110.26 119.26">
                                                            <path d="M108.1,119.16c-.26-8.6.74-17.23-2.14-25.7-3.74-11-11.48-17.58-22.09-21.22a143.36,143.36,0,0,0-15.71-4.77c-13.36-2.91-20.41-12-24.85-24-2.92-7.91-4.26-16.4-8.89-23.69A35.27,35.27,0,0,0,10,3.33C6.74,2.74,3.4,2.54.1,2.16c-.61-3.08,1.73-2,3-2,13.17-.06,26.33,0,39.5,0,21.5,0,43,0,64.5-.06,2.5,0,3.07.56,3.06,3.06-.09,37.67,0,75.33-.09,113C110.07,117.43,111.19,119.77,108.1,119.16Z"></path>
                                                            </svg>
                                                        </div>
                                                    </div>
                                                </article>
                                            </div>
                                            <!-- Slide5 -->
                                            <div class="swiper-slide">
                                                <article class="pbmit-testimonial-style-2">
                                                    <div class="pbminfotech-post-item">
                                                        <div class="pbminfotech-box-content">
                                                            <div class="pbminfotech-box-content-inner">
                                                                <div class="pbminfotech-box-star-ratings">
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                </div>			
                                                                <blockquote class="pbminfotech-testimonial-text">
                                                                    <p>“I would recommend practitioners at this center to everyone! They are great to work with and are excellemt trainers. Thank you all!”</p>
                                                                </blockquote>
                                                                <div class="pbminfotech-box-author">
                                                                    <h3 class="pbminfotech-box-title">Ariana Green</h3>
                                                                    <div class="pbminfotech-testimonial-detail">Satisfied Client</div>
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="110.26" height="119.26" viewBox="0 0 110.26 119.26">
                                                            <path d="M108.1,119.16c-.26-8.6.74-17.23-2.14-25.7-3.74-11-11.48-17.58-22.09-21.22a143.36,143.36,0,0,0-15.71-4.77c-13.36-2.91-20.41-12-24.85-24-2.92-7.91-4.26-16.4-8.89-23.69A35.27,35.27,0,0,0,10,3.33C6.74,2.74,3.4,2.54.1,2.16c-.61-3.08,1.73-2,3-2,13.17-.06,26.33,0,39.5,0,21.5,0,43,0,64.5-.06,2.5,0,3.07.56,3.06,3.06-.09,37.67,0,75.33-.09,113C110.07,117.43,111.19,119.77,108.1,119.16Z"></path>
                                                            </svg>
                                                        </div>
                                                    </div>
                                                </article>
                                            </div>
                                            <!-- Slide6 -->
                                            <div class="swiper-slide">
                                                <article class="pbmit-testimonial-style-2">
                                                    <div class="pbminfotech-post-item">
                                                        <div class="pbminfotech-box-content">
                                                            <div class="pbminfotech-box-content-inner">
                                                                <div class="pbminfotech-box-star-ratings">
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                    <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                                </div>			
                                                                <blockquote class="pbminfotech-testimonial-text">
                                                                    <p>“I would recommend practitioners at this center to everyone! They are great to work with and are excellemt trainers. Thank you all!”</p>
                                                                </blockquote>
                                                                <div class="pbminfotech-box-author">
                                                                    <h3 class="pbminfotech-box-title">Justin Aria</h3>
                                                                    <div class="pbminfotech-testimonial-detail">Customer</div>
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="110.26" height="119.26" viewBox="0 0 110.26 119.26">
                                                            <path d="M108.1,119.16c-.26-8.6.74-17.23-2.14-25.7-3.74-11-11.48-17.58-22.09-21.22a143.36,143.36,0,0,0-15.71-4.77c-13.36-2.91-20.41-12-24.85-24-2.92-7.91-4.26-16.4-8.89-23.69A35.27,35.27,0,0,0,10,3.33C6.74,2.74,3.4,2.54.1,2.16c-.61-3.08,1.73-2,3-2,13.17-.06,26.33,0,39.5,0,21.5,0,43,0,64.5-.06,2.5,0,3.07.56,3.06,3.06-.09,37.67,0,75.33-.09,113C110.07,117.43,111.19,119.77,108.1,119.16Z"></path>
                                                            </svg>
                                                        </div>
                                                    </div>
                                                </article>	
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="container">
                        <div class="testimonial-wrapper">
                            <div class="testimonial-swiper-arrow d-inline-flex flex-row-reverse"></div> 
                            <div class="testimonial-widget-wrap">
                                <div class="pbmit-ihbox pbmit-ihbox-style-2">
                                    <div class="pbmit-ihbox-contents">	
                                        <h2 class="pbmit-element-title">4.82</h2>	
                                        <div class="pbmit-icon-wrap">		
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-image">
                                                    <img src="images/homepage-3/rating-star.webp" alt="">
                                                </div>
                                            </div>		
                                            <h4 class="pbmit-element-subtitle">2488 Rating</h4>
                                        </div>
                                    </div>
                                    <div class="pbmit-content-wrap"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Testimonial End -->


                <!-- Tween-effect Start -->
                <section class="tween-effect">
                    <div class="container">
                        <div class="tween-effect-section-two pbmit-bg-color-blackish">
                            <div class="row">
                                <div class="col-md-3 tween-effect-left-col">
                                    <div class="pbmit-tween-effect-style-1">
                                        <div class="pbmit-tween-effect" data-x-start="0" data-x-end="0" data-y-start="0" data-y-end="20" data-scale-x-start="1" data-scale-x-end=" 1" data-skew-x-start=" 0deg" data-skew-x-end="0deg" data-skew-y-start=" 0deg" data-skew-y-end=" 0deg" data-rotate-x-start="0" data-rotate-x-end="-4">
                                            <img src="images/homepage-2/bg/ad-img-01.png" class="img-fluid" alt="">
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6 tween-effect-center-col">
                                    <div class="tween-effect-wrap">
                                        <div class="pbmit-heading-subheading  text-center animation-style2">
                                            <h2 class="pbmit-title">Mobile App Coming Soon!</h2>
                                            <div class="pbmit-heading-desc">Our app will help you find the nearest charging stations, check availability, and plan your trips smarter.
                                                Follow us for updates - launching soon on App Store and Google Play!</div>
                                        </div>
                                        <div class="tween-effect-btn">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="tween-effect-contant pbmit-bg-color-secondary">
                                                        <div class="pbmit-ihbox pbmit-ihbox-style-9">
                                                            <div class="pbmit-ihbox-box">
                                                                <div class="pbmit-ihbox-icon">
                                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                                        <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-apple"></i>
                                                                        </div>
                                                                    </div>
                                                                </div>	
                                                                <div class="pbmit-ihbox-contents">
                                                                    <div class="pbmit-heading-desc">Coming Soon on</div>		
                                                                    <h2 class="pbmit-element-title">
                                                                        <a href="#">
                                                                            <span class="pbmit-button-text">App Store</span>
                                                                            <span class="pbmit-button-icon-wrapper">
                                                                                <span class="pbmit-button-icon">
                                                                                    <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                                </span>
                                                                            </span>
                                                                        </a>
                                                                    </h2>	
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="tween-effect-contant pbmit-bg-color-global">
                                                        <div class="pbmit-ihbox pbmit-ihbox-style-9">
                                                            <div class="pbmit-ihbox-box">
                                                                <div class="pbmit-ihbox-icon">
                                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                                        <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-google-play"></i>
                                                                        </div>
                                                                    </div>
                                                                </div>	
                                                                <div class="pbmit-ihbox-contents">
                                                                    <div class="pbmit-heading-desc">Coming Soon on </div>		
                                                                    <h2 class="pbmit-element-title">
                                                                        <a href="#">
                                                                            <span class="pbmit-button-text">Google Play</span>
                                                                            <span class="pbmit-button-icon-wrapper">
                                                                                <span class="pbmit-button-icon">
                                                                                    <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                                </span>
                                                                            </span>
                                                                        </a>
                                                                    </h2>	
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 tween-effect-right-col">
                                    <div class="pbmit-tween-effect-style-1">
                                        <div class="pbmit-tween-effect" data-x-start="0" data-x-end="0" data-y-start="0" data-y-end="-20" data-scale-x-start="1" data-scale-x-end=" 1" data-skew-x-start=" 0deg" data-skew-x-end="0deg" data-skew-y-start=" 0deg" data-skew-y-end=" 0deg" data-rotate-x-start="0" data-rotate-x-end="0" style="transform: translate(0%, -12.0906%) translate3d(0px, 0px, 0px);">
                                            <img src="images/homepage-2/bg/ad-img-02.png" class="img-fluid" alt="">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>	
                <!-- Tween-effect End -->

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

            <!-- Search Box Start Here -->
            <div class="pbmit-search-overlay">
                <div class="pbmit-icon-close">
                    <svg class="qodef-svg--close qodef-m" xmlns="http://www.w3.org/2000/svg" width="28.163" height="28.163" viewBox="0 0 26.163 26.163">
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

        </div>
        <!-- Page Wrapper End -->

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
                            d.innerHTML = "window.__CF$cv$params={r:'98094c977a59fd02',t:'MTc1ODExOTQwMi4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                            var e = document.onreadystatechange || function () {};
                            document.onreadystatechange = function (b) {
                                e(b);
                                'loading' !== document.readyState && (document.onreadystatechange = e, c())
                            }
                        }
                    }
                })();</script><script defer src="https://static.cloudflareinsights.com/beacon.min.js/vcd15cbe7772f49c399c6a5babf22c1241717689176015" integrity="sha512-ZpsOmlRQV6y907TI0dKBHq9Md29nnaEIPlkf84rnaERnq6zvWvPUqr2ft8M1aS28oN72PdrCzSjY4U6VaAw1EQ==" data-cf-beacon='{"rayId":"98094c977a59fd02","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}' crossorigin="anonymous"></script>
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

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/about-us.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:02 GMT -->
</html>
