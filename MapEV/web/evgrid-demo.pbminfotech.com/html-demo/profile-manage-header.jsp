<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo.pbminfotech.com\html-demo\profile-manage-header.jsp -->
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

<!-- ✅ DEBUG: Check session flag -->
<c:if test="${not empty sessionScope.user}">
    <script>
        console.log('=== USER SESSION DEBUG ===');
        console.log('Email: ${sessionScope.user.email}');
        console.log('hasPassword flag from session: ${sessionScope.hasPassword}');
        console.log('Should show Reset Password: ${sessionScope.hasPassword == true}');
        console.log('========================');
    </script>
</c:if>
<style>
    /* Header */
    .page-header-top {
        background: white;
        padding: 20px 32px;
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        align-items: center;
        justify-content: space-between;
        position: fixed;
        top: 0;
        left: 256px;
        right: 0;
        z-index: 100;
        margin: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", sans-serif;
    }
    .page-header-left {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }
    .page-breadcrumb {
        font-size: 13px;
        color: #9ca3af;
        font-weight: 400;
        margin: 0;
    }
    .page-title-wrapper {
        display: flex;
        align-items: center;
        gap: 12px;
    }
    .page-title-main {
        font-size: 20px;
        font-weight: 600;
        color: #1f2937;
        margin: 0;
    }

    .page-header-right {
        display: flex;
        align-items: center;
        gap: 16px;
    }

    .find-station-btn {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 10px 20px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
    }
    .find-station-btn:hover {
        background: linear-gradient(135deg, #059669, #047857);
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.35);
        transform: translateY(-2px);
    }
    .find-station-btn i {
        font-size: 18px;
    }

    /* Wallet pill */
    .wallet-balance {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 6px 12px;
        background-color: #fff;
        color: #111;
        font-weight: 600;
        border-radius: 12px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
        cursor: default;
    }

    .wallet-balance i {
        font-size: 20px;
        color: #28a745;
        transition: transform 0.3s ease;
    }

    .wallet-balance:hover {
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }

    .wallet-balance:hover i {
        transform: scale(1.2);
    }

    .wallet-balance span {
        font-size: 16px;
        color: #111;
    }

    .wallet-balance.disabled {
        background-color: #e5e7eb; /* Màu xám nhạt */
        color: #9ca3af; /* Màu chữ xám */
        box-shadow: none; /* Loại bỏ hiệu ứng shadow */
        cursor: not-allowed; /* Con trỏ hiển thị không khả dụng */
    }

    .wallet-balance.disabled i {
        color: #9ca3af; /* Màu icon xám */
    }

    .wallet-balance.disabled:hover {
        box-shadow: none; /* Không có hiệu ứng hover */
    }
    /* User menu */
    .user-menu {
        position: relative;
    }
    .user-menu-trigger {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 8px 12px;
        border: none;
        background: white;
        border-radius: 10px;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    .user-menu-trigger:hover {
        background: #f9fafb;
    }
    .user-menu-avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        object-fit: cover;
        border: 2px solid #ecfdf5;
    }
    .user-menu-avatar.default {
        background: linear-gradient(135deg, #10b981, #059669);
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
    }
    .user-menu-name {
        font-size: 14px;
        font-weight: 500;
        color: #1f2937;
        max-width: 150px;
        overflow: hidden;
        text-overflow: ellipsis;
        white-space: nowrap;
    }
    .user-menu-role {
        font-size: 12px;
        color: #6b7280; /* Màu xám nhạt */
        margin-top: 2px;
        margin-left: auto; /* Đẩy role sang bên phải */
        text-transform: capitalize; /* Viết hoa chữ cái đầu */
    }

    .user-menu-dropdown {
        display: none;
        position: absolute;
        top: calc(100% + 8px);
        right: 0;
        min-width: 200px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
        border: 1px solid #e5e7eb;
        overflow: hidden;
        animation: dropdownFadeIn 0.2s ease;
    }
    .user-menu-dropdown.show {
        display: block;
    }
    @keyframes dropdownFadeIn {
        from {
            opacity: 0;
            transform: translateY(-10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    .user-menu-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px 16px;
        border: none;
        background: white;
        width: 100%;
        text-align: left;
        font-size: 14px;
        color: #1f2937;
        cursor: pointer;
        transition: all 0.2s ease;
    }
    .user-menu-item:hover {
        background: #f9fafb;
    }
    .user-menu-item.logout {
        color: #ef4444;
        border-top: 1px solid #f3f4f6;
    }
    .user-menu-item.logout:hover {
        background: #fef2f2;
    }
    .user-menu-item i {
        font-size: 16px;
        width: 20px;
        text-align: center;
    }

    /* Modal base (used by topup and can be reused by other pages) */
    .modal {
        display: none;
        position: fixed;
        z-index: 9999;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.6);
        justify-content: center;
        align-items: center;
    }

    .topup-modal-content {
        background: white;
        border-radius: 16px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        animation: fadeIn 0.3s ease;
        width: 90%;
        max-width: 1200px;
        max-height: 90vh;
        display: flex;
        flex-direction: column;
        overflow: hidden;
    }

    .topup-modal-header {
        padding: 24px 32px;
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .close-btn {
        font-size: 28px;
        font-weight: bold;
        color: #6b7280;
        cursor: pointer;
        line-height: 1;
        transition: color 0.2s;
        background: none;
        border: none;
        padding: 0;
        width: 32px;
        height: 32px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .close-btn:hover {
        color: #111827;
    }

    .summary-btn {
        padding: 12px 24px;
        border-radius: 10px;
        border: none;
        cursor: pointer;
        font-weight: 600;
        font-size: 14px;
        transition: all 0.3s ease;
    }

    .summary-btn.primary {
        background: linear-gradient(135deg, #10b981, #34d399);
        color: white;
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        margin-top: 32px;
    }

    .summary-btn.primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
    }

    .summary-btn.secondary {
        background: #f3f4f6;
        color: #374151;
        border: 1px solid #d1d5db;
        margin-top: 32px;
    }


    .summary-btn.secondary:hover {
        background: #e5e7eb;
    }
    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: scale(0.9);
        }
        to {
            opacity: 1;
            transform: scale(1);
        }
    }

    /* Topup controls */
    .quick-amount-btn {
        padding: 10px 16px;
        border: 2px solid #e5e7eb;
        background: white;
        border-radius: 8px;
        font-size: 13px;
        font-weight: 600;
        color: #374151;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    .quick-amount-btn:hover {
        border-color: #10b981;
        background: #f0fdf4;
        color: #10b981;
    }
    .quick-amount-btn.active {
        border-color: #10b981;
        background: #10b981;
        color: white;
    }
    #topupAmount:focus {
        border-color: #10b981;
    }


    .verified-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        background: #d1fae5;
        color: #065f46;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .verified-badge i {
        color: #10b981;
        font-size: 14px;
    }
    .pending-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        background: #fef3c7; /* Màu nền cam nhạt */
        color: #b45309; /* Màu chữ cam đậm */
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .pending-badge i {
        color: #f59e0b; /* Màu cam cho icon */
        font-size: 14px;
    }

    .rejected-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        background: #ffebee; /* Màu nền đỏ nhạt */
        color: #b71c1c; /* Màu chữ đỏ đậm */
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .rejected-badge i {
        color: #b71c1c; /* Màu icon đỏ đậm */
        font-size: 14px;
    }

    .sidebar-toggle-btn {
        display: none; /* Ẩn trên desktop */
        background: #f3f4f6;
        border: 1px solid #e5e7eb;
        border-radius: 8px;
        width: 40px;
        height: 40px;
        /*display: flex;  Dùng flex để căn giữa icon */
        justify-content: center;
        align-items: center;
        cursor: pointer;
        font-size: 24px;
        color: #374151;
        transition: background 0.2s;
    }

    .sidebar-toggle-btn:hover {
        background: #e5e7eb;
    }

    /* Responsive */
    @media (max-width: 1024px) {
        .page-header-top {
            left: 0;
            padding: 16px;
            flex-direction: column;
            align-items: flex-start;
            gap: 12px;
        }
        .page-header-right {
            width: 100%;
            justify-content: space-between;
        }
        .find-station-btn span {
            display: none;
        }
        .find-station-btn {
            padding: 10px 14px;
        }
        .sidebar-toggle-btn {
            display: flex; /* Hiện nút burger trên điện thoại */
        }
    }


    /* ✅ Reset Password Modal */
    .reset-password-modal {
        display: none;
        position: fixed;
        z-index: 10000;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.6);
        justify-content: center;
        align-items: center;
    }

    .reset-modal-content {
        background: white;
        border-radius: 16px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        width: 90%;
        max-width: 500px;
        animation: fadeIn 0.3s ease;
    }

    .reset-modal-header {
        padding: 24px 32px;
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .reset-modal-header h3 {
        margin: 0;
        font-size: 20px;
        font-weight: 700;
        color: #111827;
    }

    .reset-modal-body {
        padding: 32px;
    }

    .reset-input-box {
        position: relative;
        /*margin-bottom: 10px;*/
    }

    .reset-input-box input {
        width: 100%;
        padding: 12px 40px 12px 16px;
        border: 2px solid #e5e7eb;
        border-radius: 8px;
        font-size: 14px;
        outline: none;
        transition: border-color 0.3s;
        box-sizing: border-box;
    }

    .reset-input-box input:focus {
        border-color: #10b981;
    }

    .reset-input-box label {
        position: absolute;
        left: 16px;
        top: 50%;
        transform: translateY(-50%);
        color: #6b7280;
        font-size: 14px;
        pointer-events: none;
        transition: all 0.3s;
        background: white;
        padding: 0 4px;
    }

    .reset-input-box input:focus ~ label,
    .reset-input-box input:valid ~ label,
    .reset-input-box input:not(:placeholder-shown) ~ label {
        top: -10px;
        left: 12px;
        font-size: 12px;
        color: #10b981;
    }

    .reset-input-box i {
        position: absolute;
        right: 16px;
        top: 50%;
        transform: translateY(-50%);
        color: #6b7280;
        font-size: 18px;
    }

    /* OTP Section */
    .otp-section {
        display: none;
        margin-top: 0;
    }

    .otp-section.show {
        display: block;
    }

    .otp-info {
        font-size: 14px;
        color: #6b7280;
        margin-bottom: 16px;
        text-align: center;
    }

    .otp-inputs {
        display: flex;
        gap: 8px;
        justify-content: center;
        margin-bottom: 16px;
    }

    .otp-input {
        width: 50px;
        height: 50px;
        text-align: center;
        font-size: 24px;
        font-weight: 700;
        border: 2px solid #e5e7eb;
        border-radius: 8px;
        outline: none;
        transition: all 0.3s;
    }

    .otp-input:focus {
        border-color: #10b981;
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    .resend-code {
        background: none;
        border: none;
        color: #10b981;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        text-align: center;
        width: 100%;
        padding: 8px;
    }

    .resend-code:hover {
        text-decoration: underline;
    }

    /* New Password Section */
    .new-password-section {
        display: none;
    }

    .new-password-section.show {
        display: block;
    }

    .success-message {
        background: #ecfdf5;
        border: 1px solid #10b981;
        color: #065f46;
        padding: 12px 16px;
        border-radius: 8px;
        margin-bottom: 16px;
        font-size: 14px;
        text-align: center;
    }

    .error-message {
        background: #fef2f2;
        border: 1px solid #ef4444;
        color: #991b1b;
        padding: 12px 16px;
        border-radius: 8px;
        margin-bottom: 16px;
        font-size: 14px;
        text-align: center;
    }

    .password-toggle {
        cursor: pointer;
    }

    .password-toggle:hover {
        color: #10b981;
    }
    /* ✅ Password Requirements Styles */
    .password-requirements {
        background: #f9fafb;
        border: 1px solid #e5e7eb;
        border-radius: 8px;
        padding: 16px;
        margin-bottom: 20px;
        font-size: 13px;
    }

    .password-requirements h4 {
        margin: 0 0 12px 0;
        font-size: 14px;
        font-weight: 600;
        color: #374151;
    }

    .requirement-item {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 4px 0;
        color: #6b7280;
        transition: all 0.3s;
    }

    .requirement-item i {
        font-size: 16px;
        width: 20px;
    }

    .requirement-item.valid {
        color: #10b981;
    }

    .requirement-item.valid i {
        color: #10b981;
    }

    .requirement-item.invalid {
        color: #ef4444;
    }

    .requirement-item.invalid i {
        color: #ef4444;
    }

    /* Password strength indicator */
    .password-strength {
        /*margin-top: 8px;*/
        height: 4px;
        background: #e5e7eb;
        border-radius: 2px;
        overflow: hidden;
        margin-top: 10px;
        margin-bottom: 32px;
    }

    .password-strength-bar {
        height: 100%;
        transition: all 0.3s;
        border-radius: 2px;
    }

    .password-strength-bar.weak {
        width: 33%;
        background: #ef4444;
    }

    .password-strength-bar.medium {
        width: 66%;
        background: #f59e0b;
    }

    .password-strength-bar.strong {
        width: 100%;
        background: #10b981;
    }

    /* Style riêng cho pending-status-modal */
    .pending-status-modal {
        display: none;
        position: fixed;
        z-index: 9999;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, 0.6);
        justify-content: center;
        align-items: center;
    }

    /* Class để hiển thị modal khi cần */
    .pending-status-modal.show {
        display: flex;
    }

    .pending-status-modal .modal-content {
        background: white;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        animation: fadeInScale 0.3s ease;
        width: 90%;
        max-width: 500px;
        padding: 0;
        text-align: center;
        position: relative;
        overflow: hidden;
        border: 3px solid #10b981;
        display: block; /* ✅ Không dùng flex cho modal-content */
    }

    /* Header với background trắng */
    .pending-status-modal .modal-header {
        background: white;
        padding: 40px 24px 32px;
        border-bottom: 2px solid #e5e7eb;
        display: block; /* ✅ Dùng block thay vì flex */
        text-align: center;
        position: relative;
    }

    /* ✅ Icon warning với xanh lá */
    .pending-status-modal .warning-icon {
        font-size: 64px;
        color: #10b981;
        margin-bottom: 16px;
        display: block; /* ✅ Hiển thị block để xuống dòng */
    }

    .pending-status-modal .modal-header h3 {
        font-size: 24px;
        font-weight: 700;
        color: #111827;
        margin: 0;
        display: block; /* ✅ Hiển thị block */
    }

    .pending-status-modal .close-btn {
        position: absolute;
        top: 16px;
        right: 16px;
        background: #f3f4f6;
        border: 2px solid #e5e7eb;
        width: 36px;
        height: 36px;
        border-radius: 50%;
        font-size: 20px;
        color: #6b7280;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .pending-status-modal .close-btn:hover {
        background: #10b981;
        border-color: #10b981;
        color: white;
        transform: rotate(90deg);
    }

    /* Body với padding và màu chữ đen */
    .pending-status-modal .modal-body {
        padding: 32px 28px;
        background: white;
        display: block; /* ✅ Không dùng flex */
    }

    .pending-status-modal .modal-body p {
        font-size: 15px;
        color: #374151;
        line-height: 1.7;
        margin: 0 0 16px 0; /* ✅ Thêm margin-bottom */
        display: block;

    }

    .pending-status-modal .modal-body p:last-of-type {
        margin-bottom: 12px;
    }

    .pending-status-modal .modal-body strong {
        color: #111827;
        font-weight: 600;
        display: inline; /* ✅ Strong là inline */
    }

    /* ✅ Style cho list */
    .pending-status-modal .modal-body ul {
        text-align: left;
        margin-top: 12px;
        padding-left: 20px;
        list-style-type: disc;
        color: #374151;
    }

    .pending-status-modal .modal-body ul li {
        margin-bottom: 8px;
        line-height: 1.6;
    }

    /* Footer với background xám nhạt */
    .pending-status-modal .modal-footer {
        padding: 24px 28px;
        background: #f9fafb;
        border-top: 1px solid #e5e7eb;
        display: flex; /* ✅ Footer dùng flex để buttons ngang hàng */
        justify-content: center;
        gap: 12px;
        flex-wrap: wrap; /* ✅ Cho phép wrap trên mobile */
    }

    /* Button Primary - Xanh lá */
    .pending-status-modal .btn-primary {
        padding: 12px 28px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        text-decoration: none;
        display: inline-flex; /* ✅ Inline-flex để icon và text nằm ngang */
        align-items: center;
        gap: 8px;
        white-space: nowrap;
    }

    .pending-status-modal .btn-primary i {
        font-size: 18px;
    }

    .pending-status-modal .btn-primary:hover {
        background: linear-gradient(135deg, #059669, #047857);
        box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
        transform: translateY(-2px);
    }

    /* Button Secondary - Trắng với viền đen */
    .pending-status-modal .btn-secondary {
        padding: 12px 28px;
        background: white;
        color: #111827;
        border: 2px solid #111827;
        border-radius: 10px;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        white-space: nowrap;
    }

    .pending-status-modal .btn-secondary:hover {
        background: #111827;
        color: white;
        transform: translateY(-2px);
    }

    /* Animation cho modal */
    @keyframes fadeInScale {
        from {
            opacity: 0;
            transform: scale(0.9) translateY(20px);
        }
        to {
            opacity: 1;
            transform: scale(1) translateY(0);
        }
    }

    /* Responsive */
    @media (max-width: 600px) {
        .pending-status-modal .modal-content {
            width: 95%;
            margin: 0 auto;
        }

        .pending-status-modal .modal-header {
            padding: 32px 20px 24px;
        }

        .pending-status-modal .warning-icon {
            font-size: 48px;
        }

        .pending-status-modal .modal-header h3 {
            font-size: 20px;
        }

        .pending-status-modal .modal-body {
            padding: 24px 20px;
        }

        .pending-status-modal .modal-footer {
            flex-direction: column; /* ✅ Stack buttons trên mobile */
            padding: 20px;
        }

        .pending-status-modal .btn-primary,
        .pending-status-modal .btn-secondary {
            width: 100%;
            justify-content: center;
        }
    }
</style>
<fmt:setLocale value="vi_VN" />
<!-- Header -->
<div class="page-header-top">
    <div class="page-header-left">
        <p class="page-breadcrumb">Pages / ${pageTitle}</p>
        <div class="page-title-wrapper">
            <button type="button" class="sidebar-toggle-btn" onclick="toggleMobileSidebar()">
                <i class='bx bx-menu'></i>
            </button>
            <h1 class="page-title-main">${pageTitle}</h1>
            <c:if test="${sessionScope.user.status == 'Active'}">
                <span class="verified-badge">
                    <i class='bx bx-badge-check'></i>
                    Verified Account
                </span>
            </c:if>
            <c:if test="${sessionScope.user.status == 'Pending'}">
                <span class="pending-badge">
                    <i class='bx bx-time-five'></i>
                    Please update your ID information in your profile to continue.
                </span>
            </c:if>
            <c:if test="${sessionScope.user.status == 'Rejected'}">
                <span class="rejected-badge">
                    <i class='bx bx-badge-check'></i>
                    Your CCCD is rejected. Please upload CCCD again. Check your mail to see detail.
                </span>
            </c:if>
        </div>
    </div>

    <div class="page-header-right">
        <button type="button" class="find-station-btn" onclick="window.location.href = 'map.jsp'">
            <i class='bx bx-map'></i>
            <span>Find Station</span>
        </button>

        <!-- Wallet Balance -->

        <c:choose>
            <c:when test="${sessionScope.user.status == 'Active'}">
                <div class="wallet-balance" onclick="openTopupModal()" style="cursor: pointer;" title="Click to top up">
                    <i class='bx bx-wallet'></i>
                    <span>
                        <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                    </span>
                </div>
            </c:when>
            <c:otherwise>
                <div class="wallet-balance disabled" onclick="showStatusError('${sessionScope.user.status}')" style="cursor: not-allowed;" title="Your account is not active">
                    <i class='bx bx-wallet'></i>
                    <span>
                        <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                    </span>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="user-menu">
            <button type="button" class="user-menu-trigger" onclick="toggleUserMenu()">
                <c:choose>
                    <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                        <c:choose>
                            <c:when test="${sessionScope.user.avatarUrl.startsWith('http')}">
                                <img class="user-menu-avatar" src="${sessionScope.user.avatarUrl}" alt="Avatar">
                            </c:when>
                            <c:otherwise>
                                <img class="user-menu-avatar" src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" alt="Avatar">
                            </c:otherwise>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <div class="user-menu-avatar default">
                            <i class='bx bx-user' style="font-size: 20px;"></i>
                        </div>
                    </c:otherwise>
                </c:choose>
                <div style="display: flex; flex-direction: column; align-items: flex-start;">
                    <span class="user-menu-name">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user.fullName}">${sessionScope.user.fullName}</c:when>
                            <c:otherwise>User</c:otherwise>
                        </c:choose>
                    </span>
                    <span class="user-menu-role">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user.role}">
                                ${fn:toUpperCase(fn:substring(sessionScope.user.role, 0, 1))}${fn:toLowerCase(fn:substring(sessionScope.user.role, 1, fn:length(sessionScope.user.role)))}
                            </c:when>
                            <c:otherwise>User</c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <i class='bx bx-chevron-down'></i>
            </button>

            <div class="user-menu-dropdown" id="userMenuDropdown">
                <!-- ✅ Show Reset Password ONLY for users WITH password (not Google/Facebook login) -->
                <c:if test="${sessionScope.hasPassword == true}">
