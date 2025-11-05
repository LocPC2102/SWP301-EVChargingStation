<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>EV Charging Map - Dropdown Under Search</title>
        <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <style>
            :root {
                --bs-green: #198754; /* primary color requested */
                --panel-width: 360px; /* dropdown width (can change) */
                --panel-height: 66vh; /* dropdown height (2/3 viewport height) */
                --shadow: 0 6px 24px rgba(0,0,0,0.18);
                --info-width: 420px; /* width of right info panel */
            }

            * {
                margin:0;
                padding:0;
                box-sizing:border-box;
            }
            html,body {
                height:100%;
            }
            body {
                font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                background:#f6f7fb;
                overflow:hidden;
                transition: padding-right 0.2s ease;
            }

            /* Map */
            #map {
                position:fixed;
                inset:0;
                z-index:1;
            }

            /* Menu Button */
            .menu-btn {
                position:fixed;
                top:18px;
                left:65px;
                width:40px;
                height:40px;
                border-radius:8px;
                border:none;
                color: #fff;
                background:#000;
                box-shadow:var(--shadow);
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:20px;
                cursor:pointer;
                z-index:1005;
            }

            /* Back Button - Square with rounded corners, left of menu */
            .back-btn {
                position: fixed;
                top: 18px; /* Same as menu button */
                left: 15px; /* 30px (menu left) + 40px (menu width) + 8px (gap) */
                width: 40px;
                height: 40px;
                border-radius: 8px; /* Bo góc nhẹ */
                background: #fff;
                display: flex;
                align-items: center;
                justify-content: center;
                z-index: 1005; /* Same as menu button to avoid being under search */
                box-shadow: var(--shadow);
                border: none;
                cursor: pointer;
                font-size: 20px;
                color: #333;
                transition: all 0.2s ease;
            }
            .back-btn:hover {
                background: #f8f9fa;
                transform: scale(1.05);
            }
            .back-btn i {
                font-size: 22px; /* Icon size */
            }
            .back-btn:hover i {
                color: var(--bs-green); /* Icon đổi màu xanh khi hover */
            }
            .back-btn:active {
                transform: scale(0.95);
            }


            /* Top Search Bar */
            .top-search-bar {
                position:fixed;
                top:16px;
                left:116px;
                right:140px;
                z-index:1004;
                background:#fff;
                border-radius:10px;
                box-shadow:var(--shadow);
                display:flex;
                align-items:center;
                gap:8px;
                padding:10px 12px;
                max-width:400px;
            }
            .top-search-bar .search-icon {
                font-size:18px;
                color:#666;
            }
            .top-search-bar input {
                border:none;
                outline:none;
                font-size:15px;
                flex:1;
            }
            .top-search-bar .clear-icon {
                display:none;
                cursor:pointer;
                font-size:18px;
                color:#888;
            }

            /* Dropdown panel: anchored under search bar */
            .dropdown-panel {
                position:fixed;
                z-index:1003;
                left:18px; /* will be repositioned by JS to sit under search */
                width:var(--panel-width);
                height:var(--panel-height);
                background:#fff;
                border-radius:12px;
                box-shadow:var(--shadow);
                overflow:auto;
                transform-origin:top;
                transition:transform 0.33s cubic-bezier(.2,.9,.2,1), opacity 0.25s;
                opacity:0;
                pointer-events:none;
                transform:translateY(-6px) scaleY(0.98);
            }
            .dropdown-panel.show {
                opacity:1;
                pointer-events:auto;
                transform:translateY(0) scaleY(1);
            }

            .dropdown-header {
                display:flex;
                align-items:center;
                justify-content:space-between;
                padding:12px 14px;
                border-bottom:1px solid #f1f1f1;
            }
            .dropdown-title {
                font-weight:700;
                font-size:16px;
                display:flex;
                gap:8px;
                align-items:center;
            }
            .dropdown-close {
                border:none;
                background:none;
                font-size:20px;
                cursor:pointer;
                color:#333;
            }

            .dropdown-content {
                padding:12px 14px 20px;
            }
            .menu-item {
                padding:10px 0;
                border-bottom:1px solid #fafafa;
                display:flex;
                gap:12px;
                align-items:center;
            }
            .menu-item .menu-item-icon {
                font-size:18px;
            }

            .filter-row {
                margin:12px 0;
            }
            .filter-row label {
                display:block;
                font-weight:600;
                margin-bottom:6px;
                font-size:13px;
            }
            .filter-row input, .filter-row select {
                width:100%;
                padding:9px 10px;
                border:1px solid #e6e6e6;
                border-radius:8px;
                font-size:14px;
            }
            .price-inputs {
                display:flex;
                gap:10px;
            }
            .price-inputs input {
                width:50%;
            }

            .filter-buttons {
                display:flex;
                gap:10px;
                margin-top:8px;
            }
            .btn {
                padding:10px 12px;
                border-radius:8px;
                border:none;
                cursor:pointer;
                font-weight:700;
            }
            .btn-primary {
                background:var(--bs-green);
                color:#fff;
            }
            .btn-secondary {
                background:#f1f1f1;
                color:#333;
            }

            /* Info panel (right) with image at top */
            .info-panel {
                position:fixed;
                top:0;
                right:calc(-1 * var(--info-width));
                width:var(--info-width);
                height:100vh;
                background:#fff;
                box-shadow:-8px 0 30px rgba(0,0,0,0.14);
                z-index:1003;
                transition:right 0.33s;
                overflow:auto;
            }
            .info-panel.show {
                right:0;
            }
            .info-image {
                width:100%;
                height:210px;
                object-fit:cover;
                display:block;
            }
            .info-header {
                padding:14px 16px;
                border-bottom:1px solid #f5f5f5;
                display:flex;
                justify-content:space-between;
                align-items:center;
            }
            .info-content {
                padding:14px 16px;
            }
            .info-label {
                font-size:12px;
                color:#888;
                margin-bottom:6px;
                font-weight:700;
            }
            .info-value {
                font-size:14px;
                color:#222;
            }
            .directions-btn {
                width:100%;
                padding:12px;
                border-radius:10px;
                border:none;
                background:var(--bs-green);
                color:#fff;
                font-weight:800;
                margin-top:12px;
                cursor:pointer;
            }

            /* Booking buttons */
            .book-btn {
                background: var(--bs-green);
                color: #fff;
                border: none;
                padding: 8px 12px;
                border-radius: 6px;
                cursor: pointer;
                font-size: 12px;
                font-weight: 600;
                transition: all 0.2s;
            }
            .book-btn:hover {
                background: #146c43;
                transform: scale(1.02);
            }
            .book-btn.disabled {
                background: #e5e7eb; /* Màu xám nhạt */
                color: #9ca3af; /* Màu chữ xám */
                cursor: not-allowed; /* Con trỏ hiển thị không khả dụng */
                box-shadow: none; /* Loại bỏ hiệu ứng shadow */
            }

            .book-btn.disabled:hover {
                transform: none; /* Không có hiệu ứng hover */
                box-shadow: none;
            }
            .cancel-btn {
                background: #dc3545;
                color: #fff;
                border: none;
                padding: 12px 24px;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }
            .cancel-btn:hover {
                background: #bb2d3b;
                transform: translateY(-2px);
                box-shadow: 0 6px 16px rgba(220, 53, 69, 0.4);
            }

            /* ========== ✨ BOOKING HIGHLIGHT STYLES - NETBEANS COMPATIBLE ========== */

            /* Base connector box styling */
            .connector-box {
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            }

            /* Highlight class - will be added via JavaScript observer */
            .connector-box.booking-active {
                /* Gradient background with orange accent */
                background: linear-gradient(135deg, #fff5e6 0%, #ffe8cc 100%) !important;

                /* Strong border with pulse animation */
                border: 3px solid #fd7e14 !important;
                border-radius: 12px !important;

                /* Enhanced shadow with orange glow */
                box-shadow:
                    0 8px 24px rgba(253, 126, 20, 0.25),
                    0 0 0 4px rgba(253, 126, 20, 0.1),
                    inset 0 1px 0 rgba(255, 255, 255, 0.8) !important;

                /* Slight scale for emphasis */
                transform: scale(1.02);

                /* Position for badge */
                position: relative;

                /* Pulse animation */
                animation: bookingPulse 2s ease-in-out infinite;
            }

            /* Add a "BOOKING" indicator badge at top-right corner */
            .connector-box.booking-active::before {

                position: absolute;
                top: -8px;
                right: -8px;
                background: linear-gradient(135deg, #fd7e14, #ff922b);
                color: white;
                font-size: 10px;
                font-weight: 800;
                padding: 4px 10px;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(253, 126, 20, 0.4);
                letter-spacing: 0.5px;
                z-index: 10;
                animation: badgeBounce 2s ease-in-out infinite;
            }

            /* Pulse animation for booking box */
            @keyframes bookingPulse {
                0%, 100% {
                    box-shadow:
                        0 8px 24px rgba(253, 126, 20, 0.25),
                        0 0 0 4px rgba(253, 126, 20, 0.1),
                        inset 0 1px 0 rgba(255, 255, 255, 0.8);
                }
                50% {
                    box-shadow:
                        0 12px 32px rgba(253, 126, 20, 0.35),
                        0 0 0 6px rgba(253, 126, 20, 0.15),
                        inset 0 1px 0 rgba(255, 255, 255, 0.8);
                }
            }

            /* Badge bounce animation */
            @keyframes badgeBounce {
                0%, 100% {
                    transform: translateY(0) scale(1);
                }
                50% {
                    transform: translateY(-3px) scale(1.05);
                }
            }

            /* Enhance status badge when parent has booking-active class */
            .connector-box.booking-active .status-badge {
                font-weight: 800 !important;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                box-shadow: 0 4px 12px rgba(253, 126, 20, 0.3) !important;
                animation: statusPulse 1.5s ease-in-out infinite;
            }

            @keyframes statusPulse {
                0%, 100% {
                    transform: scale(1);
                }
                50% {
                    transform: scale(1.05);
                }
            }

            /* Enhance cancel button */
            .connector-box.booking-active .cancel-btn {
                animation: buttonGlow 2s ease-in-out infinite;
                box-shadow: 0 4px 16px rgba(220, 53, 69, 0.3);
            }

            @keyframes buttonGlow {
                0%, 100% {
                    box-shadow: 0 4px 16px rgba(220, 53, 69, 0.3);
                }
                50% {
                    box-shadow: 0 6px 20px rgba(220, 53, 69, 0.5);
                }
            }

            /* Add subtle shine effect */
            .connector-box.booking-active::after {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(
                    90deg,
                    transparent 0%,
                    rgba(255, 255, 255, 0.3) 50%,
                    transparent 100%
                    );
                animation: shine 3s ease-in-out infinite;
                border-radius: 12px;
                pointer-events: none;
            }

            @keyframes shine {
                0% {
                    left: -100%;
                }
                50%, 100% {
                    left: 100%;
                }
            }

            /* Hover effect for booking box */
            /*            .connector-box.booking-active:hover {
                            transform: scale(1.03);
                            box-shadow: 
                                0 12px 32px rgba(253, 126, 20, 0.35),
                                0 0 0 6px rgba(253, 126, 20, 0.15),
                                inset 0 1px 0 rgba(255, 255, 255, 0.8) !important;
                        }*/

            /* ========== END BOOKING HIGHLIGHT STYLES ========== */

            /* Booking modal */
            .booking-modal {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0,0,0,0.2);
                display: none;
                align-items: center;
                justify-content: center;
                z-index: 2000;
            }
            .booking-modal.show {
                display: flex;
            }
            .booking-modal-content {
                background: #fff;
                border-radius: 12px;
                padding: 24px;
                max-width: 400px;
                width: 90%;
                max-height: 80vh;
                overflow-y: auto;
            }
            .booking-modal h3 {
                margin: 0 0 16px 0;
                color: #333;
            }
            .booking-detail {
                margin: 8px 0;
                display: flex;
                justify-content: space-between;
            }
            .booking-detail-label {
                font-weight: 600;
                color: #666;
            }
            .booking-detail-value {
                color: #333;
            }
            .booking-fee {
                background: #f8f9fa;
                padding: 12px;
                border-radius: 8px;
                margin: 16px 0;
                text-align: center;
                font-weight: 700;
                color: var(--bs-green);
            }
            .booking-modal-buttons {
                display: flex;
                gap: 12px;
                margin-top: 20px;
            }
            .booking-modal-buttons button {
                flex: 1;
                padding: 12px;
                border: none;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
            }
            .confirm-booking-btn {
                background: linear-gradient(135deg, #10b981, #34d399);
                color: #fff;
                border: none;
                padding: 12px 24px;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .confirm-booking-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                transform: translateY(-2px);
                box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
            }

            .cancel-modal-btn {
                background: #6c757d;
                color: #fff;
                border: none;
                padding: 12px 24px;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .cancel-modal-btn:hover {
                background: #5a6268;
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(108, 117, 125, 0.3);
            }

            /* Leaflet zoom control placement: fixed bottom-right; when info panel open shift left to sit next to panel */
            .leaflet-control-zoom {
                position:fixed !important;
                bottom:20px !important;
                right:20px !important;
                left:auto !important;
                z-index:1006 !important;
                box-shadow:var(--shadow);
            }
            body.info-open .leaflet-control-zoom {
                right: calc(var(--info-width) + 28px) !important;
            }

            /* locate */
            .locate-btn {
                position:fixed;
                bottom:110px;
                right:25px;
                width:44px;
                height:44px;
                border-radius:50%;
                background:#fff;
                display:flex;
                align-items:center;
                justify-content:center;
                z-index:1004;
                box-shadow:var(--shadow);
                border:none;
                cursor:pointer;
            }
            body.info-open .locate-btn {
                right: calc(var(--info-width) + 28px);
            }

            /* Profile button */
            .profile-btn {
                position:fixed;
                bottom:148px;
                right:20px;
                width:44px;
                height:44px;
                border-radius:50%;
                background:#198754;
                color:#fff;
                display:flex;
                align-items:center;
                justify-content:center;
                z-index:1004;
                box-shadow:var(--shadow);
                border:none;
                cursor:pointer;
                text-decoration:none;
                font-size:18px;
            }
            body.info-open .profile-btn {
                right: calc(var(--info-width) + 28px);
            }

            /* Responsive */
            @media (max-width:900px) {
                .top-search-bar {
                    right:110px;
                    left:72px;
                }
                .dropdown-panel {
                    width:320px;
                }
                .info-panel {
                    width:360px;
                    --info-width:360px;
                }
            }
            @media (max-width:600px) {
                .top-search-bar {
                    left:64px;
                    right:90px;
                    padding:8px 10px;
                }
                .dropdown-panel {
                    left:10px;
                    right:10px;
                    width:auto;
                    border-radius:10px;
                }
                .info-panel {
                    width:100%;
                    right:-100%;
                    --info-width:100%;
                }
                .leaflet-control-zoom {
                    right:20px !important;
                }
                .locate-btn {
                    right:20px !important;
                }
                .profile-btn {
                    right:20px !important;
                }
            }

            @media (max-width: 768px) {
                .menu-btn {
                    width: 40px;
                    height: 40px;
                    top: 15px;
                    left: 15px;
                }

                .back-btn {
                    width: 40px;
                    height: 40px;
                    top: 15px;
                    left: 63px; /* 15px + 40px + 8px */
                    font-size: 16px;
                }
            }

            @media (max-width: 480px) {
                .menu-btn {
                    width: 36px;
                    height: 36px;
                    top: 12px;
                    left: 12px;
                }

                .back-btn {
                    width: 36px;
                    height: 36px;
                    top: 12px;
                    left: 56px; /* 12px + 36px + 8px */
                    font-size: 14px;
                }
            }
            /* Booking limit indicator - Now as a clickable button */
            .booking-limit-indicator {
                position: fixed;
                top: 16px;
                left: 530px;
                background: #198754;
                color: #fff;
                padding: 10px 16px;
                border-radius: 10px;
                box-shadow: 0 6px 24px rgba(0,0,0,0.18);
                z-index: 1004;
                font-weight: 600;
                font-size: 14px;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: all 0.3s ease;
                border: none; /* Remove default button border */
                cursor: pointer; /* Show it's clickable */
            }

            .booking-limit-indicator:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 28px rgba(0,0,0,0.22);
                background: #146c43;
            }

            .booking-limit-indicator:active {
                transform: translateY(0);
                box-shadow: 0 4px 16px rgba(0,0,0,0.15);
            }

            .booking-limit-indicator.low {
                background: #fd7e14;
            }

            .booking-limit-indicator.low:hover {
                background: #e36e0f;
            }

            .booking-limit-indicator.zero {
                background: #dc3545;
                animation: pulseBooking 2s infinite;
            }

            .booking-limit-indicator.zero:hover {
                background: #bb2d3b;
            }

            .booking-limit-badge {
                background: rgba(255,255,255,0.25);
                padding: 4px 10px;
                border-radius: 20px;
                font-size: 13px;
                font-weight: 700;
                border: 1px solid rgba(255,255,255,0.3);
            }

            /* Add arrow icon to indicate it's clickable */
            .booking-limit-indicator::after {
                content: '→';
                font-size: 16px;
                margin-left: 4px;
                opacity: 0.8;
                transition: transform 0.2s ease;
            }

            .booking-limit-indicator:hover::after {
                transform: translateX(3px);
                opacity: 1;
            }

            @keyframes pulseBooking {
                0%, 100% {
                    box-shadow: 0 6px 24px rgba(0,0,0,0.18);
                }
                50% {
                    box-shadow: 0 8px 32px rgba(220, 53, 69, 0.4);
                }
            }

            /* Responsive adjustments */
            @media (max-width: 900px) {
                .booking-limit-indicator {
                    left: 400px;
                    padding: 8px 14px;
                    font-size: 13px;
                }

                .booking-limit-badge {
                    padding: 3px 8px;
                    font-size: 12px;
                }

                .booking-limit-indicator::after {
                    font-size: 14px;
                }
            }

            @media (max-width: 768px) {
                .booking-limit-indicator {
                    top: 64px;
                    left: 15px;
                    right: auto;
                    padding: 8px 12px;
                    font-size: 12px;
                }

                .booking-limit-badge {
                    padding: 2px 8px;
                    font-size: 11px;
                }
            }

            @media (max-width: 600px) {
                .booking-limit-indicator {
                    top: 64px;
                    left: 10px;
                    right: auto;
                    padding: 6px 10px;
                    font-size: 11px;
                    gap: 6px;
                }

                .booking-limit-indicator span:first-child {
                    display: none;
                }

                .booking-limit-badge {
                    padding: 3px 10px;
                    font-size: 12px;
                }

                .booking-limit-indicator::after {
                    font-size: 12px;
                }
            }

            @media (max-width: 480px) {
                .booking-limit-indicator {
                    top: 60px;
                    left: 8px;
                }
            }
            .toast-container {
                position: fixed;
                bottom: 24px;
                left: 24px;
                z-index: 99999; /* Đảm bảo toast luôn nằm trên modal */
                display: flex;
                flex-direction: column;
                gap: 12px;
                pointer-events: none;
            }

            .toast {
                pointer-events: auto;
                background: rgba(255, 255, 255, 0.9); /* Giữ màu trắng rõ ràng hơn */
                backdrop-filter: blur(10px); /* Làm mờ nền phía sau */
                border-radius: 12px;
                padding: 16px 20px;
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
                display: flex;
                align-items: center;
                gap: 12px;
                min-width: 320px;
                max-width: 400px;
                animation: slideIn 0.3s ease-out;
                border-left: 4px solid #10b981;
                z-index: 99999; /* Đảm bảo toast luôn nằm trên modal */
            }

            .toast.toast-error {
                border-left-color: #ef4444;
            }

            .toast.toast-hiding {
                animation: slideOut 0.3s ease-in forwards;
            }

            @keyframes slideIn {
                from {
                    transform: translateX(400px);
                    opacity: 0;
                }
                to {
                    transform: translateX(0);
                    opacity: 1;
                }
            }

            @keyframes slideOut {
                from {
                    transform: translateX(0);
                    opacity: 1;
                }
                to {
                    transform: translateX(400px);
                    opacity: 0;
                }
            }

            .toast-icon {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
            }

            .toast-icon.error {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
            }

            .toast-icon svg {
                width: 20px;
                height: 20px;
                color: #059669;
            }

            .toast-icon.error svg {
                color: #dc2626;
            }

            .toast-content {
                flex: 1;
            }

            .toast-title {
                font-size: 15px;
                font-weight: 600;
                color: #1f2937;
                margin: 0 0 4px 0;
            }

            .toast-message {
                font-size: 13px;
                color: black;
                margin: 0;
            }

            .toast-close {
                width: 28px;
                height: 28px;
                border: none;
                background: #f3f4f6;
                border-radius: 6px;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.2s ease;
                flex-shrink: 0;
            }

            .toast-close:hover {
                background: #e5e7eb;
            }

            .toast-close svg {
                width: 16px;
                height: 16px;
                color: #6b7280;
            }

            .toast-progress {
                position: absolute;
                bottom: 0;
                left: 0;
                height: 3px;
                background: #10b981;
                border-radius: 0 0 12px 12px;
                animation: progress 8s linear forwards;
            }

            .toast-progress.error {
                background: #ef4444;
            }

            @keyframes progress {
                from {
                    width: 100%;
                }
                to {
                    width: 0%;
                }
            }
            .booking-warning {
                background: #fff3cd;
                border-left: 4px solid #ffc107;
                padding: 12px;
                border-radius: 8px;
                margin-top: 12px;
                font-size: 13px;
                color: #856404;
            }

            .booking-warning strong {
                display: block;
                margin-bottom: 8px;
                font-size: 14px;
            }

            .booking-warning ul {
                margin: 8px 0 0 0;
                padding-left: 20px;
            }

            .booking-warning li {
                margin: 4px 0;
            }
            /* ===== CONFIRMATION MODAL (Giống booking-history.jsp) ===== */
            .confirm-modal {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.5);
                z-index: 9999;
                align-items: center;
                justify-content: center;
            }

            .confirm-modal.show {
                display: flex;
            }

            .confirm-modal-content {
                background: white;
                border-radius: 16px;
                padding: 32px;
                max-width: 480px;
                width: 90%;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
                animation: modalSlideIn 0.3s ease-out;
            }

            @keyframes modalSlideIn {
                from {
                    opacity: 0;
                    transform: translateY(-50px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .confirm-modal-header {
                display: flex;
                align-items: center;
                gap: 12px;
                margin-bottom: 20px;
            }

            .confirm-modal-icon {
                width: 48px;
                height: 48px;
                border-radius: 50%;
                background: #fee2e2;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 24px;
            }

            .confirm-modal-title {
                font-size: 20px;
                font-weight: 700;
                color: #111827;
                margin: 0;
            }

            .confirm-modal-body {
                margin-bottom: 24px;
                color: #6b7280;
                line-height: 1.6;
            }

            .confirm-modal-warning {
                background: #fff3cd;
                border: 1px solid #ffc107;
                border-radius: 10px;
                padding: 12px 16px;
                margin-top: 16px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-size: 14px;
                color: #856404;
                font-weight: 500;
            }

            .confirm-modal-fee {
                color: #dc2626;
                font-weight: 700;
                font-size: 18px;
            }

            .confirm-modal-buttons {
                display: flex;
                gap: 12px;
                margin-top: 24px;
            }

            .confirm-modal-btn {
                flex: 1;
                padding: 12px 24px;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.2s;
            }

            .confirm-btn-cancel {
                background: #dc2626;
                color: white;
            }

            .confirm-btn-cancel:hover {
                background: #b91c1c;
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(220, 38, 38, 0.3);
            }

            .confirm-btn-back {
                background: #f3f4f6;
                color: #374151;
            }

            .confirm-btn-back:hover {
                background: #e5e7eb;
            }
            /* ===== WALLET BALANCE INDICATOR ===== */
            .wallet-balance-map {
                position: fixed;
                top: 16px;
                left: 800px; /* Cách booking limit indicator một khoảng */
                background: linear-gradient(135deg, #10b981, #34d399);
                color: #fff;
                padding: 10px 16px;
                border-radius: 10px;
                box-shadow: 0 6px 24px rgba(0,0,0,0.18);
                z-index: 1004;
                font-weight: 600;
                font-size: 14px;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: all 0.3s ease;
                border: none;
                cursor: pointer;
            }

            .wallet-balance-map:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 28px rgba(16, 185, 129, 0.3);
                background: linear-gradient(135deg, #059669, #10b981);
            }

            .wallet-balance-map:active {
                transform: translateY(0);
                box-shadow: 0 4px 16px rgba(16, 185, 129, 0.2);
            }

            .wallet-balance-map i {
                font-size: 20px;
            }

            .wallet-balance-amount {
                background: rgba(255,255,255,0.25);
                padding: 4px 10px;
                border-radius: 20px;
                font-size: 13px;
                font-weight: 700;
                border: 1px solid rgba(255,255,255,0.3);
            }

            /* Disabled state */
            .wallet-balance-map.disabled {
                background: #6c757d;
                cursor: not-allowed;
                opacity: 0.7;
            }

            .wallet-balance-map.disabled:hover {
                transform: none;
                box-shadow: 0 6px 24px rgba(0,0,0,0.18);
            }

            /* Arrow icon */
            .wallet-balance-map::after {
                content: '→';
                font-size: 16px;
                margin-left: 4px;
                opacity: 0.8;
                transition: transform 0.2s ease;
            }

            .wallet-balance-map:hover::after {
                transform: translateX(3px);
                opacity: 1;
            }

            .wallet-balance-map.disabled::after {
                display: none;
            }

            /* Responsive */
            @media (max-width: 900px) {
                .wallet-balance-map {
                    left: 550px;
                    padding: 8px 14px;
                    font-size: 13px;
                }

                .wallet-balance-amount {
                    padding: 3px 8px;
                    font-size: 12px;
                }
            }

            @media (max-width: 768px) {
                .wallet-balance-map {
                    top: 64px;
                    left: auto;
                    right: 15px; /* Đặt ở góc phải trên mobile */
                    padding: 8px 12px;
                    font-size: 12px;
                }

                .wallet-balance-map i {
                    font-size: 18px;
                }

                .wallet-balance-amount {
                    padding: 2px 8px;
                    font-size: 11px;
                }

                .wallet-balance-map::after {
                    font-size: 14px;
                }
            }

            @media (max-width: 600px) {
                .wallet-balance-map {
                    top: 108px; /* Dưới booking limit */
                    left: 10px;
                    right: auto;
                    padding: 6px 10px;
                    font-size: 11px;
                    gap: 6px;
                }

                .wallet-balance-map i {
                    font-size: 16px;
                }

                .wallet-balance-amount {
                    padding: 3px 10px;
                    font-size: 12px;
                }

                .wallet-balance-map::after {
                    font-size: 12px;
                }
            }

            @media (max-width: 480px) {
                .wallet-balance-map {
                    top: 104px;
                    left: 8px;
                }
            }
            /* Profile Button Top - Dưới Back Button */
            .profile-btn-top {
                position: fixed;
                top: 68px; /* 18px (back top) + 40px (back height) + 10px (gap) */
                left: 15px;
                width: 40px;
                height: 40px;
                border-radius: 8px;
                background: linear-gradient(135deg, #198754, #146c43);
                color: #fff;
                display: flex;
                align-items: center;
                justify-content: center;
                z-index: 1005;
                box-shadow: var(--shadow);
                border: none;
                cursor: pointer;
                font-size: 20px;
                transition: all 0.2s ease;
            }

            .profile-btn-top:hover {
                background: linear-gradient(135deg, #146c43, #0f5132);
                transform: scale(1.05);
            }

            .profile-btn-top:active {
                transform: scale(0.95);
            }

            .profile-btn-top i {
                font-size: 22px;
            }

            /* Responsive */
            @media (max-width: 768px) {
                .profile-btn-top {
                    width: 40px;
                    height: 40px;
                    top: 65px; /* 15px + 40px + 10px */
                    left: 15px;
                    font-size: 18px;
                }

                .profile-btn-top i {
                    font-size: 20px;
                }
            }

            @media (max-width: 480px) {
                .profile-btn-top {
                    width: 36px;
                    height: 36px;
                    top: 60px; /* 12px + 36px + 12px */
                    left: 12px;
                    font-size: 16px;
                }

                .profile-btn-top i {
                    font-size: 18px;
                }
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
    </head>
    <body>
        <div id="toastContainer" class="toast-container"></div>
        <fmt:setLocale value="vi_VN" />
        <!-- Back Button - ALWAYS go to home -->
        <button id="backBtn" class="back-btn" onclick="goToHome()" title="Back to Home">
            <i class='bx bx-home'></i>
        </button>



        <!-- Profile Button - Only show when logged in -->
        <c:if test="${not empty sessionScope.user}">
            <button id="profileBtn" class="profile-btn-top" onclick="goToProfile()" title="Dashboard">
                <i class='bx bx-grid-alt'></i>
            </button>
        </c:if>
        <!-- Menu button -->
        <button id="menuBtn" class="menu-btn" aria-expanded="false" aria-controls="dropdownPanel">☰</button>

        <!-- Top Search Bar -->
        <div class="top-search-bar" id="topSearchBar">
            <span class="search-icon">🔍</span>
            <input id="topSearch" type="text" placeholder="Search for a location">
            <span id="clearSearch" class="clear-icon">✕</span>
        </div>

        <!-- Dropdown panel (anchored under search) -->
        <div id="dropdownPanel" class="dropdown-panel" role="dialog" aria-hidden="true">
            <div class="dropdown-header">
                <div class="dropdown-title">🗺️ Map & Filters</div>
                <button id="dropdownClose" class="dropdown-close" aria-label="Close">✕</button>
            </div>
            <div class="dropdown-content">
                <div class="menu-item">
                    <div style="flex:1;">
                        <div style="font-weight:800;">Filters</div>
                        <div style="color:#666; font-size:13px;">Refine stations on the map</div>
                    </div>
                </div>

                <div class="filter-row">
                    <label>Station Name / Address</label>
                    <input id="searchText" type="text" placeholder="Search stations...">
                </div>

                <div class="filter-row">
                    <label>Connector Type</label>
                    <select id="connectorType">
                        <option value="all">All Types</option>
                        <option value="CCS2">CCS2</option>
                        <option value="CCS1">CCS1</option>
                        <option value="CHAdeMO">CHAdeMO</option>
                        <option value="Type2">AC Type 2</option>
                    </select>
                </div>

                <div class="filter-row">
                    <label>Availability Status</label>
                    <select id="statusFilter">
                        <option value="all">All Status</option>
                        <option value="available">Available</option>
                        <option value="charging">Currently Charging</option>
                        <option value="outoforder">Out of Order</option>
                    </select>
                </div>

                <div class="filter-row">
                    <label>Charging Speed</label>
                    <select id="chargingSpeed">
                        <option value="all">All Speeds</option>
                        <option value="slow">Slow (≤11kW)</option>
                        <option value="medium">Medium (12-49kW)</option>
                        <option value="fast">Fast (50-99kW)</option>
                        <option value="ultrafast">Ultra Fast (≥100kW)</option>
                    </select>
                </div>

                <div class="filter-row">
                    <label>Price Range (VND/kWh)</label>
                    <div class="price-inputs">
                        <input id="minPrice" type="number" placeholder="Min" min="0">
                        <input id="maxPrice" type="number" placeholder="Max" min="0">
                    </div>
                </div>

                <div class="filter-buttons">
                    <button id="applyFiltersBtn" class="btn btn-primary">Apply</button>
                    <button id="clearFiltersBtn" class="btn btn-secondary">Clear</button>
                </div>
            </div>
        </div>

        <!-- Booking Limit Indicator -->
        <c:if test="${not empty sessionScope.user}">
            <button id="bookingLimitIndicator" class="booking-limit-indicator" onclick="goToBookingHistory()" title="Click to view booking history">
                <i class='bx  bx-calendar-check'  ></i> 
                <span>Today's Bookings:</span>
                <span class="booking-limit-badge" id="bookingLimitBadge">-/-</span>
            </button>
        </c:if>
        <!-- Wallet Balance - Only show when logged in AND active -->
        <c:if test="${not empty sessionScope.user}">
            <c:choose>
                <c:when test="${sessionScope.user.status == 'Active'}">
                    <button id="walletBalanceIndicator" class="wallet-balance-map" onclick="openTopupModal()" title="Click to top up wallet">
                        <i class='bx bx-wallet'></i>
                        <span class="wallet-balance-amount" id="walletBalanceAmount">
                            <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                        </span>
                    </button>
                </c:when>
                <c:otherwise>
                    <button id="walletBalanceIndicator" class="wallet-balance-map disabled" onclick="showStatusError()" title="Your account is not active">
                        <i class='bx bx-wallet'></i>
                        <span class="wallet-balance-amount" id="walletBalanceAmount">
                            <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                        </span>
                    </button>
                </c:otherwise>
            </c:choose>
        </c:if>
        <!-- Map container -->
        <div id="map"></div>

        <!-- Info panel: image on top + details below -->
        <div id="infoPanel" class="info-panel" aria-hidden="true">
            <!--            <img id="stationImage" class="info-image" src="https://parse2.chargehub.com/parse/files/wN79nzHSfAnEsjgSooUeYpN3zEVAplLnq7I0yjmz/91028ea586a1004a3e901f54fb1f1724_Image.jpg" alt="Station image" />-->
            <div class="info-header">
                <div style="font-weight:800;">Station Info</div>
                <button id="closeInfo" class="dropdown-close">×</button>
            </div>
            <div id="infoContent" class="info-content">
                <p style="color:#999;text-align:center;padding:28px 10px;">Click on a station marker to view details</p>
            </div>
        </div>

        <!-- Locate -->
        <button id="locateBtn" class="locate-btn">⊙</button>

        <!-- Booking Confirmation Modal -->
        <div id="bookingModal" class="booking-modal">
            <div class="booking-modal-content">
                <h3> Confirm Booking</h3>
                <div id="bookingDetails">
                    <!-- Booking details will be populated here -->
                </div>
                <div class="booking-fee">
                    Booking Fee: 5.000 VND
                </div>
                <div class="booking-modal-buttons">
                    <button class="confirm-booking-btn" onclick="confirmBooking()">Confirm Booking</button>
                    <button class="cancel-modal-btn" onclick="closeBookingModal()">Cancel</button>
                </div>
            </div>
        </div>
        <div id="confirmCancelModal" class="confirm-modal">
            <div class="confirm-modal-content">
                <div class="confirm-modal-header">
                    <div class="confirm-modal-icon">⚠️</div>
                    <h3 class="confirm-modal-title">Cancel Booking?</h3>
                </div>
                <div class="confirm-modal-body">
                    <p>Are you sure you want to cancel this booking?</p>
                    <div class="confirm-modal-warning">
                        <svg width="20" height="20" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z"/>
                        </svg>
                        <span>Your booking fee of <span class="confirm-modal-fee" id="modalCancelBookingFee">0 VND</span> will be lost.</span>
                    </div>
                </div>
                <div class="confirm-modal-buttons">
                    <button class="confirm-modal-btn confirm-btn-back" onclick="closeConfirmCancelModal()">
                        Keep Booking
                    </button>
                    <button class="confirm-modal-btn confirm-btn-cancel" onclick="confirmCancellation()">
                        Yes, Cancel Booking
                    </button>
                </div>
            </div>
        </div>
        <!-- ✅ Wallet Topup Modal (NEW) -->
        <div id="topupModal" class="booking-modal">
            <div class="booking-modal-content" style="max-width: 500px;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h3>Add Funds to Wallet</h3>
                    <button class="cancel-modal-btn" onclick="closeTopupModal()" style="width: auto; padding: 8px 16px;">×</button>
                </div>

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
                               style="width: 100%; padding: 12px 16px; border: 2px solid #e5e7eb; border-radius: 8px; font-size: 14px; outline: none; box-sizing: border-box;">
                        <small style="display: block; margin-top: 4px; color: #6b7280; font-size: 12px;">
                            Minimum amount: 10,000 VND
                        </small>
                    </div>

                    <div style="margin-bottom: 24px;">
                        <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                            Quick Select
                        </label>
                        <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px;">
                            <button type="button" class="book-btn" onclick="setAmount(50000)" style="background: #f3f4f6; color: #374151;">50.000 VND</button>
                            <button type="button" class="book-btn" onclick="setAmount(100000)" style="background: #f3f4f6; color: #374151;">100.000 VND</button>
                            <button type="button" class="book-btn" onclick="setAmount(200000)" style="background: #f3f4f6; color: #374151;">200.000 VND</button>
                            <button type="button" class="book-btn" onclick="setAmount(500000)" style="background: #f3f4f6; color: #374151;">500.000 VND</button>
                            <button type="button" class="book-btn" onclick="setAmount(1000000)" style="background: #f3f4f6; color: #374151;">1.000.000 VND</button>
                            <button type="button" class="book-btn" onclick="setAmount(2000000)" style="background: #f3f4f6; color: #374151;">2.000.000 VND</button>
                        </div>
                    </div>

                    <div style="border-top: 1px solid #e5e7eb; padding-top: 20px; margin-top: 20px;">
                        <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 16px;">
                            <img src="https://sandbox.vnpayment.vn/paymentv2/Images/brands/logo.svg" alt="VNPay" style="height: 24px;">
                            <span style="font-size: 12px; color: #6b7280;">Payment via VNPay</span>
                        </div>

                        <div style="display: flex; gap: 12px;">
                            <button type="button" class="cancel-modal-btn" onclick="closeTopupModal()" style="flex: 1;">Cancel</button>
                            <button type="submit" class="confirm-booking-btn" style="flex: 1;">
                                <i class='bx bx-credit-card' style="margin-right: 4px;"></i>
                                Top Up
                            </button>
                        </div>
                    </div>
                </form>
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
        <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
        <script>
                        let map, markers = [], userMarker = null;
                        let currentBookingData = null; // Store current booking data for confirmation
                        let userBookingLimit = {remaining: 2, limit: 2, used: 0}; // ✅ Track booking limit
                        // ✅ Function to clear coordinates from URL
                        function clearCoordinatesFromURL() {
                            const newUrl = window.location.origin + window.location.pathname;
                            window.history.replaceState(null, '', newUrl);
                        }

                        // ✅ Function to remove temp markers
                        function removeTempMarkers() {
                            map.eachLayer(function (layer) {
                                if (layer instanceof L.CircleMarker && layer.options.fillColor === '#fd7e14') {
                                    map.removeLayer(layer);
                                }
                            });
                        }
                        let currentCancelData = {
                            bookingId: null,
                            connectorId: null,
                            bookingFee: 0
                        };
                        function initMap() {
                            // disable default zoomControl and add at bottomright so we can style/move it
                            map = L.map('map', {zoomControl: false}).setView([10.8231, 106.6297], 11);
                            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {attribution: '© OpenStreetMap contributors'}).addTo(map);
                            L.control.zoom({position: 'bottomright'}).addTo(map);
                            loadStations();
                            loadUserBookingLimit(); // ✅ Load booking limit on init
                            // clicking on map closes info panel
                            map.on('click', function (e) {
                                const clickedMarker = e.originalEvent.target.closest('.leaflet-marker-icon');

                                if (!clickedMarker) {
                                    // Click on empty map area
                                    hideInfoPanel();

                                    const lat = e.latlng.lat.toFixed(6);
                                    const lng = e.latlng.lng.toFixed(6);

                                    // Update URL with replaceState instead of pushState
                                    const newUrl = window.location.origin + window.location.pathname +
                                            '?lat=' + lat + '&lng=' + lng;
                                    window.history.replaceState({lat: lat, lng: lng}, '', newUrl);

                                    // Remove old temp markers
                                    removeTempMarkers();

                                    //                                    // Add new temp marker
                                    //                                    const tempMarker = L.circleMarker([lat, lng], {
                                    //                                        radius: 8,
                                    //                                        fillColor: '#fd7e14',
                                    //                                        color: '#fff',
                                    //                                        weight: 2,
                                    //                                        fillOpacity: 0.8
                                    //                                    }).addTo(map);
                                    //
                                    //                                    tempMarker.bindPopup('📍 Selected Location<br>Lat: ' + lat + '<br>Lng: ' + lng).openPopup();

                                    console.log('[MAP CLICK] Coordinates:', lat, lng);
                                }
                            });
                        }

                        function loadStations(searchParams = '') {
                            clearMarkers();
                            console.log('[DEBUG] Loading stations with params:', searchParams);
                            fetch('StationController' + searchParams)
                                    .then(r => {
                                        if (!r.ok)
                                            throw new Error('Network response was not ok');
                                        return r.text(); // ✅ Get text first to inspect
                                    })
                                    .then(text => {
                                        console.log('[DEBUG] Raw JSON response (first 500 chars):', text.substring(0, 500));
                                        // ✅ Check if bookingFee exists in response
                                        if (text.includes('"bookingFee"')) {
                                            console.log('[SUCCESS] ✅ bookingFee field found in JSON response');
                                        } else {
                                            console.error('[ERROR] ❌ bookingFee field NOT found in JSON response');
                                        }

                                        const data = JSON.parse(text);
                                        console.log('[DEBUG] Parsed stations count:', data.length);
                                        // ✅ Ensure bookingFee is present in each station
                                        data.forEach((s, i) => {
                                            if (s.bookingFee === undefined || s.bookingFee === null) {
                                                console.warn(`[WARN] Station ${i} (${s.name}) missing bookingFee, setting default 0`);
                                                s.bookingFee = 0;
                                            } else {
                                                console.log(`[DEBUG] Station ${i}: ${s.name}, bookingFee: ${s.bookingFee}`);
                                            }

                                            const lat = s.latitude || s.Latitude;
                                            const lng = s.longitude || s.Longitude;
                                            if (lat && lng && !isNaN(lat) && !isNaN(lng)) {
                                                addMarker(s, i);
                                            }
                                        });
                                    })
                                    .catch(err => {
                                        console.error('[ERROR] Failed to load stations:', err);
                                    });
                        }

                        function clearMarkers() {
                            markers.forEach(m => map.removeLayer(m));
                            markers = [];
                        }

                        // ========== FIX addMarker() - Preserve bookingFee in stationData ==========
                        function addMarker(station, index) {
                            // ✅ Ensure bookingFee is included in stationData
                            const stationData = {
                                stationId: station.stationId || station.StationId || '',
                                name: station.name || station.Name || ('Station ' + (index + 1)),
                                address: station.address || station.Address || 'N/A',
                                status: station.status || 'Unknown',
                                serviceHours: station.serviceHours || '24/7',
                                latitude: station.latitude || station.Latitude,
                                longitude: station.longitude || station.Longitude,
                                connectorSummary: station.connectorSummary || '0/0',
                                connectors: station.connectors || [],
                                image: station.imageUrl || station.image || '',
                                bookingFee: parseFloat(station.bookingFee) || 0 // ✅ ENSURE bookingFee is included
                            };
                            let marker;
                            try {
                                const customIcon = L.icon({iconUrl: 'images/iconevmap.png', iconSize: [32, 32], iconAnchor: [16, 32]});
                                marker = L.marker([stationData.latitude, stationData.longitude], {icon: customIcon});
                            } catch (e) {
                                marker = L.marker([stationData.latitude, stationData.longitude]);
                            }
                            marker.stationData = stationData;
                            marker.on('click', function () {
                                showStationInfo(this.stationData);
                            });
                            marker.addTo(map);
                            markers.push(marker);
                        }

                        /**
                         * ✅ Show station info with data attributes for easy updates
                         */
                        function showStationInfo(station) {
                            // set image (if available) - otherwise keep placeholder
                            //                            const img = document.getElementById('stationImage');
                            //                            if (station.image)
                            //                                img.src = station.image;
                            //                            else
                            //                                img.src = 'https://parse2.chargehub.com/parse/files/wN79nzHSfAnEsjgSooUeYpN3zEVAplLnq7I0yjmz/91028ea586a1004a3e901f54fb1f1724_Image.jpg';

                            const summaryParts = (station.connectorSummary || '0/0').split('/');
                            const chargingCount = summaryParts[0] || '0';
                            const totalCount = summaryParts[1] || '0';
                            // ✅ CHECK: Nếu station status là "Inactive" hoặc "Maintenance", ẩn connectors
                            const isStationInactive = station.status === 'Inactive' || station.status === 'Maintenance';

                            let connectorsHtml = '';
                            if (isStationInactive) {
                                // ✅ Hiển thị thông báo thay vì danh sách connectors
                                connectorsHtml = '<div style="background:#fee2e2;padding:16px;border-radius:8px;text-align:center;border-left:4px solid #dc3545;">' +
                                        '<div style="font-size:18px;margin-bottom:8px;">⚠️</div>' +
                                        '<div style="font-size:14px;color:#991b1b;font-weight:600;">Station Unavailable</div>' +
                                        '<div style="font-size:13px;color:#7f1d1d;margin-top:4px;">This station is currently ' + station.status.toLowerCase() + '.</div>' +
                                        '</div>';
                            } else if (station.connectors && station.connectors.length > 0) {
                                // ✅ LẤY BOOKING FEE - DÙNG BRACKET NOTATION
                                let stationBookingFee = station["bookingFee"] || station.bookingFee || 0;
                                stationBookingFee = parseFloat(stationBookingFee);
                                console.log('[DEBUG] Extracted bookingFee:', stationBookingFee);
                                station.connectors.forEach(conn => {
                                    const power = conn.maxPowerKW ? (' (' + conn.maxPowerKW + 'kW)') : '';
                                    const price = conn.basePricePerKWH ? (conn.basePricePerKWH + ' VND/kWh') : 'N/A';
                                    const poleName = conn.poleName ? ('-' + conn.poleName) : ' N/A ';
                                    let timeInfo = '';
                                    const now = new Date();
                                    if (conn.status === 'Charging' && conn.startTime) {
                                        // Charging: Hiển thị thời gian đã sạc
                                        const startTime = new Date(conn.startTime);
                                        const chargingMinutes = Math.floor((now - startTime) / (1000 * 60));
                                        const hours = Math.floor(chargingMinutes / 60);
                                        const minutes = chargingMinutes % 60;
                                        if (hours > 0) {
                                            timeInfo = '<div style="color:#dc3545;font-size:12px;margin-top:4px;"> Charging for: ' + hours + 'h ' + minutes + 'm</div>';
                                        } else {
                                            timeInfo = '<div style="color:#dc3545;font-size:12px;margin-top:4px;"> Charging for: ' + minutes + ' minutes</div>';
                                        }
                                    } else if (conn.status === 'Booking' && conn.bookingStartTime && conn.bookingEndTime) {
                                        // Booking: Hiển thị thời gian booking
                                        const startTime = new Date(conn.bookingStartTime);
                                        const endTime = new Date(conn.bookingEndTime);
                                        const formatTime = (date) => {
                                            return date.toLocaleTimeString('en-US', {
                                                hour: '2-digit',
                                                minute: '2-digit',
                                                hour12: false
                                            });
                                        };
                                        // Tính thời gian còn lại
                                        const remainingMinutes = Math.floor((endTime - now) / (1000 * 60));
                                        timeInfo = '<div style="color:#fd7e14;font-size:12px;margin-top:4px;"> Reserved: ' + formatTime(startTime) + ' - ' + formatTime(endTime);
                                        if (remainingMinutes > 0) {
                                            timeInfo += ' (' + remainingMinutes + ' min left)';
                                        } else {
                                            timeInfo += ' (Expired)';
                                        }

                                        timeInfo += '</div>';
                                    }

                                    // Determine button based on connector status and user session
                                    let actionButton = '';
                                    const isAvailable = conn.status === 'Available';
                                    const isBooked = conn.status === 'Booking';
                                    const isUserActive = '${sessionScope.user.status}' === 'Active';
                                    if (isAvailable) {
                                        if (isUserActive) {

                                            // ✅ ESCAPE STRING PROPERLY
                                            const stationNameEscaped = (station.name || '').replace(/'/g, "\\'");
                                            const poleNameEscaped = (conn.poleName || 'N/A').replace(/'/g, "\\'");
                                            const connectorTypeEscaped = (conn.chargingType || 'Unknown').replace(/'/g, "\\'");
                                            actionButton = '<button class="book-btn" onclick="showBookingConfirmation(\'' +
                                                    conn.connectorId + '\', \'' +
                                                    stationNameEscaped + '\', \'' +
                                                    poleNameEscaped + '\', \'' +
                                                    connectorTypeEscaped + '\', ' +
                                                    (conn.maxPowerKW || 0) + ', ' +
                                                    (conn.basePricePerKWH || 0) + ', ' +
                                                    stationBookingFee + // ✅ TRUYỀN NUMBER TRỰC TIẾP
                                                    ')">Book Now</button>';
                                        } else {
                                            actionButton = '<button class="book-btn disabled" onclick="showStatusError()" style="cursor: not-allowed; opacity: 0.6;">Book Now</button>';
                                        }
                                    } else if (isBooked) {
                                        actionButton = '<button class="cancel-btn" id="btn-' + conn.connectorId + '" onclick="checkAndCancelBooking(\'' + conn.connectorId + '\')" style="display:none;">Cancel Booking</button>' +
                                                '<button class="book-btn disabled" disabled style="opacity:0.5;cursor:not-allowed;">Booked</button>';
                                        setTimeout(() => checkBookingOwnership(conn.connectorId), 100);
                                    }

                                    connectorsHtml += '<div data-connector-id="' + conn.connectorId + '" class="connector-box" style="padding:10px;background:#fbfbfb;border-radius:8px;margin-bottom:8px;">' +
                                            '<div style="display:flex;justify-content:space-between;align-items:center;font-weight:700;">' +
                                            (conn.chargingType || 'Unknown') + poleName + power +
                                            '<span class="status-badge" style="font-size:12px;padding:4px 8px;border-radius:9px;background:' + getStatusColor(conn.status) + ';color:#fff;">' +
                                            (conn.status || 'Available') + '</span></div>' +
                                            '<div style="color:#666;margin-top:6px;">' + (conn.typeDescription || 'No description') + '</div>' +
                                            '<div style="color:#666;margin-top:6px;">Price: ' + (conn.basePricePerKWH ? conn.basePricePerKWH.toLocaleString('vi-VN') : 'N/A') + ' VND/kWh</div>' + // ✅ Định dạng giá
                                            (conn.position ? '<div style="color:#888;font-size:12px;margin-top:4px;">Position: ' + conn.position + '</div>' : '') +
                                            timeInfo +
                                            '<div style="margin-top:8px;">' + actionButton + '</div>' +
                                            '</div>';
                                });
                                connectorsHtml += '<div style="background:#e8f5e9;padding:12px;border-radius:8px;margin-top:12px;border-left:4px solid #2e7d32;">' +
                                        '<div style="font-size:13px;color:#1b5e20;font-weight:600;display:flex;align-items:center;gap:8px;">' +
                                        '<span style="font-size:18px;"></span>' +
                                        '<span>Booking Fee: ' + stationBookingFee.toLocaleString('vi-VN') + ' VND</span>' +
                                        '</div>' +
                                        '<div style="font-size:11px;color:#2e7d32;margin-top:4px;margin-left:26px;">Valid for 30 minutes • Refundable if used</div>' +
                                        '</div>';
                            } else {
                                connectorsHtml = '<div style="color:#999;padding:18px;text-align:center;">No connector info</div>';
                            }
                            const statusColor = station.status === 'Active' ? '#198754' :
                                    station.status === 'Inactive' ? '#dc3545' :
                                    station.status === 'Maintenance' ? '#ffc107' : '#6c757d';
                            const html = '<div style="font-size:18px;font-weight:800;margin-bottom:8px;">⚡ ' + (station.name || '') + '</div>' +
                                    '<div class="info-item"><div class="info-label">Address</div><div class="info-value">' + (station.address || '') + '</div></div>' +
                                    '<div class="info-item" style="margin-top:10px;"><div class="info-label">Service Hours</div><div class="info-value">' + (station.serviceHours || '') + '</div></div>' +
                                    '<div class="info-item" style="margin-top:10px;"><div class="info-label">Status</div><div class="info-value">' + (station.status || '') + '</div></div>' +
                                    '<div class="info-item" style="margin-top:10px;"><div class="info-label">Charging Status</div><div class="info-value">' + chargingCount + '/' + totalCount + ' Available Connectors</div></div>' +
                                    '<div style="margin-top:12px;"><div class="info-label">Available Connectors</div>' + connectorsHtml + '</div>' +
                                    '<button class="directions-btn" onclick="getDirections(' + station.latitude + ',' + station.longitude + ')">Get Directions</button>';
                            document.getElementById('infoContent').innerHTML = html;
                            document.getElementById('infoPanel').classList.add('show');
                            document.getElementById('infoPanel').setAttribute('aria-hidden', 'false');
                            document.body.classList.add('info-open');
                        }

                        function hideInfoPanel() {
                            document.getElementById('infoPanel').classList.remove('show');
                            document.getElementById('infoPanel').setAttribute('aria-hidden', 'true');
                            document.body.classList.remove('info-open');
                        }

                        function getDirections(lat, lng) {
                            window.open('https://www.google.com/maps/dir/?api=1&destination=' + lat + ',' + lng, '_blank');
                        }

                        function locateUser() {
                            if (navigator.geolocation) {
                                navigator.geolocation.getCurrentPosition(function (pos) {
                                    const lat = pos.coords.latitude, lng = pos.coords.longitude;
                                    if (userMarker)
                                        map.removeLayer(userMarker);
                                    userMarker = L.circleMarker([lat, lng], {radius: 9, fillColor: varColor('--bs-green'), color: '#fff', weight: 3, fillOpacity: 1}).addTo(map).bindPopup('You are here');
                                    map.setView([lat, lng], 15);
                                }, function (err) {
                                    console.warn(err);
                                });
                            }
                        }

                        // helper because CSS variable not directly usable in JS easily
                        function varColor(name) {
                            return getComputedStyle(document.documentElement).getPropertyValue(name) || '#198754';
                        }

                        // dropdown position logic: place panel right under search bar and align left with menu button + small offset
                        function positionDropdown() {
                            const bar = document.getElementById('topSearchBar');
                            const panel = document.getElementById('dropdownPanel');
                            if (!bar || !panel)
                                return;
                            const rect = bar.getBoundingClientRect();
                            // we want dropdown to sit under search, aligned to the left edge of menuBtn + small offset
                            const desiredLeft = rect.left - 60; // shift so panel sits roughly under menu button area on left
                            const left = Math.max(10, desiredLeft);
                            panel.style.left = left + 'px';
                            // set top to just below the search bar
                            panel.style.top = (rect.bottom + 8) + 'px';
                            // set width to var panel width but ensure not off-screen
                            const vw = window.innerWidth;
                            const computedWidth = Math.min(parseInt(getComputedStyle(document.documentElement).getPropertyValue('--panel-width')) || 360, vw - left - 20);
                            panel.style.width = computedWidth + 'px';
                        }

                        function toggleDropdown(show) {
                            const panel = document.getElementById('dropdownPanel');
                            const btn = document.getElementById('menuBtn');
                            if (typeof show === 'undefined')
                                show = !panel.classList.contains('show');
                            if (show) {
                                positionDropdown();
                                panel.classList.add('show');
                                panel.setAttribute('aria-hidden', 'false');
                                btn.textContent = '✕';
                                btn.setAttribute('aria-expanded', 'true');
                            } else {
                                panel.classList.remove('show');
                                panel.setAttribute('aria-hidden', 'true');
                                btn.textContent = '☰';
                                btn.setAttribute('aria-expanded', 'false');
                            }
                        }

                        document.addEventListener('DOMContentLoaded', function () {
                            initMap();
                            positionDropdown();
                            window.addEventListener('resize', positionDropdown);
                            document.getElementById('menuBtn').addEventListener('click', function () {
                                toggleDropdown();
                            });
                            document.getElementById('dropdownClose').addEventListener('click', function () {
                                toggleDropdown(false);
                            });
                            document.getElementById('applyFiltersBtn').addEventListener('click', function () {
                                applyFiltersAndClose();
                            });
                            document.getElementById('clearFiltersBtn').addEventListener('click', function () {
                                clearFilters();
                            });
                            document.getElementById('topSearch').addEventListener('input', function () {
                                document.getElementById('clearSearch').style.display = this.value ? 'block' : 'none';
                                document.getElementById('searchText').value = this.value;
                            });
                            document.getElementById('topSearch').addEventListener('keypress', function (e) {
                                if (e.key === 'Enter')
                                    applyFiltersAndClose();
                            });
                            document.getElementById('clearSearch').addEventListener('click', function () {
                                document.getElementById('topSearch').value = '';
                                document.getElementById('searchText').value = '';
                                this.style.display = 'none';
                                clearFilters();
                            });
                            document.getElementById('closeInfo').addEventListener('click', function () {
                                hideInfoPanel();
                            });
                            document.getElementById('locateBtn').addEventListener('click', locateUser);
                            // Back Button Event Listener - ADD THIS
                            document.getElementById('backBtn').addEventListener('click', function () {
                                goBack();
                            });
                            // close dropdown on escape
                            document.addEventListener('keydown', function (e) {
                                if (e.key === 'Escape')
                                    toggleDropdown(false);
                            });
                            // initial locate (non-blocking)
                            try {
                                locateUser();
                            } catch (e) {
                            }
                        });
                        /**
                         * ✅ CLEANUP: Clear VNPay flag on page load (if exists)
                         */
                        (function () {
                            const fromVNPay = '${sessionScope.fromVNPay}' === 'true';

                            if (fromVNPay) {
                                console.log('[DEBUG] Clearing VNPay flag from previous session');

                                fetch('BookingController', {
                                    method: 'POST',
                                    headers: {
                                        'Content-Type': 'application/x-www-form-urlencoded',
                                    },
                                    body: 'action=clearVNPayFlag'
                                })
                                        .then(() => {
                                            console.log('[DEBUG] VNPay flag cleared');
                                        })
                                        .catch(error => {
                                            console.error('[ERROR] Failed to clear VNPay flag:', error);
                                        });
                            }
                        })();

                        function applyFiltersAndClose() {
                            const searchText = document.getElementById('searchText').value;
                            const connectorType = document.getElementById('connectorType').value;
                            const status = document.getElementById('statusFilter').value;
                            const chargingSpeed = document.getElementById('chargingSpeed').value;
                            const minPrice = document.getElementById('minPrice').value;
                            const maxPrice = document.getElementById('maxPrice').value;
                            let params = [];
                            if (searchText)
                                params.push('search=' + encodeURIComponent(searchText));
                            if (connectorType !== 'all')
                                params.push('connectorType=' + encodeURIComponent(connectorType));
                            if (status !== 'all')
                                params.push('status=' + encodeURIComponent(status));
                            if (chargingSpeed !== 'all')
                                params.push('chargingSpeed=' + encodeURIComponent(chargingSpeed));
                            if (minPrice)
                                params.push('minPrice=' + encodeURIComponent(minPrice));
                            if (maxPrice)
                                params.push('maxPrice=' + encodeURIComponent(maxPrice));
                            const qs = params.length > 0 ? '?' + params.join('&') : '';
                            loadStations(qs);
                            toggleDropdown(false);
                        }

                        function clearFilters() {
                            document.getElementById('searchText').value = '';
                            document.getElementById('topSearch').value = '';
                            document.getElementById('connectorType').value = 'all';
                            document.getElementById('statusFilter').value = 'all';
                            document.getElementById('chargingSpeed').value = 'all';
                            document.getElementById('minPrice').value = '';
                            document.getElementById('maxPrice').value = '';
                            loadStations();
                        }

                        // Booking functions
                        function getStatusColor(status) {
                            switch (status) {
                                case 'Available':
                                    return '#198754';
                                case 'Booking':
                                    return '#fd7e14';
                                case 'Charging':
                                    return '#dc3545';
                                case 'Unavailable':
                                    return '#6c757d';
                                case 'Maintenance':
                                    return '#6f42c1';
                                default:
                                    return '#198754';
                            }
                        }


                        function showBookingConfirmation(connectorId, stationName, poleName, connectorType, maxPowerKW, pricePerKWH, bookingFee) {
                            if (userBookingLimit.remaining <= 0) {
                                showToast('Booking Limit Reached',
                                        'You have reached your daily booking limit.<br><br>Please try again tomorrow.',
                                        'error');
                                return;
                            }

                            const now = new Date();
                            const endTime = new Date(now.getTime() + 30 * 60000);
                            // ✅ PARSE BOOKING FEE
                            const parsedBookingFee = parseFloat(bookingFee) || 0;
                            console.log('[DEBUG] showBookingConfirmation - bookingFee:', parsedBookingFee);
                            currentBookingData = {
                                connectorId: connectorId,
                                stationName: stationName,
                                poleName: poleName,
                                connectorType: connectorType,
                                maxPowerKW: maxPowerKW,
                                pricePerKWH: pricePerKWH,
                                bookingFee: parsedBookingFee
                            };
                            console.log('[DEBUG] currentBookingData saved:', currentBookingData);
                            const detailsHtml =
                                    '<div class="booking-detail"><span class="booking-detail-label">Station:</span><span class="booking-detail-value">' + stationName + '</span></div>' +
                                    '<div class="booking-detail"><span class="booking-detail-label">Pole:</span><span class="booking-detail-value">' + poleName + '</span></div>' +
                                    '<div class="booking-detail"><span class="booking-detail-label">Connector:</span><span class="booking-detail-value">' + connectorType + '</span></div>' +
                                    '<div class="booking-detail"><span class="booking-detail-label">Power:</span><span class="booking-detail-value">' + maxPowerKW + ' kW</span></div>' +
                                    '<div class="booking-detail"><span class="booking-detail-label">Price:</span><span class="booking-detail-value">' + pricePerKWH.toLocaleString('vi-VN') + ' VND/kWh</span></div>' +
                                    '<div class="booking-detail"><span class="booking-detail-label">Valid Time:</span><span class="booking-detail-value">' + formatTime(now) + ' - ' + formatTime(endTime) + ' (30 mins)</span></div>' +
                                    '<div style="background:#fff3cd;padding:12px;border-radius:8px;margin-top:12px;font-size:13px;color:#856404;">' +
                                    '<strong>⚠️ Important Notes:</strong><br>' +
                                    ' You can only have ONE active booking at a time<br>' +
                                    ' Arrive within 30 minutes to get your booking limit refunded<br>' +
                                    ' Cancel or miss the time window = NO refund' +
                                    '</div>';
                            document.getElementById('bookingDetails').innerHTML = detailsHtml;
                            // ✅ CẬP NHẬT BOOKING FEE ĐỘNG
                            const bookingFeeElement = document.querySelector('.booking-fee');
                            bookingFeeElement.textContent = 'Booking Fee: ' + parsedBookingFee.toLocaleString('vi-VN') + ' VND';
                            console.log('[DEBUG] Modal booking fee updated to:', parsedBookingFee);
                            document.getElementById('bookingModal').classList.add('show');
                        }

                        function closeBookingModal() {
                            document.getElementById('bookingModal').classList.remove('show');
                            currentBookingData = null;
                        }

                        function confirmBooking() {
                            if (!currentBookingData)
                                return;
                            const connectorId = currentBookingData.connectorId;
                            // ✅ LẤY BOOKING FEE TỪ currentBookingData
                            const bookingFee = currentBookingData.bookingFee || 0;
                            fetch('BookingController', {
                                method: 'POST',
                                headers: {
                                    'Content-Type': 'application/x-www-form-urlencoded',
                                },
                                body: 'action=create&connectorId=' + encodeURIComponent(currentBookingData.connectorId)
                            })
                                    .then(response => response.json())
                                    .then(data => {
                                        if (data.success) {
                                            // ✅ SỬA: Dùng bookingFee động thay vì hard-coded
                                            showToast('Booking Confirmed',
                                                    'Your booking has been successfully created.<br><br>' +
                                                    ' Booking fee: ' + bookingFee.toLocaleString('vi-VN') + ' VND deducted<br>' +
                                                    ' Valid for: 30 minutes<br>' +
                                                    ' Arrive on time and charge to get your limit refunded!',
                                                    'success');
                                            closeBookingModal();
                                            // Update booking limit immediately
                                            loadUserBookingLimit();
                                            // Update UI for the specific connector immediately
                                            updateConnectorUIAfterBooking(connectorId);
                                            // Refresh all markers to get latest data from server
                                            loadStations();
                                        } else {
                                            showToast('Booking Failed', data.message, 'error');
                                        }
                                    })
                                    .catch(error => {
                                        console.error('Error:', error);
                                        showToast('Error', 'An error occurred while processing your booking. Please try again later.', 'error');
                                    });
                        }

                        //                        /**
                        //                         * ✅ Check and cancel booking with connector ID passed
                        //                         */
                        //                        function checkAndCancelBooking(connectorId) {
                        //                            fetch('BookingController?action=checkUserBooking&connectorId=' + encodeURIComponent(connectorId))
                        //                                    .then(response => response.json())
                        //                                    .then(booking => {
                        //                                        if (booking && booking.bookingId) {
                        //                                            // ✅ SỬA: Lấy bookingFee từ booking response
                        //                                            const bookingFee = booking.bookingFee || 0;
                        //                                            const confirmCancel = confirm(
                        //                                                    'You have an active booking for this connector.\n\n' +
                        //                                                    'Do you want to cancel it?\n\n' +
                        //                                                    ' Your booking fee (' + bookingFee.toLocaleString('vi-VN') + ' VND) will NOT be refunded.'
                        //                                                    );
                        //                                            if (confirmCancel) {
                        //                                                cancelBooking(booking.bookingId, connectorId);
                        //                                            }
                        //                                        } else {
                        //                                            showToast('[ERROR]', 'This connector is booked by another user.', 'error');
                        //                                        }
                        //                                    })
                        //                                    .catch(error => {
                        //                                        console.error('Error:', error);
                        //                                        showToast('[ERROR]', 'An error occurred while checking your booking.', 'error');
                        //                                    });
                        //                        }

                        /**
                         * ✅ Check and show cancel confirmation modal
                         */
                        function checkAndCancelBooking(connectorId) {
                            console.log('[DEBUG] ===== CHECK AND CANCEL BOOKING =====');
                            console.log('[DEBUG] connectorId:', connectorId);

                            // ✅ RESET currentCancelData TRƯỚC KHI FETCH
                            currentCancelData = {
                                bookingId: null,
                                connectorId: null,
                                bookingFee: 0
                            };

                            fetch('BookingController?action=checkUserBooking&connectorId=' + encodeURIComponent(connectorId))
                                    .then(response => response.json())
                                    .then(booking => {
                                        console.log('[DEBUG] API response:', booking);

                                        if (booking && booking.bookingId) {
                                            // ✅ Parse và validate bookingId
                                            const bookingId = String(booking.bookingId).trim();
                                            const bookingFee = parseFloat(booking.bookingFee) || 0;

                                            console.log('[DEBUG] Extracted bookingId:', bookingId);
                                            console.log('[DEBUG] bookingId length:', bookingId.length);
                                            console.log('[DEBUG] bookingFee:', bookingFee);

                                            // ✅ Validate UUID format
                                            const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
                                            if (!uuidRegex.test(bookingId)) {
                                                console.error('[ERROR] Invalid bookingId format:', bookingId);
                                                showToast('Error', 'Invalid booking ID format', 'error');
                                                return;
                                            }

                                            // ✅ Update currentCancelData với giá trị MỚI
                                            currentCancelData = {
                                                bookingId: bookingId,
                                                connectorId: connectorId,
                                                bookingFee: bookingFee
                                            };

                                            console.log('[DEBUG] currentCancelData updated:', currentCancelData);

                                            // ✅ Update modal with booking fee
                                            const feeElement = document.getElementById('modalCancelBookingFee');
                                            if (feeElement) {
                                                feeElement.textContent = bookingFee.toLocaleString('vi-VN') + ' VND';
                                                console.log('[DEBUG] Modal fee element updated');
                                            }

                                            // ✅ Show confirmation modal
                                            document.getElementById('confirmCancelModal').classList.add('show');
                                            console.log('[DEBUG] Modal shown');
                                        } else {
                                            console.warn('[WARN] No booking found for this connector');
                                            showToast('Error', 'This connector is booked by another user.', 'error');
                                        }
                                    })
                                    .catch(error => {
                                        console.error('[ERROR] API call failed:', error);
                                        showToast('Error', 'An error occurred while checking your booking.', 'error');
                                    });
                        }

                        /**
                         * ✅ Close cancel confirmation modal
                         */
                        function closeConfirmCancelModal() {
                            console.log('[DEBUG] Closing cancel modal');

                            // Close modal
                            document.getElementById('confirmCancelModal').classList.remove('show');

                            // ✅ RESET currentCancelData
                            currentCancelData = {
                                bookingId: null,
                                connectorId: null,
                                bookingFee: 0
                            };

                            console.log('[DEBUG] currentCancelData reset:', currentCancelData);
                        }

                        /**
                         * ✅ Confirm cancellation from modal
                         */
                        function confirmCancellation() {
                            console.log('[DEBUG] ===== CONFIRM CANCELLATION =====');
                            console.log('[DEBUG] currentCancelData:', currentCancelData);

                            if (!currentCancelData.bookingId || !currentCancelData.connectorId) {
                                console.error('[ERROR] Invalid currentCancelData:', currentCancelData);
                                showToast('Error', 'Invalid booking data', 'error');
                                return;
                            }

                            const bookingId = currentCancelData.bookingId;
                            const connectorId = currentCancelData.connectorId;
                            const bookingFee = currentCancelData.bookingFee;

                            console.log('[DEBUG] bookingId to cancel:', bookingId);
                            console.log('[DEBUG] connectorId:', connectorId);
                            console.log('[DEBUG] bookingFee:', bookingFee);

                            // Close modal first
                            closeConfirmCancelModal();

                            // Call existing cancelBooking function
                            cancelBooking(bookingId, connectorId);
                        }
                        /**
                         * ✅ Cancel booking and update UI immediately
                         */
                        function cancelBooking(bookingId, connectorId) {
                            console.log('[DEBUG] ===== CANCEL BOOKING =====');
                            console.log('[DEBUG] bookingId parameter:', bookingId);
                            console.log('[DEBUG] connectorId parameter:', connectorId);

                            // ✅ VALIDATE parameters
                            if (!bookingId || !connectorId) {
                                console.error('[ERROR] Missing bookingId or connectorId');
                                showToast('Error', 'Invalid booking data.', 'error');
                                return;
                            }

                            // ✅ Trim bookingId
                            const trimmedBookingId = String(bookingId).trim();
                            console.log('[DEBUG] Trimmed bookingId:', trimmedBookingId);
                            console.log('[DEBUG] bookingId length:', trimmedBookingId.length);

                            // ✅ Build request body
                            const requestBody = 'action=cancel&bookingId=' + encodeURIComponent(trimmedBookingId);
                            console.log('[DEBUG] Request body:', requestBody);

                            fetch('BookingController', {
                                method: 'POST',
                                headers: {
                                    'Content-Type': 'application/x-www-form-urlencoded',
                                },
                                body: requestBody
                            })
                                    .then(response => {
                                        console.log('[DEBUG] Response status:', response.status);
                                        return response.json();
                                    })
                                    .then(data => {
                                        console.log('[DEBUG] Response data:', data);

                                        if (data.success) {
                                            showToast(
                                                    'Booking Cancelled',
                                                    'Your booking has been cancelled successfully. Booking fee is non-refundable.',
                                                    'success'
                                                    );

                                            // Update booking limit immediately
                                            loadUserBookingLimit();

                                            // Update UI for the specific connector immediately
                                            updateConnectorUIAfterCancellation(connectorId);

                                            // Refresh all markers to get latest data from server
                                            loadStations();
                                        } else {
                                            console.error('[ERROR] Cancellation failed:', data.message);
                                            showToast('Cancellation Failed', data.message, 'error');
                                        }
                                    })
                                    .catch(error => {
                                        console.error('[ERROR] Cancel booking request failed:', error);
                                        showToast('Error', 'An error occurred while cancelling your booking.', 'error');
                                    });
                        }


                        /**
                         * ✅ Update connector UI immediately after cancellation
                         */
                        function updateConnectorUIAfterCancellation(connectorId) {
                            // ✅ VALIDATE connectorId
                            if (!connectorId) {
                                console.error('[ERROR] connectorId is null or undefined in updateConnectorUIAfterCancellation');
                                return;
                            }

                            console.log('[DEBUG] Updating UI after cancellation for connector:', connectorId);

                            // Tìm tất cả các connector box
                            const connectorElements = document.querySelectorAll('[data-connector-id]');

                            connectorElements.forEach(element => {
                                if (element.getAttribute('data-connector-id') === connectorId) {
                                    // ✅ Update status badge thành "Available"
                                    const statusBadge = element.querySelector('.status-badge');
                                    if (statusBadge) {
                                        statusBadge.textContent = 'Available';
                                        statusBadge.style.background = '#198754'; // Màu xanh lá cho trạng thái "Available"
                                        console.log('[DEBUG] Status badge updated to Available');
                                    }

                                    // ✅ Lấy dữ liệu từ element để tạo nút "Book Now"
                                    const stationName = element.getAttribute('data-station-name') || 'Station';
                                    const poleName = element.getAttribute('data-pole-name') || 'N/A';
                                    const connectorType = element.getAttribute('data-connector-type') || 'Unknown';
                                    const maxPowerKW = element.getAttribute('data-max-power-kw') || 0;
                                    const pricePerKWH = element.getAttribute('data-price-per-kwh') || 0;
                                    const bookingFee = element.getAttribute('data-booking-fee') || 0;

                                    // ✅ Thay nút "Cancel Booking" thành "Book Now"
                                    const cancelButton = element.querySelector('.cancel-btn');
                                    if (cancelButton) {
                                        cancelButton.outerHTML = '<button class="book-btn" onclick="showBookingConfirmation(\'' +
                                                connectorId + '\', \'' +
                                                stationName + '\', \'' +
                                                poleName + '\', \'' +
                                                connectorType + '\', ' +
                                                maxPowerKW + ', ' +
                                                pricePerKWH + ', ' +
                                                bookingFee +
                                                ')">Book Now</button>';
                                    }

                                    // ✅ Xóa class "booking-active" nếu có
                                    if (element.classList.contains('booking-active')) {
                                        element.classList.remove('booking-active');
                                        console.log('[DEBUG] Removed booking-active class');
                                    }
                                }
                            });

                            console.log('[DEBUG] Connector UI update completed for:', connectorId);
                        }


                        function updateConnectorUIAfterBooking(connectorId) {
                            // ✅ VALIDATE connectorId
                            if (!connectorId) {
                                console.error('[ERROR] connectorId is null or undefined in updateConnectorUIAfterBooking');
                                return;
                            }
                            // Find the connector in the info panel
                            const connectorElements = document.querySelectorAll('[data-connector-id]');
                            connectorElements.forEach(element => {
                                if (element.getAttribute('data-connector-id') === connectorId) {
                                    // Update status badge
                                    const statusBadge = element.querySelector('.status-badge');
                                    if (statusBadge) {
                                        statusBadge.textContent = 'Booking';
                                        statusBadge.style.background = '#fd7e14'; // Orange for booking
                                    }

                                    // Replace "Book Now" button with "Cancel Booking" button
                                    const bookButton = element.querySelector('.book-btn');
                                    if (bookButton) {
                                        bookButton.outerHTML = '<button class="cancel-btn" onclick="checkAndCancelBooking(\'' + connectorId + '\')">Cancel Booking</button>';
                                    }
                                }
                            });
                            console.log('[DEBUG] Connector UI updated for:', connectorId);
                        }
                        function checkBookingOwnership(connectorId) {
                            fetch('BookingController?action=checkUserBooking&connectorId=' + encodeURIComponent(connectorId))
                                    .then(response => response.json())
                                    .then(booking => {
                                        const cancelBtn = document.getElementById('btn-' + connectorId);
                                        const bookedBtn = cancelBtn ? cancelBtn.nextElementSibling : null;
                                        if (booking && booking.bookingId) {
                                            // User owns this booking - show cancel button
                                            if (cancelBtn) {
                                                cancelBtn.style.display = 'inline-block';
                                                cancelBtn.textContent = 'Cancel Booking';
                                            }
                                            if (bookedBtn) {
                                                bookedBtn.style.display = 'none';
                                            }
                                        } else {
                                            // User doesn't own this booking - show disabled booked button
                                            if (cancelBtn) {
                                                cancelBtn.style.display = 'none';
                                            }
                                            if (bookedBtn) {
                                                bookedBtn.style.display = 'inline-block';
                                                bookedBtn.textContent = 'Booked by Another User';
                                            }
                                        }
                                    })
                                    .catch(error => {
                                        console.error('Error checking booking ownership:', error);
                                        // On error, hide cancel button and show disabled booked button
                                        const cancelBtn = document.getElementById('btn-' + connectorId);
                                        const bookedBtn = cancelBtn ? cancelBtn.nextElementSibling : null;
                                        if (cancelBtn)
                                            cancelBtn.style.display = 'none';
                                        if (bookedBtn)
                                            bookedBtn.style.display = 'inline-block';
                                    });
                        }

                        function formatTime(date) {
                            return date.toLocaleTimeString('en-US', {
                                hour: '2-digit',
                                minute: '2-digit',
                                hour12: false
                            });
                        }
                        /**
                         * ✅ Load user's remaining bookings
                         */
                        function loadUserBookingLimit() {
                            fetch('BookingController?action=getRemainingBookings')
                                    .then(response => response.json())
                                    .then(data => {
                                        if (data.success) {
                                            userBookingLimit = {
                                                remaining: data.remaining,
                                                limit: data.limit,
                                                used: data.used
                                            };
                                            updateBookingLimitDisplay();
                                            console.log('[DEBUG] Booking limit loaded:', userBookingLimit);
                                        } else {
                                            console.error('Failed to load booking limit:', data.message);
                                        }
                                    })
                                    .catch(error => {
                                        console.error('Error loading booking limit:', error);
                                    });
                        }
                        function goToBookingHistory() {
                            console.log('[DEBUG] Navigating to booking history...');
                            window.location.href = '${pageContext.request.contextPath}/ViewBookingHistoryController';
                        }
                        function goToHome() {
                            console.log('[DEBUG] Going to home page');
                            window.location.href = '${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp';
                        }


                        function goToProfile() {
                            console.log('[DEBUG] Going to profile page');
                            window.location.href = '${pageContext.request.contextPath}/ViewChargingController';
                        }


                        /**
                         * ✅ Update booking limit display
                         */
                        function updateBookingLimitDisplay() {
                            const indicator = document.getElementById('bookingLimitIndicator');
                            const badge = document.getElementById('bookingLimitBadge');
                            if (!indicator || !badge)
                                return;

                            const remaining = userBookingLimit.remaining;
                            const limit = userBookingLimit.limit;
                            const used = userBookingLimit.used;

                            badge.textContent = remaining + '/' + limit;

                            // Update title with more info
                            indicator.title = `You have ${remaining} booking(s) remaining today. Used: ${used}/${limit}. Click to view history.`;

                            // Change color based on remaining bookings
                            indicator.classList.remove('low', 'zero');
                            if (remaining === 0) {
                                indicator.classList.add('zero');
                            } else if (remaining === 1) {
                                indicator.classList.add('low');
                            }
                        }

                        function showStatusError() {
                            const status = '${sessionScope.user.status}';
                            let message = '';
                            if (status === 'Pending') {
                                openPendingStatusModal();
                            } else if (status === 'Rejected') {
                                message = 'Your account has been rejected. Please contact support for further assistance.';
                            } else {
                                message = 'Your account status does not allow you to use this feature.';
                            }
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

                        function showToast(title, message, type = 'success') {
                            const container = document.getElementById('toastContainer');
                            const toastId = 'toast-' + Date.now();
                            const toast = document.createElement('div');
                            toast.className = 'toast' + (type === 'error' ? ' toast-error' : '');
                            toast.id = toastId;
                            toast.style.position = 'relative';
                            const iconSvg = type === 'success'
                                    ? '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 13l4 4L19 7"/></svg>'
                                    : '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>';
                            toast.innerHTML =
                                    '<div class="toast-icon ' + (type === 'error' ? 'error' : '') + '">' +
                                    iconSvg +
                                    '</div>' +
                                    '<div class="toast-content">' +
                                    '<p class="toast-title">' + title + '</p>' +
                                    (message ? '<p class="toast-message">' + message + '</p>' : '') +
                                    '</div>' +
                                    '<button type="button" class="toast-close" onclick="hideToast(\'' + toastId + '\')">' +
                                    '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24">' +
                                    '<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>' +
                                    '</svg>' +
                                    '</button>' +
                                    '<div class="toast-progress ' + (type === 'error' ? 'error' : '') + '"></div>';
                            container.appendChild(toast);
                            // Auto hide after 5 seconds
                            setTimeout(function () {
                                hideToast(toastId);
                            }, 8000);
                        }

                        function hideToast(toastId) {
                            const toast = document.getElementById(toastId);
                            if (toast) {
                                toast.classList.add('toast-hiding');
                                setTimeout(() => {
                                    toast.remove();
                                }, 300);
                            }
                        }

                        // ========== ✨ BOOKING HIGHLIGHT OBSERVER - SEPARATE VISUAL ENHANCEMENT ========== 
                        // This does NOT modify any existing logic - only adds visual CSS classes
                        function initBookingHighlight() {
                            // Function to check and highlight booking connectors
                            function updateBookingHighlights() {
                                // Get all connector boxes
                                const connectorBoxes = document.querySelectorAll('.connector-box');

                                connectorBoxes.forEach(function (box) {
                                    // Find status badge inside this box
                                    const statusBadge = box.querySelector('.status-badge');

                                    if (statusBadge) {
                                        const bgColor = statusBadge.style.background || statusBadge.style.backgroundColor || '';

                                        // Check if background is orange (#fd7e14 or rgb(253, 126, 20))
                                        const isBooking = bgColor.includes('#fd7e14') ||
                                                bgColor.includes('rgb(253, 126, 20)') ||
                                                bgColor.includes('253, 126, 20');

                                        // Add or remove highlight class
                                        if (isBooking) {
                                            if (!box.classList.contains('booking-active')) {
                                                box.classList.add('booking-active');
                                                console.log('[HIGHLIGHT] Added booking-active class to:', box.getAttribute('data-connector-id'));
                                            }
                                        } else {
                                            if (box.classList.contains('booking-active')) {
                                                box.classList.remove('booking-active');
                                                console.log('[HIGHLIGHT] Removed booking-active class from:', box.getAttribute('data-connector-id'));
                                            }
                                        }
                                    }
                                });
                            }

                            // Run immediately
                            updateBookingHighlights();

                            // Setup MutationObserver to watch for DOM changes
                            const observer = new MutationObserver(function (mutations) {
                                updateBookingHighlights();
                            });

                            // Observe the info panel for changes
                            const infoPanel = document.getElementById('infoContent');
                            if (infoPanel) {
                                observer.observe(infoPanel, {
                                    childList: true,
                                    subtree: true,
                                    attributes: true,
                                    attributeFilter: ['style']
                                });
                            }

                            // Also run every 500ms as backup (in case observer misses something)
                            setInterval(updateBookingHighlights, 500);
                            console.log('[HIGHLIGHT] Booking highlight observer initialized');
                        }

                        // Initialize booking highlight when DOM is ready
                        if (document.readyState === 'loading') {
                            document.addEventListener('DOMContentLoaded', initBookingHighlight);
                        } else {
                            // DOM already loaded
                            initBookingHighlight();
                        }
                        // ========== END BOOKING HIGHLIGHT OBSERVER ========== 
                        // ========== ✅ WALLET TOPUP FUNCTIONS ========== 

                        /**
                         * ✅ Open topup modal và lưu referrer
                         */
                        function openTopupModal() {
                            const modal = document.getElementById('topupModal');
                            if (!modal)
                                return;

                            modal.style.display = 'flex';

                            // Clear input
                            const amount = document.getElementById('topupAmount');
                            if (amount)
                                amount.value = '';

                            // ✅ LƯU REFERRER VÀO SESSION VIA AJAX
                            fetch('BookingController', {
                                method: 'POST',
                                headers: {
                                    'Content-Type': 'application/x-www-form-urlencoded',
                                },
                                body: 'action=setTopupReferrer&referrer=' + encodeURIComponent(window.location.pathname)
                            })
                                    .then(response => response.json())
                                    .then(data => {
                                        console.log('[DEBUG] Topup referrer saved:', data);
                                    })
                                    .catch(error => {
                                        console.error('[ERROR] Failed to save referrer:', error);
                                    });

                            console.log('[DEBUG] Topup modal opened from:', window.location.pathname);
                        }

                        /**
                         * ✅ Close topup modal
                         */
                        function closeTopupModal() {
                            const modal = document.getElementById('topupModal');
                            if (!modal)
                                return;

                            modal.style.display = 'none';
                            console.log('[DEBUG] Topup modal closed');
                        }

                        /**
                         * ✅ Format currency (add dots)
                         */
                        function formatCurrency(value) {
                            return value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
                        }

                        /**
                         * ✅ Unformat currency (remove dots)
                         */
                        function unformatCurrency(value) {
                            return value.replace(/\./g, '');
                        }

                        /**
                         * ✅ Set quick amount
                         */
                        function setAmount(amount) {
                            const input = document.getElementById('topupAmount');
                            if (!input)
                                return;

                            input.value = formatCurrency(amount);

                            console.log('[DEBUG] Quick amount selected:', amount);
                        }

                        /**
                         * ✅ Handle input formatting
                         */
                        document.addEventListener('DOMContentLoaded', function () {
                            const topupInput = document.getElementById('topupAmount');
                            if (topupInput) {
                                topupInput.addEventListener('input', function (e) {
                                    const input = e.target;
                                    const unformattedValue = unformatCurrency(input.value);

                                    if (!isNaN(unformattedValue) && unformattedValue !== '') {
                                        if (unformattedValue.length <= 8) {
                                            input.value = formatCurrency(unformattedValue);
                                        } else {
                                            input.value = formatCurrency(unformattedValue.slice(0, 8));
                                        }
                                    } else {
                                        input.value = '';
                                    }
                                });
                            }

                            // ✅ Validate form before submit
                            const topupForm = document.getElementById('topupForm');
                            if (topupForm) {
                                topupForm.addEventListener('submit', function (e) {
                                    const input = document.getElementById('topupAmount');
                                    const amount = parseInt(unformatCurrency(input.value));

                                    if (isNaN(amount) || amount < 10000) {
                                        e.preventDefault();
                                        showToast('Invalid Amount', 'Minimum top-up amount is 10,000 VND', 'error');
                                        return false;
                                    }

                                    if (amount > 50000000) {
                                        e.preventDefault();
                                        showToast('Invalid Amount', 'Maximum top-up amount is 50,000,000 VND', 'error');
                                        return false;
                                    }

                                    // Update input value to integer
                                    input.value = amount;
                                    return true;
                                });
                            }
                        });

                        /**
                         * ✅ Check for topup success message on page load
                         */
                        document.addEventListener('DOMContentLoaded', function () {
                            // Check if there's a topup success message
                            const topupSuccess = '${sessionScope.topupSuccess}';

                            if (topupSuccess && topupSuccess !== '' && topupSuccess !== 'null') {
                                console.log('[DEBUG] Found topup success message:', topupSuccess);

                                // Wait a bit for page to fully render before showing toast
                                setTimeout(function () {
                                    showToast('Wallet Topup Successful', topupSuccess, 'success');
                                    console.log('[DEBUG] Topup success toast displayed');
                                }, 300);

                                // ✅ CLEAR MESSAGE FROM SESSION VIA AJAX
                                fetch('BookingController', {
                                    method: 'POST',
                                    headers: {
                                        'Content-Type': 'application/x-www-form-urlencoded',
                                    },
                                    body: 'action=clearTopupMessage'
                                })
                                        .then(() => {
                                            console.log('[DEBUG] Topup message cleared from session');
                                        })
                                        .catch(error => {
                                            console.error('[ERROR] Failed to clear topup message:', error);
                                        });
                            }

                            // ✅ UPDATE WALLET BALANCE DISPLAY
                            loadUserWalletBalance();
                        });

                        /**
                         * ✅ Load and update wallet balance from server
                         */
                        function loadUserWalletBalance() {
                            fetch('BookingController?action=getWalletBalance')
                                    .then(response => response.json())
                                    .then(data => {
                                        if (data.success) {
                                            const balanceElement = document.getElementById('walletBalanceAmount');
                                            if (balanceElement) {
                                                balanceElement.textContent = data.balance.toLocaleString('vi-VN') + ' VND';
                                                console.log('[DEBUG] Wallet balance updated:', data.balance);
                                            }
                                        }
                                    })
                                    .catch(error => {
                                        console.error('[ERROR] Failed to load wallet balance:', error);
                                    });
                        }

                        // ✅ Event Listeners
                        document.addEventListener('DOMContentLoaded', function () {
                            // Back button
                            const backBtn = document.getElementById('backBtn');
                            if (backBtn) {
                                backBtn.addEventListener('click', goToHome);
                            }

                            // Profile button
                            const profileBtn = document.getElementById('profileBtn');
                            if (profileBtn) {
                                profileBtn.addEventListener('click', goToProfile);
                            }

                            console.log('[DEBUG] Navigation buttons initialized');
                        }
                        );
        </script>
    </body>
</html>
