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

        <style>
            /* ============================================= */
            /* === 1. CSS CHO CÁC KHUNG GIÁ (PRICING CARDS) === */
            /* ============================================= */

            /* Container chung cho các thẻ giá */
            .pricing-plan-wrap .row {
                align-items: stretch; /* Đảm bảo các cột có chiều cao bằng nhau */
            }

            /* Thẻ giá cơ bản (màu trắng) */
            .pbmit-pricing-table-box {
                background-color: #ffffff;
                border-radius: 20px !important; /* Bo góc mạnh */
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.07) !important; /* Đổ bóng nhẹ */
                border: 1px solid #f3f4f6 !important; /* Viền xám nhạt */
                padding: 40px !important; /* Tăng padding */
                transition: all 0.3s ease !important;
                height: 100%; /* Giúp các thẻ cao bằng nhau */
                display: flex;
                flex-direction: column;
                position: relative; /* Cho thẻ "Most Popular" */
            }

            /* Thẻ "Most Popular" (màu xanh lá) */
            .pbmit-pricing-table-featured-col .pbmit-pricing-table-box {
                background-color: #34D399 !important; /* Màu xanh lá đậm */
                color: #ffffff !important;
                transform: translateY(-20px); /* Nhô cao hơn */
                border: none !important;
                padding-top: 50px !important; /* Điều chỉnh padding top để có chỗ cho tag */
            }


            .pbmit-pricing-table-box:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 40px rgba(0, 0, 0, 0.1) !important;
            }

            .pbmit-pricing-table-featured-col .pbmit-pricing-table-box:hover {
                transform: translateY(-25px); /* Nhô cao hơn khi hover */
            }

            /* Phần Header (Tên plan, giá) */
            .pbmit-head-wrap {
                padding-bottom: 25px !important; /* Giảm padding bottom */
                margin-bottom: 25px !important; /* Giảm margin bottom */
                border-bottom: 1px solid #F3F4F6 !important; /* Viền phân cách nhạt */
                text-align: left; /* Căn trái header */
            }

            .pbmit-pricing-table-featured-col .pbmit-head-wrap {
                border-bottom-color: rgba(255, 255, 255, 0.3) !important; /* Viền trắng mờ */
            }

            /* Tên Plan (Free Plan, Standard, Premium) */
            .pbminfotech-ptable-heading {
                font-size: 22px !important; /* Giảm cỡ chữ tên plan */
                font-weight: 600 !important;
                color: #111827 !important; /* Màu đen nhạt */
                margin-bottom: 12px !important; /* Giảm margin */
            }

            .pbmit-pricing-table-featured-col .pbminfotech-ptable-heading {
                color: #ffffff !important;
            }

            /* Giá tiền (0, 200.000, 400.000) - Thu nhỏ lại nữa */
            .pbminfotech-ptable-price {
                font-size: 40px !important; /* Giảm cỡ chữ số tiền đáng kể */
                font-weight: 700 !important;
                line-height: 1 !important;
                display: inline-block; /* Để VND và /mo cùng hàng */
            }

            .pbmit-price-wrapper {
                color: #10B981 !important; /* Màu xanh lá cho giá */
                display: flex; /* Dùng flex để căn chỉnh */
                align-items: baseline; /* Căn baseline cho đẹp */
            }

            .pbminfotech-ptable-symbol {
                font-size: 18px; /* Giảm cỡ chữ VND */
                font-weight: 600;
                margin-left: 3px; /* Giảm khoảng cách */
                color: #10B981 !important; /* Màu xanh lá */
            }

            .pbminfotech-ptable-frequency {
                font-size: 14px !important; /* Giảm cỡ chữ /mo */
                color: #6B7280 !important; /* Màu xám */
                font-weight: 500 !important;
                margin-left: 5px; /* Khoảng cách */
            }


            /* Màu chữ trắng cho thẻ "Featured" */
            .pbmit-pricing-table-featured-col .pbmit-price-wrapper,
            .pbmit-pricing-table-featured-col .pbminfotech-ptable-symbol,
            .pbmit-pricing-table-featured-col .pbminfotech-ptable-frequency {
                color: #ffffff !important;
            }

            /* Thẻ "Most Popular" (màu cam) - Thu nhỏ lại nữa */
            .pbmit-ptablebox-featured-w {
                background-color: #F97316 !important; /* Màu cam */
                color: #ffffff !important;
                border-radius: 999px !important; /* Bo tròn hoàn toàn */
                padding: 5px 12px !important; /* Giảm padding nữa */
                font-size: 12px !important; /* Giảm font size nữa */
                font-weight: 500 !important;
                display: inline-block !important;
                position: absolute;
                top: 0; /* Đặt lên trên cùng */
                left: 50%;
                transform: translate(-50%, -50%); /* Dịch lên 50% chiều cao của nó */
                z-index: 2;
                box-shadow: 0 3px 8px rgba(249, 115, 22, 0.3); /* Giảm shadow */
            }


            /* Phần thân (danh sách features) */
            .pbmit-ptable-inner {
                padding-top: 0 !important; /* Bỏ padding top cũ */
                flex-grow: 1; /* Đẩy button xuống dưới cùng */
                display: flex;
                flex-direction: column; /* Sắp xếp nội dung theo cột */
            }

             .pbmit-ptable-lines-w {
                 flex-grow: 1; /* Chiếm hết không gian còn lại, đẩy button xuống */
                 margin-bottom: 30px; /* Khoảng cách trước button */
             }

            .pbmit-ptable-line {
                font-size: 16px !important;
                color: #4B5563 !important; /* Màu chữ xám đậm */
                margin-bottom: 18px !important;
                display: flex !important;
                align-items: center !important;
                text-align: left; /* Căn trái text */
            }
             .pbmit-ptable-line:last-child {
                margin-bottom: 0; /* Bỏ margin cho dòng cuối */
             }

            .pbmit-pricing-table-featured-col .pbmit-ptable-line {
                color: rgba(255, 255, 255, 0.9) !important; /* Màu chữ trắng nhạt hơn */
            }

            /* Icon check (v) */
            .pbmit-ptable-line .pbmit-evgrid-icon {
                color: #10B981 !important; /* Màu xanh lá */
                margin-right: 12px !important;
                font-size: 22px !important; /* Tăng cỡ icon */
                width: 24px; /* Giữ chiều rộng */
                flex-shrink: 0; /* Không co lại */
            }

            /* Icon check cho thẻ "Featured" */
            .pbmit-pricing-table-featured-col .pbmit-ptable-line .pbmit-evgrid-icon {
                color: #ffffff !important;
            }

            /* Giữ màu cam cho các icon discount */
            .pbmit-ptable-line .pbmit-evgrid-icon[style*="orange"] {
                color: #F97316 !important;
            }

            /* Nút bấm (Upgrade Now, Using, Get Started) */
            .pbmit-button .pbmit-btn {
                width: 100%;
                text-align: center;
                border-radius: 12px !important; /* Bo góc nhẹ */
                padding: 16px !important; /* Padding lớn hơn */
                font-size: 17px !important;
                font-weight: 600 !important;
                transition: all 0.3s ease !important;
                display: flex; /* Dùng flex để căn icon */
                align-items: center;
                justify-content: center;
                gap: 8px; /* Khoảng cách giữa text và icon */
            }

            /* Nút mặc định (viền xanh) */
            .pbmit-button .pbmit-btn.pbmit-btn-outline {
                background-color: transparent !important;
                border: 2px solid #34D399 !important; /* Màu viền xanh */
                color: #34D399 !important; /* Màu chữ xanh */
            }

            .pbmit-button .pbmit-btn.pbmit-btn-outline:hover {
                background-color: #34D399 !important; /* Nền xanh khi hover */
                color: #ffffff !important; /* Chữ trắng khi hover */
            }
            .pbmit-button .pbmit-btn.pbmit-btn-outline .pbmit-button-icon i {
               color: #34D399; /* Màu icon xanh */
               transition: color 0.3s ease;
            }
             .pbmit-button .pbmit-btn.pbmit-btn-outline:hover .pbmit-button-icon i {
               color: #ffffff; /* Màu icon trắng khi hover */
            }


            /* Nút trên thẻ "Featured" (nền xanh) */
            .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn {
                background-color: #10B981 !important; /* Nền xanh lá đậm */
                color: #ffffff !important; /* Chữ trắng */
                border: 2px solid #10B981 !important;
            }
             .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn .pbmit-button-icon i {
                color: #ffffff !important; /* Icon trắng */
             }

            .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn:hover {
                background-color: #059669 !important; /* Nền xanh đậm hơn khi hover */
                border-color: #059669 !important;
                color: #ffffff !important;
                transform: translateY(-2px);
            }
             .pbmit-pricing-table-featured-col .pbmit-button .pbmit-btn:hover .pbmit-button-icon i {
                color: #ffffff !important;
             }

            /* Nút "Using" (đang sử dụng) */
             .pbmit-button .pbmit-btn[disabled],
            .pbmit-button .pbmit-btn:disabled {
                background: #A7F3D0 !important; /* Màu xanh lá rất nhạt */
                color: #065F46 !important; /* Màu xanh lá đậm */
                border-color: #A7F3D0 !important;
                opacity: 1 !important;
                cursor: default !important;
                pointer-events: none; /* Vô hiệu hóa hoàn toàn */
            }

            .pbmit-button .pbmit-btn[disabled] .pbmit-button-icon i,
            .pbmit-button .pbmit-btn:disabled .pbmit-button-icon i {
                color: #065F46 !important; /* Màu icon xanh lá đậm */
            }

            /* Icon trong button */
            .pbmit-button-icon i {
                font-size: 1.1em; /* Kích thước icon tương đối */
                transition: transform 0.2s ease;
            }
             .pbmit-btn:not([disabled]):hover .pbmit-button-icon i {
                transform: translateX(3px); /* Di chuyển nhẹ sang phải khi hover (trừ nút disabled) */
             }
             /* Icon cho nút using */
             .pbmit-btn[disabled] .pbmit-button-icon i.pbmit-base-icon-check {
                 /* Có thể thêm style riêng nếu cần */
             }


            /* ============================================= */
            /* === 2. CSS CHO MODAL THANH TOÁN (PAYMENT FORM) === */
            /* ============================================= */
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
                font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif !important;
                max-width: 550px !important; /* Thu nhỏ modal một chút */
                margin: 5% auto; /* Canh giữa và cách top */
                border-radius: 16px !important; /* Bo góc mạnh hơn */
                overflow: hidden; /* Đảm bảo bo góc hoạt động */
                background-color: #fff;
                box-shadow: 0 12px 48px rgba(0,0,0,0.3);
                animation: slideDown 0.3s ease-out;
            }
             @keyframes slideDown {
                 from { opacity: 0; transform: translateY(-30px); }
                 to { opacity: 1; transform: translateY(0); }
            }

            .payment-body {
                padding: 30px !important; /* Tăng padding */
            }

            /* Thẻ Wallet */
            .wallet-card {
                background: linear-gradient(135deg, #F3F4F6 0%, #E5E7EB 100%) !important; /* Gradient xám nhạt */
                border: 1px solid #D1D5DB !important; /* Viền xám */
                border-radius: 12px !important;
                padding: 25px !important; /* Tăng padding */
                margin-bottom: 25px !important;
                position: relative;
                overflow: hidden;
            }

            .wallet-card h4 { /* Tiêu đề "WALLET BALANCE" */
                color: #374151 !important; /* Xám đậm */
                font-weight: 600 !important;
                font-size: 14px !important;
                letter-spacing: 0.5px;
                margin-bottom: 8px !important;
            }

            .wallet-balance {
                color: #059669 !important; /* Màu xanh lá cho số dư */
                font-size: 28px !important; /* Tăng cỡ chữ */
                font-weight: 700 !important;
                font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace; /* Font mono cho số */
            }

            #balanceStatus p {
                font-size: 14px !important; /* Tăng cỡ chữ status */
                font-weight: 500 !important;
                margin: 0 !important;
            }
            #balanceStatus > div { /* Style cho cái div bao status */
                padding: 6px 12px !important;
                border-radius: 8px !important;
            }
             #balanceStatus > div[style*="#d1fae5"] { /* Sufficient */
                background-color: #D1FAE5 !important;
             }
             #balanceStatus > div[style*="#fecaca"] { /* Insufficient */
                background-color: #FECACA !important;
             }


            /* Khi không đủ tiền */
            .wallet-insufficient {
                background: linear-gradient(135deg, #FFF1F2 0%, #FFE4E6 100%) !important; /* Gradient hồng nhạt */
                border-color: #F87171 !important; /* Viền đỏ nhạt */
            }

            .wallet-insufficient h4 {
                color: #991B1B !important; /* Chữ đỏ đậm */
            }

            .wallet-insufficient .wallet-balance {
                color: #DC2626 !important; /* Màu đỏ cho số dư */
            }

             /* Current Plan Section */
             #currentPlanSection > div {
                 background: #FEF9C3 !important; /* Vàng nhạt */
                 border-color: #FDE047 !important; /* Vàng sáng */
                 color: #854D0E !important; /* Vàng nâu */
                 padding: 15px 20px !important;
                 border-radius: 8px !important;
                 border-left-width: 5px !important;
             }
             #currentPlanSection h4 {
                 color: #854D0E !important;
                 font-size: 14px !important;
                 margin-bottom: 5px !important;
             }
              #currentPlanSection #currentPlanName {
                  color: #CA8A04 !important; /* Vàng đậm */
                  font-size: 16px !important;
                  font-weight: 600 !important;
              }
               #currentPlanSection p:last-child {
                   font-size: 13px !important;
                   margin-top: 5px !important;
               }

            /* Thẻ Tóm tắt (Payment Summary) */
            .plan-summary-card {
                background: #F9FAFB !important; /* Nền xám rất nhạt */
                border: 1px solid #F3F4F6 !important; /* Viền xám siêu nhạt */
                border-radius: 12px !important;
                padding: 25px !important; /* Tăng padding */
                margin: 25px 0 !important;
            }

            .plan-summary-card h4 { /* Tiêu đề "Payment Summary" */
                color: #1F2937 !important; /* Màu đen xanh */
                font-size: 20px !important;
                font-weight: 600 !important;
                margin-bottom: 20px !important; /* Tăng khoảng cách dưới */
                padding-bottom: 15px !important; /* Thêm padding dưới */
                border-bottom: 1px solid #E5E7EB; /* Đường kẻ phân cách */
            }

            .plan-summary-row {
                display: flex !important;
                justify-content: space-between !important;
                align-items: center; /* Căn giữa theo chiều dọc */
                padding: 10px 0 !important; /* Giảm padding dọc */
                margin-bottom: 8px !important; /* Khoảng cách giữa các dòng */
                color: #4B5563 !important; /* Màu chữ xám */
                font-size: 16px !important;
                border-bottom: none !important; /* Bỏ border mặc định */
            }
             .plan-summary-row:last-of-type {
                margin-bottom: 0; /* Bỏ margin cho dòng cuối */
             }

            .plan-summary-row span { /* Text bên trái */
                color: #6B7280; /* Xám nhạt hơn */
            }

            .plan-summary-row strong { /* Text bên phải */
                color: #111827 !important; /* Màu chữ đen */
                font-weight: 500 !important;
            }

            /* Màu sắc đặc biệt */
            #planKwhDisplay {
                color: #059669 !important; /* Xanh lá */
                font-weight: 600 !important;
            }

            #planDiscountDisplay {
                color: #F97316 !important; /* Cam */
                font-weight: 600 !important;
            }

            /* Các thông báo */
            .insufficient-notice, .payment-note {
                 padding: 15px 20px !important; /* Tăng padding */
                 border-radius: 8px !important;
                 margin-top: 25px !important;
                 border-left-width: 5px !important; /* Tăng độ dày viền trái */
            }

            .insufficient-notice {
                background: #FEF2F2 !important; /* Nền đỏ rất nhạt */
                border-color: #F87171 !important; /* Viền đỏ nhạt */
            }
            .insufficient-notice p {
                color: #B91C1C !important; /* Chữ đỏ đậm */
                font-weight: 500 !important;
                font-size: 15px; /* Tăng cỡ chữ */
                display: flex;
                align-items: center;
            }
             .insufficient-notice p i {
                 color: #DC2626 !important; /* Màu icon đỏ */
                 margin-right: 8px;
                 font-size: 1.1em;
             }

            .payment-note {
                background: #FFFBEB !important; /* Nền vàng rất nhạt */
                border-color: #FBBF24 !important; /* Viền vàng */
            }
            .payment-note p {
                color: #92400E !important; /* Chữ vàng nâu */
                font-size: 14px; /* Giảm cỡ chữ note */
                 display: flex;
                 align-items: center;
            }
             .payment-note p i {
                 color: #F59E0B !important; /* Màu icon vàng */
                 margin-right: 8px;
                 font-size: 1.1em;
             }

            /* Các nút bấm trong Modal */
             .payment-footer {
                display: flex;
                justify-content: flex-end; /* Căn nút sang phải */
                gap: 15px; /* Khoảng cách giữa các nút */
                margin-top: 30px !important;
                padding-top: 25px !important;
                border-top: 1px solid #E5E7EB; /* Đường kẻ phân cách */
             }

            .btn-payment-confirm, .btn-payment-cancel {
                font-size: 16px !important;
                padding: 12px 25px !important; /* Điều chỉnh padding */
                border-radius: 8px !important; /* Bo góc nhẹ */
                font-weight: 600 !important;
                transition: all 0.2s ease;
                border: none;
                cursor: pointer;
            }

            .btn-payment-confirm {
                background-color: #10B981 !important; /* Xanh lá */
                color: white !important;
                box-shadow: 0 4px 6px rgba(16, 185, 129, 0.2);
            }
            .btn-payment-confirm:hover {
                background-color: #059669 !important; /* Xanh lá đậm hơn */
                box-shadow: 0 6px 8px rgba(16, 185, 129, 0.3);
                transform: translateY(-1px);
            }
             .btn-payment-confirm:disabled {
                 background-color: #D1D5DB !important; /* Màu xám khi disabled */
                 color: #6B7280 !important;
                 cursor: not-allowed;
                 box-shadow: none;
                 transform: none;
                 opacity: 0.7;
             }

            .btn-payment-cancel {
                background-color: #F3F4F6 !important; /* Nền xám nhạt */
                color: #4B5563 !important; /* Chữ xám đậm */
                border: 1px solid #E5E7EB; /* Viền xám nhạt */
            }
            .btn-payment-cancel:hover {
                background-color: #E5E7EB !important; /* Nền xám đậm hơn chút */
                border-color: #D1D5DB;
            }

            /* CSS cho modal CCCD (đồng bộ màu sắc) */
            #cccdVerificationModal .payment-header {
               background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%) !important; /* Gradient vàng/cam */
               padding: 25px 30px !important;
               border-radius: 16px 16px 0 0 !important;
               position: relative;
            }
            #cccdVerificationModal .payment-header h3 {
               color: #fff !important;
               text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
            }
            /* Close button for CCCD modal */
             #cccdVerificationModal .payment-close {
                 color: rgba(255,255,255,0.8);
                 position: absolute;
                 top: 10px; /* Adjust position */
                 right: 15px; /* Adjust position */
                 font-size: 28px;
             }
             #cccdVerificationModal .payment-close:hover {
                  color: #fff;
             }
            #cccdVerificationModal .payment-header [style*="rgba(255,255,255,0.2)"] { /* Icon background */
               background: rgba(255,255,255,0.2) !important;
               width: 70px; height: 70px; /* Adjust size if needed */
            }
             #cccdVerificationModal .payment-header i.pbmit-base-icon-warning {
                color: #fff !important;
                 font-size: 36px; /* Adjust size if needed */
             }

             #cccdVerificationModal .payment-body [style*="#fee2e2"] { /* Icon CCCD background wrapper */
                 background: #FFFBEB !important; /* Vàng nhạt */
                 border-radius: 12px !important;
                 padding: 20px !important;
                 margin-bottom: 20px !important;
                 display: inline-block;
             }
             #cccdVerificationModal .payment-body i.pbmit-base-icon-id-card {
                color: #F59E0B !important; /* Cam */
                 font-size: 48px !important; /* Adjust size if needed */
             }

            #cccdVerificationModal h4 { /* Tiêu đề trong body */
               color: #1F2937 !important;
               font-size: 20px !important; /* Tăng cỡ chữ */
               margin-bottom: 10px !important;
            }
            #cccdVerificationModal p#cccdModalMessage { /* Text trong body */
               color: #4B5563 !important;
               font-size: 16px; /* Tăng cỡ chữ */
               line-height: 1.6;
               margin: 0;
            }

            /* Note box trong CCCD modal */
            #cccdVerificationModal [style*="background: #fef3c7"] {
                 background: #FEF9C3 !important; /* Vàng nhạt hơn */
                 border-color: #FDE047 !important; /* Vàng sáng */
                 border-left-width: 5px !important;
                 padding: 15px 20px !important;
                 border-radius: 8px !important;
                 margin-bottom: 25px !important;
            }
            #cccdVerificationModal [style*="background: #fef3c7"] p {
                color: #854D0E !important; /* Vàng nâu */
                display: flex;
                align-items: center;
                font-size: 14px !important;
                margin: 0;
            }
             #cccdVerificationModal [style*="background: #fef3c7"] p i {
                color: #CA8A04 !important; /* Vàng đậm */
                margin-right: 10px;
                font-size: 1.2em;
             }

            /* Nút trong CCCD modal */
            #cccdVerificationModal .payment-footer {
                 border-top: 1px solid #E5E7EB;
                 padding-top: 25px;
                 margin-top: 25px;
                 flex-direction: column; /* Stack buttons vertically */
                 gap: 12px;
            }

            #cccdVerificationModal .btn-payment-confirm {
                background: #F59E0B !important; /* Cam */
                color: #fff !important;
                width: 100%; /* Full width */
                display: flex;
                justify-content: center;
                align-items: center;
                gap: 8px;
            }
            #cccdVerificationModal .btn-payment-confirm:hover {
                background: #D97706 !important; /* Cam đậm */
            }
             #cccdVerificationModal .btn-payment-cancel {
                 width: 100%; /* Full width */
                  display: flex;
                  justify-content: center;
                  align-items: center;
                  gap: 8px;
             }

              /* CSS Cho Avatar Dropdown (Giữ nguyên) */
              .pbmit-header-avatar-dropdown { position: relative; margin-left: 15px; }
              .pbmit-avatar-wrapper { position: relative; }
              .pbmit-avatar-trigger { display: flex; align-items: center; text-decoration: none; transition: all 0.3s ease; cursor: pointer; }
              .pbmit-avatar-trigger:hover { opacity: 0.8; }
              .pbmit-avatar-trigger img { width: 45px !important; height: 45px !important; border-radius: 50%; object-fit: cover; border: 2px solid rgba(255, 255, 255, 0.5); box-shadow: 0 0 8px rgba(255, 255, 255, 0.4); margin-right: 0;}
              .pbmit-avatar-trigger div[style*="background: linear-gradient"] { width: 45px !important; height: 45px !important; box-shadow: 0 0 8px rgba(16, 185, 129, 0.4); border: 2px solid rgba(255, 255, 255, 0.4); margin-right: 0; }
              .pbmit-avatar-trigger div[style*="background: linear-gradient"] svg { width: 28px; height: 28px; }
              .pbmit-dropdown-menu { position: absolute; top: 100%; right: 0; background: #fff; border-radius: 12px; box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12); min-width: 280px; opacity: 0; visibility: hidden; transform: translateY(-10px); transition: all 0.3s ease; z-index: 1000; margin-top: 10px; overflow: hidden; }
              .pbmit-dropdown-menu.show { opacity: 1; visibility: visible; transform: translateY(0); }
              .pbmit-dropdown-header { padding: 20px; background: #f8f9fa; border-bottom: 1px solid #e9ecef; }
              .pbmit-user-info { display: flex; align-items: center; }
              .pbmit-user-avatar { margin-right: 12px; }
               .pbmit-user-avatar img { width: 40px !important; height: 40px !important; border-radius: 50%;}
              .pbmit-user-details h4 { margin: 0 0 4px 0; font-size: 16px; font-weight: 600; color: #2c3e50; }
              .pbmit-user-details p { margin: 0; font-size: 14px; color: #6c757d; }
              .pbmit-dropdown-divider { height: 1px; background: #e9ecef; margin: 0; }
              .pbmit-dropdown-body, .pbmit-dropdown-footer { padding: 8px 0; }
              .pbmit-dropdown-item { display: flex; align-items: center; padding: 12px 20px; color: #495057; text-decoration: none; transition: all 0.2s ease; font-size: 14px; }
              .pbmit-dropdown-item:hover { background: #f1f5f9; color: #1e293b; }
              .pbmit-dropdown-item i { margin-right: 12px; font-size: 16px; width: 20px; text-align: center; color: #64748b; }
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
                                                                       onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                              </c:when>
                                                              <c:otherwise>
                                                                  <img src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}"
                                                                       alt="User Avatar"
                                                                       onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                                              </c:otherwise>
                                                          </c:choose>
                                                          <div style="display: none; width: 45px; height: 45px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); align-items: center; justify-content: center;">
                                                              <svg width="28" height="28" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                                                          </div>
                                                      </c:when>
                                                      <c:otherwise>
                                                          <div style="width: 45px; height: 45px; border-radius: 50%; background: linear-gradient(135deg, #10b981, #059669); display: flex; align-items: center; justify-content: center; border: 2px solid rgba(255, 255, 255, 0.4); box-shadow: 0 0 8px rgba(16, 185, 129, 0.4);">
                                                             <svg width="28" height="28" fill="none" stroke="white" stroke-width="2.3" viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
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

                                      <div class="pbmit-header-search-btn">
                                          <a href="#" title="Search">
                                              <i class="pbmit-base-icon-search-1"></i>
                                          </a>
                                      </div>
                                      <div class="pbmit-button-box-second">
                                          <a class="pbmit-btn " href="http://localhost:8084/MapEV/map.jsp"> <span class="pbmit-button-text">Find Station</span>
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
                                          <a title="" href="evgrid-demo.pbminfotech.com/html-demo/index-2.jsp" class="home"><span>Evgrid</span></a>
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
                                                                                                 style="opacity: 0.6; cursor: not-allowed; pointer-events: none;" onclick="return false;" title="Downgrading is not supported.">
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
                                  <div style="background: rgba(255,255,255,0.2); width: 70px; height: 70px; margin: 0 auto 15px; border-radius: 50%; display: flex; align-items: center; justify-content: center;">
                                      <i class="pbmit-base-icon-warning" style="font-size: 36px; color: #fff;"></i>
                                  </div>
                                  <h3 id="cccdModalHeaderTitle" style="color: #fff; margin: 0; font-size: 22px; font-weight: 600;">Verification Required</h3>
                              </div>
                          </div>

                          <div class="payment-body">
                              <div style="text-align: center; margin-bottom: 25px;">
                                  <div style="background: #FFFBEB; border-radius: 12px; padding: 20px; margin-bottom: 20px; display: inline-block;">
                                      <i class="pbmit-base-icon-id-card" style="font-size: 48px; color: #F59E0B;"></i>
                                  </div>
                                  <h4 id="cccdModalTitle" style="color: #1f2937; margin-bottom: 10px; font-size: 20px;">CCCD Update Required</h4>
                                  <p id="cccdModalMessage" style="color: #4B5563; line-height: 1.6; margin: 0; font-size: 16px;">
                                      You need to update your CCCD information before subscribing to a plan.
                                  </p>
                              </div>

                              <div style="background: #FEF9C3; border-left: 5px solid #FDE047; padding: 15px 20px; border-radius: 8px; margin-bottom: 25px;">
                                  <p style="margin: 0; color: #854D0E; font-size: 14px;">
                                      <i class="pbmit-base-icon-info" style="color: #CA8A04; margin-right: 10px; font-size: 1.2em;"></i>
                                      <strong>Note:</strong> Your CCCD information will be reviewed by admin before you can subscribe.
                                  </p>
                              </div>

                              <div class="payment-footer" style="flex-direction: column; gap: 12px; border-top: none; padding-top: 0; margin-top: 15px;">
                                  <a id="updateCccdBtn" href="${pageContext.request.contextPath}/ViewProfileController"
                                     class="btn-payment-confirm"
                                     style="width: 100%; text-decoration: none; text-align: center; display: flex; justify-content: center; align-items: center; gap: 8px;">
                                      <i class="pbmit-base-icon-edit"></i>
                                      <span id="updateCccdBtnText">Update CCCD Now</span>
                                  </a>
                                  <button type="button"
                                          class="btn-payment-cancel"
                                          style="width: 100%; display: flex; justify-content: center; align-items: center; gap: 8px;"
                                          onclick="closeCccdModal()">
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
                                   <div style="display: flex; justify-content: space-between; align-items: center; position: relative; z-index: 1;">
                                       <div>
                                           <h4 >💳 WALLET BALANCE</h4>
                                           <div id="walletBalanceDisplay" class="wallet-balance" >
                                               <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,##0" /> VND
                                           </div>
                                       </div>
                                       <div id="balanceStatus"></div>
                                   </div>
                               </div>
                               <div id="currentPlanSection" style="display: none;">
                                   <div >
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
                                   <p >
                                       <i class="pbmit-base-icon-close" ></i>
                                       Insufficient wallet balance. Please top up your wallet to continue.
                                   </p>
                               </div>
                               <div id="paymentNote" class="payment-note">
                                   <p >
                                       <i class="pbmit-base-icon-info" ></i>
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

         <script>
             // Phần JavaScript giữ nguyên như trước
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

                   if (hasEnoughBalance) {
                       walletCard.classList.remove('wallet-insufficient');
                        balanceStatus.innerHTML = '<div style="background-color: #D1FAE5; padding: 6px 12px; border-radius: 8px;"><p style="color: #065F46;">✓ Sufficient Balance</p></div>';
                       confirmBtn.disabled = false;
                       insufficientNotice.style.display = 'none';
                       paymentNote.style.display = 'block';
                   } else {
                       walletCard.classList.add('wallet-insufficient');
                        balanceStatus.innerHTML = '<div style="background-color: #FECACA; padding: 6px 12px; border-radius: 8px;"><p style="color: #991B1B;">⚠️ Insufficient</p></div>';
                       confirmBtn.disabled = true;
                       insufficientNotice.style.display = 'block';
                       paymentNote.style.display = 'none';
                   }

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


               // Close Modals on outside click or Escape key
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