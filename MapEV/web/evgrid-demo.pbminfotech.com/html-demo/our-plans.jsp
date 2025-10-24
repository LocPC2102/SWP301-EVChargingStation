<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!doctype html>
<html class="no-js" lang="en">

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/our-plans.html by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:06 GMT -->

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Our Plans – Evgrid Demo1 HTML Template</title>
        <meta name="robots" content="noindex, follow">
        <meta name="description" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
        <!-- Favicon -->
        <link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/fevicon.png">
        <!-- CSS
         ============================================ -->
        <!-- Bootstrap CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/bootstrap.min.css">
        <!-- Fontawesome -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/fontawesome.css">
        <!-- Flaticon -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/flaticon.css">
        <!-- Base Icons -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/pbminfotech-base-icons.css">
        <!-- Themify Icons -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/themify-icons.css">
        <!-- Slick -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/swiper.min.css">
        <!-- Magnific -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/magnific-popup.css">
        <!-- AOS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/aos.css">
        <!-- Shortcode CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/shortcode.css">
        <!-- Base CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/base.css">
        <!-- Style CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/style.css">
        <!-- Responsive CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/responsive.css">
        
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
            
            .payment-modal {
                display: none;
                position: fixed;
                z-index: 9999;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0,0,0,0.6);
                overflow: auto;
                animation: fadeIn 0.3s ease;
            }

            @keyframes fadeIn {
                from { opacity: 0; }
                to { opacity: 1; }
            }

            .payment-modal-content {
                background-color: #fff;
                margin: 5% auto;
                padding: 0;
                width: 90%;
                max-width: 600px;
                border-radius: 16px;
                box-shadow: 0 12px 48px rgba(0,0,0,0.3);
                animation: slideDown 0.3s ease-out;
            }

            @keyframes slideDown {
                from {
                    opacity: 0;
                    transform: translateY(-50px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }


            .payment-close {
                position: absolute;
                top: 15px;
                right: 20px;
                font-size: 32px;
                font-weight: bold;
                color: rgba(255,255,255,0.9);
                cursor: pointer;
                transition: color 0.2s;
            }

            .payment-close:hover {
                color: #fff;
            }

            .payment-body {
                padding: 30px;
            }

            .wallet-card {
                background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
                border: 2px solid #bae6fd;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 25px;
                position: relative;
                overflow: hidden;
            }

            .wallet-card::before {
                content: '';
                position: absolute;
                top: -50%;
                right: -50%;
                width: 200%;
                height: 200%;
                background: radial-gradient(circle, rgba(255,255,255,0.3) 0%, transparent 70%);
            }

            .wallet-insufficient {
                background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
                border-color: #fca5a5;
            }

            .wallet-balance {
                font-size: 36px;
                font-weight: 700;
                margin: 10px 0;
            }

            .plan-summary-card {
                background: #f9fafb;
                border-radius: 12px;
                padding: 20px;
                margin: 20px 0;
            }

            .plan-summary-row {
                display: flex;
                justify-content: space-between;
                padding: 12px 0;
                border-bottom: 1px solid #e5e7eb;
            }

            .plan-summary-row:last-child {
                border-bottom: none;
                padding-top: 15px;
                font-size: 20px;
                font-weight: 700;
            }

            .payment-footer {
                display: flex;
                gap: 15px;
                justify-content: center;
                margin-top: 30px;
            }

            .btn-payment-confirm {
                background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                color: white;
                padding: 15px 40px;
                border: none;
                border-radius: 10px;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.4);
            }

            .btn-payment-confirm:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 16px rgba(16, 185, 129, 0.5);
            }

            .btn-payment-confirm:disabled {
                background: #9ca3af;
                cursor: not-allowed;
                transform: none;
                box-shadow: none;
            }

            .btn-payment-cancel {
                background: #6b7280;
                color: white;
                padding: 15px 40px;
                border: none;
                border-radius: 10px;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
            }

            .btn-payment-cancel:hover {
                background: #4b5563;
            }

            .insufficient-notice {
                background: #fef2f2;
                border-left: 4px solid #ef4444;
                padding: 15px;
                border-radius: 8px;
                margin-top: 20px;
            }

            .payment-note {
                background: #fef3c7;
                border-left: 4px solid #fbbf24;
                padding: 15px;
                border-radius: 8px;
                margin-top: 20px;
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
                                            <img class="logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo-white.svg" alt="EVgrid">
                                            <img class="sticky-logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid">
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
                                                        <a href="${pageContext.request.contextPath}/index-2.jsp">Home</a>
                                                    </li>
                                                    <li class="dropdown active">
                                                        <a href="${pageContext.request.contextPath}/about-us.html">About us</a>
                                                        <ul>
                                                            <li><a href="${pageContext.request.contextPath}/our-history.html">Our History</a></li>
                                                            <li class="active"><a href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans</a></li>
                                                            <li><a href="${pageContext.request.contextPath}/faq.html">Faq</a></li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="${pageContext.request.contextPath}/services.html">Services</a>
                                                        <ul>
                                                            <li><a href="${pageContext.request.contextPath}/services.html">Services</a></li>
                                                            <li><a href="${pageContext.request.contextPath}/service-details.html">Service Detail</a></li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="${pageContext.request.contextPath}/portfolio-m-grid-wide.html">Portfolio</a>
                                                        <ul>
                                                            <li class="">
                                                                <a href="${pageContext.request.contextPath}/portfolio-grid-col-3.html">EV Charging station</a>
                                                            </li>
                                                        </ul>
                                                    </li>
                                                    <li class="dropdown">
                                                        <a href="${pageContext.request.contextPath}/blog-sortable-grid-view.html">Blogs</a>
                                                        <ul>
                                                            <li class="dropdown">
                                                                <a href="#">Vietnam blogs</a>
                                                                <ul>
                                                                    <li><a href="${pageContext.request.contextPath}/blog-classic.html">Overview</a></li>
                                                                    <li><a href="${pageContext.request.contextPath}/blog-single-details.html">Detail</a></li>
                                                                </ul>
                                                            </li>
                                                            <li class="dropdown">
                                                                <a href="#">World blogs</a>
                                                                <ul>
                                                                    <li><a href="${pageContext.request.contextPath}/blog-classic.html">Overview</a></li>
                                                                    <li><a href="${pageContext.request.contextPath}/blog-single-details.html">Detail</a></li>
                                                                </ul>
                                                            </li>
                                                        </ul>
                                                    </li>
                                                    <li><a href="${pageContext.request.contextPath}/contact-us.html">Contact Us</a></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </nav>
                                </div>
                                <div class="pbmit-right-box d-flex align-items-center">
                                    <div class="pbmit-right-box d-flex align-items-center">
                                   <div class="pbmit-header-avatar-dropdown">
                                        <div class="pbmit-avatar-wrapper">
                                            <a href="#" class="pbmit-avatar-trigger" title="User Menu">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/avtar-img-01.jpg" alt="User Avatar" style="width: 40px; height: 40px; border-radius: 50%;">
                                                <i class="pbmit-base-icon-arrow-down"></i>
                                            </a>
                                        </div>
                                        <div class="pbmit-dropdown-menu">
                                            <div class="pbmit-dropdown-header">
                                                <div class="pbmit-user-info">
                                                    <div class="pbmit-user-avatar">
                                                        <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/avtar/avtar-img-01.jpg" alt="User Avatar" style="width: 50px; height: 50px; border-radius: 50%;">
                                                    </div>
                                                    <div class="pbmit-user-details">
                                                        <h4 class="pbmit-user-name">Minh béo</h4>
                                                        <p class="pbmit-user-email">user@example.com</p>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="pbmit-dropdown-divider"></div>
                                            <div class="pbmit-dropdown-body">
                                                <a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="pbmit-dropdown-item">
                                                    <i class="pbmit-base-icon-user-3"></i>
                                                    <span>Profile manage</span>
                                                </a>
                                                <a href="http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/manage-profile.jsp" class="pbmit-dropdown-item">
                                                    <i class="pbmit-base-icon-settings"></i>
                                                    <span>Settings</span>
                                                </a>
                                            </div>
                                            <div class="pbmit-dropdown-divider"></div>
                                            <div class="pbmit-dropdown-footer">
                                                <a href="#" class="pbmit-dropdown-item pbmit-logout">
                                                    <i class="pbmit-base-icon-logout"></i>
                                                    <span>Logout</span>
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="pbmit-header-search-btn">
                                        <a href="#" title="Search">
                                            <i class="pbmit-base-icon-search-1"></i>
                                        </a>
                                    </div>
                                    <div class="pbmit-button-box-second">
                                        <a class="pbmit-btn " href="#">
                                            <span class="pbmit-button-text">Find Station</span>	
                                            <span class="pbmit-button-icon-wrapper">
                                                <span class="pbmit-button-icon">
                                                    <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                </span>
                                            </span>
                                        </a>
                                        <div class="pbmit-sticky-corner  pbmit-top-right-corner">
                                            <svg width="20" height="20" viewBox="0 0 20 20" fill="" xmlns="http://www.w3.org/2000/svg">
                                            <path d="M20 20V0C20 16 16 20 0 20H20Z" fill="red"></path>
                                            </svg>
                                        </div>
                                        <div class="pbmit-sticky-corner pbmit-bottom-left-corner">
                                            <svg width="20" height="20" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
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
                                    <h1 class="pbmit-tbar-title">Our Plans</h1>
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
                                    <span><span class="post-root post post-post current-item">Our Plans</span></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Title Bar End-->

            <!-- Page Content -->
            <div class="page-content">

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

                                <c:if test="${not empty error}">
                                    <div class="alert alert-danger text-center">${error}</div>
                                </c:if>

                                <!-- Pricing cards section-->
                                <div class="row">
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.plans}">
                                            <c:forEach var="plan" items="${sessionScope.plans}" varStatus="status">

                                                <%-- ✅ KIỂM TRA: Nếu là Free Plan và user đã từng dùng thì BỎ QUA --%>
                                                <c:set var="skipFreePlan" value="false" />
                                                <c:if test="${not empty sessionScope.user && plan.planName == 'Free Plan'}">
                                                    <%-- Check nếu user đã từng dùng Free Plan --%>
                                                    <c:if test="${not empty sessionScope.activeSubscription && sessionScope.activeSubscription.planName != 'Free Plan'}">
                                                        <%-- User đã upgrade từ Free Plan rồi, không hiện Free Plan nữa --%>
                                                        <c:set var="skipFreePlan" value="true" />
                                                    </c:if>
                                                </c:if>

                                                <%-- Chỉ hiển thị plan nếu không bị skip --%>
                                                <c:if test="${not skipFreePlan}">
                                                    <div class="pbmit-ptable-col col-lg-4 col-md-6 col-sm-12 ${status.index == 1 ? 'pbmit-pricing-table-featured-col' : ''}">
                                                        <div class="pbmit-pricing-table-box">
                                                            <div class="pbmit-head-wrap">
                                                                <h3 class="pbminfotech-ptable-heading">${plan.planName}</h3>
                                                                <div class="pbmit-price-wrapper">
                                                                    <div class="pbmit-ptable-price-w">
                                                                        <div class="pbminfotech-ptable-symbol">$</div>
                                                                        <div class="pbminfotech-ptable-price">
                                                                            <fmt:formatNumber value="${plan.monthlyFee}" pattern="#,##0" />
                                                                        </div>
                                                                    </div>
                                                                    <div class="pbminfotech-ptable-frequency">/mo</div>
                                                                </div>
                                                                <c:if test="${status.index == 1}">
                                                                    <div class="pbmit-ptablebox-featured-w">Most Popular</div>
                                                                </c:if>
                                                            </div>
                                                            <div class="pbmit-ptable-inner">
                                                                <div class="pbmit-ptable-lines-w">
                                                                    <!-- Description -->
                                                                    <c:if test="${not empty plan.description}">
                                                                        <div class="pbmit-ptable-line">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                                            ${plan.description}
                                                                        </div>
                                                                    </c:if>

                                                                    <!-- Monthly Free KWH -->
                                                                    <div class="pbmit-ptable-line">
                                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                                        <fmt:formatNumber value="${plan.monthlyFreeKWH}" pattern="#,##0" /> kWh included
                                                                    </div>

                                                                    <!-- Discount -->
                                                                    <c:if test="${plan.priceDiscountPercent != null && plan.priceDiscountPercent > 0}">
                                                                        <div class="pbmit-ptable-line">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done" style="color: orange"></i>
                                                                            <fmt:formatNumber value="${plan.priceDiscountPercent}" pattern="#,##0.#" />% discount on charging
                                                                        </div>
                                                                    </c:if>

                                                                    <!-- Features -->
                                                                    <c:if test="${not empty plan.features}">
                                                                        <c:forTokens items="${plan.features}" delims="|" var="feature">
                                                                            <div class="pbmit-ptable-line">
                                                                                <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                                                ${feature}
                                                                            </div>
                                                                        </c:forTokens>
                                                                    </c:if>
                                                                </div>
                                                                <div class="pbmit-button">
                                                                    <c:choose>
                                                                        <%-- User chưa đăng nhập --%>
                                                                        <c:when test="${empty sessionScope.user}">
                                                                            <a class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}" 
                                                                               href="${pageContext.request.contextPath}/index.html">
                                                                                <span class="pbmit-button-text">Get Started</span>	
                                                                                <span class="pbmit-button-icon-wrapper">
                                                                                    <span class="pbmit-button-icon">
                                                                                        <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                                                    </span>
                                                                                </span>
                                                                            </a>
                                                                        </c:when>

                                                                        <%-- User đã đăng nhập --%>
                                                                        <c:otherwise>
                                                                            <c:choose>
                                                                                <%-- Đang dùng gói này --%>
                                                                                <c:when test="${not empty sessionScope.activeSubscription && sessionScope.activeSubscription.planName == plan.planName}">
                                                                                    <button class="pbmit-btn" style="background: #28a745; cursor: default; pointer-events: none;" disabled>
                                                                                        <span class="pbmit-button-text">Using</span>	
                                                                                        <span class="pbmit-button-icon-wrapper">
                                                                                            <span class="pbmit-button-icon">
                                                                                                <i class="pbmit-base-icon-check"></i>		
                                                                                            </span>
                                                                                        </span>
                                                                                    </button>
                                                                                </c:when>

                                                                                <%-- Đang dùng gói khác --%>
                                                                                <c:when test="${not empty sessionScope.activeSubscription && sessionScope.activeSubscription.planName != plan.planName}">
                                                                                    <c:choose>
                                                                                        <%-- CHỈ CHO UPGRADE, KHÔNG CHO DOWNGRADE --%>

                                                                                        <%-- Free Plan -> Standard/Premium --%>
                                                                                        <c:when test="${sessionScope.activeSubscription.planName == 'Free Plan' && plan.planName != 'Free Plan'}">
                                                                                            <a href="#" class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}"
                                                                                               onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent}, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />')">
                                                                                                <span class="pbmit-button-text">Upgrade Now</span>	
                                                                                                <span class="pbmit-button-icon-wrapper">
                                                                                                    <span class="pbmit-button-icon">
                                                                                                        <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                                                                    </span>
                                                                                                </span>
                                                                                            </a>
                                                                                        </c:when>

                                                                                        <%-- Standard -> Premium --%>
                                                                                        <c:when test="${sessionScope.activeSubscription.planName == 'Standard' && plan.planName == 'Premium'}">
                                                                                            <a href="#" class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}"
                                                                                               onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent}, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />')">
                                                                                                <span class="pbmit-button-text">Upgrade Now</span>	
                                                                                                <span class="pbmit-button-icon-wrapper">
                                                                                                    <span class="pbmit-button-icon">
                                                                                                        <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                                                                    </span>
                                                                                                </span>
                                                                                            </a>
                                                                                        </c:when>

                                                                                        <%-- ❌ KHÔNG CHO DOWNGRADE --%>
                                                                                        <%-- ❌ KHÔNG CHO DOWNGRADE - HIỆN ALERT --%>
                                                                                        <c:otherwise>
                                                                                            <a href="#" class="pbmit-btn pbmit-btn-outline" 
                                                                                               onclick="showSubscriptionAlert(event, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />', '${plan.planName}')">
                                                                                                <span class="pbmit-button-text">Not available</span>	
                                                                                                <span class="pbmit-button-icon-wrapper">
                                                                                                    <span class="pbmit-button-icon">
                                                                                                        <i class="pbmit-base-icon-info"></i>		
                                                                                                    </span>
                                                                                                </span>
                                                                                            </a>
                                                                                        </c:otherwise>
                                                                                    </c:choose>
                                                                                </c:when>

                                                                                <%-- User chưa có subscription nào --%>
                                                                                <c:otherwise>
                                                                                    <a class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}" 
                                                                                       href="${pageContext.request.contextPath}/SubscribeController?planId=${plan.planId}">
                                                                                        <span class="pbmit-button-text">Get Started</span>	
                                                                                        <span class="pbmit-button-icon-wrapper">
                                                                                            <span class="pbmit-button-icon">
                                                                                                <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                                                            </span>
                                                                                        </span>
                                                                                    </a>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:if>
                                            </c:forEach>

                                            <c:remove var="plans" scope="session"/>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="col-12 text-center">
                                                <p class="text-muted">No subscription plans available at the moment.</p>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Pricing Plan End -->
                <!-- Payment Modal -->
                <div id="paymentModal" class="payment-modal">
                    <div class="payment-modal-content">                       

                        <div class="payment-body">
                            <!-- Wallet Balance -->
                            <div id="walletCard" class="wallet-card">
                                <div style="display: flex; justify-content: space-between; align-items: center; position: relative; z-index: 1;">
                                    <div>
                                        <h4 style="margin: 0 0 5px 0; color: #64748b; font-size: 14px; font-weight: 600;">💳 WALLET BALANCE</h4>
                                        <div id="walletBalanceDisplay" class="wallet-balance" style="color: #0ea5e9;">
                                            $<fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,##0.00" />
                                        </div>
                                    </div>
                                    <div id="balanceStatus"></div>
                                </div>
                            </div>

                            <!-- Current Plan (if exists) -->
                            <div id="currentPlanSection" style="display: none;">
                                <div style="background: #fef3c7; border-left: 4px solid #fbbf24; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                                    <h4 style="margin: 0 0 5px 0; font-size: 14px; color: #92400e;">Current Plan</h4>
                                    <p id="currentPlanName" style="margin: 0; font-size: 18px; font-weight: 700; color: #f59e0b;"></p>
                                    <p style="margin: 5px 0 0 0; font-size: 13px; color: #92400e;">
                                        Expires on: <span id="currentPlanExpiry"></span>
                                    </p>
                                </div>
                            </div>

                            <!-- Payment Summary -->
                            <div class="plan-summary-card">
                                <h4 style="margin: 0 0 15px 0; font-size: 18px; color: #1e293b;">Payment Summary</h4>

                                <!-- Payment Summary -->
                            <div class="plan-summary-card">
                                <h4 style="margin: 0 0 15px 0; font-size: 18px; color: #1e293b;">Payment Summary</h4>

                                <div class="plan-summary-row">
                                    <span style="color: #64748b;">New Plan:</span>
                                    <strong id="newPlanName" style="color: #1e293b;"></strong>
                                </div>

                                <div class="plan-summary-row">
                                    <span style="color: #64748b;">Monthly Fee:</span>
                                    <strong id="planFeeDisplay" style="color: #1e293b;"></strong>
                                </div>

                                <div class="plan-summary-row">
                                    <span style="color: #64748b;">Included kWh:</span>
                                    <strong id="planKwhDisplay" style="color: #10b981;"></strong>
                                </div>

                                <div id="discountRow" class="plan-summary-row" style="display: none;">
                                    <span style="color: #64748b;">Charging Discount:</span>
                                    <strong id="planDiscountDisplay" style="color: #f59e0b;"></strong>
                                </div>
                            </div>

                            <!-- Insufficient Balance Notice -->
                            <div id="insufficientNotice" class="insufficient-notice" style="display: none;">
                                <p style="margin: 0; color: #991b1b; font-weight: 600;">
                                    <i class="pbmit-base-icon-close" style="color: #ef4444; margin-right: 8px;"></i>
                                    Insufficient wallet balance. Please top up your wallet to continue.
                                </p>
                            </div>

                            <!-- Payment Note -->
                            <div id="paymentNote" class="payment-note">
                                <p style="margin: 0; color: #92400e; font-size: 14px;">
                                    <i class="pbmit-base-icon-info" style="color: #f59e0b; margin-right: 8px;"></i>
                                    <strong>Note:</strong> The payment will be deducted from your wallet immediately upon confirmation.
                                </p>
                            </div>

                            <!-- Action Buttons -->
                            <div class="payment-footer">
                                <form id="paymentForm" method="post" action="${pageContext.request.contextPath}/SubscribeController" style="display: inline;">
                                    <input type="hidden" name="action" value="confirmSubscribe">
                                    <input type="hidden" id="selectedPlanId" name="planId" value="">
                                    <button type="submit" id="confirmPaymentBtn" class="btn-payment-confirm">
                                        Confirm & Pay
                                    </button>
                                </form>

                                <button type="button" class="btn-payment-cancel" onclick="closePaymentModal()">
                                    Cancel
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Our Clients Start -->
                <section class="our-client-section-one section-md pbmit-bg-color-blackish">
                    <div class="our-client-wrap">
                        <div class="container">
                            <div class="pbmit-ele-header-align-center">
                                <div class="pbmit-heading-subheading text-center animation-style2">
                                    <h4 class="pbmit-subtitle"> Our Clients </h4>
                                    <h2 class="pbmit-title">Compatible EV brands</h2>
                                </div>
                            </div>
                            <div class="row">
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-01.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-01.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-02.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-02.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-03.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-03.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-04.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-04.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-05.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-05.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-06.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-06.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-07.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-07.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                                <article class="pbmit-ele pbmit-client-style-1 col-md-6 col-lg-3">
                                    <div class="pbmit-border-wrapper">
                                        <div class="pbmit-client-wrapper pbmit-client-with-hover-img">
                                            <div class="pbmit-client-hover-img">
                                                <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-08.png" alt="">
                                            </div>
                                            <div class="pbmit-featured-img-wrapper">
                                                <div class="pbmit-featured-wrapper">
                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-1/client/client-logo-08.png" alt="">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </article>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- Our Clients End -->

                <!-- Blog Start -->
                <section class="blog-section-two section-md">
                    <div class="blog-wrap">
                        <div class="container">
                            <div class="pbmit-ele-header-align-center">
                                <div class="pbmit-heading-subheading text-center animation-style2">
                                    <h4 class="pbmit-subtitle">
                                        <span></span>
                                        Smart EV Charging Stations
                                    </h4>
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
                                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-2/blog/blog-img-01.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.html"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.html">How to Avoid EV Charger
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
                                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-2/blog/blog-img-02.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.html"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.html">Top EV Charging Station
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
                                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-2/blog/blog-img-03.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.html"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.html">Electric Vehicle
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
                                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-2/blog/blog-img-04.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.html"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.html">Energy resources and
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
                                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-2/blog/blog-img-05.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.html"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.html">How impacts EV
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
                                                                    <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/homepage-2/blog/blog-img-06.jpg"
                                                                         alt="">
                                                                </div>
                                                            </div>
                                                            <a class="pbmit-link" href="blog-single-details.html"></a>
                                                        </div>
                                                        <div class="pbmit-content-wrapper">
                                                            <h3 class="pbmit-post-title">
                                                                <a href="blog-single-details.html">Vehicle Motor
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
                fetch('${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/footer.html?v=' + new Date().getTime()) 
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

        </div>
        <!-- Page Wrapper End -->
        
        <!-- JS 
        ============================================ -->
        <!-- jQuery JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.min.js"></script>
        <!-- Popper JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/popper.min.js"></script>
        <!-- Bootstrap JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/bootstrap.min.js"></script>
        <!-- jquery Waypoints JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.waypoints.min.js"></script>
        <!-- jquery Appear JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.appear.js"></script>
        <!-- Numinate JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/numinate.min.js"></script>
        <!-- Slick JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/swiper.min.js"></script>
        <!-- Magnific JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.magnific-popup.min.js"></script>
        <!-- Circle Progress JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/circle-progress.js"></script>
        <!-- countdown JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.countdown.min.js"></script>
        <!-- AOS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/aos.js"></script>
        <!-- GSAP -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/gsap.js"></script>
        <!-- Scroll Trigger -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/ScrollTrigger.js"></script>
        <!-- Split Text -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/SplitText.js"></script>
        <!-- Magnetic -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/magnetic.js"></script>
        <!-- GSAP Animation -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/gsap-animation.js"></script>
        <!-- Theia Sticky -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/theia-sticky-sidebar.js"></script>
        <!-- Scripts JS -->
        <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/scripts.js"></script>

        <script>(function () {
                        function c() {
                            var b = a.contentDocument || a.contentWindow.document; if (b) {
                                var d = b.createElement('script'); d.innerHTML = "window.__CF$cv$params={r:'98094c9c48c4fd02',t:'MTc1ODExOTQwMy4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                data-cf-beacon='{"rayId":"98094c9c48c4fd02","version":"2025.8.0","serverTiming":{"name":{"cfExtPri":true,"cfEdge":true,"cfOrigin":true,"cfL4":true,"cfSpeedBrain":true,"cfCacheStatus":true}},"token":"125856bf84ab44059737e93b01aa0fef","b":1}'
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
                                            // window.location.href = 'account-info.html';
                                            break;
                                        case 'Hồ sơ driver':
                                            console.log('Navigate to driver profile');
                                            // window.location.href = 'driver-profile.html';
                                            break;
                                        case 'Cài đặt':
                                            console.log('Navigate to settings');
                                            // window.location.href = 'settings.html';
                                            break;
                                        case 'Trợ giúp':
                                            console.log('Navigate to help');
                                            // window.location.href = 'help.html';
                                            break;
                                        case 'Đăng xuất':
                                            console.log('Logout user');
                                            // Add logout logic here
                                            // window.location.href = 'logout.html';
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
    <!-- Custom Alert Modal - Thêm trước </body> -->
        <div id="subscriptionAlertModal" style="display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5);">
            <div style="position: relative; background-color: #fff; margin: 10% auto; padding: 30px; width: 90%; max-width: 500px; border-radius: 12px; box-shadow: 0 8px 32px rgba(0,0,0,0.2);">
                <span onclick="closeSubscriptionAlert()" style="position: absolute; top: 15px; right: 20px; font-size: 28px; font-weight: bold; color: #aaa; cursor: pointer;">&times;</span>

                <div style="text-align: center; margin-bottom: 20px;">
                    <i class="pbmit-base-icon-info" style="font-size: 48px; color: #ffc107;"></i>
                </div>

                <h3 style="text-align: center; margin-bottom: 15px; color: #2c3e50;">Active Subscription</h3>

                <p id="alertMessage" style="text-align: center; color: #6c757d; line-height: 1.6; margin-bottom: 25px;">
                    <!-- Message will be inserted by JavaScript -->
                </p>

                <div style="text-align: center;">
                    <button onclick="closeSubscriptionAlert()" style="background: #10b981; color: white; border: none; padding: 12px 30px; border-radius: 8px; font-size: 16px; cursor: pointer; transition: all 0.3s;">
                        OK, Got it
                    </button>
                </div>
            </div>
        </div>

        <script>
            function showSubscriptionAlert(event, currentPlan, endDate) {
                event.preventDefault();

                const modal = document.getElementById('subscriptionAlertModal');
                const message = document.getElementById('alertMessage');

                message.innerHTML = 'You are currently using <strong>' + currentPlan + '</strong> plan.<br><br>' +
                                   'Please register for a new plan on <strong>' + endDate + '</strong> when your current plan expires.';

                modal.style.display = 'block';
            }

            function closeSubscriptionAlert() {
                document.getElementById('subscriptionAlertModal').style.display = 'none';
            }

            // Close modal when clicking outside
            window.onclick = function(event) {
                const modal = document.getElementById('subscriptionAlertModal');
                if (event.target == modal) {
                    modal.style.display = 'none';
                }
            }

            // Close modal on escape key
            document.addEventListener('keydown', function(event) {
                if (event.key === 'Escape') {
                    closeSubscriptionAlert();
                }
            });
            // Get user wallet balance from session
            const userWalletBalance = ${not empty sessionScope.user.walletBalance ? sessionScope.user.walletBalance : 0};

            function showPaymentModal(event, planId, planName, planFee, planKwh, planDiscount, currentPlan, currentExpiry) {
                event.preventDefault();

                const modal = document.getElementById('paymentModal');
                const walletCard = document.getElementById('walletCard');
                const balanceStatus = document.getElementById('balanceStatus');
                const confirmBtn = document.getElementById('confirmPaymentBtn');
                const insufficientNotice = document.getElementById('insufficientNotice');
                const paymentNote = document.getElementById('paymentNote');

                console.log('=== Payment Modal Debug ===');
                console.log('Plan ID:', planId);
                console.log('Plan Name:', planName);
                console.log('Plan Fee:', planFee);
                console.log('User Balance:', userWalletBalance);

                // Set plan details
                document.getElementById('selectedPlanId').value = planId;
                document.getElementById('newPlanName').textContent = planName;
                document.getElementById('planFeeDisplay').textContent = '$' + planFee.toLocaleString('en-US', {minimumFractionDigits: 0});
                document.getElementById('planKwhDisplay').textContent = planKwh.toLocaleString('en-US', {minimumFractionDigits: 0}) + ' kWh';

                // Show discount if > 0
                const discountRow = document.getElementById('discountRow');
                if (planDiscount > 0) {
                    discountRow.style.display = 'flex';
                    document.getElementById('planDiscountDisplay').textContent = planDiscount + '%';
                } else {
                    discountRow.style.display = 'none';
                }

                // Show current plan if exists
                if (currentPlan) {
                    document.getElementById('currentPlanSection').style.display = 'block';
                    document.getElementById('currentPlanName').textContent = currentPlan;
                    document.getElementById('currentPlanExpiry').textContent = currentExpiry;
                } else {
                    document.getElementById('currentPlanSection').style.display = 'none';
                }

                // Check if user has enough balance
                const hasEnoughBalance = userWalletBalance >= planFee;

                console.log('Has Enough Balance:', hasEnoughBalance);
                console.log('Confirm Button:', confirmBtn);

                if (hasEnoughBalance) {
                    // Sufficient balance
                    walletCard.classList.remove('wallet-insufficient');
                    balanceStatus.innerHTML = '<div style="background: #d1fae5; padding: 8px 15px; border-radius: 6px;"><p style="margin: 0; color: #065f46; font-weight: 600; font-size: 14px;">✓ Sufficient Balance</p></div>';
                    confirmBtn.disabled = false;
                    confirmBtn.style.opacity = '1';
                    insufficientNotice.style.display = 'none';
                    paymentNote.style.display = 'block';
                    console.log('✅ Button enabled');
                } else {
                    // Insufficient balance
                    walletCard.classList.add('wallet-insufficient');
                    balanceStatus.innerHTML = '<div style="background: #fecaca; padding: 8px 15px; border-radius: 6px;"><p style="margin: 0; color: #991b1b; font-weight: 600; font-size: 14px;">⚠️ Insufficient</p></div>';
                    confirmBtn.disabled = true;
                    confirmBtn.style.opacity = '0.5';
                    insufficientNotice.style.display = 'block';
                    paymentNote.style.display = 'none';
                    console.log('❌ Button disabled');
                }

                // Show modal
                modal.style.display = 'block';
                document.body.style.overflow = 'hidden';
            }

            function closePaymentModal() {
                const modal = document.getElementById('paymentModal');
                modal.style.display = 'none';
                document.body.style.overflow = 'auto';
            }

            // Close modal when clicking outside
            window.onclick = function(event) {
                const modal = document.getElementById('paymentModal');
                if (event.target === modal) {
                    closePaymentModal();
                }
            }

            // Close modal on Escape key
            document.addEventListener('keydown', function(event) {
                if (event.key === 'Escape') {
                    closePaymentModal();
                }
            });
        </script>
    </body>

    <!-- Mirrored from evgrid-demo.pbminfotech.com/html-demo/our-plans.html by HTTrack Website Copier/3.x [XR&CO'2014], Wed, 17 Sep 2025 14:32:06 GMT -->

</html>