<!--                    <button type="button" class="user-menu-item" onclick="openResetPasswordModal()">
                        <i class='bx bx-lock'></i>
                        <span>Reset Password</span>
                    </button>-->
                </c:if>


                <!-- Logout Button -->
                <form action="${pageContext.request.contextPath}/LogoutController" method="post" style="margin: 0;">
                    <button type="submit" class="user-menu-item logout">
                        <i class='bx bx-log-out'></i>
                        <span>Logout</span>
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<div id="pendingStatusModal" class="modal pending-status-modal">
    <div class="modal-content">
        <div class="modal-header">
            <i class='bx bx-error-circle warning-icon'></i>
            <h3>Account Verification Pending</h3>
            <button class="close-btn" onclick="closePendingStatusModal()">×</button>
        </div>
        <div class="modal-body">
            <p>Your account is currently under review. Please complete your profile verification to access all features.</p>
            <p style="text-align: left;"><strong>What you can do:</strong></p>
            <ul style="text-align: left; margin-top: 12px; padding-left: 20px;">
                <li>Upload your identification documents</li>
                <li>Complete your profile information</li>
                <li>Wait for admin approval</li>
            </ul>
        </div>
        <div class="modal-footer">
            <a href="${pageContext.request.contextPath}/ViewProfileController" class="btn-primary">
                <i class='bx bx-user-check'></i>
                Complete Profile
            </a>
            <button class="btn-secondary" onclick="closePendingStatusModal()">Close</button>
        </div>
    </div>
