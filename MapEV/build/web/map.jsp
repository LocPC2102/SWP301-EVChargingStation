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
                --bs-green: #198754;
                --panel-width: 360px;
                --panel-height: 66vh;
                --shadow: 0 6px 24px rgba(0,0,0,0.18);
                --info-width: 420px;
                --sidebar-width: 72px;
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

            /* ========== LEFT SIDEBAR - Google Maps Style ========== */
            .left-sidebar {
                position: fixed;
                left: 10px;
                top: 15px;
                height: auto;
                width: var(--sidebar-width);
                background: white;
                box-shadow: var(--shadow);
                z-index: 1005;
                display: flex;
                flex-direction: column;
                align-items: center;
                padding: 16px 0;
                gap: 8px;
                border-radius: 10px;
            }

            .sidebar-btn {
                width: 48px;
                height: 48px;
                border-radius: 50%;
                border: none;
                background: white;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.2s ease;
                color: #333;
                font-size: 22px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            }

            .sidebar-btn:hover {
                background: #f8f9fa;
                transform: scale(1.05);
            }

            .sidebar-btn.active {
                background: var(--bs-green);
                color: white;
            }

            .sidebar-btn i {
                font-size: 24px;
            }

            .sidebar-divider {
                width: 40px;
                height: 1px;
                background: #e5e7eb;
                margin: 8px 0;
            }

            /* Mobile sidebar header */
            .mobile-sidebar-header {
                display: none;
            }

            /* Mobile sidebar user info */
            .mobile-sidebar-user-info {
                display: none;
            }

            /* Top Search Bar - adjusted for sidebar */
            .top-search-bar {
                position:fixed;
                top:16px;
                left: calc(var(--sidebar-width) + 16px);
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

            /* Dropdown panel - adjusted position */
            .dropdown-panel {
                position:fixed;
                z-index:1003;
                left: calc(var(--sidebar-width) + 18px);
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

            /* Info panel (right) with sticky header */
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
                display: flex;
                flex-direction: column;
            }
            .info-panel.show {
                right:0;
            }

            /* Sticky header for info panel */
            .info-sticky-header {
                position: sticky;
                top: 0;
                background: white;
                z-index: 10;
                box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            }

            .info-header {
                padding:14px 16px;
                border-bottom:1px solid #f5f5f5;
                display:flex;
                justify-content:space-between;
                align-items:center;
            }

            .info-station-name {
                padding: 12px 16px;
                font-size: 18px;
                font-weight: 800;
                color: #111;
                display: flex;
                align-items: center;
                gap: 8px;
                border-bottom: 1px solid #f5f5f5;
            }

            .info-scrollable {
                flex: 1;
                overflow-y: auto;
                scrollbar-width: none; /* Firefox */
                -ms-overflow-style: none; /* IE and Edge */
            }

            .info-scrollable::-webkit-scrollbar {
                display: none; /* Chrome, Safari, Opera */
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
                background: #e5e7eb;
                color: #9ca3af;
                cursor: not-allowed;
                box-shadow: none;
            }

            .book-btn.disabled:hover {
                transform: none;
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

            /* ========== BOOKING HIGHLIGHT STYLES ========== */
            .connector-box {
                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            }

            .connector-box.booking-active {
                background: linear-gradient(135deg, #fef8f1 0%, #fcecd6 100%) !important;
                border: 3px solid #e09856 !important;
                border-radius: 12px !important;
                box-shadow:
                    0 8px 24px rgba(224, 152, 86, 0.25),
                    0 0 0 4px rgba(224, 152, 86, 0.1),
                    inset 0 1px 0 rgba(255, 255, 255, 0.8) !important;
                transform: scale(1.02);
                position: relative;
                animation: bookingPulse 2s ease-in-out infinite;
            }

            .connector-box.booking-active::before {
                position: absolute;
                top: -8px;
                right: -8px;
                background: linear-gradient(135deg, #e09856, #eca86b);
                color: white;
                font-size: 10px;
                font-weight: 800;
                padding: 4px 10px;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(224, 152, 86, 0.4);
                letter-spacing: 0.5px;
                z-index: 10;
                animation: badgeBounce 2s ease-in-out infinite;
            }

            @keyframes bookingPulse {
                0%, 100% {
                    box-shadow:
                        0 8px 24px rgba(224, 152, 86, 0.25),
                        0 0 0 4px rgba(224, 152, 86, 0.1),
                        inset 0 1px 0 rgba(255, 255, 255, 0.8);
                }
                50% {
                    box-shadow:
                        0 12px 32px rgba(224, 152, 86, 0.35),
                        0 0 0 6px rgba(224, 152, 86, 0.15),
                        inset 0 1px 0 rgba(255, 255, 255, 0.8);
                }
            }

            @keyframes badgeBounce {
                0%, 100% {
                    transform: translateY(0) scale(1);
                }
                50% {
                    transform: translateY(-3px) scale(1.05);
                }
            }

            .connector-box.booking-active .status-badge {
                font-weight: 800 !important;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                box-shadow: 0 4px 12px rgba(224, 152, 86, 0.3) !important;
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

            /* Leaflet zoom control */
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

            /* Booking limit indicator */
            .booking-limit-indicator {
                position: fixed;
                top: 16px;
                left: calc(var(--sidebar-width) + 440px);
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
                border: none;
                cursor: pointer;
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

            /* Confirmation modal */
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

            /* Wallet balance */
            .wallet-balance-map {
                position: fixed;
                top: 16px;
                left: calc(var(--sidebar-width) + 700px);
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

            .wallet-balance-map.disabled {
                background: #6c757d;
                cursor: not-allowed;
                opacity: 0.7;
            }

            .wallet-balance-map.disabled:hover {
                transform: none;
                box-shadow: 0 6px 24px rgba(0,0,0,0.18);
            }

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

            .toast-container {
                position: fixed;
                bottom: 24px;
                left: 24px;
                z-index: 99999;
                display: flex;
                flex-direction: column;
                gap: 12px;
                pointer-events: none;
            }

            @media (max-width: 768px) {
                .toast-container {
                    top: 80px;
                    right: 16px;
                    left: auto;
                    bottom: auto;
                }
            }

            .toast {
                pointer-events: auto;
                background: rgba(255, 255, 255, 0.9);
                backdrop-filter: blur(10px);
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
                z-index: 99999;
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

            /* Pending status modal */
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
                display: block;
            }

            .pending-status-modal .modal-header {
                background: white;
                padding: 40px 24px 32px;
                border-bottom: 2px solid #e5e7eb;
                display: block;
                text-align: center;
                position: relative;
            }

            .pending-status-modal .warning-icon {
                font-size: 64px;
                color: #10b981;
                margin-bottom: 16px;
                display: block;
            }

            .pending-status-modal .modal-header h3 {
                font-size: 24px;
                font-weight: 700;
                color: #111827;
                margin: 0;
                display: block;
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

            .pending-status-modal .modal-body {
                padding: 32px 28px;
                background: white;
                display: block;
            }

            .pending-status-modal .modal-body p {
                font-size: 15px;
                color: #374151;
                line-height: 1.7;
                margin: 0 0 16px 0;
                display: block;
            }

            .pending-status-modal .modal-body p:last-of-type {
                margin-bottom: 12px;
            }

            .pending-status-modal .modal-body strong {
                color: #111827;
                font-weight: 600;
                display: inline;
            }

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

            .pending-status-modal .modal-footer {
                padding: 24px 28px;
                background: #f9fafb;
                border-top: 1px solid #e5e7eb;
                display: flex;
                justify-content: center;
                gap: 12px;
                flex-wrap: wrap;
            }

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
                display: inline-flex;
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

            /* Mobile sidebar - hidden on desktop */
            .mobile-sidebar {
                display: none;
            }

            .mobile-burger-btn {
                display: none;
            }

            /* ========== RESPONSIVE - MOBILE ========== */
            @media (max-width: 768px) {
                :root {
                    --sidebar-width: 0px;
                }

                /* Mobile burger button */
                .mobile-burger-btn {
                    display: flex;
                    position: fixed;
                    top: 16px;
                    left: 16px;
                    z-index: 1010;
                    width: 48px;
                    height: 48px;
                    border-radius: 10px;
                    border: none;
                    background: white;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    color: #333;
                    font-size: 24px;
                    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
                }

                /* Hide desktop sidebar, show mobile version */
                .left-sidebar {
                    transform: translateX(-100%);
                    transition: transform 0.3s ease;
                    z-index: 10000;
                    box-shadow: 4px 0 20px rgba(0,0,0,0.2);
                    width: 230px;
                    max-width: 85vw;
                    padding: 0;
                    top: 0;
                    left: 0;
                    height: 100vh;
                    border-radius: 0;
                    margin: 0;
                    overflow-y: auto;
                    align-items: stretch;
                }

                .left-sidebar.show {
                    transform: translateX(0);
                }

                /* Mobile sidebar header with close button */
                .mobile-sidebar-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 16px;
                    border-bottom: 1px solid #e5e7eb;
                    position: sticky;
                    top: 0;
                    background: white;
                    z-index: 10;
                }

                .mobile-sidebar-title {
                    font-size: 18px;
                    font-weight: 700;
                    color: #111;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                .mobile-close-btn {
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    border: none;
                    background: #f8f9fa;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    cursor: pointer;
                    transition: all 0.2s ease;
                }

                .mobile-close-btn:hover {
                    background: #e5e7eb;
                    transform: rotate(90deg);
                }

                .mobile-close-btn i {
                    font-size: 24px;
                    color: #333;
                }

                /* Mobile sidebar user info */
                .mobile-sidebar-user-info {
                    display: block;
                    padding: 16px;
                    background: linear-gradient(135deg, #10b981, #34d399);
                    color: white;
                }

                .mobile-info-row {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 10px 0;
                    border-bottom: 1px solid rgba(255,255,255,0.2);
                    transition: all 0.2s ease;
                }

                .mobile-info-row:last-child {
                    border-bottom: none;
                }

                .mobile-info-row:hover {
                    background: rgba(255,255,255,0.1);
                    padding-left: 8px;
                    padding-right: 8px;
                    border-radius: 8px;
                }

                .mobile-info-label {
                    font-size: 13px;
                    opacity: 0.9;
                    display: flex;
                    align-items: center;
                    gap: 6px;
                }

                .mobile-info-value {
                    font-size: 14px;
                    font-weight: 700;
                }

                /* Sidebar buttons in mobile */
                .left-sidebar .sidebar-btn {
                    width: 100%;
                    height: auto;
                    border-radius: 0;
                    justify-content: flex-start;
                    padding: 14px 16px;
                    box-shadow: none;
                    gap: 12px;
                    font-size: 15px;
                    border-bottom: 1px solid #f5f5f5;
                }

                .left-sidebar .sidebar-btn i {
                    font-size: 22px;
                }

                .left-sidebar .sidebar-btn::after {
                    content: attr(title);
                    font-size: 15px;
                    font-weight: 500;
                }

                .sidebar-divider {
                    width: 100%;
                    height: 8px;
                    background: #f5f5f5;
                    margin: 0;
                }

                /* Hide desktop indicators */
                .booking-limit-indicator,
                .wallet-balance-map {
                    display: none;
                }

                /* Top search bar */
                .top-search-bar {
                    left: 70px;
                    right: 16px;
                    max-width: none;
                }

                /* Dropdown panel */
                .dropdown-panel {
                    left: 10px;
                    right: 10px;
                    width: auto;
                }

                /* Info panel mobile */
                .info-panel {
                    width: 100%;
                    right: -100%;
                    height: 50vh;
                    top: auto;
                    bottom: 0;
                    border-radius: 20px 20px 0 0;
                }

                .info-panel.show {
                    right: 0;
                }

                /* Adjust zoom control */
                .leaflet-control-zoom {
                    bottom: 80px !important;
                    right: 16px !important;
                }

                body.info-open .leaflet-control-zoom {
                    bottom: calc(50vh + 20px) !important;
                    right: 16px !important;
                }

                .toast {
                    min-width: auto;
                    max-width: calc(100vw - 80px);
                    padding: 10px 14px;
                    border-radius: 10px;
                    gap: 8px;
                }

                .toast-icon {
                    width: 32px;
                    height: 32px;
                }

                .toast-icon svg {
                    width: 16px;
                    height: 16px;
                }

                .toast-title {
                    font-size: 13px;
                }

                .toast-message {
                    font-size: 11px;
                }

                .toast-close {
                    width: 24px;
                    height: 24px;
                }

                .toast-close svg {
                    width: 14px;
                    height: 14px;
                }
            }
        </style>
    </head>
    <body>
        <div id="toastContainer" class="toast-container"></div>
        <fmt:setLocale value="vi_VN" />

        <!-- ========== MOBILE BURGER BUTTON ========== -->
        <button id="mobileBurgerBtn" class="mobile-burger-btn">
            <i class='bx bx-menu'></i>
        </button>

        <!-- ========== LEFT SIDEBAR ========== -->
        <div class="left-sidebar" id="leftSidebar">
            <!-- Mobile header with close button -->
            <div class="mobile-sidebar-header">
                <div class="mobile-sidebar-title">
                    <span>EV Charging Map</span>
                </div>
                <button class="mobile-close-btn" id="mobileCloseBtn">
                    <i class='bx bx-x'></i>
                </button>
            </div>

            <!-- Mobile user info -->
            <c:if test="${not empty sessionScope.user and sessionScope.user.role == 'DRIVER'}">
                <div class="mobile-sidebar-user-info">
                    <div class="mobile-info-row" onclick="goToBookingHistory()" style="cursor: pointer;">
                        <div class="mobile-info-label">
                            <i class='bx bx-calendar-check'></i>
                            Today's Bookings
                        </div>
                        <div class="mobile-info-value" id="mobileSidebarBookingCount">-/-</div>
                    </div>

                    <c:choose>
                        <c:when test="${sessionScope.user.status == 'Active'}">
                            <div class="mobile-info-row" onclick="openTopupModal()" style="cursor: pointer;">
                                <div class="mobile-info-label">
                                    <i class='bx bx-wallet'></i>
                                    Wallet Balance
                                </div>
                                <div class="mobile-info-value" id="mobileSidebarWalletBalance">
                                    <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                                </div>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="mobile-info-row" onclick="showStatusError()" style="cursor: pointer; opacity: 0.7;">
                                <div class="mobile-info-label">
                                    <i class='bx bx-wallet'></i>
                                    Wallet Balance
                                </div>
                                <div class="mobile-info-value" id="mobileSidebarWalletBalance">
                                    <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>

            <!-- Desktop/Mobile navigation buttons -->
            <button class="sidebar-btn" onclick="goToHome()" title="Home">
                <i class='bx bx-home'></i>
            </button>

            <c:if test="${not empty sessionScope.user}">
                <button class="sidebar-btn" onclick="goToProfile()" title="Dashboard">
                    <i class='bx bx-grid-alt'></i>
                </button>
            </c:if>

            <div class="sidebar-divider"></div>

            <button id="menuBtn" class="sidebar-btn" aria-expanded="false" aria-controls="dropdownPanel" title="Filters">
                <i class='bx bx-filter-alt'></i>
            </button>

            <button id="locateBtn" class="sidebar-btn" title="My Location">
                <i class='bx bx-current-location'></i>
            </button>

        </div>

        <!-- Top Search Bar -->
        <div class="top-search-bar" id="topSearchBar">
            <span class="search-icon">🔍</span>
            <input id="topSearch" type="text" placeholder="Search for a location">
            <span id="clearSearch" class="clear-icon">✕</span>
        </div>

        <!-- Dropdown panel -->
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
                        <option value="CCS1">CCS1</option>
                        <option value="CCS2">CCS2</option>
                        <option value="CHAdeMO">CHAdeMO</option>
                        <option value="Type1">Type1</option>
                        <option value="Type2">Type2</option>

                    </select>
                </div>

                <div class="filter-row">
                    <label>Availability Status</label>
                    <select id="statusFilter">
                        <option value="all">All Status</option>
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                        <option value="Maintenance">Maintenance</option>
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

        <!-- Booking Limit Indicator - Desktop only -->
        <c:if test="${not empty sessionScope.user and sessionScope.user.role == 'DRIVER'}">
            <button id="bookingLimitIndicator" class="booking-limit-indicator" 
                    onclick="goToBookingHistory()" 
                    title="Click to view booking history">
                <i class='bx bx-calendar-check'></i> 
                <span>Today's Bookings:</span>
                <span class="booking-limit-badge" id="bookingLimitBadge">-/-</span>
            </button>
        </c:if>

        <!-- Wallet Balance - Desktop only -->
        <c:if test="${not empty sessionScope.user and sessionScope.user.role == 'DRIVER'}">
            <c:choose>
                <c:when test="${sessionScope.user.status == 'Active'}">
                    <button id="walletBalanceIndicator" class="wallet-balance-map" 
                            onclick="openTopupModal()" 
                            title="Click to top up wallet">
                        <i class='bx bx-wallet'></i>
                        <span class="wallet-balance-amount" id="walletBalanceAmount">
                            <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                        </span>
                    </button>
                </c:when>

                <c:otherwise>
                    <button id="walletBalanceIndicator" class="wallet-balance-map disabled" 
                            onclick="showStatusError()" 
                            title="Your account is not active">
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

        <!-- Info panel with sticky header -->
        <div id="infoPanel" class="info-panel" aria-hidden="true">
            <div class="info-sticky-header">
                <div class="info-header">
                    <div style="font-weight:800;">Station Info</div>
                    <button id="closeInfo" class="dropdown-close">×</button>
                </div>
                <div class="info-station-name" id="stationNameHeader">
                    <span>⚡</span>
                    <span id="stationNameText">Select a station</span>
                </div>
            </div>
            <div class="info-scrollable">
                <div id="infoContent" class="info-content">
                    <p style="color:#999;text-align:center;padding:28px 10px;">Click on a station marker to view details</p>
                </div>
            </div>
        </div>

        <!-- Booking Confirmation Modal -->
        <div id="bookingModal" class="booking-modal">
            <div class="booking-modal-content">
                <h3>✅ Confirm Booking</h3>
                <div id="bookingDetails"></div>
                <div class="booking-fee">Booking Fee: 5.000 VND</div>
                <div class="booking-modal-buttons">
                    <button class="confirm-booking-btn" onclick="confirmBooking()">Confirm Booking</button>
                    <button class="cancel-modal-btn" onclick="closeBookingModal()">Cancel</button>
                </div>
            </div>
        </div>

        <!-- Confirm Cancel Modal -->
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
                    <button class="confirm-modal-btn confirm-btn-back" onclick="closeConfirmCancelModal()">Keep Booking</button>
                    <button class="confirm-modal-btn confirm-btn-cancel" onclick="confirmCancellation()">Yes, Cancel Booking</button>
                </div>
            </div>
        </div>

        <!-- Wallet Topup Modal -->
        <div id="topupModal" class="booking-modal">
            <div class="booking-modal-content" style="max-width: 500px;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h3>Add Funds to Wallet</h3>
                    <button class="cancel-modal-btn" onclick="closeTopupModal()" style="width: auto; padding: 8px 16px;">×</button>
                </div>

                <form action="${pageContext.request.contextPath}/vnpay-payment" method="POST" id="topupForm">
                    <div style="margin-bottom: 24px;">
                        <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">Current Balance</label>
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
                        <small style="display: block; margin-top: 4px; color: #6b7280; font-size: 12px;">Minimum amount: 10,000 VND</small>
                    </div>

                    <div style="margin-bottom: 24px;">
                        <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">Quick Select</label>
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

        <!-- Pending Status Modal -->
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
                        // ========== SIDEBAR TOGGLE LOGIC ==========
                        const burgerBtn = document.getElementById('mobileBurgerBtn');
                        const leftSidebar = document.getElementById('leftSidebar');
                        const mobileCloseBtn = document.getElementById('mobileCloseBtn');

                        if (burgerBtn) {
                            burgerBtn.addEventListener('click', function (e) {
                                e.stopPropagation();
                                leftSidebar.classList.add('show');
                            });
                        }

                        if (mobileCloseBtn) {
                            mobileCloseBtn.addEventListener('click', function (e) {
                                e.stopPropagation();
                                leftSidebar.classList.remove('show');
                            });
                        }

                        // Stop propagation when clicking inside sidebar
                        if (leftSidebar) {
                            leftSidebar.addEventListener('click', function (e) {
                                // Only stop propagation, don't close
                                e.stopPropagation();
                            });
                        }

                        // Close sidebar when clicking outside (only on mobile)
                        document.addEventListener('click', function (e) {
                            if (window.innerWidth <= 768 && leftSidebar && leftSidebar.classList.contains('show')) {
                                leftSidebar.classList.remove('show');
                            }
                        });

                        // ========== ORIGINAL JAVASCRIPT - KHÔNG THAY ĐỔI ==========
                        let map, markers = [], userMarker = null;
                        let currentBookingData = null;
                        let userBookingLimit = {remaining: 2, limit: 2, used: 0};

                        function clearCoordinatesFromURL() {
                            const newUrl = window.location.origin + window.location.pathname;
                            window.history.replaceState(null, '', newUrl);
                        }

                        function removeTempMarkers() {
                            map.eachLayer(function (layer) {
                                if (layer instanceof L.CircleMarker && layer.options.fillColor === '#e09856') {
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
                            map = L.map('map', {zoomControl: false}).setView([10.8231, 106.6297], 11);
                            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {attribution: '© OpenStreetMap contributors'}).addTo(map);
                            L.control.zoom({position: 'bottomright'}).addTo(map);
                            loadStations();
                            loadUserBookingLimit();

                            map.on('click', function (e) {
                                const clickedMarker = e.originalEvent.target.closest('.leaflet-marker-icon');
                                if (!clickedMarker) {
                                    hideInfoPanel();
                                    const lat = e.latlng.lat.toFixed(6);
                                    const lng = e.latlng.lng.toFixed(6);
                                    const newUrl = window.location.origin + window.location.pathname + '?lat=' + lat + '&lng=' + lng;
                                    window.history.replaceState({lat: lat, lng: lng}, '', newUrl);
                                    removeTempMarkers();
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
                                        return r.text();
                                    })
                                    .then(text => {
                                        console.log('[DEBUG] Raw JSON response (first 500 chars):', text.substring(0, 500));
                                        if (text.includes('"bookingFee"')) {
                                            console.log('[SUCCESS] ✅ bookingFee field found in JSON response');
                                        } else {
                                            console.error('[ERROR] ❌ bookingFee field NOT found in JSON response');
                                        }

                                        const data = JSON.parse(text);
                                        console.log('[DEBUG] Parsed stations count:', data.length);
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

                        function addMarker(station, index) {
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
                                bookingFee: parseFloat(station.bookingFee) || 0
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

                        function showStationInfo(station) {
                            // Update sticky header station name
                            const stationNameEl = document.getElementById('stationNameText');
                            if (stationNameEl) {
                                stationNameEl.textContent = station.name || 'Station';
                            }

                            const summaryParts = (station.connectorSummary || '0/0').split('/');
                            const chargingCount = summaryParts[0] || '0';
                            const totalCount = summaryParts[1] || '0';
                            const isStationInactive = station.status === 'Inactive' || station.status === 'Maintenance';

                            let connectorsHtml = '';
                            if (isStationInactive) {
                                connectorsHtml = '<div style="background:#fee2e2;padding:16px;border-radius:8px;text-align:center;border-left:4px solid #dc3545;">' +
                                        '<div style="font-size:18px;margin-bottom:8px;">⚠️</div>' +
                                        '<div style="font-size:14px;color:#991b1b;font-weight:600;">Station Unavailable</div>' +
                                        '<div style="font-size:13px;color:#7f1d1d;margin-top:4px;">This station is currently ' + station.status.toLowerCase() + '.</div>' +
                                        '</div>';
                            } else if (station.connectors && station.connectors.length > 0) {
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
                                        const startTime = new Date(conn.startTime);
                                        const chargingMinutes = Math.floor((now - startTime) / (1000 * 60));
                                        const hours = Math.floor(chargingMinutes / 60);
                                        const minutes = chargingMinutes % 60;
                                        if (hours > 0) {
                                            timeInfo = '<div style="color:#3b82f6;font-size:12px;margin-top:4px;">⚡ Charging for: ' + hours + 'h ' + minutes + 'm</div>';
                                        } else {
                                            timeInfo = '<div style="color:#3b82f6;font-size:12px;margin-top:4px;">⚡ Charging for: ' + minutes + ' minutes</div>';
                                        }
                                    } else if (conn.status === 'Booking' && conn.bookingStartTime && conn.bookingEndTime) {
                                        const startTime = new Date(conn.bookingStartTime);
                                        const endTime = new Date(conn.bookingEndTime);
                                        const formatTime = (date) => {
                                            return date.toLocaleTimeString('en-US', {
                                                hour: '2-digit',
                                                minute: '2-digit',
                                                hour12: false
                                            });
                                        };
                                        const remainingMinutes = Math.floor((endTime - now) / (1000 * 60));
                                        timeInfo = '<div style="color:#fd7e14;font-size:12px;margin-top:4px;">📅 Reserved: ' + formatTime(startTime) + ' - ' + formatTime(endTime);
                                        if (remainingMinutes > 0) {
                                            timeInfo += ' (' + remainingMinutes + ' min left)';
                                        } else {
                                            timeInfo += ' (Expired)';
                                        }
                                        timeInfo += '</div>';
                                    }

                                    let actionButton = '';
                                    const isAvailable = conn.status === 'Available';
                                    const isBooked = conn.status === 'Booking';
                                    const isUserActive = '${sessionScope.user.status}' === 'Active';
                                    if (isAvailable) {
                                        if (isUserActive) {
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
                                                    stationBookingFee +
                                                    ')">Book Now</button>';
                                        } else {
                                            actionButton = '<button class="book-btn disabled" onclick="showStatusError()" style="cursor: not-allowed; opacity: 0.6;">Book Now</button>';
                                        }
                                    } else if (isBooked) {
                                        actionButton = '<button class="cancel-btn" id="btn-' + conn.connectorId + '" onclick="checkAndCancelBooking(\'' + conn.connectorId + '\')" style="display:none;">Cancel Booking</button>' +
                                                '<button class="book-btn disabled" disabled style="opacity:0.5;cursor:not-allowed;">Booked</button>';
                                        setTimeout(() => checkBookingOwnership(conn.connectorId), 100);
                                    }

                                    // Debug log
                                    if (conn.status === 'Booking' || conn.status === 'Charging') {
                                        console.log('[DEBUG] Connector ' + conn.connectorId + ' status:', conn.status);
                                    }

                                    let connectorStyle = 'padding:10px;border-radius:8px;margin-bottom:8px;';

                                    if (conn.status === 'Booking') {
                                        connectorStyle += 'background:#fef0e6;border:4px solid #e09856 !important;box-shadow:0 4px 12px rgba(224, 152, 86, 0.25);';
                                    } else if (conn.status === 'Charging') {
                                        connectorStyle += 'background:#e6f2ff;border:4px solid #3b82f6 !important;box-shadow:0 4px 12px rgba(59, 130, 246, 0.25);';
                                    } else {
                                        connectorStyle += 'background:#fbfbfb;border:1px solid #e5e7eb;';
                                    }

                                    connectorsHtml += '<div data-connector-id="' + conn.connectorId + '" class="connector-box" style="' + connectorStyle + '">' +
                                            '<div style="display:flex;justify-content:space-between;align-items:center;font-weight:700;">' +
                                            (conn.chargingType || 'Unknown') + poleName + power +
                                            '<span class="status-badge" style="font-size:12px;padding:4px 8px;border-radius:9px;background:' + getStatusColor(conn.status) + ';color:#fff;">' +
                                            (conn.status || 'Available') + '</span></div>' +
                                            '<div style="color:#666;margin-top:6px;">' + (conn.typeDescription || 'No description') + '</div>' +
                                            '<div style="color:#666;margin-top:6px;">Price: ' + (conn.basePricePerKWH ? conn.basePricePerKWH.toLocaleString('vi-VN') : 'N/A') + ' VND/kWh</div>' +
                                            (conn.position ? '<div style="color:#888;font-size:12px;margin-top:4px;">Position: ' + conn.position + '</div>' : '') +
                                            timeInfo +
                                            '<div style="margin-top:8px;">' + actionButton + '</div>' +
                                            '</div>';
                                });
                                connectorsHtml += '<div style="background:#e8f5e9;padding:12px;border-radius:8px;margin-top:12px;border-left:4px solid #2e7d32;">' +
                                        '<div style="font-size:13px;color:#1b5e20;font-weight:600;display:flex;align-items:center;gap:8px;">' +
                                        '<span style="font-size:18px;">💳</span>' +
                                        '<span>Booking Fee: ' + stationBookingFee.toLocaleString('vi-VN') + ' VND</span>' +
                                        '</div>' +
                                        '<div style="font-size:11px;color:#2e7d32;margin-top:4px;margin-left:26px;">Valid for 30 minutes</div>' +
                                        '</div>';
                            } else {
                                connectorsHtml = '<div style="color:#999;padding:18px;text-align:center;">No connector info</div>';
                            }

                            const html = '<div class="info-item"><div class="info-label">Address</div><div class="info-value">' + (station.address || '') + '</div></div>' +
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

                        function varColor(name) {
                            return getComputedStyle(document.documentElement).getPropertyValue(name) || '#198754';
                        }

                        function positionDropdown() {
                            const bar = document.getElementById('topSearchBar');
                            const panel = document.getElementById('dropdownPanel');
                            if (!bar || !panel)
                                return;
                            const rect = bar.getBoundingClientRect();
                            const desiredLeft = rect.left;
                            const left = Math.max(10, desiredLeft);
                            panel.style.left = left + 'px';
                            panel.style.top = (rect.bottom + 8) + 'px';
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
                                btn.setAttribute('aria-expanded', 'true');
                            } else {
                                panel.classList.remove('show');
                                panel.setAttribute('aria-hidden', 'true');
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
                            document.addEventListener('keydown', function (e) {
                                if (e.key === 'Escape')
                                    toggleDropdown(false);
                            });
                            try {
                                locateUser();
                            } catch (e) {
                            }
                        });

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

                        function getStatusColor(status) {
                            switch (status) {
                                case 'Available':
                                    return '#198754';
                                case 'Booking':
                                    return '#e09856';
                                case 'Charging':
                                    return '#3b82f6';
                                case 'Unavailable':
                                    return '#6c757d';
                                case 'Maintenance':
                                    return '#6c757d';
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
                                    '• You can only have ONE active booking at a time<br>' +
                                    '• Arrive within 30 minutes to get your booking limit refunded<br>' +
                                    '• Cancel or miss the time window = NO refund' +
                                    '</div>';
                            document.getElementById('bookingDetails').innerHTML = detailsHtml;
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
                                            showToast('Booking Confirmed',
                                                    'Your booking has been successfully created.<br><br>' +
                                                    '• Booking fee: ' + bookingFee.toLocaleString('vi-VN') + ' VND deducted<br>' +
                                                    '• Valid for: 30 minutes<br>' +
                                                    '• Arrive on time and charge to get your limit refunded!',
                                                    'success');
                                            closeBookingModal();
                                            loadUserBookingLimit();
                                            updateConnectorUIAfterBooking(connectorId);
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

                        function checkAndCancelBooking(connectorId) {
                            console.log('[DEBUG] ===== CHECK AND CANCEL BOOKING =====');
                            console.log('[DEBUG] connectorId:', connectorId);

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
                                            const bookingId = String(booking.bookingId).trim();
                                            const bookingFee = parseFloat(booking.bookingFee) || 0;

                                            console.log('[DEBUG] Extracted bookingId:', bookingId);
                                            console.log('[DEBUG] bookingId length:', bookingId.length);
                                            console.log('[DEBUG] bookingFee:', bookingFee);

                                            const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
                                            if (!uuidRegex.test(bookingId)) {
                                                console.error('[ERROR] Invalid bookingId format:', bookingId);
                                                showToast('Error', 'Invalid booking ID format', 'error');
                                                return;
                                            }

                                            currentCancelData = {
                                                bookingId: bookingId,
                                                connectorId: connectorId,
                                                bookingFee: bookingFee
                                            };

                                            console.log('[DEBUG] currentCancelData updated:', currentCancelData);

                                            const feeElement = document.getElementById('modalCancelBookingFee');
                                            if (feeElement) {
                                                feeElement.textContent = bookingFee.toLocaleString('vi-VN') + ' VND';
                                                console.log('[DEBUG] Modal fee element updated');
                                            }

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

                        function closeConfirmCancelModal() {
                            console.log('[DEBUG] Closing cancel modal');
                            document.getElementById('confirmCancelModal').classList.remove('show');
                            currentCancelData = {
                                bookingId: null,
                                connectorId: null,
                                bookingFee: 0
                            };
                            console.log('[DEBUG] currentCancelData reset:', currentCancelData);
                        }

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

                            closeConfirmCancelModal();
                            cancelBooking(bookingId, connectorId);
                        }

                        function cancelBooking(bookingId, connectorId) {
                            console.log('[DEBUG] ===== CANCEL BOOKING =====');
                            console.log('[DEBUG] bookingId parameter:', bookingId);
                            console.log('[DEBUG] connectorId parameter:', connectorId);

                            if (!bookingId || !connectorId) {
                                console.error('[ERROR] Missing bookingId or connectorId');
                                showToast('Error', 'Invalid booking data.', 'error');
                                return;
                            }

                            const trimmedBookingId = String(bookingId).trim();
                            console.log('[DEBUG] Trimmed bookingId:', trimmedBookingId);
                            console.log('[DEBUG] bookingId length:', trimmedBookingId.length);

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

                                            loadUserBookingLimit();
                                            updateConnectorUIAfterCancellation(connectorId);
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

                        function updateConnectorUIAfterCancellation(connectorId) {
                            if (!connectorId) {
                                console.error('[ERROR] connectorId is null or undefined in updateConnectorUIAfterCancellation');
                                return;
                            }

                            console.log('[DEBUG] Updating UI after cancellation for connector:', connectorId);

                            const connectorElements = document.querySelectorAll('[data-connector-id]');

                            connectorElements.forEach(element => {
                                if (element.getAttribute('data-connector-id') === connectorId) {
                                    const statusBadge = element.querySelector('.status-badge');
                                    if (statusBadge) {
                                        statusBadge.textContent = 'Available';
                                        statusBadge.style.background = '#198754';
                                        console.log('[DEBUG] Status badge updated to Available');
                                    }

                                    // Update connector box style (background, border, shadow)
                                    element.style.background = '#fbfbfb';
                                    element.style.border = '1px solid #e5e7eb';
                                    element.style.boxShadow = 'none';
                                    console.log('[DEBUG] Connector box style updated to Available');

                                    const stationName = element.getAttribute('data-station-name') || 'Station';
                                    const poleName = element.getAttribute('data-pole-name') || 'N/A';
                                    const connectorType = element.getAttribute('data-connector-type') || 'Unknown';
                                    const maxPowerKW = element.getAttribute('data-max-power-kw') || 0;
                                    const pricePerKWH = element.getAttribute('data-price-per-kwh') || 0;
                                    const bookingFee = element.getAttribute('data-booking-fee') || 0;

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

                                    if (element.classList.contains('booking-active')) {
                                        element.classList.remove('booking-active');
                                        console.log('[DEBUG] Removed booking-active class');
                                    }
                                }
                            });

                            console.log('[DEBUG] Connector UI update completed for:', connectorId);
                        }

                        function updateConnectorUIAfterBooking(connectorId) {
                            if (!connectorId) {
                                console.error('[ERROR] connectorId is null or undefined in updateConnectorUIAfterBooking');
                                return;
                            }
                            const connectorElements = document.querySelectorAll('[data-connector-id]');
                            connectorElements.forEach(element => {
                                if (element.getAttribute('data-connector-id') === connectorId) {
                                    // Update status badge
                                    const statusBadge = element.querySelector('.status-badge');
                                    if (statusBadge) {
                                        statusBadge.textContent = 'Booking';
                                        statusBadge.style.background = '#e09856';
                                    }

                                    // Update connector box style (background, border, shadow)
                                    element.style.background = '#fef0e6';
                                    element.style.border = '4px solid #e09856';
                                    element.style.boxShadow = '0 4px 12px rgba(224, 152, 86, 0.25)';
                                    console.log('[DEBUG] Connector box style updated to Booking');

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
                                            if (cancelBtn) {
                                                cancelBtn.style.display = 'inline-block';
                                                cancelBtn.textContent = 'Cancel Booking';
                                            }
                                            if (bookedBtn) {
                                                bookedBtn.style.display = 'none';
                                            }
                                        } else {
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

                        function updateBookingLimitDisplay() {
                            const indicator = document.getElementById('bookingLimitIndicator');
                            const badge = document.getElementById('bookingLimitBadge');
                            const mobileSidebarCount = document.getElementById('mobileSidebarBookingCount');

                            if (!indicator || !badge)
                                return;

                            const remaining = userBookingLimit.remaining;
                            const limit = userBookingLimit.limit;
                            const used = userBookingLimit.used;

                            badge.textContent = remaining + '/' + limit;

                            // Update mobile sidebar count
                            if (mobileSidebarCount) {
                                mobileSidebarCount.textContent = remaining + '/' + limit;
                            }

                            indicator.title = `You have ${remaining} booking(s) remaining today. Used: ${used}/${limit}. Click to view history.`;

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
                            modal.classList.add('show');
                        }

                        function closePendingStatusModal() {
                            const modal = document.getElementById('pendingStatusModal');
                            modal.classList.remove('show');
                        }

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

                        function initBookingHighlight() {
                            function updateBookingHighlights() {
                                const connectorBoxes = document.querySelectorAll('.connector-box');

                                connectorBoxes.forEach(function (box) {
                                    const statusBadge = box.querySelector('.status-badge');

                                    if (statusBadge) {
                                        const bgColor = statusBadge.style.background || statusBadge.style.backgroundColor || '';

                                        const isBooking = bgColor.includes('#e09856') ||
                                                bgColor.includes('rgb(224, 152, 86)') ||
                                                bgColor.includes('224, 152, 86');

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

                            updateBookingHighlights();

                            const observer = new MutationObserver(function (mutations) {
                                updateBookingHighlights();
                            });

                            const infoPanel = document.getElementById('infoContent');
                            if (infoPanel) {
                                observer.observe(infoPanel, {
                                    childList: true,
                                    subtree: true,
                                    attributes: true,
                                    attributeFilter: ['style']
                                });
                            }

                            setInterval(updateBookingHighlights, 500);
                            console.log('[HIGHLIGHT] Booking highlight observer initialized');
                        }

                        if (document.readyState === 'loading') {
                            document.addEventListener('DOMContentLoaded', initBookingHighlight);
                        } else {
                            initBookingHighlight();
                        }

                        function openTopupModal() {
                            const modal = document.getElementById('topupModal');
                            if (!modal)
                                return;

                            modal.style.display = 'flex';

                            const amount = document.getElementById('topupAmount');
                            if (amount)
                                amount.value = '';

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

                        function closeTopupModal() {
                            const modal = document.getElementById('topupModal');
                            if (!modal)
                                return;

                            modal.style.display = 'none';
                            console.log('[DEBUG] Topup modal closed');
                        }

                        function formatCurrency(value) {
                            return value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
                        }

                        function unformatCurrency(value) {
                            return value.replace(/\./g, '');
                        }

                        function setAmount(amount) {
                            const input = document.getElementById('topupAmount');
                            if (!input)
                                return;

                            input.value = formatCurrency(amount);

                            console.log('[DEBUG] Quick amount selected:', amount);
                        }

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

                                    input.value = amount;
                                    return true;
                                });
                            }
                        });

                        document.addEventListener('DOMContentLoaded', function () {
                            const topupSuccess = '${sessionScope.topupSuccess}';

                            if (topupSuccess && topupSuccess !== '' && topupSuccess !== 'null') {
                                console.log('[DEBUG] Found topup success message:', topupSuccess);

                                setTimeout(function () {
                                    showToast('Wallet Topup Successful', topupSuccess, 'success');
                                    console.log('[DEBUG] Topup success toast displayed');
                                }, 300);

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

                            loadUserWalletBalance();
                        });

                        function loadUserWalletBalance() {
                            fetch('BookingController?action=getWalletBalance')
                                    .then(response => response.json())
                                    .then(data => {
                                        if (data.success) {
                                            const balanceElement = document.getElementById('walletBalanceAmount');
                                            const mobileSidebarBalance = document.getElementById('mobileSidebarWalletBalance');

                                            if (balanceElement) {
                                                balanceElement.textContent = data.balance.toLocaleString('vi-VN') + ' VND';
                                                console.log('[DEBUG] Wallet balance updated:', data.balance);
                                            }

                                            if (mobileSidebarBalance) {
                                                mobileSidebarBalance.textContent = data.balance.toLocaleString('vi-VN') + ' VND';
                                            }
                                        }
                                    })
                                    .catch(error => {
                                        console.error('[ERROR] Failed to load wallet balance:', error);
                                    });
                        }
        </script>
    </body>
</html>
