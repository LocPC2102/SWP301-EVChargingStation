<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!doctype html>
<html class="no-js" lang="en">

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Evgrid Demo1 – EV Charging Station HTML Template</title>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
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

            .pbmit-avatar-trigger.active i {
                transform: rotate(180deg);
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

            /* Sign In Button Styles - Updated */
            .pbmit-sign-in-btn {
                margin-right: 15px;
            }

            .pbmit-sign-in-btn .pbmit-btn {
                padding: 8px 20px;
                font-size: 14px;
                font-weight: 500;
                border: 2px solid #22c55e; /* Viền màu xanh lá */
                border-radius: 25px;
                color: #22c55e; /* Chữ màu xanh lá */
                background: transparent; /* Background trong suốt */
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 8px;
            }

            .pbmit-sign-in-btn .pbmit-btn:hover {
                background: #22c55e; /* Hover fill background màu xanh lá */
                color: #fff; /* Hover chữ chuyển thành trắng */
                border-color: #22c55e; /* Giữ viền màu xanh lá */
                transform: translateY(-2px);
                box-shadow: 0 4px 15px rgba(34, 197, 94, 0.3);
            }

            .pbmit-sign-in-btn .pbmit-btn i {
                font-size: 16px;
                color: inherit; /* Icon cùng màu với chữ */
            }

            /* Sticky header styles for Sign In button */
            .site-header.pbmit-header-style-sticky .pbmit-sign-in-btn .pbmit-btn {
                border-color: #22c55e; /* Viền xanh lá khi sticky */
                color: #22c55e; /* Chữ xanh lá khi sticky */
                background: transparent; /* Background trong suốt khi sticky */
            }

            .site-header.pbmit-header-style-sticky .pbmit-sign-in-btn .pbmit-btn:hover {
                background: #22c55e; /* Hover fill xanh lá khi sticky */
                color: #fff; /* Hover chữ trắng khi sticky */
                border-color: #22c55e;
                box-shadow: 0 4px 15px rgba(34, 197, 94, 0.3);
            }

            /* Responsive */
            @media (max-width: 768px) {
                .pbmit-sign-in-btn {
                    margin-right: 10px;
                }

                .pbmit-sign-in-btn .pbmit-btn {
                    padding: 6px 15px;
                    font-size: 13px;
                }

                .pbmit-sign-in-btn .pbmit-btn-text {
                    display: none;
                }

                .pbmit-sign-in-btn .pbmit-btn i {
                    margin: 0;
                }
            }
        </style>
    </head>
    <body>

        <!-- page wrapper -->
        <div class="page-wrapper">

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
                                                    <li class="active">
                                                        <a href="index-2.jsp">Home</a>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="about-us.jsp">About us</a>
                                                        <ul>
                                                            <li><a href="our-history.jsp">Our History</a></li>
                                                            <li><a href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans</a></li>
                                                    </li>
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
                                                             margin-right: 15px;">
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
                <div class="pbmit-slider-area pbmit-slider-one">
                    <div class="swiper-slider" data-autoplay="true" data-loop="true" data-dots="true" data-arrows="false"
                         data-columns="1" data-margin="0" data-effect="fade">
                        <div class="swiper-wrapper">
                            <!-- Slide1 -->
                            <div class="swiper-slide">
                                <div class="pbmit-slider-item">
                                    <div class="pbmit-slider-bg"
                                         style="background-image: url(images/banner-slider-img/demo1-slide01.png);"></div>
                                    <div class="container">
                                        <div class="row">
                                            <div class="col-md-10">
                                                <div class="pbmit-slider-content">
                                                    <h5 class="pbmit-sub-title transform-top transform-delay-1">Smart EV
                                                        charging </h5>
                                                    <h2 class="pbmit-title transform-left transform-delay-3">EV chargers for
                                                        individuals <br> and businesses</h2>
                                                    <div class="pbmit-desc transform-bottom transform-delay-4">
                                                        We all need a little space to grow. Give yourself the space you need
                                                        to find your inner you.
                                                    </div>
                                                    <div class="pbmit-button transform-bottom transform-delay-5">
                                                        <a class="pbmit-btn" href="#">
                                                            <span class="pbmit-button-text">Talk to an expert</span>
                                                            <span class="pbmit-button-icon-wrapper">
                                                                <span class="pbmit-button-icon">
                                                                    <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                </span>
                                                            </span>
                                                        </a>
                                                    </div>
                                                    <div class="charge-icon-image transform-center transform-delay-2">
                                                        <img src="images/banner-slider-img/slider1-charge.webp" alt="">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- Slide2 -->
                            <div class="swiper-slide">
                                <div class="pbmit-slider-item">
                                    <div class="pbmit-slider-bg"
                                         style="background-image: url(images/banner-slider-img/demo1-slide02.png);"></div>
                                    <div class="container">
                                        <div class="row">
                                            <div class="col-md-10">
                                                <div class="pbmit-slider-content">
                                                    <h5 class="pbmit-sub-title transform-top transform-delay-1">Improve your
                                                        Drive</h5>
                                                    <h2 class="pbmit-title transform-left transform-delay-3">Leverage The
                                                        Potential <br> of the Future.</h2>
                                                    <div class="pbmit-desc transform-bottom transform-delay-4">
                                                        Although they won't blow up the market, electric automobiles will
                                                        gradually get better.
                                                    </div>
                                                    <div class="pbmit-button transform-bottom transform-delay-5">
                                                        <a class="pbmit-btn" href="#">
                                                            <span class="pbmit-button-text">Talk to an expert</span>
                                                            <span class="pbmit-button-icon-wrapper">
                                                                <span class="pbmit-button-icon">
                                                                    <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                </span>
                                                            </span>
                                                        </a>
                                                    </div>
                                                    <div class="charge-icon-image transform-center transform-delay-2">
                                                        <img src="images/banner-slider-img/slider1-charge.webp" alt="">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- Slide3 -->
                            <div class="swiper-slide">
                                <div class="pbmit-slider-item">
                                    <div class="pbmit-slider-bg"
                                         style="background-image: url(images/banner-slider-img/demo1-slide03.png);"></div>
                                    <div class="container">
                                        <div class="row">
                                            <div class="col-md-10">
                                                <div class="pbmit-slider-content">
                                                    <h5 class="pbmit-sub-title transform-top transform-delay-1">Your Nature
                                                        Friend.</h5>
                                                    <h2 class="pbmit-title transform-left transform-delay-3">Where The
                                                        energy and <br> Excitement Collide</h2>
                                                    <div class="pbmit-desc transform-bottom transform-delay-4">
                                                        The future of transportation will be electric vehicles. We must make
                                                        the shift, and it must be sustainable.
                                                    </div>
                                                    <div class="pbmit-button transform-bottom transform-delay-5">
                                                        <a class="pbmit-btn" href="#">
                                                            <span class="pbmit-button-text">Talk to an expert</span>
                                                            <span class="pbmit-button-icon-wrapper">
                                                                <span class="pbmit-button-icon">
                                                                    <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                </span>
                                                            </span>
                                                        </a>
                                                    </div>
                                                    <div class="charge-icon-image transform-center transform-delay-2">
                                                        <img src="images/banner-slider-img/slider1-charge.webp" alt="">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </header>
            <!-- Header Main Area End Here -->

            <!-- page content -->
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
                                            We've been helping <span>cities, utilities, automakers, EVSE suppliers<br> and commercial businesses</span> take advantage of clean energy<br> benefits that smart charging infrastructure affords.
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

                <!-- Service Start --> 
                <section class="service-section-one section-md pbmit-bg-color-global pbmit-extend-animation">
                    <div class="service-wrap">
                        <div class="container pbmit-col-stretched-yes pbmit-col-right">
                            <div class="position-relative">
                                <div class="pbmit-heading-subheading animation-style2">
                                    <h4 class="pbmit-subtitle">
                                        Charging Solutions That Suit Everyone
                                    </h4>
                                    <h2 class="pbmit-title">Choose Your Way of Charging</h2>
                                </div>
                            </div>
                            <div class="pbmit-col-stretched-right">
                                <div class="swiper-slider" data-autoplay="false" data-loop="true" data-dots="true" data-arrows="false" data-columns="3.6" data-margin="30" data-effect="slide">
                                    <div class="swiper-wrapper">
                                        <!-- Slide1 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-01.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="service-details.jsp" rel="tag">Charging</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="service-details.jsp">Home Charging</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="service-details.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="service-details.jsp"></a>
                                            </article>	
                                        </div>
                                        <!-- Slide2 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-02.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-residental.jsp" rel="tag">Corporate</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-residental.jsp">Residential Premises</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-residental.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-residental.jsp"></a>
                                            </article>
                                        </div>
                                        <!-- Slide3 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-03.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-retail.jsp" rel="tag">Eco Fuel</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-retail.jsp">Retail & Hospitality</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-retail.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-retail.jsp"></a>
                                            </article>	
                                        </div>
                                        <!-- Slide4 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-04.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-commercial.jsp" rel="tag">Electric</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-commercial.jsp">Commercial Area</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-commercial.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-commercial.jsp"></a>
                                            </article>
                                        </div>
                                        <!-- Slide5 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-05.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-detail-public.jsp" rel="tag">EV Cars</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-detail-public.jsp">Public Stations</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-detail-public.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-detail-public.jsp"></a>
                                            </article>
                                        </div>
                                        <!-- Slide6 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-06.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-E.jsp" rel="tag">Ev Station</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-E.jsp">E-Commerce</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-E.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-E.jsp"></a>
                                            </article>	
                                        </div>
                                        <!-- Slide7 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-07.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-Ev.jsp" rel="tag">Solar Energy</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-Ev.jsp">Ev Component</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-Ev.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-Ev.jsp"></a>
                                            </article>	
                                        </div>
                                        <!-- Slide8 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-08.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-potential.jsp" rel="tag">Corporate</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-potential.jsp">Potential Buyers</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-potential.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-potential.jsp"></a>
                                            </article>	
                                        </div>
                                        <!-- Slide9 -->
                                        <div class="swiper-slide">
                                            <article class="pbmit-service-style-2">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-content">
                                                        <div class="pbmit-service-image-wrapper">
                                                            <div class="pbmit-featured-img-wrapper">
                                                                <div class="pbmit-featured-wrapper">
                                                                    <img src="images/homepage-1/service/service-img-09.jpg" alt="">
                                                                </div>
                                                            </div>
                                                            <svg xmlns="http://www.w3.org/2000/svg" width="119.09" height="112.42" viewBox="0 0 119.09 112.42">
                                                            <path d="M.05,110.13a85.42,85.42,0,0,0,20.78-2c12.23-2.83,20.86-9.88,25.28-21.69,2.55-6.82,4.71-13.79,7.13-20.66C57,55,64.39,48,75.55,45.07c5-1.31,9.92-2.7,14.82-4.26,17.66-5.65,25.37-15.63,26.55-34.2.14-2.16.09-4.32.13-6.48,2.5-.63,2,1.17,2,2.5q0,17.75,0,35.5v74q-57.75,0-115.5-.07C2.34,112.05-.42,113.66.05,110.13Z"></path>
                                                            </svg>
                                                        </div>
                                                        <div class="pbmit-service-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station"></i>
                                                        </div>
                                                        <div class="pbmit-content-box">
                                                            <div class="pbmit-serv-cat">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-component.jsp" rel="tag">Electric</a>
                                                            </div>
                                                            <h3 class="pbmit-service-title">
                                                                <a href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-component.jsp">Component Battery</a>
                                                            </h3>
                                                            <div class="pbmit-service-description">
                                                                <p>Home is Most popular location to charge an EV, with more than 64% of current EV</p>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <a class="pbmit-service-btn" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-component.jsp" title="Home Charging">
                                                        <span class="pbmit-button-icon-wrapper">
                                                            <span class="pbmit-button-icon">
                                                                <i class="pbmit-base-icon-black-arrow-1"></i>
                                                            </span>
                                                        </span>
                                                    </a>
                                                </div>
                                                <a class="pbmit-link" href="http://127.0.0.1:5501/evgrid-demo.pbminfotech.com/html-demo/service-details-component.jsp"></a>
                                            </article>	
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Service End -->

                <!-- About start -->
                <section class="about-section-one section-md">
                    <div class="about-contant">
                        <div class="container">
                            <div class="pbmit-ele-header-align-center">
                                <div class="pbmit-heading-subheading animation-style2 text-center">
                                    <h4 class="pbmit-subtitle">
                                        <span></span>
                                        Making mobility sustainable
                                    </h4>
                                    <h2 class="pbmit-title">Why choose EV charging?</h2>
                                </div>	
                            </div>
                            <div class="row g-0">
                                <div class="col-md-5 about-one-col-1">
                                    <div class="about-widget-wrap">
                                        <div class="pbmit-ihbox-style-14">
                                            <div class="pbmit-ihbox-headingicon">
                                                <h4 class="pbmit-element-subtitle">Why Evcharge</h4>			
                                                <div class="pbmit-ihbox-contents">
                                                    <h2 class="pbmit-element-title">Scalable Charging Solutions that<br> Grows with you.</h2>		
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 about-one-col-2">
                                    <div class="about-fid-wrap pbmit-bg-color-global">
                                        <div class="pbminfotech-ele-fid-style-5">
                                            <div class="pbmit-fld-contents">
                                                <h4 class="pbmit-fid-inner">
                                                    <span class="pbmit-fid-before"></span>
                                                    <span class="pbmit-number-rotate numinate" data-appear-animation="animateDigits" data-from="0" data-to="500" data-interval="5" data-before="" data-before-style="" data-after="" data-after-style="">500</span>
                                                    <span class="pbmit-fid"><sup>K</sup></span>
                                                </h4>
                                                <div class="pbmit-fid-icon-title">		
                                                    <h3 class="pbmit-fid-title">Charging stations installed <br>worldwide.</h3>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 about-one-col-3">
                                    <div class="about-video">
                                        <iframe class="elementor-video" allowfullscreen="" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" title="EVgrid - Animation Video" width="640" height="360" src="https://www.youtube.com/embed/MaJYmMTgFCM?controls=0&amp;rel=0&amp;playsinline=0&amp;modestbranding=0&amp;autoplay=1&amp;enablejsapi=1&amp;origin=https%3A%2F%2Fevgrid-demo.pbminfotech.com&amp;widgetid=1" id="widget2"></iframe>
                                    </div>
                                </div>
                            </div>
                            <div class="row g-0 mt-2">
                                <div class="col-md-3 about-one-bottom-col-1">
                                    <div class="ihbox-wrap">
                                        <div class="ihbox-background-overlay"></div>
                                        <div class="pbmit-ihbox-style-12">
                                            <div class="pbmit-ihbox-headingicon">
                                                <div class="pbmit-ihbox-icon">
                                                    <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-icon">
                                                        <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-renewable-energy"></i>
                                                        </div>
                                                    </div>
                                                </div>	
                                                <div class="pbmit-ihbox-contents">
                                                    <h2 class="pbmit-element-title">How outgrid Transformed Our Business.</h2>		
                                                    <div class="pbmit-ihbox-btn">
                                                        <a class="pbmit-btn pbmit-btn-white" href="portfolio-detail-style-02.jsp">
                                                            <span class="pbmit-button-text">Read Case Study</span>	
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
                                    </div>
                                </div>
                                <div class="col-md-3 about-one-bottom-col-2">
                                    <div class="widget-wrap">
                                        <div class="pbminfotech-ele-fid-style-4">
                                            <div class="pbmit-fld-contents">
                                                <div class="pbmit-circle-outer" data-digit="80" data-fill="#54bf66" data-emptyfill="#232323" data-before="" data-after="<sup>%</sup>" data-thickness="6" data-size="115">
                                                    <div class="pbmit-circle">
                                                        <div class="pbmit-fid-inner">
                                                            <span class="pbmit-fid-before"></span>
                                                            <span class="pbmit-number-rotate numinate" data-appear-animation="animateDigits" data-from="0" data-to="80" data-interval="5" data-before="" data-before-style="" data-after="" data-after-style="">80</span>
                                                            <span class="pbmit-fid"><sup>%</sup></span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="pbmit-fid-sub">
                                                    <h3 class="pbmit-fid-title">Charging stations installed worldwide.</h3>
                                                </div>
                                            </div>
                                        </div> 
                                    </div>
                                </div>
                                <div class="col-md-3 about-one-bottom-col-3">
                                    <div class="about-wrap">
                                        <div class="about-widget">
                                            <div class="pbmit-custom-heading -align animation-style4">
                                                <h2 class="pbmit-element-title">Optimize your energy usage <br>and save on costs.</h2>
                                            </div>
                                        </div>
                                        <div class="about-one-button">
                                            <a class="pbmit-btn pbmit-btn-blackish" href="about-us.jsp">
                                                <span class="pbmit-button-text">Know More</span>	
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
                        </div>
                    </div>
                </section>
                <!-- About End -->

                <!-- Sidebar Start --> 
                <section class="sidebar-section-one">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-6 sidebar-left-col pbmit-sticky-column">
                                <div class="theiaStickySidebar">
                                    <div class="sidebar-image">
                                        <img src="images/homepage-1/bg/about-img-01.jpg" class="img-fluid" alt="">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 sidebar-right-col">
                                <div class="sidebar-wrap">
                                    <div class="pbmit-heading-subheading animation-style2">
                                        <h4 class="pbmit-subtitle">
                                            <span></span>
                                            Easy Step to charging vehicle
                                        </h4>
                                        <h2 class="pbmit-title">Some easy steps to vehicle
                                            charging solution!</h2>
                                    </div>
                                    <div class="row">
                                        <article class="pbmit-miconheading-style-10 col-md-12">
                                            <div class="pbmit-ihbox pbmit-ihbox-style-10">
                                                <div class="pbmit-ihbox-box">
                                                    <div class="pbmit-ihbox-icon">
                                                        <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-text">01</div>
                                                    </div>	
                                                    <div class="pbmit-ihbox-contents">
                                                        <h2 class="pbmit-element-title">Requirements check</h2>
                                                        <div class="pbmit-heading-desc">Ensure your vehicle and charging station meet the basic requirements before starting.</div>			
                                                    </div>
                                                </div>						
                                            </div>
                                        </article>
                                        <article class="pbmit-miconheading-style-10 col-md-12">
                                            <div class="pbmit-ihbox pbmit-ihbox-style-10">
                                                <div class="pbmit-ihbox-box">
                                                    <div class="pbmit-ihbox-icon">
                                                        <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-text">02</div>
                                                    </div>	
                                                    <div class="pbmit-ihbox-contents">
                                                        <h2 class="pbmit-element-title">Solution Proposal</h2>
                                                        <div class="pbmit-heading-desc">Get the best charging solution tailored to your vehicle's needs.</div>			
                                                    </div>
                                                </div>						
                                            </div>
                                        </article>
                                        <article class="pbmit-miconheading-style-10 col-md-12">
                                            <div class="pbmit-ihbox pbmit-ihbox-style-10">
                                                <div class="pbmit-ihbox-box">
                                                    <div class="pbmit-ihbox-icon">
                                                        <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-text">03</div>
                                                    </div>	
                                                    <div class="pbmit-ihbox-contents">
                                                        <h2 class="pbmit-element-title">Technical Inspection</h2>
                                                        <div class="pbmit-heading-desc">Verify safety and technical standards before installation and use.</div>			
                                                    </div>
                                                </div>						
                                            </div>
                                        </article>
                                        <article class="pbmit-miconheading-style-10 col-md-12">
                                            <div class="pbmit-ihbox pbmit-ihbox-style-10">
                                                <div class="pbmit-ihbox-box">
                                                    <div class="pbmit-ihbox-icon">
                                                        <div class="pbmit-ihbox-icon-wrapper pbmit-ihbox-icon-type-text">04</div>
                                                    </div>	
                                                    <div class="pbmit-ihbox-contents">
                                                        <h2 class="pbmit-element-title">Installation and Support</h2>
                                                        <div class="pbmit-heading-desc">Enjoy ongoing support for hassle-free charging.</div>			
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
                <!-- Sidebar End -->

                <!-- Pricing Plan Start --> 
                <section class="pricing-plan section-md">
                    <div class="pricing-plan-wrap">
                        <div class="container">
                            <div class=" pbminfotech-ele-ptable-style-1">
                                <div class="pbmit-heading-subheading text-center animation-style2">
                                    <h4 class="pbmit-subtitle">
                                        <span></span>
                                        Smart EV Charging Pack
                                    </h4>
                                    <h2 class="pbmit-title">Choose your way of packages</h2>
                                </div>
                                <div class="row">
                                    <div class="pbmit-ptable-col col-lg-4 col-md-6 col-sm-12">
                                        <div class="pbmit-pricing-table-box">
                                            <div class="pbmit-head-wrap">
                                                <h3 class="pbminfotech-ptable-heading">Standard</h3>
                                                <div class="pbmit-price-wrapper">
                                                    <div class="pbmit-ptable-price-w">
                                                        <div class="pbminfotech-ptable-symbol">$</div>
                                                        <div class="pbminfotech-ptable-price">27</div>
                                                    </div>
                                                    <div class="pbminfotech-ptable-frequency">/mo</div>
                                                </div>
                                            </div>
                                            <div class="pbmit-ptable-inner">
                                                <div class="pbmit-ptable-lines-w">
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Individuals & small business
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        100 kWh included
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Access to AC (~ 22 kW) stations
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Email support
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Monthly updates
                                                    </div>
                                                </div>
                                                <div class="pbmit-button">
                                                    <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans">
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
                                    <div class="pbmit-pricing-table-featured-col pbmit-ptable-col col-lg-4 col-md-6 col-sm-12">
                                        <div class="pbmit-pricing-table-box">
                                            <div class="pbmit-head-wrap">
                                                <h3 class="pbminfotech-ptable-heading">Premium</h3>
                                                <div class="pbmit-price-wrapper">
                                                    <div class="pbmit-ptable-price-w">
                                                        <div class="pbminfotech-ptable-symbol">$</div> 
                                                        <div class="pbminfotech-ptable-price">67</div>			
                                                    </div>
                                                    <div class="pbminfotech-ptable-frequency">/mo</div>		
                                                </div>
                                                <div class="pbmit-ptablebox-featured-w">Most Popular</div>	
                                            </div>
                                            <div class="pbmit-ptable-inner">
                                                <div class="pbmit-ptable-lines-w">
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Individuals &amp; small business
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        300 kWh included
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done" style="color: orange"></i>
                                                        Access to AC + DC (50-60 kW) stations
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done" style="color: orange"></i>
                                                        Ability to reserve a charger
                                                    </div>			
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done" style="color: orange"></i>
                                                        Detailed analytics & cost optimization
                                                    </div>		
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Email support (24/7)
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Monthly updates
                                                    </div>		
                                                </div>
                                                <div class="pbmit-button">
                                                    <a class="pbmit-btn" href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans">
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
                                    <div class="pbmit-ptable-col col-lg-4 col-md-6 col-sm-12">
                                        <div class="pbmit-pricing-table-box">
                                            <div class="pbmit-head-wrap">
                                                <h3 class="pbminfotech-ptable-heading">Business Plus</h3>
                                                <div class="pbmit-price-wrapper">
                                                    <div class="pbmit-ptable-price-w">
                                                        <div class="pbminfotech-ptable-symbol">$</div>
                                                        <div class="pbminfotech-ptable-price">137</div>
                                                    </div>
                                                    <div class="pbminfotech-ptable-frequency">/mo</div>
                                                </div>
                                            </div>
                                            <div class="pbmit-ptable-inner">
                                                <div class="pbmit-ptable-lines-w">
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Business
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        800 kWh included
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Full access
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Unlimited use
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Priority maintenance & on-site support
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Email support
                                                    </div>
                                                    <div class="pbmit-ptable-line">
                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                        Monthly updates
                                                    </div>
                                                </div>
                                                <div class="pbmit-button">
                                                    <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans">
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
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Pricing Plan End --> 


                <!-- Static-box Start -->
                <section class="static-box-section-three pbmit-element-static-box-style-1">
                    <div class="container-fluid">
                        <div class="row g-0">
                            <article class="pbmit-static-box-style-1">
                                <div class="pbmit-staticbox-wrapper">
                                    <div class="pbmit-bg-imgbox" style="background-image: url(images/homepage-3/static-box/static-box-img-01.jpg)">
                                        <div class="pbmit-img">
                                            <img src="images/homepage-3/static-box/static-box-img-01.jpg" alt="">
                                        </div>
                                        <h4 class="pbmit-static-box-title">High quality charger</h4>
                                    </div>
                                    <div class="pbmit-content-box">
                                        <div class="pbmit-content-inner">
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                    <i class="pbmit-evgrid-icon pbmit-evgrid-icon-battery"></i>
                                                </div>
                                            </div>			
                                            <h4 class="pbmit-static-box-title">High quality charger</h4>			
                                            <div class="pbmit-static-box-desc">Reliable and durable charging equipment is crucial to ensure safety and 
                                                efficiency. High-quality chargers not only protect vehicles and batteries 
                                                but also provide users with a seamless and dependable charging experience, building trust in electric
                                                mobility</div>		
                                        </div>
                                        <div class="pbmit-static-btn">
                                            <a href="#">
                                                <span class="pbmit-button-text">View Detail</span>
                                                <span class="pbmit-button-icon-wrapper">
                                                    <span class="pbmit-button-icon">
                                                        <i class="pbmit-base-icon-black-arrow-1"></i>
                                                    </span>
                                                </span>
                                            </a>
                                        </div>	
                                    </div>
                                </div>
                            </article>
                            <article class="pbmit-static-box-style-1">
                                <div class="pbmit-staticbox-wrapper">
                                    <div class="pbmit-bg-imgbox" style="background-image: url(images/homepage-3/static-box/static-box-img-02.jpg)">
                                        <div class="pbmit-img">
                                            <img src="images/homepage-3/static-box/static-box-img-02.jpg" alt="">
                                        </div>
                                        <h4 class="pbmit-static-box-title">Renewable Energy</h4>
                                    </div>
                                    <div class="pbmit-content-box">
                                        <div class="pbmit-content-inner">
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                    <i class="pbmit-evgrid-icon pbmit-evgrid-icon-green-energy"></i>
                                                </div>
                                            </div>			
                                            <h4 class="pbmit-static-box-title">Renewable Energy</h4>			
                                            <div class="pbmit-static-box-desc">Renewable energy uses natural resources like sunlight, 
                                                wind, and water to generate clean power. By reducing the reliance on fossil fuels, renewable energy helps protect the environment while promoting 
                                                long-term energy security and efficiency.</div>		
                                        </div>
                                        <div class="pbmit-static-btn">
                                            <a href="#">
                                                <span class="pbmit-button-text">View Detail</span>
                                                <span class="pbmit-button-icon-wrapper">
                                                    <span class="pbmit-button-icon">
                                                        <i class="pbmit-base-icon-black-arrow-1"></i>
                                                    </span>
                                                </span>
                                            </a>
                                        </div>	
                                    </div>
                                </div>
                            </article>
                            <article class="pbmit-static-box-style-1">
                                <div class="pbmit-staticbox-wrapper">
                                    <div class="pbmit-bg-imgbox" style="background-image: url(images/homepage-3/static-box/static-box-img-03.jpg)">
                                        <div class="pbmit-img">
                                            <img src="images/homepage-3/static-box/static-box-img-03.jpg" alt="">
                                        </div>
                                        <h4 class="pbmit-static-box-title">Smart Connected</h4>
                                    </div>
                                    <div class="pbmit-content-box">
                                        <div class="pbmit-content-inner">
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                    <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charging-station-1"></i>
                                                </div>
                                            </div>			
                                            <h4 class="pbmit-static-box-title">Smart Connected</h4>			
                                            <div class="pbmit-static-box-desc">EV Connect is an advanced commercial software designed to seamlessly 
                                                manage and operate a network of EV charging stations. It enables real-time monitoring, smart data analytics,
                                                and efficient control, helping businesses improve reliability, optimize performance, and deliver a better
                                                charging experience for users</div>		
                                        </div>
                                        <div class="pbmit-static-btn">
                                            <a href="#">
                                                <span class="pbmit-button-text">View Detail</span>
                                                <span class="pbmit-button-icon-wrapper">
                                                    <span class="pbmit-button-icon">
                                                        <i class="pbmit-base-icon-black-arrow-1"></i>
                                                    </span>
                                                </span>
                                            </a>
                                        </div>	
                                    </div>
                                </div>
                            </article>
                            <article class="pbmit-static-box-style-1">
                                <div class="pbmit-staticbox-wrapper">
                                    <div class="pbmit-bg-imgbox" style="background-image: url(images/homepage-3/static-box/static-box-img-04.jpg)">
                                        <div class="pbmit-img">
                                            <img src="images/homepage-3/static-box/static-box-img-04.jpg" alt="">
                                        </div>
                                        <h4 class="pbmit-static-box-title">Quick installation</h4>
                                    </div>
                                    <div class="pbmit-content-box">
                                        <div class="pbmit-content-inner">
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                    <i class="pbmit-evgrid-icon pbmit-evgrid-icon-plug-1"></i>
                                                </div>
                                            </div>			
                                            <h4 class="pbmit-static-box-title">Quick installation</h4>			
                                            <div class="pbmit-static-box-desc">All charging stations are equipped with fast chargers, 
                                                allowing customers to quickly power their vehicles and enjoy a smooth charging experience. 
                                                With convenient locations near you, our network makes it easier than ever to access reliable 
                                                EV charging whenever you need it</div>		
                                        </div>
                                        <div class="pbmit-static-btn">
                                            <a href="#">
                                                <span class="pbmit-button-text">View Detail</span>
                                                <span class="pbmit-button-icon-wrapper">
                                                    <span class="pbmit-button-icon">
                                                        <i class="pbmit-base-icon-black-arrow-1"></i>
                                                    </span>
                                                </span>
                                            </a>
                                        </div>	
                                    </div>
                                </div>
                            </article>
                            <article class="pbmit-static-box-style-1">
                                <div class="pbmit-staticbox-wrapper">
                                    <div class="pbmit-bg-imgbox" style="background-image: url(images/homepage-3/static-box/static-box-img-05.jpg)">
                                        <div class="pbmit-img">
                                            <img src="images/homepage-3/static-box/static-box-img-05.jpg" alt="">
                                        </div>
                                        <h4 class="pbmit-static-box-title">Free Support</h4>
                                    </div>
                                    <div class="pbmit-content-box">
                                        <div class="pbmit-content-inner">
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                    <i class="pbmit-evgrid-icon pbmit-evgrid-icon-charge"></i>
                                                </div>
                                            </div>			
                                            <h4 class="pbmit-static-box-title">Free Support</h4>			
                                            <div class="pbmit-static-box-desc">Our commitment goes beyond delivering world-class products 
                                                . With responsive assistance and 
                                                customer care, we ensure every user enjoys a seamless experience and complete peace of mind
                                                with our EV charging solutions</div>		
                                        </div>
                                        <div class="pbmit-static-btn">
                                            <a href="#">
                                                <span class="pbmit-button-text">View Detail</span>
                                                <span class="pbmit-button-icon-wrapper">
                                                    <span class="pbmit-button-icon">
                                                        <i class="pbmit-base-icon-black-arrow-1"></i>
                                                    </span>
                                                </span>
                                            </a>
                                        </div>	
                                    </div>
                                </div>
                            </article>
                            <article class="pbmit-static-box-style-1">
                                <div class="pbmit-staticbox-wrapper">
                                    <div class="pbmit-bg-imgbox" style="background-image: url(images/homepage-3/static-box/static-box-img-06.jpg)">
                                        <div class="pbmit-img">
                                            <img src="images/homepage-3/static-box/static-box-img-06.jpg" alt="">
                                        </div>
                                        <h4 class="pbmit-static-box-title">Access Control</h4>
                                    </div>
                                    <div class="pbmit-content-box">
                                        <div class="pbmit-content-inner">
                                            <div class="pbmit-ihbox-icon">
                                                <div class="pbmit-icon-wrapper pbmit-icon-type-icon">
                                                    <i class="pbmit-evgrid-icon pbmit-evgrid-icon-electric-station"></i>
                                                </div>
                                            </div>			
                                            <h4 class="pbmit-static-box-title">Access Control</h4>			
                                            <div class="pbmit-static-box-desc">Our existing partners already benefit from consistent and 
                                                reliable returns through our network. We are committed to extending the same opportunities 
                                                to new partners, ensuring long-term growth, trust, and shared success in the expanding EV 
                                                charging market</div>		
                                        </div>
                                        <div class="pbmit-static-btn">
                                            <a href="#">
                                                <span class="pbmit-button-text">View Detail</span>
                                                <span class="pbmit-button-icon-wrapper">
                                                    <span class="pbmit-button-icon">
                                                        <i class="pbmit-base-icon-black-arrow-1"></i>
                                                    </span>
                                                </span>
                                            </a>
                                        </div>	
                                    </div>
                                </div>
                            </article>
                        </div>	
                    </div>
                </section>
                <!-- Static-box Start --> 

                <!-- Testimonial Start -->
                <section class="testimonial-section-one pbmit-element-testimonial-style-3">
                    <div class="testimonial-demo">
                        <div class="container p-0">
                            <div class="testimonial-item">
                                <div class="pbmit-tween-efect pbmit-tween-text pbmit-tween-effect-style-1">
                                    <div class="pbmit-tween-effect" data-x-start="0" data-x-end="0" data-y-start="80" data-y-end="0" data-scale-x-start="1" data-scale-x-end=" 1" data-skew-x-start=" 0deg" data-skew-x-end="0deg" data-skew-y-start=" 0deg" data-skew-y-end=" 0deg" data-rotate-x-start="0" data-rotate-x-end="0">
                                        <h3 class="pbmit-element-title">Testimonials</h3>
                                    </div>
                                </div>
                            </div>
                            <div class="pbmit-element-testimonial-style-3">
                                <div class="pbmit-posts-inner">
                                    <div class="swiper-slider pbmit-gallery-top" data-arrows="true">
                                        <div class="swiper-wrapper">
                                            <!-- Slide1 -->
                                            <div class="swiper-slide">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-star-ratings">
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                    </div>											
                                                    <div class="pbminfotech-box-desc">
                                                        <blockquote class="pbminfotech-testimonial-text">
                                                            <p>“We chose long-term partnership because this solution aligns perfectly with our vision for a sustainable future.</p>
                                                        </blockquote>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- Slide2 -->
                                            <div class="swiper-slide">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-star-ratings">
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                    </div>											
                                                    <div class="pbminfotech-box-desc">
                                                        <blockquote class="pbminfotech-testimonial-text">
                                                            <p>“The smart charging solution helps us manage energy efficiently while keeping our transportation services running 24/7.</p>
                                                        </blockquote>
                                                    </div>
                                                </div>	
                                            </div>
                                            <!-- Slide3 -->
                                            <div class="swiper-slide">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-star-ratings">
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                    </div>											
                                                    <div class="pbminfotech-box-desc">
                                                        <blockquote class="pbminfotech-testimonial-text">
                                                            <p>“The system is easy to use, and the professional support makes my daily work much easier.</p>
                                                        </blockquote>
                                                    </div>
                                                </div>	
                                            </div>
                                            <!-- Slide4 -->
                                            <div class="swiper-slide">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-star-ratings">
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                    </div>											
                                                    <div class="pbminfotech-box-desc">
                                                        <blockquote class="pbminfotech-testimonial-text">
                                                            <p>“Thanks to the EV charging stations, our logistics fleet operates more smoothly, saves costs, and stays eco-friendly.</p>
                                                        </blockquote>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- Slide5 -->
                                            <div class="swiper-slide">
                                                <div class="pbminfotech-post-item">
                                                    <div class="pbminfotech-box-star-ratings">
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                        <i class="pbmit-base-icon-star-1 pbmit-active"></i>
                                                    </div>											
                                                    <div class="pbminfotech-box-desc">
                                                        <blockquote class="pbminfotech-testimonial-text">
                                                            <p>“I would recommend practitioners at this center to everyone! They are great to work with and are excellemt trainers. Thank you all!”</p>
                                                        </blockquote>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="swiper-slider pbmit-gallery-thumbs">
                                        <div class="swiper-wrapper">
                                            <!-- Slide1 -->
                                            <div class="swiper-slide">
                                                <div class="pbmit-auther-content">
                                                    <div class="pbminfotech-box-img">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/testimonial/testimonial-img-01.jpg" alt="">
                                                            </div>
                                                        </div>										
                                                    </div>
                                                    <h3 class="pbminfotech-box-title">Hazel Jenkins</h3>
                                                    <div class="pbminfotech-testimonial-detail">Ceo &amp; Founder</div>										
                                                </div>
                                            </div>
                                            <!-- Slide2 -->
                                            <div class="swiper-slide">
                                                <div class="pbmit-auther-content">
                                                    <div class="pbminfotech-box-img">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/testimonial/testimonial-img-02.jpg" alt="">
                                                            </div>
                                                        </div>										
                                                    </div>
                                                    <h3 class="pbminfotech-box-title">Dylan Wang</h3>
                                                    <div class="pbminfotech-testimonial-detail">Manager</div>										
                                                </div>
                                            </div>
                                            <!-- Slide3 -->
                                            <div class="swiper-slide">
                                                <div class="pbmit-auther-content">
                                                    <div class="pbminfotech-box-img">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/testimonial/testimonial-img-03.jpg" alt="">
                                                            </div>
                                                        </div>										
                                                    </div>
                                                    <h3 class="pbminfotech-box-title">Naomi Violet</h3>
                                                    <div class="pbminfotech-testimonial-detail">Staff</div>										
                                                </div>
                                            </div>
                                            <!-- Slide4 -->
                                            <div class="swiper-slide">
                                                <div class="pbmit-auther-content">
                                                    <div class="pbminfotech-box-img">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/testimonial/testimonial-img-04.jpg" alt="">
                                                            </div>
                                                        </div>										
                                                    </div>
                                                    <h3 class="pbminfotech-box-title">Parsons William</h3>
                                                    <div class="pbminfotech-testimonial-detail">Manager</div>										
                                                </div>
                                            </div>
                                            <!-- Slide5 -->
                                            <div class="swiper-slide">
                                                <div class="pbmit-auther-content">
                                                    <div class="pbminfotech-box-img">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/testimonial/testimonial-img-05.jpg" alt="">
                                                            </div>
                                                        </div>										
                                                    </div>
                                                    <h3 class="pbminfotech-box-title">Ariana Green</h3>
                                                    <div class="pbminfotech-testimonial-detail">Satisfied Client</div>										
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-4 testimonial-left-col">
                                    <div class="testimonial-wrap">
                                        <div class="testimonial-image">
                                            <div class="testimonial-widget-container">
                                                <img src="images/homepage-1/bg/rating-star.png" alt="">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4 testimonial-right-col">
                                    <div class="testimonial-wrap">
                                        <div class="testimonial-widget">
                                            <div class="pbmit-custom-heading animation-style4">
                                                <h2 class="pbmit-element-title">Check all 3,583 readers reviews on</h2>
                                            </div>		
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="testimonial-wrap">
                                        <div class="testimonial-contant">
                                            <div class="testimonial-img">
                                                <img src="images/homepage-1/bg/client-logo-page.png" alt="">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Testimonial End -->  

                <!--  Blog Start -->
                <section class="blog-section-one section-lgb">
                    <div class="blog-wrap">
                        <div class="container">
                            <div class="row align-items-center">
                                <div class="col-md-6">
                                    <div class="pbmit-heading-subheading animation-style2">
                                        <h4 class="pbmit-subtitle">
                                            <span></span>
                                            Blogs
                                        </h4>
                                        <h2 class="pbmit-title">Latest News & Articles</h2>
                                    </div>
                                </div>
                                <div class="col-md-6 blog-detail">
                                    <div class="text-xl-end mb-4 mb-xl-0">
                                        <a class="pbmit-btn " href="blog-grid-col-3.jsp">
                                            <span class="pbmit-button-text">See more blogs</span>	
                                            <span class="pbmit-button-icon-wrapper">
                                                <span class="pbmit-button-icon">
                                                    <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                </span>
                                            </span>
                                        </a>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-12 col-xl-6">
                                    <div class="blog-contant">
                                        <article class="pbmit-blog-style-3">
                                            <div class="post-item">
                                                <div class="pbmit-featured-container">
                                                    <div class="pbmit-featured-img-wrapper">
                                                        <div class="pbmit-featured-wrapper">
                                                            <img src="images/homepage-1/blog/blog-img-01.jpg" alt="">
                                                        </div>
                                                    </div>		
                                                    <div class="pbmit-meta-category">
                                                        <a href="blog-single-details.jsp" rel="category tag" style="z-index: 1;">Charging</a>
                                                    </div>	
                                                    <a class="pbmit-link" href="blog-single-details.jsp"></a>
                                                </div>
                                                <div class="pbminfotech-box-wrap">
                                                    <div class="pbminfotech-box-content">
                                                        <h3 class="pbmit-post-title">
                                                            <a href="blog-single-details.jsp">How to Avoid EV Charger High Temperatures</a>
                                                        </h3>
                                                        <div class="pbmit-date-admin-wraper d-flex align-items-center">
                                                            <div class="pbmit-meta-date pbmit-meta-line">
                                                                <span class="pbmit-post-date">
                                                                    <i class="pbmit-base-icon-calendar-3"></i>July  06. 2024
                                                                </span>
                                                            </div>
                                                            <div class="pbmit-meta-author pbmit-meta-line">
                                                                <span class="pbmit-post-author">
                                                                    <i class="pbmit-base-icon-user-3"></i>
                                                                    <span>by</span>evgridpbm
                                                                </span>
                                                            </div>
                                                        </div>
                                                        <div class="pbminfotech-box-desc">
                                                            Makes sense: The average American has spent their life driving around in gas-powered car, filling… 
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </article>
                                    </div>
                                </div>
                                <div class="col-md-12 col-xl-6">
                                    <div class="blog-widget-wrap">
                                        <article class="pbmit-blog-style-2">
                                            <div class="post-item">
                                                <div class="pbminfotech-box-content">
                                                    <div class="pbminfotech-content-inner">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/blog/blog-img-02.jpg" alt="">
                                                            </div>
                                                        </div>	
                                                        <div class="pbmit-meta-wraper">
                                                            <div class="pbmit-content-wrapper">
                                                                <h3 class="pbmit-post-title">
                                                                    <a href="blog-single-details.jsp">Top EV Charging Station Companies in 2024</a>
                                                                </h3>
                                                            </div>
                                                            <div class="pbmit-meta-wraper-inner">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">
                                                                            <i class="pbmit-base-icon-calendar-3"></i>July  06. 2024
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span class="pbmit-post-author">
                                                                        <i class="pbmit-base-icon-user-3"></i>
                                                                        <span>By</span>evgridpbm
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>				
                                                    </div>
                                                </div>
                                            </div>
                                        </article>
                                        <article class="pbmit-blog-style-2">
                                            <div class="post-item">
                                                <div class="pbminfotech-box-content">
                                                    <div class="pbminfotech-content-inner">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/blog/blog-img-03.jpg" alt="">
                                                            </div>
                                                        </div>	
                                                        <div class="pbmit-meta-wraper">
                                                            <div class="pbmit-content-wrapper">
                                                                <h3 class="pbmit-post-title">
                                                                    <a href="blog-single-details.jsp">Electric Vehicle Charging: Solutions & Strategies</a>
                                                                </h3>
                                                            </div>
                                                            <div class="pbmit-meta-wraper-inner">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">
                                                                            <i class="pbmit-base-icon-calendar-3"></i>July  06. 2024
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span class="pbmit-post-author">
                                                                        <i class="pbmit-base-icon-user-3"></i>
                                                                        <span>By</span>evgridpbm
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>				
                                                    </div>
                                                </div>
                                            </div>
                                        </article>
                                        <article class="pbmit-blog-style-2">
                                            <div class="post-item">
                                                <div class="pbminfotech-box-content">
                                                    <div class="pbminfotech-content-inner">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/blog/blog-img-04.jpg" alt="">
                                                            </div>
                                                        </div>	
                                                        <div class="pbmit-meta-wraper">
                                                            <div class="pbmit-content-wrapper">
                                                                <h3 class="pbmit-post-title">
                                                                    <a href="blog-single-details.jsp">Energy resources and smart energy management</a>
                                                                </h3>
                                                            </div>
                                                            <div class="pbmit-meta-wraper-inner">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">
                                                                            <i class="pbmit-base-icon-calendar-3"></i>July  01. 2024
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span class="pbmit-post-author">
                                                                        <i class="pbmit-base-icon-user-3"></i>
                                                                        <span>By</span>evgridpbm
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>				
                                                    </div>
                                                </div>
                                            </div>
                                        </article>
                                        <article class="pbmit-blog-style-2">
                                            <div class="post-item">
                                                <div class="pbminfotech-box-content">
                                                    <div class="pbminfotech-content-inner">
                                                        <div class="pbmit-featured-img-wrapper">
                                                            <div class="pbmit-featured-wrapper">
                                                                <img src="images/homepage-1/blog/blog-img-05.jpg" alt="">
                                                            </div>
                                                        </div>	
                                                        <div class="pbmit-meta-wraper">
                                                            <div class="pbmit-content-wrapper">
                                                                <h3 class="pbmit-post-title">
                                                                    <a href="blog-single-details.jsp">How impacts EV Cybersecurity build your branded</a>
                                                                </h3>
                                                            </div>
                                                            <div class="pbmit-meta-wraper-inner">
                                                                <div class="pbmit-meta-date-wrapper pbmit-meta-line">
                                                                    <div class="pbmit-meta-date">
                                                                        <span class="pbmit-post-date">
                                                                            <i class="pbmit-base-icon-calendar-3"></i>July  01. 2024
                                                                        </span>
                                                                    </div>
                                                                </div>
                                                                <div class="pbmit-meta-author pbmit-meta-line">
                                                                    <span class="pbmit-post-author">
                                                                        <i class="pbmit-base-icon-user-3"></i>
                                                                        <span>By</span>evgridpbm
                                                                    </span>
                                                                </div>
                                                            </div>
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
                <!--  Blog End -->



            </div>
            <!-- page content End -->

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
        <!-- page wrapper End -->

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
                            d.innerHTML = "window.__CF$cv$params={r:'98094c788ecf4e66',t:'MTc1ODExOTM5OC4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                })();</script><script defer src="https://static.cloudflareinsights.com/beacon.min.js/vcd15cbe7772f49c399c6a5babf22c1241717689176015" integrity="sha512-ZpsOmlRQV6y907TI0dKBHq9Md29nnaEIPlkf84rnaERnq6zvWvPUqr2ft8M1aS28oN72PdrCzSjY4U6VaAw1EQ==" data-cf-beacon='{"rayId":"98094c788ecf4e66","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}' crossorigin="anonymous"></script>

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

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/index.html by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:31:26 GMT -->
</html>
