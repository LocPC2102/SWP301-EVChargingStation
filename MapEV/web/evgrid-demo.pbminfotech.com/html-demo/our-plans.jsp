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
        
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <style>
            /* === CSS ĐÃ TỐI ƯU CHO PRICING PLANS VÀ MODALS === */

            /* ========================== */
            /* === 1. PRICING CARDS === */
            /* ========================== */

   
            .pricing-plan-wrap .row {
                align-items: stretch;
                /* Căn đều chiều cao các cột */
            }

            /* --- Card cơ bản --- */
            .pbmit-pricing-table-box {
                background-color: #ffffff;
                border-radius: 20px !important;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.07) !important;
                border: 1px solid #f3f4f6 !important;
                padding: 40px !important;
                transition: transform 0.3s ease, box-shadow 0.3s ease !important;
                height: 100%;
                display: flex;
                flex-direction: column;
                position: relative;
            }

            .pbmit-pricing-table-box:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.1) !important;
            }

            /* --- Card Featured (Standard) --- */
            .pbmit-pricing-table-featured-col .pbmit-pricing-table-box {
                background-color: #34D399 !important;
                /* Xanh lá */
                color: #ffffff !important;
                transform: translateY(-20px); /* Nhô cao hơn */
                border: none !important;
                padding-top: 50px !important; /* Thêm padding cho tag (nếu có) */
            }

            .pbmit-pricing-table-featured-col .pbmit-pricing-table-box:hover {
                transform: translateY(-25px);
                /* Nhô cao hơn khi hover */
            }

            /* --- Header Card (Tên plan, Giá) --- */
            .pbmit-head-wrap {
                padding-bottom: 25px !important;
                margin-bottom: 25px !important;
                border-bottom: 1px solid #F3F4F6 !important;
                text-align: left;
            }

            .pbmit-pricing-table-featured-col .pbmit-head-wrap {
                border-bottom-color: rgba(255, 255, 255, 0.3) !important;
                /* Viền trắng mờ cho card featured */
            }

            /* Tên Plan */
            .pbminfotech-ptable-heading {
                font-size: 22px !important;
                font-weight: 600 !important;
                color: #111827 !important; /* Đen nhạt */
                margin-bottom: 12px !important;
            }
            .pbmit-pricing-table-featured-col .pbminfotech-ptable-heading {
                color: #ffffff !important;
                /* Chữ trắng cho card featured */
            }

            /* Wrapper Giá tiền */
            .pbmit-price-wrapper {
                color: #10B981 !important;
                /* Màu xanh lá mặc định */
                display: flex;
                align-items: baseline;
                gap: 5px; /* <-- KHOẢNG CÁCH GIỮA CÁC PHẦN (Số tiền, VND, /mo) */
            }
            .pbmit-pricing-table-featured-col .pbmit-price-wrapper {
                color: #ffffff !important;
                /* Chữ trắng cho card featured */
            }

             /* Số tiền */
            .pbminfotech-ptable-price {
                font-size: 46px !important;
                /* Cỡ chữ lớn */
                font-weight: 700 !important;
                line-height: 1 !important;
                display: inline-block;
            }

            /* Chữ VND */
            .pbminfotech-ptable-symbol {
                font-size: 20px !important;
                font-weight: 600 !important;
                /* Không cần margin-left vì đã dùng gap */
            }

            /* Chữ /mo */
            .pbminfotech-ptable-frequency {
                font-size: 20px !important;
                font-weight: 600 !important;
                 /* Không cần margin-left vì đã dùng gap */
            }

             /* Màu chữ VND, /mo cho card featured đã được set ở .pbmit-pricing-table-featured-col .pbmit-price-wrapper */


            /* --- Nội dung Card (Features) --- */
            .pbmit-ptable-inner {
                padding-top: 0 
                !important;
                flex-grow: 1; /* Đẩy button xuống */
                display: flex;
                flex-direction: column;
            }

             .pbmit-ptable-lines-w {
                 flex-grow: 1;
                 /* Chiếm không gian còn lại */
                 margin-bottom: 30px;
                 /* Cách button */
             }

            .pbmit-ptable-line {
                font-size: 16px !important;
                color: #4B5563 !important; /* Xám đậm */
                margin-bottom: 18px !important;
                display: flex !important;
                align-items: center !important;
                text-align: left;
            }
            .pbmit-ptable-line:last-child {
                margin-bottom: 0;
            }
            .pbmit-pricing-table-featured-col .pbmit-ptable-line {
                 color: rgba(255, 255, 255, 0.9) !important;
                 /* Chữ trắng nhạt cho card featured */
            }

            /* Icon check (v) */
            .pbmit-ptable-line .pbmit-evgrid-icon {
                margin-right: 12px !important;
                font-size: 22px !important;
                width: 24px;
                flex-shrink: 0;
                color: #10B981 !important;
                /* Màu xanh lá mặc định */
            }
            .pbmit-pricing-table-featured-col .pbmit-ptable-line .pbmit-evgrid-icon {
                color: #ffffff !important;
                /* Icon trắng cho card featured */
            }
             /* Icon cam cho discount */
             .pbmit-ptable-line .pbmit-evgrid-icon[style*="orange"] {
                 color: #F97316 !important;
             }

            /* --- Nút bấm trong Card --- */
            .pbmit-button .pbmit-btn {
                width: 100%;
                text-align: center;
                border-radius: 12px !important;
                padding: 16px !important;
                font-size: 17px !important;
                font-weight: 600 !important;
                transition: all 0.3s ease !important;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 8px; /* Khoảng cách chữ và icon */
            }
            /* Icon trong button */
            .pbmit-button-icon i {
                font-size: 1.1em;
                transition: transform 0.2s ease, color 0.3s ease;
            }
            .pbmit-btn:not([disabled]):hover .pbmit-button-icon i {
                 transform: translateX(3px);
                 /* Hiệu ứng hover */
            }

            /* Nút Outline (Mặc định) */
            .pbmit-button .pbmit-btn.pbmit-btn-outline {
                background-color: transparent !important;
                border: 2px solid #34D399 !important;
                color: #34D399 !important;
            }
            .pbmit-button .pbmit-btn.pbmit-btn-outline .pbmit-button-icon i {
                color: #34D399;
            }
            .pbmit-button .pbmit-btn.pbmit-btn-outline:hover {
                background-color: #34D399 !important;
                color: #ffffff !important;
            }
             .pbmit-button .pbmit-btn.pbmit-btn-outline:hover .pbmit-button-icon i {
                color: #ffffff;
            }

            /* Nút Solid (Cho card Featured) */
            .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn {
                background-color: #10B981 !important;
                /* Xanh lá đậm hơn */
                color: #ffffff !important;
                border: 2px solid #10B981 !important;
            }
            .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn .pbmit-button-icon i {
                 color: #ffffff !important;
            }
            .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn:hover {
                background-color: #059669 !important;
                /* Xanh lá đậm nhất */
                border-color: #059669 !important;
                transform: translateY(-2px);
            }

            /* Nút Disabled (Using) */
            .pbmit-button .pbmit-btn[disabled],
            .pbmit-button .pbmit-btn:disabled {
                background: #A7F3D0 !important;
                /* Xanh lá nhạt */
                color: #065F46 !important;
                /* Xanh lá đậm */
                border-color: #A7F3D0 !important;
                opacity: 1 !important;
                cursor: default !important;
                pointer-events: none;
            }
            .pbmit-button .pbmit-btn[disabled] .pbmit-button-icon i,
            .pbmit-button .pbmit-btn:disabled .pbmit-button-icon i {
                color: #065F46 !important;
            }


            /* =============================== */
            /* === 2. MODAL CHUNG & PAYMENT === */
            /* =============================== */

            .payment-modal { /* Lớp phủ nền */
                 display: none;
                 position: fixed;
                 z-index: 9999;
                 inset: 0; /* Tương đương top, right, bottom, left = 0 */
                 background-color: rgba(0,0,0,0.6);
                 overflow: auto;
                 animation: fadeIn 0.3s ease;
             }
            @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }

            .payment-modal-content { /* Khung nội dung modal */
                font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif !important;
                max-width: 550px !important;
                margin: 5% auto;
                border-radius: 16px !important;
                overflow: hidden;
                background-color: #fff;
                box-shadow: 0 12px 48px rgba(0,0,0,0.3);
                animation: slideDown 0.3s ease-out;
            }
             @keyframes slideDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }

            /* --- Header Modal (Dùng cho CCCD) --- */
            .payment-header {
                 padding: 25px 30px !important;
                 border-radius: 16px 16px 0 0 !important;
                 position: relative;
                 color: #fff;
                 /* Màu chữ mặc định cho header */
            }
            .payment-header h3 {
                 margin: 0;
                 font-size: 22px;
                 font-weight: 600;
                 text-align: center;
            }
            .payment-close { /* Nút đóng X */
                 position: absolute;
                 top: 10px;
                 right: 15px;
                 font-size: 28px;
                 font-weight: bold;
                 color: rgba(0,0,0,0.3);
                 /* Mặc định màu xám mờ */
                 cursor: pointer;
                 transition: color 0.2s ease;
            }
            .payment-close:hover { color: #000; }
             /* Riêng nút đóng cho header màu nền đậm */
             #cccdVerificationModal .payment-close { color: rgba(255,255,255,0.8); }
             #cccdVerificationModal .payment-close:hover { color: #fff; }

             /* --- Body Modal --- */
             .payment-body {
                 padding: 30px !important;
             }

             /* --- Footer Modal (Chứa nút bấm) --- */
             .payment-footer {
                 display: flex;
                 justify-content: flex-end;
                 gap: 15px;
                 margin-top: 30px !important;
                 padding: 25px 30px !important;
                 /* Thêm padding ngang */
                 border-top: 1px solid #E5E7EB;
                 background-color: #f9fafb; /* Nền xám nhẹ cho footer */
                 border-radius: 0 0 16px 16px;
             }

            /* --- Nút bấm trong Footer Modal --- */
            .btn-payment-confirm, .btn-payment-cancel {
                font-size: 16px !important;
                padding: 12px 25px !important;
                border-radius: 8px !important;
                font-weight: 600 !important;
                transition: all 0.2s ease;
                border: none;
                cursor: pointer;
            }
            /* Nút Confirm */
            .btn-payment-confirm {
                background-color: #10B981 !important;
                /* Xanh lá */
                color: white !important;
                box-shadow: 0 4px 6px rgba(16, 185, 129, 0.2);
            }
            .btn-payment-confirm:hover {
                background-color: #059669 !important;
                /* Xanh lá đậm */
                box-shadow: 0 6px 8px rgba(16, 185, 129, 0.3);
                transform: translateY(-1px);
            }
            .btn-payment-confirm:disabled {
                background-color: #D1D5DB !important;
                /* Xám */
                color: #6B7280 !important;
                cursor: not-allowed;
                box-shadow: none;
                transform: none;
                opacity: 0.7;
            }
            /* Nút Cancel */
            .btn-payment-cancel {
                background-color: #fff !important;
                /* Nền trắng */
                color: #4B5563 !important;
                /* Chữ xám */
                border: 1px solid #D1D5DB !important;
                /* Viền xám */
            }
            .btn-payment-cancel:hover {
                background-color: #F9FAFB !important;
                /* Xám nhẹ khi hover */
                border-color: #9CA3AF;
            }

            /* --- Wallet Card (Trong Payment Modal) --- */
            .wallet-card {
                background: linear-gradient(135deg, #F3F4F6 0%, #E5E7EB 100%) !important;
                border: 1px solid #D1D5DB !important;
                border-radius: 12px !important;
                padding: 25px !important;
                margin-bottom: 25px !important;
            }
            .wallet-card h4 { /* Tiêu đề "WALLET BALANCE" */
                color: #374151 !important;
                font-weight: 600 !important;
                font-size: 14px !important;
                letter-spacing: 0.5px;
                margin-bottom: 8px !important;
            }
            .wallet-balance { /* Số dư */
                color: #059669 !important;
                /* Xanh lá */
                font-size: 28px !important;
                font-weight: 700 !important;
                font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;
            }
            /* Trạng thái số dư (Sufficient/Insufficient) */
            #balanceStatus > div {
                padding: 6px 12px !important;
                border-radius: 8px !important;
            }
            #balanceStatus p {
                font-size: 14px !important;
                font-weight: 500 !important;
                margin: 0 !important;
            }
             #balanceStatus .status-sufficient { /* Dùng class thay vì style inline */
                 background-color: #D1FAE5 !important;
                 color: #065F46 !important;
             }
             #balanceStatus .status-insufficient { /* Dùng class thay vì style inline */
                 background-color: #FECACA !important;
                 color: #991B1B !important;
             }
            /* Wallet Card khi không đủ tiền */
            .wallet-insufficient {
                background: linear-gradient(135deg, #FFF1F2 0%, #FFE4E6 100%) !important;
                border-color: #F87171 !important;
            }
            .wallet-insufficient h4 { color: #991B1B !important; }
            .wallet-insufficient .wallet-balance { color: #DC2626 !important; } /* Số dư màu đỏ */

            /* --- Current Plan Section (Trong Payment Modal) --- */
            /* === ĐÃ ĐỔI MÀU === */
            #currentPlanSection > div {
                background: #D1FAE5 !important; /* Nền xanh lá nhạt */
                border: 1px solid #A7F3D0 !important; /* Viền xanh nhạt */
                color: #065F46 !important; /* Chữ xanh đậm */
                padding: 15px 20px !important; border-radius: 8px !important; 
                border-left: 5px solid #10B981 !important; /* Viền trái xanh đậm */
            }
            #currentPlanSection h4 { 
                color: #065F46 !important; /* Chữ xanh đậm */
                font-size: 14px !important; margin-bottom: 5px !important; 
            }
            #currentPlanSection #currentPlanName { 
                color: #059669 !important; /* Chữ xanh đậm (Tên plan) */
                font-size: 16px !important; font-weight: 600 !important; 
            }
            #currentPlanSection p:last-child { font-size: 13px !important; margin-top: 5px !important; }

             /* --- Payment Summary Card (Trong Payment Modal) --- */
            .plan-summary-card {
                background: #F9FAFB !important;
                border: 1px solid #F3F4F6 !important; border-radius: 12px !important;
                padding: 25px !important; margin: 25px 0 !important;
            }
            .plan-summary-card h4 { /* Tiêu đề "Payment Summary" */
                color: #1F2937 !important;
                font-size: 20px !important; font-weight: 600 !important;
                margin-bottom: 20px !important; padding-bottom: 15px !important; border-bottom: 1px solid #E5E7EB;
            }
            .plan-summary-row { /* Mỗi dòng trong summary */
                display: flex !important;
                justify-content: space-between !important; align-items: center;
                padding: 10px 0 !important; margin-bottom: 8px !important; font-size: 16px !important;
            }
            .plan-summary-row:last-of-type { margin-bottom: 0; }
            .plan-summary-row span { color: #6B7280; } /* Text bên trái */
            .plan-summary-row strong { color: #111827 !important; font-weight: 500 !important; } /* Text bên phải */
             #planKwhDisplay { color: #059669 !important; font-weight: 600 !important; } /* kWh màu xanh lá */
             /* === ĐÃ ĐỔI MÀU === */
             #planDiscountDisplay { color: #10B981 !important; font-weight: 600 !important; } /* Discount màu xanh lá */

            /* --- Thông báo (Insufficient, Note trong Payment Modal) --- */
             .insufficient-notice, .payment-note {
                 padding: 15px 20px !important;
                 border-radius: 8px !important; margin-top: 25px !important;
                 border-left-width: 5px !important; display: flex; align-items: center; gap: 8px;
                 /* Thêm gap */
             }
             .insufficient-notice { background: #FEF2F2 !important; border-color: #F87171 !important; color: #B91C1C !important; }
             /* === ĐÃ ĐỔI MÀU === */
             .payment-note { 
                 background: #D1FAE5 !important; /* Nền xanh lá nhạt */
                 border-color: #34D399 !important; /* Viền xanh */
                 color: #065F46 !important; /* Chữ xanh đậm */
             }
             .insufficient-notice p, .payment-note p { margin: 0; font-size: 15px; font-weight: 500;}
             .payment-note p { font-size: 14px; font-weight: normal;}
             .insufficient-notice i { color: #DC2626 !important; font-size: 1.1em; }
             /* === ĐÃ ĐỔI MÀU === */
             .payment-note i { color: #10B981 !important; font-size: 1.1em; }


            /* ========================= */
            /* === 3. CCCD MODAL CSS === */
            /* ========================= */
            /* === ĐÃ ĐỔI MÀU === */
            #cccdVerificationModal .payment-header {
                 background: linear-gradient(135deg, #34D399 0%, #10B981 100%) !important; 
                 /* Gradient xanh lá */
            }
            #cccdVerificationModal .payment-header h3 { text-shadow: 1px 1px 2px rgba(0,0,0,0.2); }
             /* Icon header CCCD modal */
             #cccdVerificationModal .payment-header .icon-wrapper { /* Tạo class thay vì style inline */
                 background: rgba(255,255,255,0.2) !important;
                 width: 70px; height: 70px; margin: 0 auto 15px; border-radius: 50%;
                 display: flex; align-items: center; justify-content: center;
             }
             #cccdVerificationModal .payment-header .icon-wrapper i.bx-check-shield { /* Đã đổi icon class */
                 color: #fff !important;
                 font-size: 36px !important;
             }

             /* Icon CCCD trong body */
             /* === ĐÃ ĐỔI MÀU === */
             #cccdVerificationModal .payment-body .cccd-icon-wrapper { /* Tạo class thay vì style inline */
                 background: #D1FAE5 !important; /* Nền xanh lá nhạt */
                 border-radius: 12px !important; padding: 20px !important;
                 margin-bottom: 20px !important; display: inline-block;
             }
             /* === ĐÃ ĐỔI MÀU === */
             #cccdVerificationModal .payment-body .cccd-icon-wrapper i.bx-check-shield { /* Đã đổi icon class */
                 color: #10B981 !important; /* Icon xanh lá */
                 font-size: 48px !important;
             }

             /* Tiêu đề & text trong body CCCD modal */
             #cccdVerificationModal .payment-body h4 {
                 color: #1F2937 !important;
                 font-size: 20px !important; margin-bottom: 10px !important; text-align: center;
             }
             #cccdVerificationModal .payment-body p#cccdModalMessage {
                 color: #4B5563 !important;
                 font-size: 16px; line-height: 1.6; margin: 0; text-align: center;
             }

             /* Note box trong CCCD modal */
             /* === ĐÃ ĐỔI MÀU === */
             #cccdVerificationModal .cccd-note-box { /* Tạo class thay vì style inline */
                 background: #D1FAE5 !important; /* Nền xanh lá nhạt */
                 border-left: 5px solid #34D399 !important; /* Viền xanh */
                 padding: 15px 20px !important; border-radius: 8px !important; margin-bottom: 25px !important;
                 display: flex; align-items: center;
                 gap: 10px;
             }
             #cccdVerificationModal .cccd-note-box p { color: #065F46 !important; /* Chữ xanh đậm */ font-size: 14px !important; margin: 0; }
             #cccdVerificationModal .cccd-note-box i { color: #10B981 !important; /* Icon xanh */ font-size: 1.2em; }

             /* Footer & Nút bấm trong CCCD modal */
             #cccdVerificationModal .payment-footer {
                 border-top: 1px solid #E5E7EB;
                 padding: 25px 30px !important; margin-top: 25px;
                 flex-direction: column; /* Nút xếp dọc */ gap: 12px; background-color: #f9fafb;
             }
             #cccdVerificationModal .btn-payment-confirm,
             #cccdVerificationModal .btn-payment-cancel {
                  width: 100%;
                  display: flex; justify-content: center; align-items: center; gap: 8px;
             }
             /* === ĐÃ ĐỔI MÀU === */
             #cccdVerificationModal .btn-payment-confirm { background: #10B981 !important; } /* Xanh lá */
             #cccdVerificationModal .btn-payment-confirm:hover { background: #059669 !important; } /* Xanh lá đậm */


            /* ============================ */
            /* === 4. AVATAR DROPDOWN CSS === */
            /* ============================ */
             /* (Giữ nguyên CSS cho Avatar Dropdown như trước) */
              .pbmit-header-avatar-dropdown { position: relative; margin-left: 15px; }
              .pbmit-avatar-wrapper { position: relative; }
              .pbmit-avatar-trigger { display: flex; align-items: center; text-decoration: none; transition: opacity 0.3s ease; cursor: pointer; }
              .pbmit-avatar-trigger:hover { opacity: 0.8; }
              .pbmit-avatar-trigger img { width: 45px !important; height: 45px !important; border-radius: 50%; object-fit: cover; border: 2px solid rgba(255, 255, 255, 0.5); box-shadow: 0 0 8px rgba(255, 255, 255, 0.4); margin-right: 0;}
              .pbmit-avatar-trigger div[style*="background: linear-gradient"] { /* Fallback cho icon avatar */
                  width: 45px !important; height: 45px !important; border-radius: 50%;
                  display: flex; align-items: center; justify-content: center;
                  border: 2px solid rgba(255, 255, 255, 0.4);
                  box-shadow: 0 0 8px rgba(16, 185, 129, 0.4);
                  margin-right: 0;
              }
              .pbmit-avatar-trigger div[style*="background: linear-gradient"] svg { width: 28px; height: 28px; }
              .pbmit-dropdown-menu {
                  position: absolute;
                  top: 100%; right: 0; background: #fff; border-radius: 12px;
                  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12); min-width: 280px;
                  opacity: 0;
                  visibility: hidden; transform: translateY(-10px);
                  transition: all 0.3s ease; z-index: 1000; margin-top: 10px; overflow: hidden;
              }
              .pbmit-dropdown-menu.show { opacity: 1; visibility: visible; transform: translateY(0); }
              .pbmit-dropdown-header { padding: 20px; background: #f8f9fa; border-bottom: 1px solid #e9ecef; }
              .pbmit-user-info { display: flex; align-items: center; }
              .pbmit-user-avatar { margin-right: 12px; }
               .pbmit-user-avatar img { width: 40px !important; height: 40px !important; border-radius: 50%;}
              .pbmit-user-details h4 { margin: 0 0 4px 0; font-size: 16px; font-weight: 600; color: #2c3e50; }
              .pbmit-user-details p { margin: 0; font-size: 14px; color: #6c757d; }
              .pbmit-dropdown-divider { height: 1px; background: #e9ecef; margin: 0; }
              .pbmit-dropdown-body, .pbmit-dropdown-footer { padding: 8px 0; }
              .pbmit-dropdown-item {
                  display: flex;
                  align-items: center; padding: 12px 20px; color: #495057;
                  text-decoration: none; transition: background-color 0.2s ease, color 0.2s ease; font-size: 14px;
              }
              .pbmit-dropdown-item:hover { background: #f1f5f9; color: #1e293b; }
              .pbmit-dropdown-item i { margin-right: 12px; font-size: 16px; width: 20px; text-align: center; color: #64748b; transition: color 0.2s ease;
              }
               .pbmit-dropdown-item:hover i { color: #1e293b; }
              .pbmit-dropdown-item.pbmit-logout { color: #dc3545; }
               .pbmit-dropdown-item.pbmit-logout i { color: #dc3545; }
              .pbmit-dropdown-item.pbmit-logout:hover { background: #f8d7da; color: #721c24; }
              .pbmit-dropdown-item.pbmit-logout:hover i { color: #721c24; }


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
                                                          <a href="evgrid-demo.pbminfotech.com/html-demo/index-2.jsp">Home</a>
       
                                                      </li>
                                                     
                                                      <li class="dropdown">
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
                                                                  <a href="portfolio-grid-col-3.jsp">EV Charging station</a>
                        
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
                                          
                                                                       onerror="this.style.display='none';
this.nextElementSibling.style.display='flex';">
                                                              </c:when>
                                      
                                                              <c:otherwise>
                                                                  <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}"
         
                                                                       alt="User Avatar"
                                     
                                                                       onerror="this.style.display='none';
this.nextElementSibling.style.display='flex';">
                                                              </c:otherwise>
                                      
                                                          </c:choose>
                                                          <div style="display: none;
background: linear-gradient(135deg, #10b981, #059669);">
                                                              <svg><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                     
                                                          </div>
                                                      </c:when>
         
                                                      <c:otherwise>
                                                       
                                                          <div style="background: linear-gradient(135deg, #10b981, #059669);">
                                                              <svg><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                 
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
      
                                                                          <img src="${sessionScope.user.avatarUrl}" alt="User Avatar" onerror="this.src='${pageContext.request.contextPath}/images/avtar/default-avt-2.png'">
                            
                                                                      </c:when>
                                                          
                                                                      <c:otherwise>
                                                                          <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" alt="User Avatar" onerror="this.src='${pageContext.request.contextPath}/images/avtar/default-avt-2.png'">
          
                                                                      </c:otherwise>
                                        
                                                                  </c:choose>
                                                              </c:when>
            
                                                              <c:otherwise>
                                                  
                                                                  <img src="${pageContext.request.contextPath}/images/avtar/default-avt-2.png" alt="Default Avatar">
                                                              </c:otherwise>
                   
                                                          </c:choose>
                                                      </div>
       
                                                      <div class="pbmit-user-details">
                                                    
                                                          <h4 class="pbmit-user-name">${sessionScope.user.fullName}</h4>
                                                          <p class="pbmit-user-email">${sessionScope.user.email}</p>
                                  
                                                      </div>
                                                  </div>
                              
                                              </div>
                                              <div class="pbmit-dropdown-divider"></div>
                                     
                                              <div class="pbmit-dropdown-body">
                                                  <a href="${pageContext.request.contextPath}/ViewProfileController" class="pbmit-dropdown-item"> <i class="pbmit-base-icon-user-3"></i>
                                    
                                                      <span>Profile manage</span>
                                                  </a>
                               
                                              </div>
                                              <div class="pbmit-dropdown-divider"></div>
                                  
                                              <div class="pbmit-dropdown-footer">
                                                  <a href="${pageContext.request.contextPath}/LogoutController" class="pbmit-dropdown-item pbmit-logout">
                                  
                                                      <i class="pbmit-base-icon-logout"></i>
                                                      <span>Logout</span>
                         
                                                  </a>
                                              </div>
                             
                                          </div>
                                      </div>
                                      <% } else { %>
       
                                      <div class="pbmit-sign-in-btn">
                                          <a class="pbmit-btn pbmit-btn-outline" href="${pageContext.request.contextPath}/index.html">
                       
                                              <span class="pbmit-button-text">
                                                  <i class="pbmit-base-icon-user-3"></i> Sign In
                       
                                              </span>
                                          </a>
                                   
                                      </div>
                                      <% } %>

            <!-- Header Main Area -->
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
                                
                                   <c:if test="${not empty error}">
                                       <div class="alert alert-danger text-center">${error}</div>
                                   </c:if>
                 
                                   <c:if test="${not empty success}"> <div class="alert alert-success text-center">${success}</div>
                                       <c:remove var="success" scope="session"/> </c:if>


                                 
                                   <div class="row">
                                       <c:choose>
                                           <c:when test="${not empty plans}">
            
                                               <c:forEach var="plan" items="${plans}" varStatus="status">
                                                   <c:set var="skipFreePlan" value="false" />
        
                                                   <c:if test="${not empty sessionScope.user && plan.planName == 'Free Plan'}">
                                                   
                                                       <c:if test="${not empty sessionScope.activeSubscription && sessionScope.activeSubscription.planName != 'Free Plan'}">
                                                           <c:set var="skipFreePlan" value="true" />
                          
                                                       </c:if>
                                                   </c:if>

                    
                                                   <c:if test="${not skipFreePlan}">
                                                       <div class="pbmit-ptable-col col-lg-4 col-md-6 col-sm-12 ${status.index == 1 ? 'pbmit-pricing-table-featured-col' : ''}">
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
                                                           
                                                                                <i class="pbmit-evgrid-icon pbmit-evgrid-icon-done" style="color: orange"></i> <fmt:formatNumber value="${plan.priceDiscountPercent}" pattern="#,##0.#" />% discount on charging
                                                                    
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

                                           
                                                                            <c:otherwise>
                                                                   
                                                                                <c:choose>
                                                                                    <c:when test="${not empty sessionScope.activeSubscription &&
                                                                                                fn:toLowerCase(fn:trim(sessionScope.activeSubscription.planName)) == fn:toLowerCase(fn:trim(plan.planName))}">
  
                                                                                        <button class="pbmit-btn" disabled> <span class="pbmit-button-text">Using</span>
         
                                                                                            <span class="pbmit-button-icon-wrapper">
               
                                                                                                <span class="pbmit-button-icon">
                 
                                                                                                    <i class="pbmit-base-icon-check"></i>
               
                                                                                                </span>
                  
                                                                                            </span>
                         
                                                                                        </button>
                                    
                                                                                    </c:when>

                                                     
                                                                                    <c:when test="${not empty sessionScope.activeSubscription && sessionScope.activeSubscription.planName != plan.planName}">
                                                              
                                                                                        <c:choose>
                                                                         
                                                                                            <c:when test="${sessionScope.activeSubscription.planName == 'Free Plan' && plan.planName != 'Free Plan'}">
                                                                       
                                                                                                <a href="#" class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}"
                                                                                                  
                                                                                                   onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent != null ? plan.priceDiscountPercent : 0}, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />')">
                                                                                   
                                                                                                    <span class="pbmit-button-text">Upgrade Now</span>
                                                                                 
                                                                                                    <span class="pbmit-button-icon-wrapper">
                                                                                
                                                                                                        <span class="pbmit-button-icon">
                                                                           
                                                                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                  
                                                                                                        </span>
                                                              
                                                                                                    </span>
                                                              
                                                                                                </a>
                                                                  
                                                                                            </c:when>

                                                                         
                                                                                            <c:when test="${sessionScope.activeSubscription.planName == 'Standard' && plan.planName == 'Premium'}">
                                                                         
                                                                                                <a href="#" class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}"
                                                                                                  
                                                                                                   onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent != null ? plan.priceDiscountPercent : 0}, '${sessionScope.activeSubscription.planName}', '<fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />')">
                                                                                   
                                                                                                    <span class="pbmit-button-text">Upgrade Now</span>
                                                                                 
                                                                                                    <span class="pbmit-button-icon-wrapper">
                                                                                
                                                                                                        <span class="pbmit-button-icon">
                                                                           
                                                                                                            <i class="pbmit-base-icon-black-arrow-1"></i>
                                                                  
                                                                                                        </span>
                                                              
                                                                                                    </span>
                                                              
                                                                                                </a>
                                                                  
                                                                                            </c:when>

                                                                         
                                                                                            <c:otherwise> <a href="#" class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}"
                                                                                                               style="opacity: 0.6; cursor: not-allowed; pointer-events: none;" 
                                                                                                               onclick="return false;" title="Downgrading is not supported.">
                                                                                           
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

         
                                                                                    <c:otherwise>
                         
                                                                                        <a href="#" class="pbmit-btn ${status.index == 1 ? '' : 'pbmit-btn-outline'}"
                                                                                           onclick="showPaymentModal(event, '${plan.planId}', '${plan.planName}', ${plan.monthlyFee}, ${plan.monthlyFreeKWH}, ${plan.priceDiscountPercent != null ? plan.priceDiscountPercent : 0}, '', ''); return false;">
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

                                               <c:remove var="plans" scope="session"/> </c:when>
                                       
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
                           <div class="payment-header">
                               <span class="payment-close" onclick="closeCccdModal()">&times;</span>
                 
                               <div style="text-align: center;">
                                    <%-- Sử dụng class thay vì style inline --%>
                                   <div class="icon-wrapper">
    
                                       <i class='bx bx-check-shield'></i>
                                   </div>
                             
                                   <h3 id="cccdModalHeaderTitle">Verification Required</h3>
                               </div>
                           </div>

                           <div class="payment-body">
      
                               <div style="text-align: center; margin-bottom: 25px;">
                                    <%-- Sử dụng class thay vì style inline --%>
                                   <div class="cccd-icon-wrapper">
                   
                                       <i class='bx bx-check-shield'></i>
                                   </div>
                                   <h4 id="cccdModalTitle">CCCD Update Required</h4>
      
                                   <p id="cccdModalMessage">
                                       You need to update your CCCD information before subscribing to a plan.
                    
                                   </p>
                               </div>

                                <%-- Sử dụng class thay vì style inline --%>
              
                               <div class="cccd-note-box">
                                    <i class="pbmit-base-icon-info"></i>
                                    <p>
         
                                        <strong>Note:</strong> Your CCCD information will be reviewed by admin before you can subscribe.
                                    </p>
                               </div>

                               <div class="payment-footer">
                                   <a id="updateCccdBtn" 
                                      href="${pageContext.request.contextPath}/ViewProfileController"
                                      class="btn-payment-confirm">
                                       <i class="pbmit-base-icon-edit"></i>
                      
                                       <span id="updateCccdBtnText">Update CCCD Now</span>
                                   </a>
                                   <button type="button" class="btn-payment-cancel" onclick="closeCccdModal()">
       
                                       <i class="pbmit-base-icon-close"></i>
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
                                   <div style="display: flex; justify-content: space-between; align-items: center;">
                                       <div>
                                           <h4 >💳 WALLET BALANCE</h4>
            
                                           <div id="walletBalanceDisplay" class="wallet-balance" >
                                               <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,##0" /> VND
               
                                           </div>
                                       </div>
                                 
                                       <%-- Trạng thái sẽ được thêm bởi JS --%>
                                       <div id="balanceStatus"></div>
                                   </div>
           
                               </div>
                               <div id="currentPlanSection" style="display: none;">
                                   <div>
           
                                       <h4 >Current Plan</h4>
                                       <p id="currentPlanName" ></p>
                             
                                       <p >
                                           Expires on: <span id="currentPlanExpiry"></span>
                                       </p>
    
                                   </div>
                               </div>
                               <div class="plan-summary-card">
      
                                   <h4 >Payment Summary</h4>
                                   <div class="plan-summary-row">
                                 
                                       <span >New Plan:</span>
                                       <strong id="newPlanName" ></strong>
                                   </div>
                
                                   <div class="plan-summary-row">
                                       <span >Monthly Fee:</span>
                                       
                                       <strong id="planFeeDisplay" ></strong>
                                   </div>
                                   <div class="plan-summary-row">
                           
                                       <span >Included kWh:</span>
                                       <strong id="planKwhDisplay" ></strong>
                                   </div>
          
                                   <div id="discountRow" class="plan-summary-row" style="display: none;">
                                       <span >Charging Discount:</span>
                              
                                       <strong id="planDiscountDisplay" ></strong>
                                   </div>
                               </div>
                       
                               <div id="insufficientNotice" class="insufficient-notice" style="display: none;">
                                    <i class="pbmit-base-icon-close" ></i>
                                   <p>
               
                                       Insufficient wallet balance.
                                       Please top up your wallet to continue.
                                   </p>
                               </div>
                               <div id="paymentNote" class="payment-note">
                             
                                   <i class="pbmit-base-icon-info" ></i>
                                   <p>
                                       <strong>Note:</strong> The payment will be deducted from your wallet immediately upon confirmation.
                                   </p>
                               </div>
                           </div>
                            <%-- Footer được đặt bên ngoài body để có nền khác --%>
   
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
                  <path 
 d="M50,1 a49,49 0 0,1 0,98 a49,49 0 0,1 0,-98"></path>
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

  
           <script>
           // Phần JavaScript giữ nguyên như trước, chỉ cập nhật phần add class cho status balance
                document.addEventListener('DOMContentLoaded', function () {
                    const avatarTrigger = document.querySelector('.pbmit-avatar-trigger');
                    const dropdownMenu = document.querySelector('.pbmit-dropdown-menu');

                    if (avatarTrigger && dropdownMenu) {
                        avatarTrigger.addEventListener('click', function (e) {
                            e.preventDefault();
                            e.stopPropagation();
         
                            dropdownMenu.classList.toggle('show');
                        });
                        document.addEventListener('click', function (e) {
                            if (!avatarTrigger.contains(e.target) && !dropdownMenu.contains(e.target)) {
                                dropdownMenu.classList.remove('show');
                            }
     
                        });
                        document.addEventListener('keydown', function (e) {
                            if (e.key === 'Escape') {
                                dropdownMenu.classList.remove('show');
                            }
     
                        });
                    }

                     const urlParams = new URLSearchParams(window.location.search);
                     const cccdRequired = urlParams.get('cccd_required');
                     const notVerified = urlParams.get('not_verified');
                     const paymentSuccess = urlParams.get('payment_success');
                     if (cccdRequired === 'true') {
                         showCccdModal('CCCD Update Required',
                             'You need to update your CCCD information before subscribing to a plan.', false);
                         window.history.replaceState({}, document.title, window.location.pathname);
                     } else if (notVerified === 'true') {
                          showCccdModal('Account Verification Pending',
                             'Your CCCD has been submitted but is pending admin approval. Please wait for verification before subscribing.', true);
                         window.history.replaceState({}, document.title, window.location.pathname);
                     } else if (paymentSuccess === 'true') {
                          window.history.replaceState({}, document.title, window.location.pathname);
                     }


                      try {
                          if (window.AOS && typeof AOS.init === 'function') {
                              AOS.init();
                              setTimeout(() => AOS.refresh(), 300);
                          }
                      } catch (e) { console.warn('AOS init error', e); }

                       window.addEventListener('load', function () {
                           try { if (window.AOS && typeof AOS.refresh === 'function') AOS.refresh(); } catch (e) {}
                           window.dispatchEvent(new Event('resize'));
      
                       });

               });
               const userWalletBalance = parseFloat('${not empty sessionScope.user.walletBalance ? sessionScope.user.walletBalance : 0}') || 0;
               const userCccd = ('${not empty sessionScope.user.cccd ? sessionScope.user.cccd : ""}' || '').trim();
               const userStatus = ('${not empty sessionScope.user.status ? sessionScope.user.status : ""}' || '').trim();

               console.log('User Info:', { userWalletBalance, userCccd, userStatus });
               function showPaymentModal(event, planId, planName, planFee, planKwh, planDiscount, currentPlan, currentExpiry) {
                    event.preventDefault();
                    console.log('showPaymentModal called for Plan:', planName);

                    if (!userCccd) {
                         console.log('❌ User has no CCCD');
                         showCccdModal('CCCD Update Required',
                             'You need to update your CCCD information before subscribing to a plan.', false);
                         return false;
                    }
                     if (userStatus !== 'ACTIVE') {
                         console.log('❌ User not verified, status:', userStatus);
                         showCccdModal('Account Verification Pending',
                             'Your CCCD has been submitted but is pending admin approval. Please wait for verification before subscribing.', true);
                         return false;
                     }

                    console.log('✅ User is valid, showing payment modal');
                   const modal = document.getElementById('paymentModal');
                   const walletCard = document.getElementById('walletCard');
                   const balanceStatus = document.getElementById('balanceStatus');
                   const confirmBtn = document.getElementById('confirmPaymentBtn');
                   const insufficientNotice = document.getElementById('insufficientNotice');
                   const paymentNote = document.getElementById('paymentNote');
                   const planFeeNum = parseFloat(planFee) || 0;
                   const planDiscountNum = parseFloat(planDiscount) || 0;
                   const formatVND = (num) => (num || 0).toLocaleString('vi-VN') + ' VND';
                   const formatKWH = (num) => (num || 0).toLocaleString('en-US') + ' kWh';
                   const formatPercent = (num) => (num || 0).toLocaleString('en-US', { maximumFractionDigits: 1 }) + '%';

                   document.getElementById('selectedPlanId').value = planId;
                   document.getElementById('newPlanName').textContent = planName;
                   document.getElementById('planFeeDisplay').textContent = formatVND(planFeeNum);
                   document.getElementById('planKwhDisplay').textContent = formatKWH(planKwh);

                   const discountRow = document.getElementById('discountRow');
                   if (planDiscountNum > 0) {
                       discountRow.style.display = 'flex';
                       document.getElementById('planDiscountDisplay').textContent = formatPercent(planDiscountNum);
                   } else {
                       discountRow.style.display = 'none';
                   }

                    const currentPlanSection = document.getElementById('currentPlanSection');
                   if (currentPlan) {
                        currentPlanSection.style.display = 'block';
                        document.getElementById('currentPlanName').textContent = currentPlan;
                       document.getElementById('currentPlanExpiry').textContent = currentExpiry;
                   } else {
                        currentPlanSection.style.display = 'none';
                   }

                   const hasEnoughBalance = userWalletBalance >= planFeeNum;
                   // Cập nhật trạng thái balance bằng cách thêm/xóa class
                   const statusDiv = document.createElement('div');
                   const statusP = document.createElement('p');
                   if (hasEnoughBalance) {
                       walletCard.classList.remove('wallet-insufficient');
                       statusDiv.className = 'status-sufficient'; // Add class
                       statusP.innerHTML = '✓ Sufficient Balance';
                       confirmBtn.disabled = false;
                       insufficientNotice.style.display = 'none';
                       paymentNote.style.display = 'flex'; // Use flex for alignment
                   } else {
                       walletCard.classList.add('wallet-insufficient');
                       statusDiv.className = 'status-insufficient'; // Add class
                       statusP.innerHTML = '⚠️ Insufficient';
                       confirmBtn.disabled = true;
                       insufficientNotice.style.display = 'flex'; // Use flex for alignment
                       paymentNote.style.display = 'none';
                   }
                   statusDiv.appendChild(statusP);
                   balanceStatus.innerHTML = ''; // Clear previous content
                   balanceStatus.appendChild(statusDiv);
                   // Add new status div


                   modal.style.display = 'block';
                   document.body.style.overflow = 'hidden';
                    try { if (window.AOS && typeof AOS.refresh === 'function') AOS.refresh(); } catch (e) {}

                   return false;
               }

               function closePaymentModal() {
                   const modal = document.getElementById('paymentModal');
                   modal.style.display = 'none';
                   document.body.style.overflow = 'auto';
                    try { if (window.AOS && typeof AOS.refresh === 'function') AOS.refresh(); } catch (e) {}
               }


                function showCccdModal(title, message, isPending) {
                    const modal = document.getElementById('cccdVerificationModal');
                    document.getElementById('cccdModalHeaderTitle').textContent = title;
                    document.getElementById('cccdModalTitle').textContent = title;
                    document.getElementById('cccdModalMessage').textContent = message;

                    const updateBtn = document.getElementById('updateCccdBtn');
                    const updateBtnText = document.getElementById('updateCccdBtnText');
                    if (isPending) {
                         updateBtn.style.display = 'flex';
                         updateBtnText.textContent = "Go to Profile";
                         updateBtn.href = "${pageContext.request.contextPath}/ViewProfileController";
                     } else {
                         updateBtn.style.display = 'flex';
                         updateBtnText.textContent = "Update CCCD Now";
                         updateBtn.href = "${pageContext.request.contextPath}/ViewProfileController";
                     }


                    modal.style.display = 'block';
                    document.body.style.overflow = 'hidden';
                     try { if (window.AOS && typeof AOS.refresh === 'function') AOS.refresh(); } catch (e) {}
                }


               function closeCccdModal() {
                   const modal = document.getElementById('cccdVerificationModal');
                   modal.style.display = 'none';
                   document.body.style.overflow = 'auto';
                    try { if (window.AOS && typeof AOS.refresh === 'function') AOS.refresh(); } catch (e) {}
               }


                function showSubscriptionAlert(event, currentPlan, endDate, targetPlan) {
                    event.preventDefault();
                    alert(`You are currently on the ${currentPlan} plan (expires ${endDate}). You cannot switch to the ${targetPlan} plan at this time.`);
                }

                function closeSubscriptionAlert() {
                    // Not currently used as simple alert is used above
                }


                // Close modal on escape key
                document.addEventListener('keydown', function (event) {
                    if (event.key === 'Escape') {
                        closeSubscriptionAlert();
                    }
                });
                // Get user info from session
                const userWalletBalance = ${not empty sessionScope.user.walletBalance ? sessionScope.user.walletBalance : 0};
                const userCccd = '${not empty sessionScope.user.cccd ? sessionScope.user.cccd : ""}';
                const userStatus = '${not empty sessionScope.user.status ? sessionScope.user.status : ""}';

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
                    document.getElementById('planFeeDisplay').textContent = planFee.toLocaleString('en-US', {minimumFractionDigits: 0}) + ' VND';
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

                    if (hasEnoughBalance) {
                        walletCard.classList.remove('wallet-insufficient');
                        balanceStatus.innerHTML = '<div style="background: #d1fae5; padding: 8px 15px; border-radius: 6px;"><p style="margin: 0; color: #065f46; font-weight: 600; font-size: 14px;">✓ Sufficient Balance</p></div>';
                        confirmBtn.disabled = false;
                        confirmBtn.style.opacity = '1';
                        insufficientNotice.style.display = 'none';
                        paymentNote.style.display = 'block';
                    } else {
                        walletCard.classList.add('wallet-insufficient');
                        balanceStatus.innerHTML = '<div style="background: #fecaca; padding: 8px 15px; border-radius: 6px;"><p style="margin: 0; color: #991b1b; font-weight: 600; font-size: 14px;">⚠️ Insufficient</p></div>';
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
                   const paymentModal = document.getElementById('paymentModal');
                   const cccdModal = document.getElementById('cccdVerificationModal');

                   if (event.target === paymentModal) closePaymentModal();
                   if (event.target === cccdModal) closeCccdModal();

      
                   });
                   document.addEventListener('keydown', function (event) {
                   if (event.key === 'Escape') {
                       closePaymentModal();
                       closeCccdModal();
                   }
         
               });

           </script>

    </body>
</html>