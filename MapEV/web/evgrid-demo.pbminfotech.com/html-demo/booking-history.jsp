<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Booking History - EVGrid</title>

        <!-- Boxicons CSS -->
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                color: #333;
            }

            /* ===== FIX: Match sidebar width from profile-manage-sidebar.jsp ===== */
            .app-container {
                display: flex;
                min-height: 100vh;
            }

            /* ===== MAIN CONTENT - ADD LEFT MARGIN FOR SIDEBAR ===== */
            .main-content {
                flex: 1;
                margin-left: 256px; /* Match sidebar width */
                display: flex;
                flex-direction: column;
                min-height: 100vh;
                margin-top: 80px;
            }

            .content-wrapper {
                padding: 32px 0px;
                max-width: 1400px;
                width: 100%;
                margin: 0 auto;
            }

            /* ===== TOP PAGE HEADER (STICKY) ===== */
            .page-header-top {
                background: white;
                padding: 20px 32px;
                border-bottom: 1px solid #e5e7eb;
                display: flex;
                align-items: center;
                justify-content: space-between;
                position: sticky;
                top: 0;
                z-index: 100;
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
                font-size: 24px;
                font-weight: 700;
                color: #1f2937;
                margin: 0;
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

            /* ===== BOOKING CARDS ===== */
            .booking-section {
                background: white;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                max-width: 1200px; /* Thêm dòng này để giới hạn chiều rộng */
                margin: 0 auto; /* Thêm dòng này để căn giữa */
            }

            .booking-card {
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 16px;
                background: #f9fafb;
                border-left: 5px solid #10b981;
                transition: all 0.2s;
            }

            .booking-card:hover {
                box-shadow: 0 8px 24px rgba(0,0,0,0.12);
                transform: translateY(-2px);
            }

            .booking-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                padding-bottom: 16px;
                border-bottom: 1px solid #e5e7eb;
            }

            .booking-id {
                font-weight: 600;
                color: #111827;
                font-size: 18px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .booking-status {
                padding: 6px 14px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                text-transform: capitalize;
            }

            .status-active {
                background: linear-gradient(135deg, #ecfdf5, #d1fae5);
                color: #059669;
                border: 1px solid #10b981;
            }
            .status-confirmed {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0); /* Xanh lá nhạt */
                color: #065f46; /* Xanh lá đậm */
                border: 1px solid #10b981; /* Viền xanh lá */
            }
            .status-completed {
                background: #d1fae5;
                color: #065f46;
                border: 1px solid #10b981;
            }
            .status-cancelled {
                background: #fee2e2;
                color: #991b1b;
                border: 1px solid #ef4444;
            }
            .status-expired {
                background: #fff3cd;
                color: #856404;
                border: 1px solid #ffc107;
            }
            .status-system_cancelled {
                background: linear-gradient(135deg, #e0e7ff, #c7d2fe);
                color: #3730a3;
                border: 1px solid #6366f1;
            }
            .booking-details {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 16px;
                margin-bottom: 16px;
            }

            .detail-item {
                display: flex;
                flex-direction: column;
            }

            .detail-label {
                font-size: 12px;
                font-weight: 600;
                color: #6b7280;
                margin-bottom: 6px;
                display: flex;
                align-items: center;
                gap: 6px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .detail-value {
                font-size: 15px;
                color: #111827;
                font-weight: 500;
            }

            .booking-actions {
                display: flex;
                gap: 12px;
                margin-top: 16px;
                padding-top: 16px;
                border-top: 1px solid #e5e7eb;
            }

            .action-btn {
                padding: 10px 20px;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s;
            }

            .btn-cancel {
                background: #dc2626;
                color: white;
            }

            .btn-cancel:hover {
                background: #b91c1c;
                transform: scale(1.02);
            }

            /* ===== EMPTY STATE ===== */
            .no-bookings {
                text-align: center;
                padding: 80px 40px;
                background: white;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .empty-icon {
                font-size: 80px;
                margin-bottom: 24px;
                opacity: 0.7;
            }

            .empty-title {
                font-size: 24px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 12px;
            }

            .empty-text {
                color: #6b7280;
                font-size: 16px;
                line-height: 1.6;
                margin-bottom: 24px;
            }

            .empty-text a {
                color: #10b981;
                text-decoration: none;
                font-weight: 600;
                border-bottom: 2px solid #10b981;
                transition: all 0.2s;
            }

            .empty-text a:hover {
                color: #059669;
                border-bottom-color: #059669;
            }

            /* ===== SUCCESS/ERROR MESSAGES ===== */
            .success-msg {
                background: #d1fae5;
                border: 1px solid #a7f3d0;
                color: #065f46;
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 24px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: 500;
            }

            .error-msg {
                background: #fee2e2;
                border: 1px solid #fca5a5;
                color: #991b1b;
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 24px;
                display: flex;
                align-items: center;
                gap: 10px;
                font-weight: 500;
            }

            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    margin-top: 140px;
                    width: 100%;
                    padding: 0;
                }

                .content-wrapper {
                    padding: 24px;
                }

                .booking-details {
                    grid-template-columns: repeat(2, 1fr);
                }
            }


            /* ===== TOAST CONTAINER ===== */
            #toastContainer {
                position: fixed;
                top: 100px;
                right: 24px;
                z-index: 10000;
                display: flex;
                flex-direction: column;
                gap: 12px;
            }

            .toast {
                background: white;
                border-radius: 12px;
                padding: 16px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
                display: flex;
                align-items: center;
                gap: 12px;
                min-width: 320px;
                max-width: 480px;
                animation: toastSlideIn 0.3s ease-out;
            }

            .toast.toast-error {
                border-left: 4px solid #dc2626;
            }

            .toast.toast-hiding {
                animation: toastSlideOut 0.3s ease-out forwards;
            }

            @keyframes toastSlideIn {
                from {
                    opacity: 0;
                    transform: translateX(100%);
                }
                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }

            @keyframes toastSlideOut {
                to {
                    opacity: 0;
                    transform: translateX(100%);
                }
            }

            .toast-icon {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: #d1fae5;
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
            }

            .toast-icon.error {
                background: #fee2e2;
            }

            .toast-icon svg {
                width: 20px;
                height: 20px;
                color: #10b981;
            }

            .toast-icon.error svg {
                color: #dc2626;
            }

            .toast-content {
                flex: 1;
            }

            .toast-title {
                font-weight: 600;
                color: #111827;
                margin: 0 0 4px 0;
                font-size: 14px;
            }

            .toast-message {
                font-size: 13px;
                color: #6b7280;
                margin: 0;
            }

            .toast-close {
                background: none;
                border: none;
                cursor: pointer;
                padding: 4px;
                color: #9ca3af;
                transition: color 0.2s;
            }

            .toast-close:hover {
                color: #374151;
            }

            .toast-close svg {
                width: 16px;
                height: 16px;
            }

            .toast-progress {
                position: absolute;
                bottom: 0;
                left: 0;
                height: 3px;
                background: #10b981;
                border-radius: 0 0 12px 12px;
                animation: progressShrink 8s linear forwards;
            }

            .toast-progress.error {
                background: #dc2626;
            }

            @keyframes progressShrink {
                from {
                    width: 100%;
                }
                to {
                    width: 0%;
                }
            }

            /* ===== CONFIRMATION MODAL ===== */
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

            /* ===== FILTER BAR ===== */
            .filter-bar {
                background: white;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                max-width: 1200px;
                margin: 0 auto 24px auto;
            }

            .filter-form {
                display: flex;
                gap: 16px;
                align-items: flex-end;
                flex-wrap: wrap;
            }

            .filter-group {
                flex: 1;
                min-width: 200px;
                display: flex;
                flex-direction: column;
                gap: 8px;
            }

            .filter-label {
                font-size: 13px;
                font-weight: 600;
                color: #374151;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .filter-select,
            .filter-input {
                padding: 10px 14px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #374151;
                background: white;
                transition: all 0.2s;
            }

            .filter-select:focus,
            .filter-input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .filter-actions {
                display: flex;
                gap: 12px;
                align-items: flex-end;
            }

            .btn-filter {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 20px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                white-space: nowrap;
            }

            .btn-filter:hover {
                background: linear-gradient(135deg, #059669, #047857);
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            .btn-clear {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 20px;
                background: #f3f4f6;
                color: #374151;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.2s;
                text-decoration: none;
                white-space: nowrap;
            }

            .btn-clear:hover {
                background: #e5e7eb;
            }

            @media (max-width: 768px) {
                .filter-form {
                    flex-direction: column;
                }

                .filter-group {
                    width: 100%;
                }

                .filter-actions {
                    width: 100%;
                    flex-direction: column;
                }

                .btn-filter,
                .btn-clear {
                    width: 100%;
                    justify-content: center;
                }
            }

            /* ===== DATE RANGE INPUTS ===== */
            .date-range-group {
                display: flex;
                gap: 8px;
                align-items: center;
            }

            .filter-input[type="date"] {
                flex: 1;
                min-width: 140px;
            }

            .date-separator {
                color: #9ca3af;
                font-weight: 500;
                font-size: 14px;
            }

            @media (max-width: 768px) {
                .date-range-group {
                    flex-direction: column;
                    align-items: stretch;
                }

                .date-separator {
                    text-align: center;
                }
            }

            /* ===== PAGINATION STYLES ===== */
            .pagination-container {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin: 24px 24px 0 24px;
                padding: 20px 24px;
                background: white;
                border-radius: 16px;
                border-top: 1px solid #e5e7eb;
                flex-wrap: wrap;
                gap: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .pagination-info {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
            }

            .pagination-controls {
                display: flex;
                gap: 8px;
                align-items: center;
            }

            .page-btn {
                min-width: 40px;
                height: 40px;
                display: flex;
                align-items: center;
                justify-content: center;
                border: 1px solid #d1d5db;
                background: white;
                color: #374151;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                text-decoration: none;
                transition: all 0.3s ease;
                cursor: pointer;
                padding: 0 12px;
            }

            .page-btn:hover {
                background: #f9fafb;
                border-color: #10b981;
                color: #10b981;
            }

            .page-btn.active {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border-color: #10b981;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }

            .page-btn i {
                font-size: 18px;
            }

            .jump-to-page {
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .jump-to-page span {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
            }

            .jump-to-page input {
                width: 60px;
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                text-align: center;
            }

            .jump-to-page input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .jump-btn {
                padding: 8px 16px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .jump-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            @media (max-width: 768px) {
                .pagination-container {
                    flex-direction: column;
                    align-items: stretch;
                    gap: 16px;
                    padding: 20px 16px;
                }

                .pagination-info,
                .jump-to-page {
                    justify-content: center;
                    text-align: center;
                    width: 100%;
                }

                .pagination-controls {
                    justify-content: center;
                    flex-wrap: wrap;
                }

                .page-btn {
                    min-width: 38px;
                    height: 38px;
                    font-size: 13px;
                }
            }
        </style>
    </head>
    <body>
        <fmt:setLocale value="vi_VN" />
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="bookings" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>
            <c:set var="pageTitle" value="Booking History" scope="request"/>
            <%@ include file="profile-manage-header.jsp" %>
            <!-- Main Content -->
            <div class="main-content">
                <div class="content-wrapper">
                    <!-- Success/Error Messages -->
                    <c:if test="${not empty error}">
                        <div class="error-msg">
                            <svg width="20" height="20" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z"/>
                            </svg>
                            ${error}
                        </div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">
                            <svg width="20" height="20" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/>
                            </svg>
                            ${SUCCESS}
                        </div>
                        <c:remove var="SUCCESS" scope="session"/>
                    </c:if>

                    <!-- Bookings Section -->
                    <div class="filter-bar">
                        <form method="get" action="${pageContext.request.contextPath}/ViewBookingHistoryController" class="filter-form">
                            <!-- Station Name Search -->
                            <div class="filter-group">
                                <label class="filter-label">
                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                                    <circle cx="12" cy="10" r="3"/>
                                    </svg>
                                    Station Name
                                </label>
                                <input 
                                    type="text" 
                                    name="searchStation" 
                                    class="filter-input"
                                    placeholder="Search by station name..."
                                    value="${currentSearchStation}"
                                    >
                            </div>

                            <!-- Status Filter -->
                            <div class="filter-group">
                                <label class="filter-label">
                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                    <circle cx="12" cy="12" r="10"/>
                                    <path d="M12 6v6l4 2"/>
                                    </svg>
                                    Status
                                </label>
                                <select name="statusFilter" class="filter-select">
                                    <option value="all" ${empty currentStatusFilter or currentStatusFilter == 'all' ? 'selected' : ''}>All Status</option>
                                    <option value="Active" ${currentStatusFilter == 'Active' ? 'selected' : ''}>Active</option>
                                    <option value="Confirmed" ${currentStatusFilter == 'Confirmed' ? 'selected' : ''}>Confirmed</option>
                                    <option value="Completed" ${currentStatusFilter == 'Completed' ? 'selected' : ''}>Completed</option>
                                    <option value="Cancelled" ${currentStatusFilter == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                                    <option value="Expired" ${currentStatusFilter == 'Expired' ? 'selected' : ''}>Expired</option>
                                </select>
                            </div>

                            <!-- ✅ NEW: Date Range Filter (From - To) -->
                            <div class="filter-group">
                                <label class="filter-label">
                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"/>
                                    <line x1="16" y1="2" x2="16" y2="6"/>
                                    <line x1="8" y1="2" x2="8" y2="6"/>
                                    <line x1="3" y1="10" x2="21" y2="10"/>
                                    </svg>
                                    Date Range
                                </label>
                                <div class="date-range-group">
                                    <input 
                                        type="date" 
                                        name="fromDate" 
                                        class="filter-input"
                                        placeholder="From date"
                                        value="${currentFromDate}"
                                        max="${currentToDate}"
                                        >
                                    <span class="date-separator">to</span>
                                    <input 
                                        type="date" 
                                        name="toDate" 
                                        class="filter-input"
                                        placeholder="To date"
                                        value="${currentToDate}"
                                        min="${currentFromDate}"
                                        >
                                </div>
                            </div>

                            <!-- Actions -->
                            <div class="filter-actions">
                                <button type="submit" class="btn-filter">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                    <path d="M22 3H2l8 9.46V19l4 2v-8.54L22 3z"/>
                                    </svg>
                                    Filter
                                </button>
                                <a href="${pageContext.request.contextPath}/ViewBookingHistoryController" class="btn-clear">
                                    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                    <line x1="18" y1="6" x2="6" y2="18"/>
                                    <line x1="6" y1="6" x2="18" y2="18"/>
                                    </svg>
                                    Clear
                                </a>
                            </div>
                        </form>
                    </div>

                    <!-- Bookings Section -->
                    <div class="booking-section">
                        <c:choose>
                            <c:when test="${not empty bookings}">
                                <c:forEach var="booking" items="${bookings}">
                                    <div class="booking-card">
                                        <div class="booking-header">
                                            <div class="booking-id">
                                                <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                <path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                                                </svg>
                                                Booking #${booking.bookingId.substring(0, 8).toUpperCase()}
                                            </div>
                                            <span class="booking-status status-${fn:toLowerCase(fn:replace(booking.status, ' ', '_'))}">
                                                ${fn:replace(booking.status, '_', ' ')}
                                            </span>
                                        </div>

                                        <div class="booking-details">
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                                                    <circle cx="12" cy="10" r="3"/>
                                                    </svg>
                                                    Station
                                                </span>
                                                <span class="detail-value">${booking.stationName}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <rect x="3" y="8" width="18" height="12" rx="2"/>
                                                    <path d="M7 8V6a3 3 0 0 1 6 0v2"/>
                                                    </svg>
                                                    Pole
                                                </span>
                                                <span class="detail-value">${booking.poleName}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polygon points="16.24 7.76 14.12 14.12 7.76 16.24 9.88 9.88 16.24 7.76"/>
                                                    </svg>
                                                    Position
                                                </span>
                                                <span class="detail-value">${booking.position}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/>
                                                    </svg>
                                                    Connector Type
                                                </span>
                                                <span class="detail-value">${booking.connectorType}</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/>
                                                    </svg>
                                                    Power Rating
                                                </span>
                                                <span class="detail-value">${booking.maxPowerKW} kW</span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polyline points="12 6 12 12 16 14"/>
                                                    </svg>
                                                    Start Time
                                                </span>
                                                <span class="detail-value">
                                                    <fmt:formatDate value="${booking.startTime}" pattern="dd/MM/yyyy HH:mm" />
                                                </span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <circle cx="12" cy="12" r="10"/>
                                                    <polyline points="12 6 12 12 16 14"/>
                                                    </svg>
                                                    End Time
                                                </span>
                                                <span class="detail-value">
                                                    <fmt:formatDate value="${booking.endTime}" pattern="dd/MM/yyyy HH:mm" />
                                                </span>
                                            </div>
                                            <div class="detail-item">
                                                <span class="detail-label">
                                                    <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <line x1="12" y1="1" x2="12" y2="23"/>
                                                    <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/>
                                                    </svg>
                                                    Booking Fee
                                                </span>
                                                <span class="detail-value" style="color: #10b981; font-weight: 600;">
                                                    <fmt:formatNumber value="${booking.bookingFee}" pattern="#,###" /> VND
                                                </span>
                                            </div>
                                        </div>

                                        <c:if test="${booking.status == 'Active'}">
                                            <div class="booking-actions">
                                                <button class="action-btn btn-cancel" onclick="cancelBooking('${booking.bookingId}', ${booking.bookingFee})">
                                                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                                    <line x1="18" y1="6" x2="6" y2="18"/>
                                                    <line x1="6" y1="6" x2="18" y2="18"/>
                                                    </svg>
                                                    Cancel Booking
                                                </button>
                                            </div>
                                        </c:if>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="no-bookings">
                                    <div class="empty-icon">📅</div>
                                    <h2 class="empty-title">No Bookings Yet</h2>
                                    <p class="empty-text">
                                        You haven't made any bookings yet.<br>
                                        <a href="${pageContext.request.contextPath}/map.jsp">
                                            Find a charging station
                                        </a> to get started!
                                    </p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <!-- ✅ PAGINATION -->
                    <c:if test="${totalPages > 1}">
                        <div class="pagination-container">
                            <div class="pagination-info">
                                Showing page ${currentPage} of ${totalPages} 
                                (${totalBookings} total bookings)
                            </div>

                            <div class="pagination-controls">
                                <!-- Build base URL -->
                                <c:url value="ViewBookingHistoryController?" var="baseUrl">
                                    <c:if test="${not empty currentStatusFilter}">
                                        <c:param name="statusFilter" value="${currentStatusFilter}"/>
                                    </c:if>
                                    <c:if test="${not empty currentSearchStation}">
                                        <c:param name="searchStation" value="${currentSearchStation}"/>
                                    </c:if>
                                    <c:if test="${not empty currentFromDate}">
                                        <c:param name="fromDate" value="${currentFromDate}"/>
                                    </c:if>
                                    <c:if test="${not empty currentToDate}">
                                        <c:param name="toDate" value="${currentToDate}"/>
                                    </c:if>
                                </c:url>

                                <!-- First Page -->
                                <c:if test="${currentPage > 1}">
                                    <a href="${baseUrl}&page=1" class="page-btn">
                                        <i class='bx bx-chevrons-left'></i>
                                    </a>
                                </c:if>

                                <!-- Previous Page -->
                                <c:if test="${currentPage > 1}">
                                    <a href="${baseUrl}&page=${currentPage - 1}" class="page-btn">
                                        <i class='bx bx-chevron-left'></i>
                                    </a>
                                </c:if>

                                <!-- Page Numbers -->
                                <c:forEach begin="${currentPage - 2 < 1 ? 1 : currentPage - 2}" 
                                           end="${currentPage + 2 > totalPages ? totalPages : currentPage + 2}" 
                                           var="i">
                                    <a href="${baseUrl}&page=${i}" 
                                       class="page-btn ${i == currentPage ? 'active' : ''}">${i}</a>
                                </c:forEach>

                                <!-- Next Page -->
                                <c:if test="${currentPage < totalPages}">
                                    <a href="${baseUrl}&page=${currentPage + 1}" class="page-btn">
                                        <i class='bx bx-chevron-right'></i>
                                    </a>
                                </c:if>

                                <!-- Last Page -->
                                <c:if test="${currentPage < totalPages}">
                                    <a href="${baseUrl}&page=${totalPages}" class="page-btn">
                                        <i class='bx bx-chevrons-right'></i>
                                    </a>
                                </c:if>
                            </div>

                            <!-- Jump to Page -->
                            <div class="jump-to-page">
                                <span>Go to page:</span>
                                <input type="number" id="jumpPageInput" min="1" max="${totalPages}" placeholder="${currentPage}">
                                <button class="jump-btn" onclick="jumpToPage()">Go</button>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
        <!-- Toast Container -->
        <div id="toastContainer"></div>

        <!-- Confirmation Modal -->
        <div id="confirmModal" class="confirm-modal">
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
                        <span>Your booking fee of <span class="confirm-modal-fee" id="modalBookingFee">0 VND</span> will be lost.</span>
                    </div>
                </div>
                <div class="confirm-modal-buttons">
                    <button class="confirm-modal-btn confirm-btn-back" onclick="closeConfirmModal()">
                        Keep Booking
                    </button>
                    <button class="confirm-modal-btn confirm-btn-cancel" onclick="confirmCancellation()">
                        Yes, Cancel Booking
                    </button>
                </div>
            </div>
        </div>
        <script>
            let currentCancelBookingId = null;
            let currentBookingFee = 0;

            /**
             * ✅ Show confirmation modal with dynamic booking fee
             */
            function cancelBooking(bookingId, bookingFee) {
                currentCancelBookingId = bookingId;
                currentBookingFee = parseFloat(bookingFee) || 15000;

                console.log('[DEBUG] cancelBooking - bookingId:', bookingId, 'bookingFee:', currentBookingFee);

                // Update modal with booking fee
                const feeElement = document.getElementById('modalBookingFee');
                feeElement.textContent = currentBookingFee.toLocaleString('vi-VN') + ' VND';

                // Show modal
                document.getElementById('confirmModal').classList.add('show');
            }

            /**
             * ✅ Close confirmation modal
             */
            function closeConfirmModal() {
                document.getElementById('confirmModal').classList.remove('show');
            }

            /**
             * ✅ Confirm cancellation and send request
             */
            function confirmCancellation() {
                const bookingIdToCancel = currentCancelBookingId;
                const bookingFeeToShow = currentBookingFee;

                if (!currentCancelBookingId) {
                    console.error('[ERROR] No booking ID to cancel');
                    showToast('Error', 'No booking selected', 'error');
                    return;
                }

                // Close modal first
                closeConfirmModal();

                // ✅ BUILD REQUEST URL
                const requestBody = 'action=cancel&bookingId=' + encodeURIComponent(currentCancelBookingId);
                console.log('[DEBUG] Request body:', requestBody);

                // Send cancel request
                fetch('${pageContext.request.contextPath}/BookingController', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: requestBody
                })
                        .then(response => {
                            return response.text();
                        })
                        .then(text => {
                            console.log('[DEBUG] Raw response:', text);
                            try {
                                const data = JSON.parse(text);

                                if (data.success) {
                                    // ✅ LƯU TOAST DATA VÀO SESSIONSTORAGE TRƯỚC KHI RELOAD
                                    const toastData = {
                                        title: 'Booking Cancelled',
                                        message: 'Your booking has been cancelled successfully. Booking fee of ' +
                                                bookingFeeToShow.toLocaleString('vi-VN') + ' VND has been deducted.',
                                        type: 'success'
                                    };
                                    sessionStorage.setItem('pendingToast', JSON.stringify(toastData));
                                    console.log('[DEBUG] Toast data saved to sessionStorage:', toastData);

                                    // Reload page
                                    location.reload();
                                } else {
                                    showToast(
                                            'Cancellation Failed',
                                            data.message || 'An error occurred while cancelling your booking.',
                                            'error'
                                            );
                                }
                            } catch (e) {
                                showToast('Error', 'Invalid response from server', 'error');
                            }
                        })
                        .catch(error => {
                            console.error('[ERROR] Cancel booking failed:', error);
                            showToast(
                                    'Error',
                                    'An error occurred while cancelling your booking. Please try again later.',
                                    'error'
                                    );
                        });
            }


            /**
             * ✅ Show toast notification
             */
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

                // Auto hide after 8 seconds
                setTimeout(function () {
                    hideToast(toastId);
                }, 8000);
            }

            /**
             * ✅ Hide toast notification
             */
            function hideToast(toastId) {
                const toast = document.getElementById(toastId);
                if (toast) {
                    toast.classList.add('toast-hiding');
                    setTimeout(() => {
                        toast.remove();
                    }, 300);
                }
            }

            /**
             * ✅ Check for pending toast on page load
             */
            document.addEventListener('DOMContentLoaded', function () {
                // Check if there's a pending toast from previous action
                const pendingToastData = sessionStorage.getItem('pendingToast');

                if (pendingToastData) {
                    console.log('[DEBUG] Found pending toast data:', pendingToastData);

                    try {
                        const toastData = JSON.parse(pendingToastData);

                        // Wait a bit for page to fully render before showing toast
                        setTimeout(function () {
                            showToast(toastData.title, toastData.message, toastData.type);
                            console.log('[DEBUG] Pending toast displayed');
                        }, 300);

                        // Clear the pending toast data
                        sessionStorage.removeItem('pendingToast');
                        console.log('[DEBUG] Pending toast data cleared from sessionStorage');
                    } catch (e) {
                        console.error('[ERROR] Failed to parse pending toast data:', e);
                        sessionStorage.removeItem('pendingToast');
                    }
                }
            });

            /**
             * ✅ Jump to specific page
             */
            function jumpToPage() {
                const input = document.getElementById('jumpPageInput');
                const page = parseInt(input.value);
                const maxPage = ${totalPages};

                if (page >= 1 && page <= maxPage) {
                    let url = '${pageContext.request.contextPath}/ViewBookingHistoryController?page=' + page;

                    // Add filters to URL
                    <c:if test="${not empty currentStatusFilter}">
                        url += '&statusFilter=${currentStatusFilter}';
                    </c:if>
                    <c:if test="${not empty currentSearchStation}">
                        url += '&searchStation=${currentSearchStation}';
                    </c:if>
                    <c:if test="${not empty currentFromDate}">
                        url += '&fromDate=${currentFromDate}';
                    </c:if>
                    <c:if test="${not empty currentToDate}">
                        url += '&toDate=${currentToDate}';
                    </c:if>

                    window.location.href = url;
                } else {
                    showToast('Invalid Page', 'Please enter a page number between 1 and ' + maxPage, 'error');
                }
            }

// Auto-refresh every 30 seconds to check for expired bookings
// ✅ BUT: Don't reload if there's a pending toast
            setInterval(() => {
                const hasPendingToast = sessionStorage.getItem('pendingToast');
                if (!hasPendingToast) {
                    location.reload();
                } else {
                    console.log('[DEBUG] Skipping auto-reload due to pending toast');
                }
            }, 30000);
        </script>
    </body>
</html>