</div>
<!-- Wallet Topup Modal -->
<div id="topupModal" class="modal">
    <div class="topup-modal-content" style="max-width: 500px;">
        <div class="topup-modal-header">
            <h3>Add Funds to Wallet</h3>
            <button class="close-btn" onclick="closeTopupModal()">&times;</button>
        </div>

        <div style="padding: 32px;">
            <form action="${pageContext.request.contextPath}/vnpay-payment" method="POST" id="topupForm">
                <div style="margin-bottom: 24px;">
                    <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                        Current Balance
                    </label>
                    <div style="padding: 12px 16px; background: #f3f4f6; border-radius: 8px; font-size: 18px; font-weight: 700; color: #10b981;">
                        <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                    </div>
                </div>

                <div style="margin-bottom: 24px;">
                    <label for="topupAmount" style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                        Top-up Amount <span style="color: #ef4444;">*</span>
                    </label>
                    <input type="text"
                           id="topupAmount"
                           name="amount"
                           min="10000"
                           step="1000"
                           placeholder="Enter amount (minimum 10.000 VND)"
                           required
                           style="width: 100%; padding: 12px 16px; border: 2px solid #e5e7eb; border-radius: 8px; font-size: 14px; outline: none; transition: border-color 0.3s;">
                    <small style="display: block; margin-top: 4px; color: #6b7280; font-size: 12px;">
                        Minimum amount: 10,000 VND
                    </small>
                </div>

                <div style="margin-bottom: 24px;">
                    <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                        Quick Select
                    </label>
                    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px;">
                        <button type="button" class="quick-amount-btn" onclick="setAmount(50000)">50.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(100000)">100.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(200000)">200.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(500000)">500.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(1000000)">1.000.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(2000000)">2.000.000 VND</button>
                    </div>
                </div>

                <div style="border-top: 1px solid #e5e7eb; padding-top: 20px; margin-top: 20px;">
                    <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 16px;">
                        <img src="https://sandbox.vnpayment.vn/paymentv2/Images/brands/logo.svg" alt="VNPay" style="height: 24px;">
                        <span style="font-size: 12px; color: #6b7280;">Payment via VNPay</span>
                    </div>

                    <div style="display: flex; gap: 12px; justify-content: flex-end;">
                        <button type="button" class="summary-btn secondary" onclick="closeTopupModal()">Cancel</button>
                        <button type="submit" class="summary-btn primary">
                            <i class='bx bx-credit-card' style="margin-right: 4px;"></i>
                            Top Up
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- ✅ Reset Password Modal -->
<div id="resetPasswordModal" class="reset-password-modal">
    <div class="reset-modal-content">
        <div class="reset-modal-header">
            <!--<h3 id="resetModalTitle">Reset Password</h3>-->
            <button class="close-btn" onclick="closeResetPasswordModal()">&times;</button>
        </div>

        <div class="reset-modal-body">
            <!-- Success/Error Messages -->
            <div id="resetSuccessMessage" class="success-message" style="display: none;"></div>
            <div id="resetErrorMessage" class="error-message" style="display: none;"></div>

            <!-- Step 1: Email Input -->
            <div id="emailSection">
                <div class="reset-input-box">
                    <input type="email" id="resetEmail" required readonly value="${sessionScope.user.email}">
                    <label>Email Address</label>
                    <i class='bx bx-envelope'></i>
                </div>
                <button type="button" class="summary-btn primary" style="width: 100%;" onclick="sendResetOTP()">
                    Send Reset Code
                </button>
            </div>

            <!-- Step 2: OTP Verification -->
            <div id="otpSection" class="otp-section">
                <p class="otp-info">We've sent a 6-digit code to your email</p>
                <div class="otp-inputs">
                    <input type="text" maxlength="1" class="otp-input" pattern="[0-9]" id="otp1">
                    <input type="text" maxlength="1" class="otp-input" pattern="[0-9]" id="otp2">
                    <input type="text" maxlength="1" class="otp-input" pattern="[0-9]" id="otp3">
                    <input type="text" maxlength="1" class="otp-input" pattern="[0-9]" id="otp4">
                    <input type="text" maxlength="1" class="otp-input" pattern="[0-9]" id="otp5">
                    <input type="text" maxlength="1" class="otp-input" pattern="[0-9]" id="otp6">
                </div>
                <button type="button" class="resend-code" onclick="resendOTP()">Resend Code</button>
                <button type="button" class="summary-btn primary" style="width: 100%; margin-top: 16px;" onclick="verifyOTP()">
                    Verify Code
                </button>
            </div>

            <!-- Step 3: New Password -->
            <div id="newPasswordSection" class="new-password-section">
                <!-- ✅ Password Requirements -->
                <div class="password-requirements">
                    <h4>Password Requirements:</h4>
                    <div class="requirement-item" id="req-length">
                        <i class='bx bx-x-circle'></i>
                        <span>At least 6 characters long</span>
                    </div>
                    <div class="requirement-item" id="req-case">
                        <i class='bx bx-x-circle'></i>
                        <span>Contains both uppercase and lowercase letters</span>
                    </div>
                    <div class="requirement-item" id="req-number">
                        <i class='bx bx-x-circle'></i>
                        <span>Contains at least one number</span>
                    </div>
                    <div class="requirement-item" id="req-special">
                        <i class='bx bx-x-circle'></i>
                        <span>Contains at least one special character (!@#$%^&*)</span>
                    </div>
                </div>

                <div class="reset-input-box">
                    <input type="password" id="newPassword" required minlength="6" oninput="validatePasswordRequirements()">
                    <label>New Password</label>
                    <i class='bx bx-show password-toggle' onclick="togglePasswordVisibility('newPassword')"></i>
                </div>

                <!-- ✅ Password Strength Indicator -->
                <div class="password-strength">
                    <div class="password-strength-bar" id="passwordStrengthBar"></div>
                </div>

                <div class="reset-input-box">
                    <input type="password" id="confirmNewPassword" required minlength="6">
                    <label>Confirm New Password</label>
                    <i class='bx bx-show password-toggle' onclick="togglePasswordVisibility('confirmNewPassword')"></i>
                </div>

<!--                <button type="button" class="summary-btn primary" style="width: 100%;" onclick="submitNewPassword()" id="submitPasswordBtn" disabled>
                    Reset Password
                </button>-->
            </div>
        </div>
    </div>
</div>
<script>
    function toggleMobileSidebar() {
        const sidebar = document.querySelector('.sidebar');
        if (sidebar) {
            // Thêm/xóa class 'active' để kích hoạt CSS [cite: 1825]
            sidebar.classList.toggle('active');
        }
    }
    function toggleUserMenu() {
        const dropdown = document.getElementById('userMenuDropdown');
        dropdown.classList.toggle('show');
    }

    // Close dropdown when clicking outside
    window.addEventListener('click', function (e) {
        const trigger = document.querySelector('.user-menu-trigger');
        if (trigger && !trigger.contains(e.target)) {
            const dropdown = document.getElementById('userMenuDropdown');
            if (dropdown && dropdown.classList.contains('show')) {
                dropdown.classList.remove('show');
            }
        }
    });

    function openTopupModal() {
        const modal = document.getElementById('topupModal');
        if (!modal)
            return;
        modal.style.display = 'flex';
        const amount = document.getElementById('topupAmount');
        if (amount)
            amount.value = '';
    }

    function closeTopupModal() {
        const modal = document.getElementById('topupModal');
        if (!modal)
            return;
        modal.style.display = 'none';
    }

    // Hàm định dạng số tiền theo format "50.000"
    function formatCurrency(value) {
        return value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
    }

    // Hàm xóa định dạng (trả về số nguyên)
    function unformatCurrency(value) {
        return value.replace(/\./g, '');
    }

    // Cập nhật giá trị khi người dùng nhập vào ô Top-up Amount
    document.getElementById('topupAmount').addEventListener('input', function (e) {
        const input = e.target;
        const unformattedValue = unformatCurrency(input.value); // Xóa định dạng
        if (!isNaN(unformattedValue) && unformattedValue !== '') {
            if (unformattedValue.length <= 8) { // Giới hạn số tiền tối đa 8 chữ số (99.999.999)
                input.value = formatCurrency(unformattedValue); // Định dạng lại
            } else {
                input.value = formatCurrency(unformattedValue.slice(0, 8)); // Cắt bớt nếu vượt quá
            }
        } else {
            input.value = ''; // Xóa giá trị nếu không hợp lệ
        }
    });

    // Cập nhật giá trị khi chọn số tiền từ các nút "Quick Select"
    function setAmount(amount) {
        const input = document.getElementById('topupAmount');
        if (!input)
            return;
        input.value = formatCurrency(amount); // Định dạng số tiền

        // Cập nhật trạng thái nút
        document.querySelectorAll('.quick-amount-btn').forEach(btn => btn.classList.remove('active'));
        if (event && event.target)
            event.target.classList.add('active');
    }

    // Validate form before submit
    (function () {
        const form = document.getElementById('topupForm');
        if (!form)
            return;

        form.addEventListener('submit', function (e) {
            const input = document.getElementById('topupAmount');
            const amount = parseInt(unformatCurrency(input.value)); // Xóa định dạng trước khi gửi

            if (isNaN(amount) || amount < 10000) {
                e.preventDefault();
                alert('Số tiền nạp tối thiểu là 10,000 VND');
                return false;
            }
            if (amount > 50000000) {
                e.preventDefault();
                alert('Số tiền nạp tối đa là 50,000,000 VND');
                return false;
            }

            // Cập nhật giá trị input thành số nguyên trước khi gửi
            input.value = amount;
            return true;
        });
    })();

    // Close topup modal when clicking outside
    window.addEventListener('click', function (e) {
        const modal = document.getElementById('topupModal');
        if (modal && e.target === modal) {
            closeTopupModal();
        }
    });

    // ✅ Reset Password Functions
    function openResetPasswordModal() {
        const modal = document.getElementById('resetPasswordModal');
        if (!modal)
            return;

        modal.style.display = 'flex';

        // Reset all sections
        document.getElementById('emailSection').style.display = 'block';
        document.getElementById('otpSection').classList.remove('show');
        document.getElementById('newPasswordSection').classList.remove('show');
        document.getElementById('resetSuccessMessage').style.display = 'none';
        document.getElementById('resetErrorMessage').style.display = 'none';

        // Clear inputs
        document.querySelectorAll('.otp-input').forEach(input => input.value = '');
        document.getElementById('newPassword').value = '';
        document.getElementById('confirmNewPassword').value = '';

        // Close user menu
        const dropdown = document.getElementById('userMenuDropdown');
        if (dropdown)
            dropdown.classList.remove('show');
    }

    function closeResetPasswordModal() {
        const modal = document.getElementById('resetPasswordModal');
        if (modal)
            modal.style.display = 'none';
    }

    function showResetSuccess(message) {
        const successDiv = document.getElementById('resetSuccessMessage');
        if (!successDiv)
            return;
        successDiv.textContent = message;
        successDiv.style.display = 'block';
        document.getElementById('resetErrorMessage').style.display = 'none';
    }

    function showResetError(message) {
        const errorDiv = document.getElementById('resetErrorMessage');
        if (!errorDiv)
            return;
        errorDiv.textContent = message;
        errorDiv.style.display = 'block';
        document.getElementById('resetSuccessMessage').style.display = 'none';
    }

    async function sendResetOTP() {
        const email = document.getElementById('resetEmail').value;

        try {
            const response = await fetch('${pageContext.request.contextPath}/ForgotPasswordServlet', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'email=' + encodeURIComponent(email)
            });

            const text = await response.text();

            if (text.includes('OTP code has been sent')) {
                showResetSuccess('OTP code has been sent to your email!');
                document.getElementById('emailSection').style.display = 'none';
                document.getElementById('otpSection').classList.add('show');
            } else {
                showResetError('Failed to send OTP. Please try again.');
            }
        } catch (error) {
            console.error('Error:', error);
            showResetError('An error occurred. Please try again.');
        }
    }

    async function resendOTP() {
        await sendResetOTP();
    }

    async function verifyOTP() {
        const otp = getOTPValue();

        if (otp.length !== 6) {
            showResetError('Please enter all 6 digits of the OTP code.');
            return;
        }

        try {
            const response = await fetch('${pageContext.request.contextPath}/VerifyOTPServlet', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'otp=' + encodeURIComponent(otp)
            });

            const text = await response.text();

            if (text.includes('OTP verified successfully') || response.ok) {
                showResetSuccess('OTP verified successfully!');
                document.getElementById('otpSection').classList.remove('show');
                document.getElementById('newPasswordSection').classList.add('show');
            } else {
                showResetError('Invalid or expired OTP code. Please try again.');
            }
        } catch (error) {
            console.error('Error:', error);
            showResetError('An error occurred. Please try again.');
        }
    }

    async function submitNewPassword() {
        const newPassword = document.getElementById('newPassword').value;
        const confirmPassword = document.getElementById('confirmNewPassword').value;
        const email = document.getElementById('resetEmail').value;

        if (newPassword.length < 6) {
            showResetError('Password must be at least 6 characters long.');
            return;
        }

        if (newPassword !== confirmPassword) {
            showResetError('Passwords do not match. Please try again.');
            return;
        }

        try {
            const response = await fetch('${pageContext.request.contextPath}/ResetPasswordServlet', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'email=' + encodeURIComponent(email) + '&newPassword=' + encodeURIComponent(newPassword)
            });

            const text = await response.text();

            if (text.includes('Password reset successfully') || response.ok) {
                showResetSuccess('Password reset successfully! You can now log in with your new password.');

                // Close modal after 2 seconds
                setTimeout(() => {
                    closeResetPasswordModal();
                }, 2000);
            } else {
                showResetError('Failed to reset password. Please try again.');
            }
        } catch (error) {
            console.error('Error:', error);
            showResetError('An error occurred. Please try again.');
        }
    }

    function getOTPValue() {
        let otp = '';
        for (let i = 1; i <= 6; i++) {
            const input = document.getElementById('otp' + i);
            if (input)
                otp += input.value;
        }
        return otp;
    }

    function togglePasswordVisibility(inputId) {
        const input = document.getElementById(inputId);
        if (!input)
            return;

        const icon = input.parentElement.querySelector('.password-toggle');

        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.remove('bx-show');
            icon.classList.add('bx-hide');
        } else {
            input.type = 'password';
            icon.classList.remove('bx-hide');
            icon.classList.add('bx-show');
        }
    }

    // OTP Input Auto-focus
    document.addEventListener('DOMContentLoaded', function () {
        const otpInputs = document.querySelectorAll('.otp-input');

        otpInputs.forEach((input, index) => {
            input.addEventListener('input', function (e) {
                if (this.value.length === 1) {
                    if (index < otpInputs.length - 1) {
                        otpInputs[index + 1].focus();
                    }
                }
            });

            input.addEventListener('keydown', function (e) {
                if (e.key === 'Backspace' && this.value === '') {
                    if (index > 0) {
                        otpInputs[index - 1].focus();
                    }
                }
            });
        });
    });
