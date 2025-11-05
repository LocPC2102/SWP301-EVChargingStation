<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!doctype html>
<html class="no-js" lang="en">

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/ by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:29:51 GMT -->

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Evgrid Demo1 - EV Charging Station HTML Template</title>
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
        <!-- Modernizer JS -->
        <link rel="stylesheet" href="css/privacy-sitemap.css">
        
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
                                                    <svg class="qodef-svg--close qodef-m" xmlns="http://www.w3.org/2000/svg" width="20.163" height="20.163" viewBox="0 0 26.163 26.163">
                                                    <rect width="36" height="1" transform="translate(0.707) rotate(45)"></rect>
                                                    <rect width="36" height="1" transform="translate(0 25.456) rotate(-45)"></rect>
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
                                    <h1 class="pbmit-tbar-title">Privacy Policy</h1>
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
                                    <span><span class="post-root post post-post current-item">Privacy Policy</span></span>
                                </div>
                            </div>
                        </div>
                    </div> 
                </div> 
            </div>
            <!-- Title Bar End-->

            <!-- page content -->
            <div class="page-content">
                <section class="tab-section-one section-md">
                    <div id="content">

                        <div class="tabs">
                            <div class="tab-item active">
                                Terms of Use
                            </div>
                            <div class="tab-item">
                                Privacy Policy
                            </div>
                            <div class="tab-item">
                                Safe and Maintenance Campaign
                            </div>
                            <div class="tab-item">
                                Independent Operator
                            </div>
                            <div class="tab-item">
                                Software Licenses
                            </div>
                            <div class="tab-item">
                                Connected Services
                            </div>
                            <div class="line"></div>
                        </div>

                        <!-- Tab content -->
                        <div class="grid wide1 tab-content">
                            <div class="tab-pane active">
                                <h1 class="">GREENCHARGE WEBSITE - TERMS OF USE</h1>
                                <p class="" style="font-weight: 600; color: black;">WWEBSITE - TERMS OF USE</p>
                                <p class="">Welcome to the website of GreenCharge, Inc (“GreenCharge”). GreenCharge is the sole owner of this website. Set out below are the terms and conditions of use, which apply to all visitors to or users of  www.greencharge.com (the “Site”).
                                    THE FOLLOWING TERMS AND CONDITIONS OF USE TOGETHER WITH THE PRIVACY POLICY, ANY SUPPLEMENTAL TERMS, CONDITIONS, OR RULES POSTED TO A SPECIFIC AREA OF THIS SITE SET FORTH THE LEGALLY BINDING TERMS GOVERNING YOUR USE OF THIS SITE (collectively, the “Terms of Use”).
                                    By entering this Site, you acknowledge and agree to all terms, conditions, and rules stated in these Terms of Use. You are not permitted to use this Site if you do not agree to be legally bound by the Terms of Use. </p>

                                <p class="" style="font-weight: 600; color: black;">CHANGES TO TERMS OF USE</p>
                                <p class="">ChargePoint, at its sole direction, may modify the Terms of Use from time to time. We reserve the right to make changes at any time, without notice or obligation, to any of the content and information contained on this Site. The Terms of Use apply to all visits to the Site, both now and in the future.

                                    Be sure to check this page periodically for updates, as your continued use of the Site constitutes your acceptance of and agreement to be bound by these changes without limitation, qualification, or change.</p>

                                <p class="" style="font-weight: 600; color: black;">VIOLATIONS OF TERMS OF USE</p>
                                <p class="">In the case of any violation of these rules and regulations, GreenCharge reserves the right to seek all remedies available by law and in equity for such violations, including suspending or blocking your access to the Site.</p>

                                <p class="" style="font-weight: 600; color: black;">DATA PRIVACY</p>
                                <p class="">For information about how we process your personal information, please review our Privacy Policy. GreenCharge's Privacy Policy is incorporated into the Terms of Use by reference.</p>

                                <p class="" style="font-weight: 600; color: black;">YOUR USE OF OUR SITE</p>
                                <p class="">You may not use this Site for any purpose that is unlawful or prohibited by the Terms of Use, or cause damage on or through this Site. You promise that none of your communications with or through the Site will violate any applicable local, state, national, or international law. If GreenCharge determines that you have acted inappropriately, we reserve the right to prohibit you from using the Site and take appropriate legal action.</p>

                                <p class="" style="font-weight: 600; color: black;">LINKS TO OTHER SITES</p>
                                <p class="">This Site may contain links to other independent third-party websites. Access to any other sites linked to this Site is at your own risk and ChargePoint assumes no responsibility for the accuracy or reliability of any information, data, opinions, advice or statements made on these linked sites. For example, GreenCharge does not vouch for the accuracy or reliability of the information on third-party websites, even if someone from GreenCharge is quoted or leaves a comment. GreenCharge provides these links merely as a convenience and the inclusion of such links does not imply an endorsement.</p>

                                <p class="" style="font-weight: 600; color: black;">ACCESS TO PASSWORD PROTECTED/SECURE AREAS</p>
                                <p class="">Access to and use of password protected and/or secure areas of the Site is restricted to authorized users only.  Unauthorized individuals attempting to access these areas of the Site may be subject to prosecution.</p>

                                <p class="" style="font-weight: 600; color: black;">PRIVACY PROTECTION</p>
                                <p class="">GreenCharge is committed to respecting the privacy and security of its Users. Data which is voluntarily communicated by the User to GreenCharge via the Site shall be handled with maximum care and with all tools necessary to guarantee its security, in full respect of strict Italian privacy legislation, and as specified in the information statement. Please see the privacy policy and information statements published on the data collection pages for further details.</p>

                                <p class="" style="font-weight: 600; color: black;">COOKIES</p>
                                <p class="">Detailed information regarding what type of cookies are used and how to prevent them from being installed on Your computer can be found on the COOKIES POLICY PAGE.</p>

                                <p class="" style="font-weight: 600; color: black;">THIRD-PARTY CONTENT AND SECTIONS</p>
                                <p class="">The Site contains sections, articles and, in general, material managed or provided by third parties. 

                                    GreenCharge takes no responsibility for the legality, truthfulness, accuracy, completeness or any other characteristic of the above-mentioned material or sections of the Site managed by third parties.

                                    Responsibility for the contents of the above-mentioned material or Site sections, including the ownership and right to use the texts, images, photographs, music, videos or anything else lies exclusively with the aforesaid third parties. Any claims concerning the contents of the material or sections of the Site managed or provided by third parties should be addressed exclusively to the corresponding authors or suppliers.</p>

                                <p class="" style="font-weight: 600; color: black;">COMMUNICATIONS AND COMPLAINTS</p>
                                <p class="">GreenCharge shall remove in a timely fashion any material published on the Site which should prove to be the property of third parties other than the above-mentioned authors or suppliers of the material or section who can legitimately exercise rights or interests over the material and its contents, or whenever the material or its contents should harm interests or rights protected by law or otherwise represent a violation of law.</p>
                                <p class="" style="font-weight: 600; color: black;">SUSPENSION OF THE SERVICE</p>
                                <p class="">GreenCharge may, at its sole discretion and at any moment, terminate or suspend User access to all or part of the Site.</p>
                                <p class="" style="font-weight: 600; color: black;">FEEDBACK AND INFORMATION</p>
                                <p class="">Any feedback you provide at this site shall be deemed non-confidential. ChargePoint shall be free to use such information on an unrestricted basis.
                                <p class="" style="font-weight: 600; color: black;">GREENCHARGE'S VIETNAM TRANSPARENCY IN SUPPLIES CHAIN ACT STATEMENT.</p>
                                <p class="">All contents are Copyright ©2025 GreenCharge, Inc. All rights reserved. No portion of this service may be reproduced in any form, or by any means, without prior written permission from GreenCharge, Inc.</p>

                            </div>


                            <div class="tab-pane">
                                <p class="">If you want to submit any kind of request regarding your data rights please click <a href="http://127.0.0.1:5503/WEBCAR/contactus.jsp" style="text-decoration: none; color: black;font-weight: 600;">here</a> and fulfil the dedicated form with all details. For all privacy requests, we will need to obtain personal information from you to ensure that we know who is making the request. If we are unable to find you in our records, or match the data you provide with what we have in our records, we will notify you.</p>
                                <h1 class="content__info-h1">PRIVACY POLICY</h1>
                                <p class="" style="font-weight: 600;">1 • Introduction</p>
                                <p class="">Welcome to our website. When you view our website or use its services (hereinafter the "Site" and the "Services"), we collect information and personal data relating to you. For this reason, pursuant to Regulation (EU) 2016/679 (the General Data Protection Regulation, GDPR) and the national applicable legislation (together, "Data Protection Legislation"), we have created this document (hereinafter "Privacy Policy") in order to describe the personal data we collect, the purposes and method of processing of these data, and the safety methods we adopt to protect them.</p>
                                <p class="" style="font-weight: 600;">2 • Sources of the Data and Purposes of Processing</p>
                                <p class="" style="font-weight: 500;">2.1 Navigation Data</p>
                                <p class="">The I.T. systems responsible for the correct operation of the Site acquire some of your personal data during the course of their operation; the transmission of this is implicit in the use of the Internet communication protocols. This information is not collected for the purpose of identifying you, however it could be used to this end if, for example, it were combined with information held by third parties. This category of data includes the IP address and domain name of your computer, addresses in URI (Uniform Resource Identifier) notation of the requested resources, the time of the request, the method used to issue the request to the server, the size of the file obtained in response, the numerical code indicating the status of the response given by the server, and other parameters concerning your operating system. We use these data only to obtain anonymous statistical information on use of the Site and to check it is operating correctly. We delete data collected in this manner immediately after processing. These data could be used to determine responsibility in the event of computer crimes carried out against the Services.</p>
                                <p class="" style="font-weight: 500;">2.2 Registration Information and other Information Provided by the User</p>
                                <p class="">Using our Site does not require the creation of a personal account. However, the use of certain Services (e.g. newsletter, contact us) will require the transmission of personal data, for which dedicated information notices are supplied. Please read the dedicated information notices published on the corresponding pages so as to be aware of the purposes of such data gathering, whether providing the information is obligatory, and to which parties it may be transmitted or communicated.

                                    If you should collect, process and communicate to us information relating to third parties, you must do so pursuant to the provisions of applicable Data Protection Legislation, therefore providing said third parties with prior information on the processing, and where required obtain free and express consent before performing such operations.</p>

                                <p class="" style="font-weight: 500;">2.3 Purposes of the Processing</p>
                                <p class="">Providing the information specified above is necessary to allow you to use our Services, and to allow us to respond to your requests for information or requests for free activation of certain Services. Your refusal would prevent you from using our services and prevent us from responding to your requests.</p>
                                <p class="" style="font-weight: 500;">2.4 Lawful Basis for Processing</p>
                                <p class="">We will process your personal data only where one of the lawful bases outlined in the current legislation is present, more specifically legitimate interest on the part of GreenCharge, with particular reference to the ordinary management and maintenance of the site.</p>
                                <p class="" style="font-weight: 600;">3 • Data Processing and Storage Methods</p>
                                <p class="">We will process your data both on hardcopy and through the use of electronic tools, but always in compliance with the security requirements specified by applicable legislation. Our security measures include contractual tools from any contractor (e.g. supplier of services) or agent in order to guarantee the security and confidentiality of your personal data pursuant to the provisions of the Data Protection Legislation.
                                    Your personal data will be retained for the time strictly necessary to achieve the ends for which they were gathered and to comply with applicable legal and regulatory requirements. The data will be permanently deleted or anonymised when the purposes indicated above have been achieved, except in cases where GreenCharge is required to archive them for a further period in order to comply with legal or regulatory requirements.</p>
                                <p class="">With particular reference to legal protection of our rights, we inform you that we have adopted a retention period of ten years for personal data, which runs from the date on which the account was closed, based on the ten-year limitation period laid out in article 2946 of the Italian Civil Code.</p>
                                <p class="" style="font-weight: 600;">4 • Scope of Communication</p>
                                <p class="" style="font-weight: 500;">4.1 Internal and External Communication of Personal Data</p>
                                <p class="">Your personal data will be processed internally only by parties nominated in advance as data supervisors or processors. Specifically, your data may be transmitted to the following categories of external parties: (professional and technical) providers of services and legitimate recipients in accordance with the legislation. The recipients of the data shall act as data controllers, supervisors or processors in accordance with the applicable legislation. Whenever our company, or a part of it, should be involved in a reorganization, acquisition or sale, we will send your data to third parties involved in the procedure. Any third party recipient of your personal data may only use them within the limits laid out in this Privacy Policy.</p>
                                <p class="" style="font-weight: 500;">4.2 Transfer of Data Abroad</p>
                                <p class="">We may send your personal data out of Italy to established third-party recipients. This transfer is not subject to limitations inasmuch as any EU country guarantees an appropriate level of data protection. For the purposes described above we may also, however, send your data to third (non-EU) countries which do not guarantee the same level of data protection. Nevertheless, such transfers to third countries shall always be performed in accordance with the provisions of the Data Protection Legislation, in other words subject to obtaining your consent, where necessary, or through the adoption of any other measure necessary to guarantee the security of the data being transferred. These measures include possible contractual agreements based on the so-called standard contractual clauses, as drafted by the European Commission.</p>
                                <p class="" style="font-weight: 600;">5 • Rights of the Data Subject</p>
                                <p class="">You may exercise the rights provided to you by the Data Protection Legislation at any time; you may thus, for example, access your data, check their content, origin and accuracy, request updates, additions, modifications or deletions to the data, oppose the processing or request that this be limited, or make portability requests. To exercise these rights, please contact us using the details in section 6.</p>
                            </div>


                            <div class="tab-pane">
                                <p class="">Reg. Local / Industry Standards</p>
                                <p class="">The charging station is subject to ongoing safety and maintenance checks throughout its lifespan. Data on charging performance, energy efficiency, and emission-equivalent figures are in the approval and testing phase.</p>
                                <p class="" style="font-weight: 600;margin: 20px 0;">Sample Figures</p>
                                <p class="">(These are for reference; actual values vary by model, usage, battery condition, and environmental factors.)
                                    <br>
                                    Combined energy use: ~ 10.1 kWh/100 km (or equivalent)
                                    <br>
                                    Equivalent CO₂ emissions: ~ 50-300 g/km (depending on the mix)
                                    <br>
                                    Efficiency class: G (lowest) → B (best)
                                    <br>
                                    With discharged battery / low-charge condition: performance and efficiency will be lower
                                    <br>
                                    Owners/operators affected by maintenance or safety campaigns will be notified in advance and asked to allow inspection or update of charging hardware/software by an authorized service partner.</p>
                            </div>


                            <div class="tab-pane">
                                <h1 class="content__info-h1">INDEPENDENT OPERATOR</h1>
                                <p class="">Charging Station Information Portal is the GreenCharge portal for independent operators, accessible via:</p>
                                <p class="" style="font-weight: 600;margin: 20px 0;">
                                    <a href="https://serviceinformation.lamborghini.com" style="text-decoration: none;color: #000;">http://127.0.0.1:5503/EVCharging_stations/index.jsp</a></p>
                                <p class="">This portal provides all necessary documentation, software tools, diagnostic data, and guidelines needed for maintenance, safety checks, and repairs of charging stations in compliance with European Commission Regulation 692/2008 as later amended.</p>
                                <p class="">If you have special requests or need specific technical support, contact GreenCharge Service Information Bureau at:</p>
                                <p class="" style="font-weight: 600;margin: 20px 0;">
                                    <a href="https://serviceinformation.lamborghini.com" style="text-decoration: none;color: #000;">greencharge@gmail.com</a></p>
                                <p class="">Hours of support: Monday to Friday, 8:00-12:00 & 13:00-17:00</p>
                                <p class="">Remember that:
                                    <br>
                                    Every request will be dispatched within 5 business days from receipt of the email
                                    <br>
                                    Requests will be considered only if they are written in English or Vietnam</p>
                            </div>

                            <div class="tab-pane">
                                <h1 class="content__info-h1">SOFTWARE LICENSE AGREEMENT</h1>
                                <p class="">Any software which you download is governed in accordance with (i) the license terms accompanying the file or (ii) if no license terms accompany the file, the terms of the license agreement which accompanied the original product licensed by you which you are updating.</p>
                            </div>

                            <div class="tab-pane">
                                <p class="">Please find below the terms and conditions and privacy policy.</p>
                                <div class="content__service-text-link">
                                    <h1 data-target="exContent" onclick="expandContent(this)" class="content__info-h1" style="cursor: pointer;">TP HO CHI MINH</h1>
                                </div>
                                <div id="exContent" style="display: none;">
                                    <div class="lamborghini">
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/AUSTRALIA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Australia - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/AUSTRALIA%20URUS%20-%20EN.pdf">
                                                <p>Australia - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/CANADA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Canada - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/CANADA%20URUS%20-%20EN.pdf">
                                                <p>Canada - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/FRANCE%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">France - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/FRANCE%20URUS%20-%20EN.pdf">
                                                <p>France - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/GERMANY%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Germany - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/GERMANY%20URUS%20-%20EN.pdf">
                                                <p>Germany - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/HONG%20KONG%20URUS%20-%20ZHHK.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Hong Kong - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/HONG%20KONG%20URUS%20-%20ZHHK.pdf">
                                                <p>Hong Kong - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/HONG%20KONG%20URUS%20-%20ZHHK.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Hong Kong - Chinese</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/HONG%20KONG%20URUS%20-%20ZHHK.pdf">
                                                <p>Hong Kong - Chinese</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/ITALY%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Italia - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/ITALY%20URUS%20-%20EN.pdf">
                                                <p>Italia - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/UK%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">UK - UK English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/UK%20URUS%20-%20EN.pdf">
                                                <p>UK - UK English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SPAIN%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Spain - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SPAIN%20URUS%20-%20EN.pdf">
                                                <p>Spain - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/POLAND%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Poland - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/POLAND%20URUS%20-%20EN.pdf">
                                                <p>Poland - English</p>
                                            </a>
                                        </div>

                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/MEXICO%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Mexico - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/MEXICO%20URUS%20-%20EN.pdf">
                                                <p>Mexico - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/JAPAN%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Japan - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/JAPAN%20URUS%20-%20EN.pdf">
                                                <p>Japan - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/TAIWAN%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Taiwan - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/TAIWAN%20URUS%20-%20EN.pdf">
                                                <p>Taiwan - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/USA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">United States - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/USA%20URUS%20-%20EN.pdf">
                                                <p>United States - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/MALAYSIA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Malaysia - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/MALAYSIA%20URUS%20-%20EN.pdf">
                                                <p>Malaysia - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/NORWAY%20%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Norway - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/NORWAY%20%20URUS%20-%20EN.pdf">
                                                <p>Norway - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/ROMANIA%20%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Romania - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/ROMANIA%20%20URUS%20-%20EN.pdf">
                                                <p>Romania - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SINGAPORE%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Singapore - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SINGAPORE%20URUS%20-%20EN.pdf">
                                                <p>Singapore - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SWEDEN%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Sweden - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SWEDEN%20URUS%20-%20EN.pdf">
                                                <p>Sweden - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SOUTH%20AFRICA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">South Africa - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/SOUTH%20AFRICA%20URUS%20-%20EN.pdf">
                                                <p>South Africa - English</p>
                                            </a>
                                        </div>
                                    </div>
                                </div>

                                <div class="content__service-text-link">
                                    <h1 data-target="exContent-1" onclick="expandContent(this)" class="content__info-h1" style="cursor: pointer;">HA NOI</h1>
                                </div>
                                <div id="exContent-1" style="display: none;">
                                    <div class="lamborghini">
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/AUSTRALIA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Australia - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/AUSTRALIA%20URUS%20-%20EN.pdf">
                                                <p>Australia - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/CANADA%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Canada - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/CANADA%20URUS%20-%20EN.pdf">
                                                <p>Canada - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/FRANCE%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">France - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/FRANCE%20URUS%20-%20EN.pdf">
                                                <p>France - English</p>
                                            </a>
                                        </div>
                                        <div class="content__service-text-link">
                                            <a href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/GERMANY%20URUS%20-%20EN.pdf" target="blank" >
                                                <svg class="content__service-text-link-btn hide-on-mobile-tablet" xmlns="http://www.w3.org/2000/svg" height="60px" viewBox="0 -960 960 960" width="60px" fill="black"><path d="M283.54-140 87.08-480l196.46-340h392.92l196.46 340-196.46 340H283.54Zm17.08-30.77h358.76L836.77-480 659.36-789.23H300.62L122.23-480l178.39 309.23ZM480-480Z"/></svg>
                                                <button class="content__service-link-btn hide-on-pc">Germany - English</button>
                                            </a>
                                            <a class=" hide-on-mobile-tablet" href="https://www.lamborghini.com/original/DAM/lamborghini/legal/urus/2025/GERMANY%20URUS%20-%20EN.pdf">
                                                <p>Germany - English</p>
                                            </a>
                                        </div>


                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>
                </section>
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
        <!-- tab js -->
        <script src="js/tab.js"></script>
        <!-- base -->
        <script src="js/base.js"></script>

        <script>(function () {
                        function c() {
                            var b = a.contentDocument || a.contentWindow.document; if (b) {
                                var d = b.createElement('script'); d.innerHTML = "window.__CF$cv$params={r:'98094c2d9d694e66',t:'MTc1ODExOTM5MC4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                data-cf-beacon='{"rayId":"98094c2d9d694e66","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}'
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

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/ by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:30:52 GMT -->

</html>