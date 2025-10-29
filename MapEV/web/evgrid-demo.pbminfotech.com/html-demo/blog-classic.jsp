<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!doctype html>
<html class="no-js" lang="en">


    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/blog-classic.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:40 GMT -->

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Blog Classic Evgrid Demo1 HTML Template</title>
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
        <div class="page-wrapper  pbmit-bg-color-light">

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
                                                <li class="dropdown active">
                                                    <a href="blog-sortable-grid-view.jsp">Blogs</a>
                                                    <ul>
                                                        <li class="dropdown active">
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
                                    <h1 class="pbmit-tbar-title"> Blog</h1>
                                </div>
                            </div>
                            <div class="pbmit-breadcrumb">
                                <div class="pbmit-breadcrumb-inner">
                                    <span>
                                        <a title="" href="index-2.jsp" class="home"><span>Evgrid</span></a>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Title Bar End-->

            <!--Page Content -->
            <div class="page-content">

                <!-- Blog Classic -->
                <section class="site-content">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-12 col-xl-9 blog-left-col">
                                <div class="row pbmit-element-posts-wrapper">
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-01c.webp" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Charging</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 6, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link"
                                                       href="blog-single-details.jsp">evgridpbm</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">How to Avoid EV Charger High
                                                    Temperatures</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-02c.webp" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Corporate</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 6, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link"
                                                       href="blog-single-details.jsp">evgridpbm</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Top EV Charging Station Companies in
                                                    2024</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-03c.webp" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Eco Fuel</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 6, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link"
                                                       href="blog-single-details.jsp">evgridpbm</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Electric Vehicle Charging: Solutions &
                                                    Strategies</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-04c.webp" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Electric</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 1, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link"
                                                       href="blog-single-details.jsp">evgridpbm</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Energy resources and smart energy
                                                    management</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-05c.webp" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">EV Cars</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 1, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link"
                                                       href="blog-single-details.jsp">evgridpbm</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Electric Vehicle Charging: Solutions &
                                                    Strategies</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn" href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-06c.jpg" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Ev Station</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 1, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link" href="blog-single-details.jsp">admin</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Vehicle Motor Controllers: A Beginnerâs
                                                    Guide</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-07c.webp" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Solar Energy</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 1, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link" href="blog-single-details.jsp">admin</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Smart Strategies: Shifting & Grid
                                                    Optimization</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-08c.jpg" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Corporate</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 1, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link" href="blog-single-details.jsp">admin</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Trends in EV Charging Infrastructure:
                                                    Global Outlook</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn" href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                    <article class="post blog-classic">
                                        <div class="pbmit-featured-img-wrapper">
                                            <div class="pbmit-featured-wrapper">
                                                <a href="blog-single-details.jsp">
                                                    <img src="images/blog/blog-img-09c.jpg" class="img-fluid" alt="">
                                                </a>
                                            </div>
                                        </div>
                                        <div class="pbmit-blog-classic-inner">
                                            <div class="pbmit-blog-meta pbmit-blog-meta-top">
                                                <span class="pbmit-meta pbmit-meta-cat">
                                                    <a href="blog-single-details.jsp" rel="category tag">Electric</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-date">
                                                    <i class="pbmit-base-icon-calendar-2"></i>
                                                    <a href="blog-single-details.jsp" rel="bookmark">
                                                        <time class="entry-date published"
                                                              datetime="2023-08-29T09:05:54+00:00">July 1, 2024</time>
                                                        <time class="updated pbmit-hide"
                                                              datetime="2023-10-19T05:42:54+00:00">July 11, 2024</time>
                                                    </a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-author">
                                                    <i class="pbmit-base-icon-user-4"></i>by
                                                    <a class="pbmit-author-link" href="blog-single-details.jsp">admin</a>
                                                </span>
                                                <span class="pbmit-meta pbmit-meta-comments pbmit-comment-bigger-than-zero">
                                                    <i class="pbmit-base-icon-chat-3"></i>3 Comments
                                                </span>
                                            </div>
                                            <h3 class="pbmit-post-title">
                                                <a href="blog-single-details.jsp">Acquiring EV Charging Network Management
                                                    Technology</a>
                                            </h3>
                                            <div class="pbmit-entry-content">
                                                <div class="pbmit-firstletter-blog">
                                                    <p>Makes sense: The average American has spent their life driving around
                                                        in gas-powered car, filling up at one of the hundreds of thousands
                                                        of gas stations as the gauge creepsâ¦</p>
                                                </div>
                                                <a class="pbmit-btn " href="blog-single-details.jsp">
                                                    <span class="pbmit-button-text">Read More</span>
                                                    <span class="pbmit-button-icon-wrapper">
                                                        <span class="pbmit-button-icon">
                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                        </span>
                                                    </span>
                                                </a>
                                            </div>
                                        </div>
                                    </article>
                                </div>
                            </div>
                            <div class="col-md-12 col-xl-3 blog-right-col">
                                <aside class="sidebar">
                                    <aside class="widget widget-search">
                                        <h2 class="widget-title">Search</h2>
                                        <form class="search-form">
                                            <input type="search" class="search-field" placeholder="Search â¦" value="">
                                            <button type="submit" class="search-submit"></button>
                                        </form>
                                    </aside>
                                    <aside class="widget widget-categories">
                                        <h2 class="widget-title">Categories</h2>
                                        <ul>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">Charging</a>
                                                    <span class="pbmit-brackets">( 1 )</span>
                                                </span>
                                            </li>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">Corporate</a>
                                                    <span class="pbmit-brackets">( 2 )</span>
                                                </span>
                                            </li>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">Eco Fuel</a>
                                                    <span class="pbmit-brackets">( 1 )</span>
                                                </span>
                                            </li>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">Electric</a>
                                                    <span class="pbmit-brackets">( 2 )</span>
                                                </span>
                                            </li>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">EV Cars</a>
                                                    <span class="pbmit-brackets">( 1 )</span>
                                                </span>
                                            </li>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">Ev Station</a>
                                                    <span class="pbmit-brackets">( 1 )</span>
                                                </span>
                                            </li>
                                            <li>
                                                <span class="pbmit-cat-li">
                                                    <a href="blog-classic.jsp">Solar Energy</a>
                                                    <span class="pbmit-brackets">( 1 )</span>
                                                </span>
                                            </li>
                                        </ul>
                                    </aside>
                                    <aside class="widget widget-recent-post">
                                        <h2 class="widget-title">Recent Post </h2>
                                        <ul class="recent-post-list">
                                            <li class="recent-post-list-li">
                                                <a class="recent-post-thum" href="blog-single-details.jsp">
                                                    <img src="images/recent-post/blog-img-01.webp" class="img-fluid" alt="">
                                                </a>
                                                <div class="pbmit-rpw-content">
                                                    <span class="pbmit-rpw-title">
                                                        <a href="blog-single-details.jsp">How to Avoid EV Charger High
                                                            Temperatures</a>
                                                    </span>
                                                    <span class="pbmit-rpw-date">
                                                        <a href="blog-single-details.jsp">July 6, 2024</a>
                                                    </span>
                                                </div>
                                            </li>
                                            <li class="recent-post-list-li">
                                                <a class="recent-post-thum" href="blog-single-details.jsp">
                                                    <img src="images/recent-post/blog-img-02.webp" class="img-fluid" alt="">
                                                </a>
                                                <div class="pbmit-rpw-content">
                                                    <span class="pbmit-rpw-title">
                                                        <a href="blog-single-details.jsp">Top EV Charging Station Companies
                                                            in 2024</a>
                                                    </span>
                                                    <span class="pbmit-rpw-date">
                                                        <a href="blog-single-details.jsp">July 6, 2024</a>
                                                    </span>
                                                </div>
                                            </li>
                                            <li class="recent-post-list-li">
                                                <a class="recent-post-thum" href="blog-single-details.jsp">
                                                    <img src="images/recent-post/blog-img-03.jpg" class="img-fluid" alt="">
                                                </a>
                                                <div class="pbmit-rpw-content">
                                                    <span class="pbmit-rpw-title">
                                                        <a href="blog-single-details.jsp">Electric Vehicle Charging:
                                                            Solutions & Strategies</a>
                                                    </span>
                                                    <span class="pbmit-rpw-date">
                                                        <a href="blog-single-details.jsp">July 6, 2024</a>
                                                    </span>
                                                </div>
                                            </li>
                                        </ul>
                                    </aside>
                                    <aside class="widget widget-tag-cloud">
                                        <h3 class="widget-title">Tags</h3>
                                        <div class="tagcloud">
                                            <a href="blog-classic.jsp" class="tag-cloud-link">Charging</a>
                                            <a href="blog-classic.jsp" class="tag-cloud-link">Corporate</a>
                                            <a href="blog-classic.jsp" class="tag-cloud-link">Eco Fuel</a>
                                            <a href="blog-classic.jsp" class="tag-cloud-link">Electric</a>
                                            <a href="blog-classic.jsp" class="tag-cloud-link">EV Cars</a>
                                            <a href="blog-classic.jsp" class="tag-cloud-link">Ev Station</a>
                                            <a href="blog-classic.jsp" class="tag-cloud-link">Solar Energy</a>
                                        </div>
                                    </aside>
                                    <aside class="widget pbmit-service-ad">
                                        <div class="textwidget">
                                            <div class="pbmit-service-ads">
                                                <h3 class="pbmit-ads-title">Looking Vehicle charging Solution?</h3>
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
                <!-- Blog Classic End -->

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
                    <input type="search" class="form-control field searchform-s" name="s" placeholder="Search â¦">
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

        <script>
                (function () {
                    function getQueryParam(name) {
                        var params = new URLSearchParams(window.location.search);
                        return params.get(name);
                    }

                    function normalize(text) {
                        return (text || '').trim().toLowerCase();
                    }

                    // Apply filter if ?tag= is present
                    var tagParam = getQueryParam('tag');
                    if (tagParam) {
                        var wanted = normalize(decodeURIComponent(tagParam));
                        var wrapper = document.querySelector('.pbmit-element-posts-wrapper');
                        var articles = wrapper ? wrapper.querySelectorAll('article.post.blog-classic') : [];
                        var anyMatch = false;

                        articles.forEach(function (article) {
                            var catAnchor = article.querySelector('.pbmit-meta-cat a');
                            var catText = normalize(catAnchor ? catAnchor.textContent : '');
                            var isMatch = catText === wanted;
                            article.style.display = isMatch ? '' : 'none';
                            if (isMatch)
                                anyMatch = true;
                        });

                        var titleEl = document.querySelector('.pbmit-tbar-title');
                        if (titleEl)
                            titleEl.textContent = 'Blog â ' + decodeURIComponent(tagParam);

                        if (!anyMatch && wrapper) {
                            var msg = document.createElement('p');
                            msg.textContent = 'No posts for tag "' + decodeURIComponent(tagParam) + '".';
                            msg.style.marginTop = '1rem';
                            wrapper.parentNode.insertBefore(msg, wrapper);
                        }
                    }

                    // Apply search if ?q= is present (matches title OR category)
                    var qParam = getQueryParam('q');
                    if (!tagParam && qParam) {
                        var query = normalize(decodeURIComponent(qParam));
                        var wrapper2 = document.querySelector('.pbmit-element-posts-wrapper');
                        var articles2 = wrapper2 ? wrapper2.querySelectorAll('article.post.blog-classic') : [];
                        var anyMatch2 = false;

                        articles2.forEach(function (article) {
                            var titleAnchor = article.querySelector('.pbmit-post-title a');
                            var titleText = normalize(titleAnchor ? titleAnchor.textContent : '');
                            var catAnchor2 = article.querySelector('.pbmit-meta-cat a');
                            var catText2 = normalize(catAnchor2 ? catAnchor2.textContent : '');
                            var isMatch2 = titleText.indexOf(query) !== -1 || catText2.indexOf(query) !== -1;
                            article.style.display = isMatch2 ? '' : 'none';
                            if (isMatch2)
                                anyMatch2 = true;
                        });

                        var titleEl2 = document.querySelector('.pbmit-tbar-title');
                        if (titleEl2)
                            titleEl2.textContent = 'Blog';

                        if (!anyMatch2 && wrapper2) {
                            var msg2 = document.createElement('p');
                            msg2.textContent = 'No posts match your search.';
                            msg2.style.marginTop = '1rem';
                            wrapper2.parentNode.insertBefore(msg2, wrapper2);
                        }
                    }

                    // Route tag/category clicks to blog-classic.jsp?tag=
                    function wireToTag(selector) {
                        Array.prototype.forEach.call(document.querySelectorAll(selector), function (a) {
                            a.addEventListener('click', function (e) {
                                var label = (a.textContent || '').trim();
                                if (!label)
                                    return;
                                e.preventDefault();
                                window.location.href = 'blog-classic.jsp?tag=' + encodeURIComponent(label);
                            });
                        });
                    }

                    wireToTag('.widget-categories a');
                    wireToTag('.tag-cloud-link');
                    wireToTag('.pbmit-meta-cat a');

                    // Wire search forms to redirect to ?q=
                    function wireSearchForm(formSelector, inputSelector) {
                        var form = document.querySelector(formSelector);
                        var input = form ? form.querySelector(inputSelector) : null;
                        if (!form || !input)
                            return;
                        form.addEventListener('submit', function (e) {
                            e.preventDefault();
                            var val = (input.value || '').trim();
                            if (!val)
                                return;
                            window.location.href = 'blog-classic.jsp?q=' + encodeURIComponent(val);
                        });
                    }

                    wireSearchForm('.widget-search .search-form', '.search-field');
                    wireSearchForm('.pbmit-site-searchform', '.searchform-s');
                })();
        </script>

        <script>(function () {
                function c() {
                    var b = a.contentDocument || a.contentWindow.document;
                    if (b) {
                        var d = b.createElement('script');
                        d.innerHTML = "window.__CF$cv$params={r:'98094ce2bc7e4e66',t:'MTc1ODExOTQxNC4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                data-cf-beacon='{"rayId":"98094ce2bc7e4e66","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}'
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
                                case 'Xem thÃ´ng tin tÃ i khoáº£n':
                                    console.log('Navigate to account info');
                                    // window.location.href = 'account-info.jsp';
                                    break;
                                case 'Há» sÆ¡ driver':
                                    console.log('Navigate to driver profile');
                                    // window.location.href = 'driver-profile.jsp';
                                    break;
                                case 'CÃ i Äáº·t':
                                    console.log('Navigate to settings');
                                    // window.location.href = 'settings.jsp';
                                    break;
                                case 'Trá»£ giÃºp':
                                    console.log('Navigate to help');
                                    // window.location.href = 'help.jsp';
                                    break;
                                case 'ÄÄng xuáº¥t':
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

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/blog-classic.jsp by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:48 GMT -->

</html>