// ✅ Validate Password Requirements
    function validatePasswordRequirements() {
        const password = document.getElementById('newPassword').value;
        const submitBtn = document.getElementById('submitPasswordBtn');

        // Requirements
        const requirements = {
            length: password.length >= 6,
            case: /[a-z]/.test(password) && /[A-Z]/.test(password),
            number: /\d/.test(password),
            special: /[!@#$%^&*]/.test(password)
        };

        // Update UI for each requirement
        updateRequirement('req-length', requirements.length);
        updateRequirement('req-case', requirements.case);
        updateRequirement('req-number', requirements.number);
        updateRequirement('req-special', requirements.special);

        // Calculate password strength
        const validCount = Object.values(requirements).filter(v => v).length;
        updatePasswordStrength(validCount);

        // Enable/disable submit button
        const allValid = Object.values(requirements).every(v => v);
        submitBtn.disabled = !allValid;
        submitBtn.style.opacity = allValid ? '1' : '0.5';
        submitBtn.style.cursor = allValid ? 'pointer' : 'not-allowed';

        return allValid;
    }

    function updateRequirement(id, isValid) {
        const element = document.getElementById(id);
        const icon = element.querySelector('i');

        if (isValid) {
            element.classList.remove('invalid');
            element.classList.add('valid');
            icon.classList.remove('bx-x-circle');
            icon.classList.add('bx-check-circle');
        } else {
            element.classList.remove('valid');
            element.classList.add('invalid');
            icon.classList.remove('bx-check-circle');
            icon.classList.add('bx-x-circle');
        }
    }

    function updatePasswordStrength(validCount) {
        const strengthBar = document.getElementById('passwordStrengthBar');

        strengthBar.classList.remove('weak', 'medium', 'strong');

        if (validCount <= 2) {
            strengthBar.classList.add('weak');
        } else if (validCount === 3) {
            strengthBar.classList.add('medium');
        } else if (validCount === 4) {
            strengthBar.classList.add('strong');
        }
    }

    // ✅ Updated Submit New Password with Validation
    async function submitNewPassword() {
        const newPassword = document.getElementById('newPassword').value;
        const confirmPassword = document.getElementById('confirmNewPassword').value;
        const email = document.getElementById('resetEmail').value;

        // Validate password requirements
        if (!validatePasswordRequirements()) {
            showResetError('Password does not meet all requirements.');
            return;
        }

        // Check password length
        if (newPassword.length < 6) {
            showResetError('Password must be at least 6 characters long.');
            return;
        }

        // Check uppercase
        if (!/[A-Z]/.test(newPassword)) {
            showResetError('Password must contain at least one uppercase letter.');
            return;
        }

        // Check lowercase
        if (!/[a-z]/.test(newPassword)) {
            showResetError('Password must contain at least one lowercase letter.');
            return;
        }

        // Check number
        if (!/\d/.test(newPassword)) {
            showResetError('Password must contain at least one number.');
            return;
        }

        // Check special character
        if (!/[!@#$%^&*]/.test(newPassword)) {
            showResetError('Password must contain at least one special character (!@#$%^&*).');
            return;
        }

        // Check password match
        if (newPassword !== confirmPassword) {
            showResetError('Passwords do not match. Please try again.');
            return;
        }

        try {
            const response = await fetch('${pageContext.request.contextPath}/ResetPasswordServlet', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'email=' + encodeURIComponent(email) + '&newPassword=' + encodeURIComponent(newPassword)
            });

            const text = await response.text();

            if (text.includes('Password reset successfully') || response.ok) {
                showResetSuccess('Password reset successfully! You can now log in with your new password.');

                // Close modal after 2 seconds
                setTimeout(() => {
                    closeResetPasswordModal();
                }, 2000);
            } else {
                showResetError('Failed to reset password. Please try again.');
            }
        } catch (error) {
            console.error('Error:', error);
            showResetError('An error occurred. Please try again.');
        }
    }

    // ✅ Updated Open Modal - Reset validation state
    function openResetPasswordModal() {
        const modal = document.getElementById('resetPasswordModal');
        if (!modal)
            return;

        modal.style.display = 'flex';

        // Reset all sections
        document.getElementById('emailSection').style.display = 'block';
        document.getElementById('otpSection').classList.remove('show');
        document.getElementById('newPasswordSection').classList.remove('show');
        document.getElementById('resetSuccessMessage').style.display = 'none';
        document.getElementById('resetErrorMessage').style.display = 'none';

        // Clear inputs
        document.querySelectorAll('.otp-input').forEach(input => input.value = '');
        document.getElementById('newPassword').value = '';
        document.getElementById('confirmNewPassword').value = '';

        // Reset password requirements
        ['req-length', 'req-case', 'req-number', 'req-special'].forEach(id => {
            const element = document.getElementById(id);
            element.classList.remove('valid', 'invalid');
            const icon = element.querySelector('i');
            icon.classList.remove('bx-check-circle');
            icon.classList.add('bx-x-circle');
        });

        // Reset strength bar
        const strengthBar = document.getElementById('passwordStrengthBar');
        strengthBar.classList.remove('weak', 'medium', 'strong');

        // Disable submit button
        const submitBtn = document.getElementById('submitPasswordBtn');
        submitBtn.disabled = true;
        submitBtn.style.opacity = '0.5';
        submitBtn.style.cursor = 'not-allowed';

        // Close user menu
        const dropdown = document.getElementById('userMenuDropdown');
        if (dropdown)
            dropdown.classList.remove('show');
    }

    function openPendingStatusModal() {
        const modal = document.getElementById('pendingStatusModal');
        modal.classList.add('show'); // ✅ Thêm class 'show' thay vì dùng style.display
    }

    function closePendingStatusModal() {
        const modal = document.getElementById('pendingStatusModal');
        modal.classList.remove('show'); // ✅ Xóa class 'show'
    }

    // Đóng modal khi nhấn ra ngoài nội dung modal
    window.onclick = function (event) {
        const modal = document.getElementById('pendingStatusModal');
        if (event.target === modal) {
            closePendingStatusModal();
        }
    };

    function showStatusError(status) {
        let message = '';
        if (status === 'Pending') {
            openPendingStatusModal(); // ✅ Gọi hàm mở modal
        } else if (status === 'Rejected') {
            message = 'Your account has been rejected. Check your mail to see detail.';
            showToast('Access Denied', message, 'error');
        } else {
            message = 'Your account status does not allow you to use this feature.';
            showToast('Access Denied', message, 'error');
        }
    }
</script>