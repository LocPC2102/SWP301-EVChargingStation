<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!doctype html>
<html class="no-js" lang="en">

    <head>
        <meta charset="utf-8">
        <meta http-equiv="x-ua-compatible" content="ie=edge">
        <title>Our Plans – Evgrid Demo1 HTML Template</title>
        <meta name="robots" content="noindex, follow">
        <meta name="description" content="">
      
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
        <link rel="shortcut icon" type="image/x-icon" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/fevicon.png">
        <link href='https://cdn.boxicons.com/fonts/basic/boxicons.min.css' rel='stylesheet'>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/bootstrap.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/fontawesome.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/flaticon.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/pbminfotech-base-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/themify-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/swiper.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/magnific-popup.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/aos.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/shortcode.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/base.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/responsive.css">

      
        <style>
            /* ========================================================================= */
            /* === CSS MỚI: CHỦ ĐỀ XANH LÁ & TRẮNG CHO MODAL THANH TOÁN === */
            /* ========================================================================= */

            /* 1. Đồng bộ Font chữ cho toàn bộ Modal */
            .payment-modal-content {
                /* Áp dụng font body chung của trang (từ base.css) */
                font-family: "Raleway", sans-serif !important; 
            }
            .payment-modal-content h3, 
            .payment-modal-content h4,
            .payment-modal-content strong,
            .wallet-balance,
            .btn-payment-confirm,
            .btn-payment-cancel {
                /* Áp dụng font heading cho các text quan trọng (từ base.css) */
                font-family: "Inter", sans-serif !important; 
            }

            /* Wallet icon placed before the wallet label */
            .wallet-balance-icon {
                margin-right: 8px;
                font-size: 18px;
                vertical-align: middle;
                color: #ef4444; /* changed to red */
            }

            /* 2. Wallet Card (Thẻ Ví) - Trạng thái mặc định */
            #walletCard {
                /* Chuyển sang nền trắng/xanh lá */
                background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%) !important; /* Nền xanh lá rất nhạt */
                border: 2px solid #a7f3d0 !important; /* Viền xanh lá nhạt */
                border-radius: 12px;
                padding: 20px;
                margin: -10px 0 20px 0; /* Margin âm phía trên để kéo lên */
                position: relative;
                overflow: hidden;
            }
            
            /* 3. Wallet Balance (Số dư) */
            #walletBalanceDisplay {
                /* Ghi đè inline style (màu xanh dương) sang xanh lá đậm */
                color: #047857 !important; 
                font-size: 20px;
                font-weight: 700;
                margin: 10px 0;
            }

            /* 4. Balance Status (Trạng thái "Sufficient") */
            #balanceStatus div {
                background: #d1fae5 !important; /* Nền xanh lá nhạt */
                padding: 8px 15px;
                border-radius: 6px;
            }
            #balanceStatus div p {
                margin: 0;
                color: #065f46 !important; /* Chữ xanh lá đậm */
                font-weight: 600;
                font-size: 14px;
                font-family: "Inter", sans-serif !important;
            }

            /* 5. Current Plan Card (Gói Hiện Tại) */
            #currentPlanSection > div {
                /* Ghi đè inline style (màu vàng) sang xanh lá */
                background: #f0fdf4 !important; /* Nền xanh lá rất nhạt */
                border-left: 4px solid #10b981 !important; /* Viền xanh lá đậm hơn */
                padding: 15px;
                border-radius: 8px;
                margin-top: -5px; /* Margin âm để kéo lên gần hơn với wallet card */
                margin-bottom: 15px;
            }
            #currentPlanSection h4 {
                color: #065f46 !important; /* Chữ xanh lá đậm */
                margin: 0 0 5px 0;
                font-size: 14px;
            }
            #currentPlanSection p {
                color: #065f46 !important; /* Chữ xanh lá đậm */
                margin: 5px 0 0 0;
                font-size: 13px;
            }
            #currentPlanName {
                color: #065f46 !important; /* Chữ xanh lá đậm */
                font-weight: 700;
                margin: 0;
                font-size: 18px;
            }

            /* 6. Invoice Style Summary (Hóa Đơn) */
            .plan-summary-card {
                background: #fff !important;
                border: 2px solid #e5e7eb;
                border-radius: 12px;
                box-shadow: 0 2px 12px rgba(0,0,0,0.07);
                padding: 0;
                margin: 15px 0;
                min-width: 480px; /* Tăng kích thước tối thiểu */
                font-family: "Inter", sans-serif;
            }
            .invoice-header {
                background: #f3f4f6;
                border-bottom: 1px solid #e5e7eb;
                padding: 15px 24px; /* Giảm padding để thu gọn header */
                display: flex;
                align-items: center;
                gap: 10px;
                border-radius: 12px 12px 0 0;
            }
            .invoice-header i {
                font-size: 22px;
                color: #059669;
            }
            .invoice-header span {
                font-size: 18px;
                font-weight: 700;
                color: #059669;
            }
            .invoice-table {
                width: 100%;
                border-collapse: collapse;
                margin: 0;
                padding: 12px 24px;
            }
            .invoice-table th, .invoice-table td {
                text-align: left;
                padding: 6px 16px; /* Giảm padding của cells */
                font-size: 13px; /* Giảm font size */
                color: #374151;
                white-space: nowrap;
                line-height: 1.3; /* Thu nhỏ line-height */
            }
            /* Điều chỉnh căn chỉnh cho tất cả các cell trong bảng */
            .invoice-table td {
                text-align: left;
                padding: 6px 16px;
                font-size: 13px;
                color: #374151;
                white-space: nowrap;
                line-height: 1.3;
            }

            /* Điều chỉnh cụ thể cho cột Details */
            .invoice-table td:last-child {
                min-width: 150px;
                padding-right: 20px;
                text-align: left; /* Đảm bảo text align left */
            }

            /* Điều chỉnh cho hàng discount */
            #discountRow td {
                display: table-cell; /* Đảm bảo hiển thị dạng table cell */
            }

            /* Xóa bỏ bất kỳ style float hoặc flex nào có thể ảnh hưởng */
            #planDiscountDisplay {
                float: none;
                display: inline;
            }

            .invoice-table th {
                font-weight: 600;
                color: #6b7280;
                border-bottom: 1px solid #e5e7eb;
            }
            .invoice-table tr:last-child td {
                border-bottom: none;
            }
            .invoice-total-row td {
                font-size: 18px;
                font-weight: 700;
                color: #059669;
                padding-top: 16px;
                border-top: 2px solid #e5e7eb;
            }
            .invoice-footer {
                background: #f9fafb;
                border-top: 1px solid #e5e7eb;
                padding: 14px 24px;
                font-size: 13px;
                color: #6b7280;
                border-radius: 0 0 12px 12px;
            }

            /* 7. Summary Highlights (Điểm nổi bật) */
            #planKwhDisplay,
            #planDiscountDisplay {
                /* Ghi đè inline style (màu vàng/cam) sang xanh lá */
                color: #059669 !important; /* Màu xanh lá đậm (giống nút) */
                font-weight: 700 !important;
            }

            /* 8. Payment Note (Ghi chú thanh toán) */
            #paymentNote {
                /* Ghi đè CSS cũ (màu vàng) sang xanh lá */
                background: #f0fdf4 !important;
                border-left: 4px solid #10b981 !important;
                padding: 15px;
                border-radius: 8px;
                margin-top: 15px;
            }
            #paymentNote p {
                color: #065f46 !important;
                font-size: 14px;
                margin: 0;
            }
            #paymentNote i {
                color: #10b981 !important;
                margin-right: 8px;
            }

            /* 9. Trạng thái LỖI (Màu đỏ/hồng được giữ nguyên) */
            /* Thẻ ví khi không đủ tiền */
            #walletCard.wallet-insufficient {
                background: linear-gradient(135deg, #fef2f2 0%, #fee2e2 100%) !important;
                border-color: #fca5a5 !important;
            }
            /* Chữ số dư khi không đủ tiền */
            .wallet-insufficient #walletBalanceDisplay {
                color: #991b1b !important; 
            }
            /* Thẻ "Insufficient" */
            .wallet-insufficient #balanceStatus div {
                 background: #fecaca !important;
                 padding: 8px 15px;
                 border-radius: 6px;
            }
            .wallet-insufficient #balanceStatus div p {
                 margin: 0; 
                 color: #991b1b !important; 
                 font-weight: 600; 
                 font-size: 14px;
            }
            /* Thông báo lỗi dưới cùng */
            .insufficient-notice {
                display: none; /* Sẽ được JS bật lên */
                border-left: 4px solid #ef4444 !important;
                background: #fef2f2 !important;
                padding: 15px;
                border-radius: 8px;
                margin-top: 12px; /* Giảm margin */
            }
            .insufficient-notice p {
                color: #991b1b !important;
                margin: 0;
                font-weight: 600;
            }
            .insufficient-notice i {
                color: #ef4444 !important;
                margin-right: 8px;
            }

            /* 10. Các CSS Gốc (Pricing Table, Nút, Modal...) */

            /* Kích thước giá */
            .pbmit-pricing-table-box .pbminfotech-ptable-price {
                font-size: 60px;
                line-height: 1;
            }
            .pbmit-pricing-table-box .pbminfotech-ptable-symbol {
                font-size: 30px;
                line-height: 1.2;
            }
            .pbmit-pricing-table-box .pbminfotech-ptable-frequency {
                font-size: 16px;
            }

            /* Nút "Upgrade Now" */
            .pbmit-btn-outline {
                border: 2px solid #059669;
                color: #059669;
                background: transparent;
            }
            .pbmit-btn-outline:hover {
                background: #059669;
                color: #fff;
            }
            
            /* Nút "Confirm & Pay" */
            .btn-payment-confirm {
                background: linear-gradient(135deg, #10b981 0%, #059669 100%);
                color: white;
                padding: 15px 40px;
                border: none;
                border-radius: 9999px;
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

            /* Nút "Cancel" */
            .btn-payment-cancel {
                background: #6b7280;
                color: white;
                padding: 15px 40px;
                border: none;
                border-radius: 9999px;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
            }
            .btn-payment-cancel:hover {
                background: #4b5563;
            }

            /* CSS Modal CCCD (Giữ nguyên) */
            .cccd-status-icon-wrapper {
                background: #d1fae5; 
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 20px;
                text-align: center;
                display: flex;
                justify-content: center;
                align-items: center;
            }
            .cccd-status-icon-wrapper .bx-check-shield {
                font-size: 48px;
                color: #10b981;
            }
            .cccd-header-icon {
                font-size: 42px;
                color: #fff;
            }
            #cccdVerificationModal .payment-note {
                background: #e0ffe0 !important;
                border-left-color: #4CAF50 !important; 
            }
            #cccdVerificationModal .payment-note p {
                 color: #047857 !important;
            }
            #cccdVerificationModal .payment-note i {
                 color: #047857 !important;
            }
            
            /* CSS Nút Tắt Modal (Giữ nguyên) */
            .payment-modal-content {
                position: relative;
            }
            .payment-close {
                position: absolute;
                top: 15px;
                right: 20px;
                font-size: 32px;
                font-weight: bold;
                color: #aaa; /* Đổi màu nút X thành màu xám cho dễ thấy trên nền trắng */
                    top: 50%;
                    transform: translate(-50%, -50%); /* perfectly center modal */
                    max-height: calc(100vh - 120px); /* equal gap above and below for breathing room */
                    padding-top: 32px; /* more top padding for distance from url bar */
                    padding-bottom: 32px; /* more bottom padding for distance from taskbar */
                color: #000;
            }

            /* CSS Avatar Dropdown (Giữ nguyên) */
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
                width: 50px !important;
                height: 50px !important;
                border-radius: 50%;
                object-fit: cover;
                border: 2px solid rgba(255, 255, 255, 0.5);
                box-shadow:
                    0 0 8px rgba(255, 255, 255, 0.5), 
                    inset 0 0 8px rgba(255, 255, 255, 0.3);
                transition: all 0.3s ease;
                cursor: pointer; 
                margin-right: 15px;
            }
            .pbmit-avatar-trigger img:hover {
                transform: scale(1.05);
                box-shadow:
                    0 0 12px rgba(255, 255, 255, 0.7), 
                    inset 0 0 12px rgba(255, 255, 255, 0.5);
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
                    padding: 20px 24px 24px 24px; /* more bottom padding for info */
                    font-size: 13px;
                    color: #6b7280;
                    border-radius: 0 0 20px 20px; /* more pronounced bottom corners */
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
            @media (max-width: 768px) {
                .pbmit-dropdown-menu {
                    right: -50px;
                    min-width: 250px;
                }
            }

            /* CSS Modal (Giữ nguyên) */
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
            /* Modal: compact size matching the design
               - Sized to match provided screenshot
               - Centered in viewport
               - Optimized spacing for content */

            .payment-modal-content {
                background-color: #f7fafc;
                position: fixed;
                left: 50%;
                top: 50%;
                /* ✅ THAY ĐỔI 1: Căn giữa tuyệt đối theo chiều dọc */
                transform: translate(-50%, -50%);
                margin: 0;
                width: calc(100% - 80px);
                max-width: 580px;
                min-width: 520px;
                /* ✅ THAY ĐỔI 2: Đảm bảo khoảng cách trên/dưới bằng nhau (40px) */
                max-height: calc(100vh - 60px);
                border-radius: 12px;
                box-shadow: 0 12px 48px rgba(0,0,0,0.22);
                animation: slideDown 0.28s ease-out;
                overflow: hidden;
                box-sizing: border-box;
                /* ✅ THAY ĐỔI 3: Tăng padding trên/dưới cho "khung" modal */
                padding-top: 24px;
                padding-bottom: 24px;
            }

            /* Modal body styling: make content compact so it fits without internal scrollbar */
            .payment-body {
                /* make the inner content feel a bit taller and less cramped */
                padding: 24px 20px 24px 20px; /* increased inner vertical padding for a taller visual content area */
                box-sizing: border-box;
                /* remove internal cap and keep overflow hidden so no internal scrollbar appears
                   the outer .payment-modal-content controls overall height */
                max-height: none;
                overflow-y: hidden; /* absolutely no internal scrollbar */
                font-size: 13px; /* keep compact font to help content fit */
                line-height: 1.22; /* slightly increased line-height for better vertical rhythm */
            }

            /* Further compact typography and spacing inside modal */
            .payment-body h3,
            .payment-body h4 {
                font-size: 0.98em;
                margin: 8px 0; /* a touch more vertical spacing for headings */
            }
            .payment-body p,
            .payment-body label,
            .payment-body span {
                font-size: 0.9em;
                margin: 4px 0;
            }
            .payment-body .plan-summary-card,
            .payment-body #walletCard,
            .payment-body .payment-note {
                padding: 10px 12px; /* slightly taller card internals so things don't feel cramped */
                border-radius: 8px;
            }
            .payment-body .plan-summary-row {
                padding: 6px 0;
            }
            .payment-body .btn-payment-confirm,
            .payment-body .btn-payment-cancel {
                padding: 8px 14px;
                font-size: 13px;
            }
            .payment-body input,
            .payment-body select,
            .payment-body textarea {
                font-size: 12px;
                padding: 6px 8px;
            }

            @keyframes slideDown {
                from { opacity: 0; transform: translateY(-50px); }
                to { opacity: 1; transform: translateY(0); }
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
            .payment-footer {
                display: flex;
                gap: 15px;
                justify-content: center;
                margin-top: 20px;
                margin-top: 20px; /* Giảm margin-top */
            }

            /* Điều chỉnh padding của modal content */
            .payment-modal-content {
                padding: 20px 24px 32px 24px; /* Giảm padding-top để nội dung lên cao hơn */
            }

            /* Điều chỉnh vị trí các phần tử bên trong */
            #walletCard {
                margin: -10px 0 20px 0; /* Margin âm phía trên để kéo lên */
            }

            #currentPlanSection {
                margin-top: -5px; /* Margin âm để kéo lên gần hơn với wallet card */
            }

            .plan-summary-card {
                margin: 15px 0; /* Giữ nguyên margin để tạo khoảng cách với các phần khác */
            }

            /* Điều chỉnh khoảng cách giữa các phần tử trong invoice */
            .invoice-header {
                padding: 15px 24px; /* Giảm padding để thu gọn header */
            }

            .invoice-table th, 
            .invoice-table td {
                padding: 6px 16px; /* Giảm padding của cells */
            }

            /* Điều chỉnh footer */
            .payment-footer {
                margin-top: 20px; /* Giảm margin-top */
            }

            /* Điều chỉnh notice */
            .insufficient-notice {
                margin-top: 12px; /* Giảm margin */
            }
        </style>
    </head>

    <body>
        <div class="page-wrapper about-us">

            <header class="site-header header-style-1">
                <div class="pbmit-header-overlay">
                
                    <div class="site-header-menu">
                        <div class="container-fluid">
                            <div class="pbmit-header-content d-flex justify-content-between align-items-center">
                                <div class="pbmit-logo-menuarea d-flex justify-content-between align-items-center">
  
                                    <div class="site-branding">
                                        <h1 class="site-title">
                        
                                            <a href="evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">
                                                <img class="logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo-white.svg" alt="EVgrid">
                            
                                                <img class="sticky-logo-img" src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="EVgrid">
                                            </a>
                                 
                                        </h1>
                                    </div>
                                </div>
                         
                                <div class="site-navigation">
                                    <nav class="main-menu navbar-expand-xl navbar-light">
                                        <div class="navbar-header">
            
                                            <button class="navbar-toggler" type="button">
                   
                                                <i class="pbmit-base-icon-menu-1"></i>
                                            </button>
                          
                                        </div>
                                        <div class="pbmit-mobile-menu-bg"></div>
                                        <div class="collapse navbar-collapse clearfix show" 
                                             id="pbmit-menu">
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
                 
                                                    <li>
                                                        <a href="evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">Home</a>
        
                                                    </li>
                                                    <li class="dropdown active">
  
                                                        <a href="evgrid-demo.pbminfotech.com/html-demo/about-us.jsp">About us</a>
                                            
                                                        <ul>
                                                            <li><a href="evgrid-demo.pbminfotech.com/html-demo/our-history.jsp">Our History</a></li>
                          
                                                            <li><a href="${pageContext.request.contextPath}/ViewSubscriptionPlans">Our Plans</a></li>
                                                    </li>
            
                                                            <li><a href="evgrid-demo.pbminfotech.com/html-demo/faq.jsp">Faq</a></li>
                                                </ul>
           
                                                    </li>
                                                <li class="dropdown">
              
                                                    <a href="evgrid-demo.pbminfotech.com/html-demo/services.jsp">Services</a>
                                                    <ul>
         
                                                        <li><a href="evgrid-demo.pbminfotech.com/html-demo/services.jsp">Services</a></li>
                                                    
                                                        <li><a href="evgrid-demo.pbminfotech.com/html-demo/service-details.jsp">Service Detail</a></li>
                                                    </ul>
                                          
                                                </li>
                                                <li class="dropdown">
              
                                                    <a href="evgrid-demo.pbminfotech.com/html-demo/portfolio-m-grid-wide.jsp">Portfolio</a>
                                                    <ul>
                                        
                                                        <li class="">
                                                            <a href="evgrid-demo.pbminfotech.com/html-demo/portfolio-grid-col-3.jsp">EV Charging station</a>
                    
                                                        </li>
                                                    </ul>
            
                                                    </li>
                                                <li class="dropdown">
               
                                                    <a href="evgrid-demo.pbminfotech.com/html-demo/blog-sortable-grid-view.jsp">Blogs</a>
                                                    <ul>
          
                                                        <li class="dropdown">
                                                     
                                                            <a href="#">Vietnam blogs</a>
                                                            <ul>
                               
                                                                <li><a href="evgrid-demo.pbminfotech.com/html-demo/blog-classic.jsp">Overview</a></li>
                                                                <li><a href="evgrid-demo.pbminfotech.com/html-demo/blog-single-details.jsp">Detail</a>
 
                                                                </li>
                                     
                                                        </ul>
                                                        </li>
                     
                                                        <li class="dropdown">
                                                            <a href="#">World blogs</a>
  
                                                            <ul>
                                          
                                                                <li><a href="evgrid-demo.pbminfotech.com/html-demo/blog-classic.jsp">Overview</a></li>
                                                                <li><a href="evgrid-demo.pbminfotech.com/html-demo/blog-single-details.jsp">Detail</a>
            
                                                                </li>
                                                
                                                            </ul>
                                                        </li>
                                
                                                    </ul>
                                                </li>
                                
                                                <li><a href="evgrid-demo.pbminfotech.com/html-demo/contact-us.jsp">Contact Us</a></li>
                                                </ul>
                                  
                                            </div>
                                        </div>
                                    </nav>
              
                                </div>
                                <div class="pbmit-right-box d-flex align-items-center">
                                    <% if (session.getAttribute("user") != null) { %>
                                    <div class="pbmit-header-avatar-dropdown">
                                        <div class="pbmit-avatar-wrapper">
                                        
                                            <div class="pbmit-avatar-trigger" title="User Menu">
                                                <c:choose>
                                                    <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                              
                                                        <c:choose>
                                                            <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
            
                                                                <img src="${sessionScope.user.avatarUrl}" 
                                              
                                                                     alt="User Avatar" 
                                                                     style="width: 40px;
                                                                            height: 40px; border-radius: 50%; object-fit: cover;"
                                                                     onerror="this.style.display='none';
                                                                             this.nextElementSibling.style.display='flex';">
                                                            </c:when>
                                        
                                                            <c:otherwise>
                                                                <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
              
                                                                     alt="User Avatar" 
                                           
                                                                     style="width: 40px;
                                                                            height: 40px; border-radius: 50%; object-fit: cover;"
                                                                     onerror="this.style.display='none';
                                                                             this.nextElementSibling.style.display='flex';">
                                                            </c:otherwise>
                                        
                                                        </c:choose>
                                                        <div style="display: none;
                                                             width: 40px; height: 40px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center;
                                                             justify-content: center;">
                                                            <i class="pbmit-base-icon-user-3" style="font-size: 20px;
                                                               color: white;"></i>
                                                        </div>
                                           
                                                    </c:when>
                                                    <c:otherwise>
                                       
                                                        <div style="width: 50px;
                                                             height: 50px; border-radius: 50%;
                                                             background: linear-gradient(135deg, #10b981, #059669);
                                                             display: flex; align-items: center; justify-content: center;
                                                             border: 2px solid rgba(255, 255, 255, 0.5); /* Border mờ */
                                                             box-shadow: 0 0 8px rgba(16, 185, 129, 0.5), /* Ánh sáng bên ngoài màu xanh */
              
                                                             inset 0 0 8px rgba(16, 185, 129, 0.3);
                                                             /* Hiệu ứng viền bên trong màu xanh */
                                                             margin-right: 15px;
                                                             cursor: pointer;">
                                                            <svg width="32" height="32" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24">
                              
                                                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                                           
                                                                <circle cx="12" cy="7" r="4"/>
                                                            </svg>
                                    
                                                        </div>
                                                    </c:otherwise>
                            
                                                </c:choose>
                                                </div>
                                        </div>
                                        <div class="pbmit-dropdown-menu">
      
                                            <div class="pbmit-dropdown-header">
                                                <div class="pbmit-user-info">
            
                                                    <div class="pbmit-user-avatar">
                                                        <c:choose>
                                        
                                                            <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                                                <c:choose>
         
                                                                    <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                       
                                                                        <img src="${sessionScope.user.avatarUrl}" 
                                                                 
                                                                             alt="User Avatar" 
                                                                             style="width: 50px;
                                                                                    height: 50px; border-radius: 50%; object-fit: cover;"
                                                                             onerror="this.style.display='none';
                                                                                     this.nextElementSibling.style.display='flex';">
                                                                    </c:when>
                                
                                                                    <c:otherwise>
                                                                
                                                                        <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                                                             alt="User Avatar" 
           
                                                                             style="width: 50px;
                                                                                    height: 50px; border-radius: 50%; object-fit: cover;"
                                                                             onerror="this.style.display='none';
                                                                                     this.nextElementSibling.style.display='flex';">
                                                                    </c:otherwise>
                                
                                                                </c:choose>
                                                                <div style="display: none;
                                                                     width: 50px; height: 50px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center;
                                                                     justify-content: center;">
                                                                    <i class="pbmit-base-icon-user-3" style="font-size: 24px;
                                                                       color: white;"></i>
                                                                </div>
                                   
                                                            </c:when>
                                                            <c:otherwise>
               
                                                                <div style="width: 40px;
                                                                     height: 40px; border-radius: 50%;
                                                                     background: linear-gradient(135deg, #10b981, #059669);
                                                                     display: flex; align-items: center;
                                                                     justify-content: center;">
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
                                            <div 
                                                 class="pbmit-dropdown-body">
                                                <a href="${pageContext.request.contextPath}/ViewProfileController" class="pbmit-dropdown-item">
                                                  
                                                    <i class="pbmit-base-icon-user-3"></i>
                                                    <span>Profile manage</span>
                                            
                                                </a>
                                            </div>
                                            <div class="pbmit-dropdown-divider"></div>
       
                                            <div class="pbmit-dropdown-footer">
                                                <form action="${pageContext.request.contextPath}/LogoutController" method="post" style="margin: 0;">
          
                                                    <button type="submit" class="pbmit-dropdown-item pbmit-logout" style="width: 100%;
                                                            text-align: left; background: none; border: none; cursor: pointer;">
                                                        <i class="pbmit-base-icon-logout"></i>
                                    
                                                        <span>Logout</span>
                                                    </button>
                            
                                                </form>
                                            </div>
                                    
                                        </div>
                                    </div>
                                    <% } else { %>
                    
                                    <div class="pbmit-sign-in-btn">
                                      
                                        <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/index.html">
                                            <span class="pbmit-button-text">
                                                <i class="pbmit-base-icon-user-3"></i> 
                                                Sign In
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
                                        <a title="" href="evgrid-demo.pbminfotech.com/html-demo/index-2.jsp" 
                                           class="home"><span>Evgrid</span></a>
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
            <div class="page-content">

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

                                <div class="row">
                                    <c:choose>
                                        <c:when test="${not empty plans}">
  
                                            <c:forEach var="plan" items="${plans}" varStatus="status">

                                                <%-- ✅ KIỂM TRA: Nếu là Free 
                                                Plan và user đã từng dùng thì BỎ QUA --%>
                                                <c:set var="skipFreePlan" value="false" />
                                        
                                                <c:if test="${not empty sessionScope.user && plan.planName == 'Free Plan'}">
                                                    <%-- Check nếu user đã từng dùng Free Plan --%>
                       
                                                    <c:if test="${not empty sessionScope.activeSubscription && sessionScope.activeSubscription.planName != 'Free Plan'}">
                                                        <%-- User đã upgrade từ Free Plan 
                                                        rồi, không hiện Free Plan nữa --%>
                                                        <c:set var="skipFreePlan" value="true" />
                                   
                                                    </c:if>
                                                </c:if>

                                   
                                                <%-- Chỉ hiển thị plan nếu không bị skip --%>
                                                <c:if test="${not skipFreePlan}">
                            
                                                    <div class="pbmit-ptable-col col-lg-4 col-md-6 col-sm-12 ${status.index == 1 ?
                                                         'pbmit-pricing-table-featured-col' : ''}">
                                                        <div class="pbmit-pricing-table-box">
                                         
                                                            <div class="pbmit-head-wrap">
                                                                <h3 class="pbminfotech-ptable-heading">${plan.planName}</h3>
               
                                                                <div class="pbmit-price-wrapper">
                                                  
                                                                    <div class="pbmit-ptable-price-w">

                                                                        <div class="pbminfotech-ptable-price">
        
                                                                            <fmt:formatNumber value="${plan.monthlyFee}" pattern="#,##0" />
                             
                                                                        </div>
                                                         
                                                                        <div class="pbminfotech-ptable-symbol"> VND</div>
                                                                    </div>
               
                                                                    <div class="pbminfotech-ptable-frequency">/mo</div>
                                              
                                                                </div>
                                                                <c:if test="${status.index == 1}">
               
                                                                    <div class="pbmit-ptablebox-featured-w">Most Popular</div>
                                             
                                                                </c:if>
                                                            </div>
                     
                                                            <div class="pbmit-ptable-inner">
                                                            
                                                                <div class="pbmit-ptable-lines-w">
                                                                    <c:if test="${not empty plan.description}">
                                                      
                                                                        <div class="pbmit-ptable-line">
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
   
                                                                            ${plan.description}
                           
                                                                        </div>
                                                       
                                                                    </c:if>

                                                                    <div class="pbmit-ptable-line">
                                              
                                                                        <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done"></i>
                                                                        
                                                                        <fmt:formatNumber value="${plan.monthlyFreeKWH}" pattern="#,##0" /> kWh included
                                                                    </div>

                           
                                                                    <c:if test="${plan.priceDiscountPercent != null && plan.priceDiscountPercent > 0}">
                                                                        <div class="pbmit-ptable-line">
         
                                                                            <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done" style="color: orange"></i>
                             
                                                                            <fmt:formatNumber value="${plan.priceDiscountPercent}" pattern="#,##0.#" />% discount on charging
                                               
                                                                        </div>
                                                                    </c:if>

       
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
                                                                            <a class="pbmit-btn ${status.index == 1 ?
                                                                               '' : 'pbmit-btn-outline'}" 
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
                                                           
                                                                                <c:when test="${not empty sessionScope.activeSubscription && 
                                                                                                fn:toLowerCase(fn:trim(sessionScope.activeSubscription.planName)) == fn:toLowerCase(fn:trim(plan.planName))}">
                                                                            
                                                                                    <button class="pbmit-btn" style="background: #28a745; cursor: default;
                                                                                            pointer-events: none;" disabled>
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
                 
                                                                                            <a href="#" class="pbmit-btn ${status.index == 1 ?
                                                                                               '' : 'pbmit-btn-outline'}"
                                                                                               onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', 
                                                                                                        ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent}, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />')">
                                                                                             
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
                             
                                                                                            <a href="#" class="pbmit-btn ${status.index == 1 ?
                                                                                               '' : 'pbmit-btn-outline'}"
                                                                                               onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', 
                                                                                                        ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent}, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />')">
                                                                                             
                                                                                                <span class="pbmit-button-text">Upgrade Now</span>	
                                                                                               
                                                                                                <span class="pbmit-button-icon-wrapper">
                                                                                                  
                                                                                                    <span class="pbmit-button-icon">
                                                                                                 
                                                                                                        <i class="pbmit-base-icon-black-arrow-1"></i>		
                                                                                            
                                                                                                    </span>
                                                                                            
                                                                                                </span>
                                                                                            </a>
    
                                                                                        </c:when>

                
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
                        
                                                                                    <a href="#" class="pbmit-btn ${status.index == 1 ?
                                                                                       '' : 'pbmit-btn-outline'}"
                                                                                       onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent != null ? plan.priceDiscountPercent : 
                                                                                                0}, '', ''); return false;">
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
                <div id="cccdVerificationModal" class="payment-modal">
                  
                    <div class="payment-modal-content" style="max-width: 500px;">
                        
                        <span class="payment-close" onclick="closeCccdModal()">&times;</span>
                        
                        <div class="payment-header" style="background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);">
                            <div style="text-align: center;">
    
                                <div style="background: rgba(255,255,255,0.2);
                                     width: 80px; height: 80px; margin: 0 auto 15px; border-radius: 50%; display: flex; align-items: center;
                                     justify-content: center;">
                                    <i class='bxr bx-alert-triangle cccd-header-icon'></i>
                                </div>
                                <h3 style="color: #fff;
                                    margin: 0; font-size: 24px; font-weight: 600;">CCCD Verification Required</h3>
                            </div>
                        </div>

                        <div class="payment-body">
                
                            <div style="text-align: center;
                                 margin-bottom: 25px;">
                                 <div class="cccd-status-icon-wrapper">
                                    <i class='bx bx-check-shield'></i>
                                </div>

                                <h4 id="cccdModalTitle" style="color: #1f2937;
                                    margin-bottom: 10px; font-size: 18px;">CCCD Update Required</h4>
                                <p id="cccdModalMessage" style="color: #6b7280;
                                   line-height: 1.6; margin: 0;">
                                    You need to update your CCCD information before subscribing to a plan.
                                </p>
                  
                            </div>

                            <div style="background: #fef3c7;
                                 border-left: 4px solid #fbbf24; padding: 15px; border-radius: 8px; margin-bottom: 25px;">
                                <p style="margin: 0;
                                   color: #92400e; font-size: 14px;">
                                    <i class="pbmit-base-icon-info" style="color: #f59e0b;
                                       margin-right: 8px;"></i>
                                    <strong>Note:</strong> Your CCCD information will be reviewed by admin before you can subscribe.
                                </p>
                   
                            </div>

                            <div class="payment-footer" style="flex-direction: column;
                                 gap: 12px;">
                                <a href="${pageContext.request.contextPath}/ViewProfileController" 
                                   class="btn-payment-confirm" 
                             
                                   style="width: 100%; text-decoration: none; text-align: center;
                                          display: block;">
                                    <i class="pbmit-base-icon-edit" style="margin-right: 8px;"></i>
                                    Update CCCD Now
                      
                                </a>
                                <button type="button" 
                                        class="btn-payment-cancel" 
               
                                        style="width: 100%;" 
                                        onclick="closeCccdModal()">
                                 
                                    <i class="pbmit-base-icon-close" style="margin-right: 8px;"></i>
                                    Cancel
                                </button>
                          
                            </div>
                        </div>
                    </div>
                </div>
                <div id="paymentModal" class="payment-modal">
 
                    <div class="payment-modal-content">                       

                        <div class="payment-body">
                            <div id="walletCard" class="wallet-card">
                                <div style="display: flex;
                                     justify-content: space-between; align-items: center; position: relative; z-index: 1;">
                                    <div>
                                        <h4 style="margin: 0 0 5px 0;
                                            color: #64748b; font-size: 14px; font-weight: 600;"><i class='bx bxs-wallet wallet-balance-icon'></i> WALLET BALANCE</h4>
                                        <div id="walletBalanceDisplay" class="wallet-balance" style="color: #0ea5e9;">
                                            <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,##0" /> VND
 
                                        </div>
                                    </div>
                         
                                    <div id="balanceStatus"></div>
                                </div>
                            </div>

                            
                            <div id="currentPlanSection" style="display: none;">
                                <div style="background: #fef3c7;
                                     border-left: 4px solid #fbbf24; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                                    <h4 style="margin: 0 0 5px 0;
                                        font-size: 14px; color: #92400e;">Current Plan</h4>
                                    <p id="currentPlanName" style="margin: 0;
                                       font-size: 18px; font-weight: 700; color: #f59e0b;"></p>
                                    <p style="margin: 5px 0 0 0;
                                       font-size: 13px; color: #92400e;">
                                        Expires on: <span id="currentPlanExpiry"></span>
                                    </p>
                  
                                </div>
                            </div>

                            <div class="plan-summary-card">
                                <div class="invoice-header">
                                    <i class='bx bx-receipt'></i>
                                    <span>Invoice</span>
                                </div>
                                <table class="invoice-table">
                                    <tr>
                                        <th>Item</th>
                                        <th>Details</th>
                                    </tr>
                                    <tr>
                                        <td>Subscription Plan</td>
                                        <td id="newPlanName"></td>
                                    </tr>
                                    <tr>
                                        <td>Monthly Fee</td>
                                        <td id="planFeeDisplay"></td>
                                    </tr>
                                    <tr>
                                        <td>Free kWh Included</td>
                                        <td id="planKwhDisplay"></td>
                                    </tr>
                                    <tr id="discountRow">
                                        <td>Discount</td>
                                        <td id="planDiscountDisplay"></td>
                                    </tr>
                                    <tr class="invoice-total-row">
                                        <td>Total Payment</td>
                                        <td id="totalPaymentDisplay"></td> <!-- Changed ID -->
                                    </tr>
                                </table>
                                <div class="invoice-footer">
                                    Please review plan details and confirm payment to activate your subscription.
                                </div>
                            </div>

                           
                                <div id="insufficientNotice" class="insufficient-notice" style="display: none;">
                                    <p>
                                        <i class="pbmit-base-icon-close"></i>
                                        Insufficient wallet balance. Please top up your wallet to continue.
                                    </p>
              
                                </div>

                                <div id="paymentNote" class="payment-note">
             
                                    <p>
                                        <i class="pbmit-base-icon-info"></i>
                                        <strong>Note:</strong> The payment will be deducted from your wallet immediately upon confirmation.
                                    </p>
            
                                </div>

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


                </div>
                <footer class="site-footer"></footer>
                <script>
             
                    fetch('${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/footer.jsp?v=' + new Date().getTime())
                            .then(response => response.text())
                            .then(data => {
                              
                                document.querySelector('.site-footer').innerHTML = data;
                            })
                            .catch(error => console.error('Error loading footer:', error));
                </script>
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
                <div class="pbmit-progress-wrap">
                    <svg class="pbmit-progress-circle svg-content" width="100%" height="100%" viewBox="-1 -1 102 102">
    
                        <path d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98"></path>
                    </svg>
                </div>
                </div>
      
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/popper.min.js"></script>
       
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/bootstrap.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.waypoints.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.appear.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/numinate.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/swiper.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.magnific-popup.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/circle-progress.js"></script>
        
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/jquery.countdown.min.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/aos.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/gsap.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/ScrollTrigger.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/SplitText.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/magnetic.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/gsap-animation.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/theia-sticky-sidebar.js"></script>
            <script src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/js/scripts.js"></script>

            <script>(function () {
                        function c() {
                   
                            var b = a.contentDocument || a.contentWindow.document;
                            if (b) {
                                var d = b.createElement('script');
                                d.innerHTML = "window.__CF$cv$params={r:'98094c9c48c4fd02',t:'MTc1ODExOTQwMy4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='../cdn-cgi/challenge-platform/h/g/scripts/jsd/f78657f80e4b/maind41d.js';document.getElementsByTagName('head')[0].appendChild(a);";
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
                                var e = document.onreadystatechange ||
                                        function () { };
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
                                        case 
                                                'Xem thông tin tài khoản':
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
            <div id="subscriptionAlertModal" style="display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5);">
                <div style="position: relative; background-color: #fff; margin: 10% auto; padding: 30px; width: 90%; max-width: 500px; border-radius: 12px; box-shadow: 0 8px 32px rgba(0,0,0,0.2);">
               
                    <span onclick="closeSubscriptionAlert()" style="position: absolute; top: 15px; right: 20px; font-size: 28px; font-weight: bold; color: #aaa; cursor: pointer;">&times;</span>

                    <div style="text-align: center; margin-bottom: 20px;">
                        <i class="pbmit-base-icon-info" style="font-size: 48px; color: #ffc107;"></i>
                    </div>

       
                    <h3 style="text-align: center; margin-bottom: 15px; color: #2c3e50;">Active Subscription</h3>

                    <p id="alertMessage" style="text-align: center;
                       color: #6c757d; line-height: 1.6; margin-bottom: 25px;">
                        </p>

                    <div style="text-align: center;">
                      
                        <button onclick="closeSubscriptionAlert()" style="background: #10b981; color: white; border: none; padding: 12px 30px; border-radius: 8px; font-size: 16px; cursor: pointer;
                                transition: all 0.3s;">
                            OK, Got it
                        </button>
                    </div>
                </div>
        
            </div>


            <script>
                function showSubscriptionAlert(event, currentPlan, endDate) {
                    event.preventDefault();

                    const modal = document.getElementById('subscriptionAlertModal');
                    const 
                            message = document.getElementById('alertMessage');

                    message.innerHTML = 'You are currently using <strong>' + currentPlan + '</strong> plan.<br><br>' +
                            'Please register for a new plan on <strong>' + endDate + '</strong> when your current plan expires.';

                    modal.style.display = 
                            'block';
                }

                function closeSubscriptionAlert() {
                    document.getElementById('subscriptionAlertModal').style.display = 'none';
                }

                // Close modal when clicking outside
       
                window.onclick = function (event) {
                    const modal = document.getElementById('subscriptionAlertModal');
                    if (event.target == modal) {
                        modal.style.display = 'none';
                    }
                }

                // Close modal on escape key
                document.addEventListener('keydown', function (event) {
                    if (event.key === 'Escape') {
                    
                        closeSubscriptionAlert();
                    }
                });
                // Get user info from session
                const userWalletBalance = ${not empty sessionScope.user.walletBalance ?
                        sessionScope.user.walletBalance : 0};
                const userCccd = '${not empty sessionScope.user.cccd ? sessionScope.user.cccd : ""}';
                const userStatus = '${not empty sessionScope.user.status ?
                        sessionScope.user.status : ""}';

                console.log('=== User Info ===');
                console.log('Wallet Balance:', userWalletBalance);
                console.log('CCCD:', userCccd);
                console.log('Status:', userStatus);
                function showPaymentModal(event, planId, planName, planFee, planKwh, planDiscount, currentPlan, currentExpiry) {
                    event.preventDefault();
                    console.log('=== showPaymentModal called ===');
                    console.log('Plan:', planName);
                    console.log('Checking CCCD:', userCccd);
                    console.log('Checking Status:', userStatus);
                    // ✅ KIỂM TRA CCCD TRƯỚC
                    if (!userCccd || userCccd.trim() === '') {
                        console.log('>>> ❌ User has no CCCD, showing modal');
                        showCccdModal('CCCD Update Required',
                                'You need to update your CCCD information before subscribing to a plan.');
                        return false;
                    }

                    if (userStatus !== 'Active') {
                        console.log('>>> ❌ User not verified, status:', userStatus);
                        showCccdModal('Account Not Verified',
                                'Your CCCD has been submitted but is pending admin approval. Please wait for verification before subscribing.');
                        return false;
                    }

                    console.log('>>> ✅ User is valid, showing payment modal');
                    // Existing payment modal logic...
                    const modal = document.getElementById('paymentModal');
                    const walletCard = document.getElementById('walletCard');
                    const balanceStatus = document.getElementById('balanceStatus');
                    const confirmBtn = document.getElementById('confirmPaymentBtn');
                    const insufficientNotice = document.getElementById('insufficientNotice');
                    const paymentNote = document.getElementById('paymentNote');
                    // Set plan details
                    document.getElementById('selectedPlanId').value = planId;
                    document.getElementById('newPlanName').textContent = planName;
                    // Use Vietnamese locale so thousands separator is '.' (dot)
                    document.getElementById('planFeeDisplay').textContent = planFee.toLocaleString('vi-VN', {minimumFractionDigits: 0}) + ' VND';
                    document.getElementById('planKwhDisplay').textContent = planKwh.toLocaleString('en-US', {minimumFractionDigits: 0}) + ' kWh';
                    document.getElementById('totalPaymentDisplay').textContent = planFee.toLocaleString('vi-VN', {minimumFractionDigits: 0}) + ' VND'; // Added this line

                    // Show discount if > 0
                    const discountRow = document.getElementById('discountRow');
                    if (planDiscount > 0) {
                        discountRow.style.display = 'table-row'; // Changed to table-row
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
                    if (hasEnoughBalance) {
                        balanceStatus.innerHTML = '<div><p>✓ Sufficient Balance</p></div>';
                        confirmBtn.disabled = false;
                        confirmBtn.style.opacity = '1';
                        insufficientNotice.style.display = 'none';
                        paymentNote.style.display = 'block';
                    } else {
                        balanceStatus.innerHTML = '<div><p><i class="bxd bx-alert-triangle"></i> Insufficient</p></div>';
                        confirmBtn.disabled = true;
                        confirmBtn.style.opacity = '0.5';
                        insufficientNotice.style.display = 'block';
                        paymentNote.style.display = 'none';
                    }

                    // Show modal
                    modal.style.display = 'block';
                    document.body.style.overflow = 'hidden';

                    return false;
                }

                function closePaymentModal() {
                    const modal = document.getElementById('paymentModal');
                    modal.style.display = 'none';
                    document.body.style.overflow = 'auto';
                }

                // Close modal when clicking outside
                window.onclick = function (event) {
                    const modal = document.getElementById('paymentModal');
                    if (event.target === modal) {
                        closePaymentModal();
                    }
                }

                // Close modal on Escape key
                document.addEventListener('keydown', function (event) {
                    if (event.key === 'Escape') {
                    
                        closePaymentModal();
                    }
                });
                // Check URL parameters for CCCD/verification errors
                document.addEventListener('DOMContentLoaded', function () {
                    const urlParams = new URLSearchParams(window.location.search);
                    const cccdRequired = urlParams.get('cccd_required');
                    const notVerified = urlParams.get('not_verified');

     
                    if (cccdRequired === 'true') {
                        showCccdModal('CCCD Update Required',
                                'You need to update your CCCD information before subscribing to a plan.');

            
                        // Clean URL
                        window.history.replaceState({}, document.title, window.location.pathname);
                    }

                    if (notVerified === 'true') {
                
                        showCccdModal('Account Not Verified',
                                'Your CCCD has been submitted but is pending admin approval. Please wait for verification before subscribing.');
                        // Clean URL
                        window.history.replaceState({}, document.title, window.location.pathname);
                    }
                });
                function showCccdModal(title, message) {
                    document.getElementById('cccdModalTitle').textContent = title;
                    document.getElementById('cccdModalMessage').textContent = message;
                    document.getElementById('cccdVerificationModal').style.display = 'block';
                    document.body.style.overflow = 'hidden';
                }

                function closeCccdModal() {
                    document.getElementById('cccdVerificationModal').style.display = 'none';
                    document.body.style.overflow = 'auto';
                }

                // Close modal when clicking outside
                window.addEventListener('click', function (event) {
                    const modal = document.getElementById('cccdVerificationModal');
                    if (event.target === modal) {
          
                        closeCccdModal();
                    }
                });
                // Close modal on Escape key
                document.addEventListener('keydown', function (event) {
                    if (event.key === 'Escape') {
                        closeCccdModal();
                    }
        
                });
                document.addEventListener('DOMContentLoaded', function () {
                    // Init AOS nếu có
                    try {
                        if (window.AOS && typeof AOS.init === 'function') {
            
                            AOS.init();
                            // small refresh after resources settle
                            setTimeout(function () {
                     
                                AOS.refresh();
                            }, 300);
                        }
                    } catch (e) {
             
                        console.warn('AOS init error', e);
                    }

                    // Force reflow/refresh UI after full load
                    window.addEventListener('load', function () {
                 
                        try {
                            if (window.AOS && typeof AOS.refresh === 'function')
                                AOS.refresh();
                        } catch 
                        (e) {
                        }
                        // trigger resize so any lazy scripts recalc visibility
                        window.dispatchEvent(new Event('resize'));
                    });

                    // When payment modal opens/closes, refresh AOS (modal may change layout)
                    var paymentModal = document.getElementById('paymentModal');
                    if (paymentModal) {
                        var refreshAos = function () {
                            try {
                                if (window.AOS && typeof AOS.refresh === 'function')
  
                                    AOS.refresh();
                            } catch (e) {
                            }
                        };
                        // refresh when modal shown/hidden
                        var observer = new MutationObserver(function () {
                            refreshAos();
                        });
                        observer.observe(paymentModal, {attributes: true, attributeFilter: ['style', 'class']});

                        // also refresh after close (safeguard)
                        paymentModal.addEventListener('transitionend', refreshAos);
                    }

                    // small repeated refreshs (safety) in case of late assets
                    setTimeout(function () {
                        try {
                        
                            if (window.AOS && typeof AOS.refresh === 'function')
                                AOS.refresh();
                            window.dispatchEvent(new Event('resize'));
                        } catch (e) {
  
                        }
                    }, 1200);
                });
            </script>
    </body>

    </html>