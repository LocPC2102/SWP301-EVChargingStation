<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="admin-header.jsp" %>
<fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<style>
    /* --- CSS specific to Station Cards --- */
    .station-card-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        gap: 24px;
    }
    .station-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        padding: 20px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        transition: all 0.3s;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }
    body.dark-mode .station-card {
        background-color: rgba(31, 41, 55, 0.3);
        border: 1px solid rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(8px);
    }
    .station-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.08);
    }
    body.dark-mode .station-card:hover {
        background-color: rgba(255, 255, 255, 0.07);
        box-shadow: none;
    }
    .station-card-header {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 16px;
    }
    .station-icon {
        font-size: 28px;
        line-height: 1;
        text-align: center;
        width: 36px;
        flex-shrink: 0;
        color: #10b981;
    }
    body.dark-mode .station-icon {
        color: #34d399;
    }
    .station-card-header h3 {
        margin: 0;
        font-size: 1.1rem;
        font-weight: 600;
        flex-grow: 1;
    }
    .station-menu-btn {
        width: 24px;
        height: 24px;
        flex-shrink: 0;
        color: #9ca3af;
        cursor: pointer;
    }
    body.dark-mode .station-menu-btn {
        color: #8b949e;
    }
    .station-card-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding-top: 16px;
        border-top: 1px solid #e5e7eb;
    }
    body.dark-mode .station-card-footer {
        border-top-color: rgba(255, 255, 255, 0.1);
    }
    .station-info-item {
        text-align: left;
    }
    .station-info-item span {
        display: block;
        font-size: 0.8rem;
        color: #6b7280;
        margin-bottom: 2px;
        text-transform: uppercase;
    }
    body.dark-mode .station-info-item span {
        color: #8b949e;
    }
    .station-info-item strong {
        font-size: 1rem;
        font-weight: 600;
    }
    body.dark-mode .station-info-item strong {
        color: #e0e0e0;
    }
    .station-info-item strong.status-badge {
        font-size: 0.85rem;
        padding: 3px 10px;
        border-radius: 20px;
        font-weight: 600;
    }
    .status-active {
        background-color: #d1fae5;
        color: #065f46;
    }
    .status-inactive, .status-maintenance {
        background-color: #e5e7eb;
        color: #4b5563;
    }
    body.dark-mode .status-active {
        background-color: rgba(16, 185, 129, 0.2);
        color: #34d399;
    }
    body.dark-mode .status-inactive, body.dark-mode .status-maintenance {
        background-color: rgba(107, 114, 128, 0.2);
        color: #9ca3af;
    }

    .filter-bar {
        border:none;
        box-shadow: 0 6px 16px rgba(0, 0, 0, 0.09);
    }
    .page-header-container {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        margin-bottom: 24px; /* Khoảng cách với khối stat bên dưới */
        flex-wrap: wrap; /* Cho phép xuống hàng trên màn hình nhỏ */
        gap: 16px;
    }
    .btn-create {
        padding: 12px 24px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 8px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .btn-create:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
    }

    .modal {
        display: none;
        position: fixed;
        z-index: 9999;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.6);
        overflow-y: auto;
        padding: 20px;
    }

    .modal.show {
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .modal-content {
        background: white;
        border-radius: 16px;
        width: 100%;
        box-shadow: 0 24px 48px rgba(0, 0, 0, 0.3);
        animation: slideDown 0.3s ease-out;
    }

    body.dark-mode .modal-content {
        background: #1f2937;
        border: 1px solid rgba(255, 255, 255, 0.1);
    }

    .modal-header {
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        padding: 24px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-radius: 16px 16px 0 0;
    }

    .modal-header h3 {
        margin: 0;
        font-size: 20px;
    }

    .modal-close {
        background: none;
        border: none;
        color: white;
        font-size: 28px;
        cursor: pointer;
        line-height: 1;
        padding: 0;
        width: 32px;
        height: 32px;
    }

    .modal-body {
        padding: 32px;
    }

    body.dark-mode .modal-body {
        color: #e0e0e0;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 16px;
    }

    .form-group label {
        display: block;
        font-weight: 600;
        color: #374151;
        margin-bottom: 8px;
        font-size: 14px;
    }

    body.dark-mode .form-group label {
        color: #e0e0e0;
    }

    .form-group label .required {
        color: #ef4444;
    }

    .form-group input,
    .form-group textarea,
    .form-group select {
        width: 100%;
        padding: 12px;
        border: 2px solid #e5e7eb;
        border-radius: 8px;
        font-size: 14px;
        transition: all 0.3s;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body.dark-mode .form-group input,
    body.dark-mode .form-group textarea,
    body.dark-mode .form-group select {
        background: #374151;
        border-color: rgba(255, 255, 255, 0.1);
        color: #e0e0e0;
    }

    .form-group input:focus,
    .form-group textarea:focus,
    .form-group select:focus {
        outline: none;
        border-color: #10b981;
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    .form-group textarea {
        resize: vertical;
        min-height: 80px;
    }

    .form-group small {
        display: block;
        margin-top: 6px;
        color: #6b7280;
        font-size: 13px;
    }

    body.dark-mode .form-group small {
        color: #9ca3af;
    }

    .modal-footer {
        padding: 16px 32px;
        background: #f9fafb;
        display: flex;
        gap: 12px;
        justify-content: flex-end;
        border-top: 1px solid #e5e7eb;
        border-radius: 0 0 16px 16px;
    }

    body.dark-mode .modal-footer {
        background: #111827;
        border-top-color: rgba(255, 255, 255, 0.1);
    }

    .btn-modal {
        padding: 12px 24px;
        border-radius: 8px;
        font-weight: 600;
        font-size: 14px;
        cursor: pointer;
        transition: all 0.3s;
        border: none;
    }

    .btn-cancel {
        background: #e5e7eb;
        color: #374151;
    }

    body.dark-mode .btn-cancel {
        background: #374151;
        color: #e0e0e0;
    }

    .btn-cancel:hover {
        background: #d1d5db;
    }

    .btn-submit {
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
    }

    .btn-submit:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.4);
    }

    /* Info Section */
    .info-section {
        margin-bottom: 24px;
    }

    .info-row {
        display: flex;
        justify-content: space-between;
        padding: 12px 0;
        border-bottom: 1px solid #f3f4f6;
    }

    body.dark-mode .info-row {
        border-bottom-color: rgba(255, 255, 255, 0.05);
    }

    .info-row:last-child {
        border-bottom: none;
    }

    .info-label {
        font-weight: 500;
        color: #6b7280;
    }

    body.dark-mode .info-label {
        color: #9ca3af;
    }

    .info-value {
        font-weight: 600;
        color: #1f2937;
        text-align: right;
    }

    body.dark-mode .info-value {
        color: #e0e0e0;
    }

    /* Pole Card in Modal */
    .pole-card-modal {
        background: #f9fafb;
        border-radius: 12px;
        margin-bottom: 20px;
        overflow: hidden;
        border: 1px solid #e5e7eb;
    }

    body.dark-mode .pole-card-modal {
        background: #374151;
        border-color: rgba(255, 255, 255, 0.1);
    }

    .pole-header-modal {
        background: #1f2937;
        color: white;
        padding: 16px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    body.dark-mode .pole-header-modal {
        background: #111827;
    }

    .pole-name-modal {
        font-size: 18px;
        font-weight: 700;
    }

    .pole-status-modal {
        padding: 4px 12px;
        border-radius: 20px;
        font-size: 12px;
        background: rgba(255,255,255,0.15);
        font-weight: 600;
    }

    .connector-item-modal {
        padding: 16px 20px;
        border-bottom: 1px solid #e5e7eb;
        background: white;
    }

    body.dark-mode .connector-item-modal {
        background: #1f2937;
        border-bottom-color: rgba(255, 255, 255, 0.05);
    }

    .connector-item-modal:last-child {
        border-bottom: none;
    }

    .connector-header-modal {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 8px;
    }

    .connector-info-modal {
        font-weight: 600;
        color: #1f2937;
        font-size: 15px;
    }

    body.dark-mode .connector-info-modal {
        color: #e0e0e0;
    }

    .connector-specs-modal {
        font-size: 13px;
        color: #6b7280;
        margin-top: 4px;
    }

    body.dark-mode .connector-specs-modal {
        color: #9ca3af;
    }

    .empty-state-modal {
        text-align: center;
        padding: 40px;
        color: #6b7280;
    }

    body.dark-mode .empty-state-modal {
        color: #9ca3af;
    }

    .status-select,
    .status-select-inline {
        padding: 4px 8px;
        border-radius: 6px;
        border: 1px solid #e5e7eb;
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
        background: white;
    }

    body.dark-mode .status-select,
    body.dark-mode .status-select-inline {
        background: #374151;
        border-color: rgba(255, 255, 255, 0.1);
        color: #e0e0e0;
    }

    .status-select-inline {
        padding: 3px 6px;
        font-size: 12px;
    }

    .status-select:focus,
    .status-select-inline:focus {
        outline: none;
        border-color: #10b981;
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    .btn-action {
        padding: 8px 16px;
        border-radius: 6px;
        border: none;
        font-weight: 600;
        font-size: 13px;
        cursor: pointer;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }

    .btn-edit {
        background: #3b82f6;
        color: white;
    }

    .btn-edit:hover {
        background: #2563eb;
        transform: translateY(-2px);
    }

    .btn-delete {
        background: #ef4444;
        color: white;
    }

    .btn-delete:hover {
        background: #dc2626;
        transform: translateY(-2px);
    }

    .btn-icon-delete {
        background: rgba(239, 68, 68, 0.1);
        color: #ef4444;
        border: none;
        padding: 6px 8px;
        border-radius: 6px;
        cursor: pointer;
        transition: all 0.3s;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }

    .btn-icon-delete:hover {
        background: #ef4444;
        color: white;
    }

    .price-editable {
        cursor: pointer;
        padding: 2px 6px;
        border-radius: 4px;
        transition: all 0.3s;
    }

    .price-editable:hover {
        background: rgba(16, 185, 129, 0.1);
        color: #10b981;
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

    /* ========== STATION STATS CARDS IN MODAL ========== */
    .station-stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 16px;
        margin-bottom: 24px;
    }

    .station-stat-card {
        background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
        border: 2px solid #10b981;
        border-radius: 12px;
        padding: 20px;
        text-align: center;
        transition: all 0.3s;
    }

    body.dark-mode .station-stat-card {
        background: linear-gradient(135deg, rgba(16, 185, 129, 0.1) 0%, rgba(5, 150, 105, 0.15) 100%);
        border-color: rgba(16, 185, 129, 0.3);
    }

    .station-stat-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
    }

    .station-stat-icon {
        font-size: 32px;
        margin-bottom: 12px;
        color: #10b981;
    }

    body.dark-mode .station-stat-icon {
        color: #34d399;
    }

    .station-stat-value {
        font-size: 28px;
        font-weight: 700;
        color: #065f46;
        margin-bottom: 4px;
    }

    body.dark-mode .station-stat-value {
        color: #34d399;
    }

    .station-stat-label {
        font-size: 13px;
        color: #047857;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    body.dark-mode .station-stat-label {
        color: #6ee7b7;
    }

    /* Different colors for different stats */
    .station-stat-card.revenue {
        background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
        border-color: #f59e0b;
    }

    body.dark-mode .station-stat-card.revenue {
        background: linear-gradient(135deg, rgba(245, 158, 11, 0.1) 0%, rgba(217, 119, 6, 0.15) 100%);
        border-color: rgba(245, 158, 11, 0.3);
    }

    .station-stat-card.revenue .station-stat-icon {
        color: #f59e0b;
    }

    .station-stat-card.revenue .station-stat-value {
        color: #92400e;
    }

    body.dark-mode .station-stat-card.revenue .station-stat-value {
        color: #fbbf24;
    }

    .station-stat-card.revenue .station-stat-label {
        color: #b45309;
    }

    body.dark-mode .station-stat-card.revenue .station-stat-label {
        color: #fcd34d;
    }

    .station-stat-card.sessions {
        background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
        border-color: #3b82f6;
    }

    body.dark-mode .station-stat-card.sessions {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.1) 0%, rgba(37, 99, 235, 0.15) 100%);
        border-color: rgba(59, 130, 246, 0.3);
    }

    .station-stat-card.sessions .station-stat-icon {
        color: #3b82f6;
    }

    .station-stat-card.sessions .station-stat-value {
        color: #1e3a8a;
    }

    body.dark-mode .station-stat-card.sessions .station-stat-value {
        color: #60a5fa;
    }

    .station-stat-card.sessions .station-stat-label {
        color: #1e40af;
    }

    body.dark-mode .station-stat-card.sessions .station-stat-label {
        color: #93c5fd;
    }

    /* ========== DATE FILTER SECTION ========== */
    .date-filter-section {
        background: #f9fafb;
        border: 2px solid #e5e7eb;
        border-radius: 12px;
        padding: 20px;
        margin-bottom: 24px;
    }

    body.dark-mode .date-filter-section {
        background: rgba(31, 41, 55, 0.5);
        border-color: rgba(255, 255, 255, 0.1);
    }

    .date-filter-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 16px;
    }

    .date-filter-title {
        font-size: 15px;
        font-weight: 600;
        color: #374151;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    body.dark-mode .date-filter-title {
        color: #e0e0e0;
    }

    .date-filter-title i {
        color: #10b981;
    }

    .date-inputs-row {
        display: grid;
        grid-template-columns: 1fr 1fr auto;
        gap: 12px;
        align-items: end;
        margin-bottom: 12px;
    }

    .date-input-group {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }

    .date-input-group label {
        font-size: 12px;
        font-weight: 600;
        color: #6b7280;
        text-transform: uppercase;
    }

    body.dark-mode .date-input-group label {
        color: #9ca3af;
    }

    .date-input-group input[type="date"] {
        padding: 10px 12px;
        border: 2px solid #e5e7eb;
        border-radius: 8px;
        font-size: 14px;
        font-family: 'Poppins', sans-serif;
        transition: all 0.3s;
    }

    body.dark-mode .date-input-group input[type="date"] {
        background: #374151;
        border-color: rgba(255, 255, 255, 0.1);
        color: #e0e0e0;
        color-scheme: dark;
    }

    .date-input-group input[type="date"]:focus {
        outline: none;
        border-color: #10b981;
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    .btn-apply-filter {
        padding: 10px 20px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 8px;
        font-weight: 600;
        font-size: 14px;
        cursor: pointer;
        transition: all 0.3s;
        display: flex;
        align-items: center;
        gap: 6px;
        white-space: nowrap;
    }

    .btn-apply-filter:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.4);
    }

    .quick-filters {
        display: flex;
        gap: 8px;
        flex-wrap: wrap;
    }

    .quick-filter-btn {
        padding: 6px 14px;
        background: white;
        border: 2px solid #e5e7eb;
        border-radius: 6px;
        font-size: 13px;
        font-weight: 600;
        color: #6b7280;
        cursor: pointer;
        transition: all 0.3s;
    }

    body.dark-mode .quick-filter-btn {
        background: #374151;
        border-color: rgba(255, 255, 255, 0.1);
        color: #9ca3af;
    }

    .quick-filter-btn:hover {
        border-color: #10b981;
        color: #10b981;
        background: rgba(16, 185, 129, 0.05);
    }

    .quick-filter-btn.active {
        background: #10b981;
        border-color: #10b981;
        color: white;
    }

    body.dark-mode .quick-filter-btn.active {
        background: #10b981;
        border-color: #10b981;
    }

    .date-range-display {
        font-size: 13px;
        color: #6b7280;
        font-weight: 500;
        padding: 8px 12px;
        background: rgba(16, 185, 129, 0.05);
        border-radius: 6px;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }

    body.dark-mode .date-range-display {
        color: #9ca3af;
        background: rgba(16, 185, 129, 0.1);
    }

    @media (max-width: 768px) {
        .form-row {
            grid-template-columns: 1fr;
        }
        
        .station-stats-grid {
            grid-template-columns: 1fr;
        }

        .date-inputs-row {
            grid-template-columns: 1fr;
        }

        .quick-filters {
            justify-content: center;
        }
    }

</style>
<div>
    <h2><fmt:message key="sidebar.station" /> (${stationList.size()})</h2>
    <div class="page-header-container">
        <button class="btn-create" onclick="openCreateModal()">
        <i class="fas fa-plus"></i>
        Create New Station
    </button>
    </div>
    <div class="stat-container">

        <%-- Card 1: Total Stations (Mô phỏng Tăng) --%>
        <div class="stat-card">
            <h4><fmt:message key="station.stats.total" /></h4>
            <div class="stat-content">
                <div class="stat-main">
                    <p>${totalStations}</p>
                    <span class="stat-from">from 2024</span>
                </div>

                <span class="stat-change increase">
                    <i class="fas fa-arrow-up"></i>
                    5.0%
                </span>
            </div>
        </div>

        <%-- Card 2: Active Stations (Mô phỏng không đổi) --%>
        <div class="stat-card">
            <h4><fmt:message key="station.stats.active" /></h4>
            <div class="stat-content">
                <div class="stat-main">
                    <p>${activeStations}</p>
                    <span class="stat-from">from 2024</span>
                </div>

                <span class="stat-change no-change">
                    0.0%
                </span>
            </div>
        </div>

        <%-- Card 3: Inactive Stations (Mô phỏng Giảm) --%>
        <div class="stat-card">
            <h4><fmt:message key="station.stats.inactive" /></h4>
            <div class="stat-content">
                <div class="stat-main">
                    <p>${inactiveStations}</p>
                    <span class="stat-from">from 2024</span>
                </div>

                <span class="stat-change decrease">
                    <i class="fas fa-arrow-down"></i>
                    20.0%
                </span>
            </div>
        </div>

        <%-- Card 4: View Map Link (Đã căn chỉnh) --%>
        <div class="stat-card stat-card-link">
            <h4><fmt:message key="station.stats.viewMap" /></h4>
            <p style="font-size: 2rem; text-align: center; margin-top: 10px;">
                <a href="/MapEV/map.jsp" title="View Station Map">
                    <i class="fas fa-map-location-dot"></i>
                </a>
            </p>
        </div>
    </div>
    <%-- ============================================= --%>
    <%-- NEW FILTER BAR --%>
    <%-- ============================================= --%>
    <div class="filter-bar">
        <%-- Form submits to MainController which forwards to ManageStationController --%>
        <form method="get" action="${pageContext.request.contextPath}/MainController" class="new-filter-form">
            <input type="hidden" name="action" value="manageStations">

            <%-- A. SEARCH INPUT (Left) --%>
            <div class="search-input-wrapper">
                <i class="search-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M9 3.5a5.5 5.5 0 100 11 5.5 5.5 0 000-11zM2 9a7 7 0 1112.452 4.391l3.328 3.329a.75.75 0 11-1.06 1.06l-3.329-3.328A7 7 0 012 9z" clip-rule="evenodd" /></svg>
                </i>
                <fmt:message key="stationList.search.placeholder" var="searchPlaceholder"/>
                <input
                    type="text"
                    name="searchName" 
                    id="searchNameInput"
                    value="${currentSearchName}"
                    placeholder="${searchPlaceholder}"
                    class="search-input-main">
            </div>

            <%-- B. ACTIONS (Right) --%>
            <div class="filter-actions-wrapper">
                <%-- B1. Status Filter --%>
                <select name="statusFilter" id="statusFilter" class="filter-select-dropdown">
                    <option value="" ${empty currentStatusFilter || currentStatusFilter == 'all' ? 'selected' : ''}>
                        <fmt:message key="stationList.filter.status"/>... <%-- Added ... --%>
                    </option>
                    <option value="Active" ${currentStatusFilter == 'Active' ? 'selected' : ''}>
                        <fmt:message key="status.active"/>
                    </option>
                    <option value="Inactive" ${currentStatusFilter == 'Inactive' ? 'selected' : ''}>
                        <fmt:message key="status.inactive"/>
                    </option>
                    <option value="Maintenance" ${currentStatusFilter == 'Maintenance' ? 'selected' : ''}>
                        Maintenance
                    </option>
                </select>

                <%-- B2. Filter Button --%>
                <button type="submit" class="btn btn-filter">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd" d="M2.628 1.601C5.028 1.206 7.49 1 10 1s4.973.206 7.372.601a.75.75 0 01.628.74v2.288a2.25 2.25 0 01-.659 1.59l-4.682 4.683a2.25 2.25 0 00-.659 1.59v3.037c0 .684-.31 1.33-.844 1.757l-1.937 1.55A.75.75 0 018 18.25v-5.757a2.25 2.25 0 00-.659-1.59L2.659 6.22A2.25 2.25 0 012 4.629V2.34a.75.75 0 01.628-.74z" clip-rule="evenodd" />
                    </svg>
                    <fmt:message key="button.filter" />
                </button>

                <%-- B3. Clear Filter Link --%>
                <a href="${pageContext.request.contextPath}/MainController?action=manageStations" class="btn-clear-filter"><fmt:message key="button.clearFilter" /></a>
            </div>
        </form>
    </div>
    <%-- ============================================= --%>
    <%-- END NEW FILTER BAR --%>
    <%-- ============================================= --%>


    <%-- Station Grid (Unchanged) --%>
    <c:choose>
        <c:when test="${not empty stationList}">
            <div class="station-card-grid">
                <c:forEach var="station" items="${stationList}">
                    <div class="station-card" data-station-id="${station.stationId}">
                        <div class="station-card-header">
                            <i class="fa-solid fa-charging-station station-icon"></i>
                            <h3>${station.name}</h3>
                            <svg class="station-menu-btn" fill="currentColor" viewBox="0 0 20 20">
                            <path d="M10 6a2 2 0 110-4 2 2 0 010 4zM10 12a2 2 0 110-4 2 2 0 010 4zM10 18a2 2 0 110-4 2 2 0 010 4z" />
                            </svg>
                        </div>
                        <div class="station-card-footer">
                            <div class="station-info-item">
                                <span>Status</span>
                                <c:set var="statusClass" value="status-inactive" />
                                <c:if test="${station.status == 'Active'}"><c:set var="statusClass" value="status-active" /></c:if>
                                <c:if test="${station.status == 'Maintenance'}"><c:set var="statusClass" value="status-maintenance" /></c:if>
                                <strong class="status-badge ${statusClass}">${station.status}</strong>
                            </div>
                            <div class="station-info-item" style="text-align: right;">
                                <span>Slot</span>
                                <strong>${not empty station.connectorSummary ? station.connectorSummary : '0/0'}</strong>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <p style="text-align: center; margin-top: 30px; color: #8b949e;">No stations found matching your criteria.</p>
        </c:otherwise>
    </c:choose>

</div>
<!-- Create Station Modal -->
<div id="createStationModal" class="modal">
    <div class="modal-content" style="max-width: 700px;">
        <form method="POST" action="${pageContext.request.contextPath}/StationAdminController" id="createStationForm">
            <input type="hidden" name="action" value="createStation">

            <div class="modal-header">
                <h3><i class="fas fa-plus-circle"></i> Create New Station</h3>
                <button type="button" class="modal-close" onclick="closeCreateModal()">&times;</button>
            </div>

            <div class="modal-body">
                <div class="form-group">
                    <label for="stationName">Station Name <span class="required">*</span></label>
                    <input type="text" id="stationName" name="stationName" required 
                           placeholder="e.g., Gigamall Thủ Đức Charging Station">
                </div>

                <div class="form-group">
                    <label for="address">Address <span class="required">*</span></label>
                    <textarea id="address" name="address" required rows="3"
                              placeholder="Enter full address..."></textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="latitude">Latitude <span class="required">*</span></label>
                        <input type="number" id="latitude" name="latitude" required 
                               step="0.00000001" min="-90" max="90"
                               placeholder="e.g., 10.850769">
                        <small>Decimal format (e.g., 10.850769)</small>
                    </div>

                    <div class="form-group">
                        <label for="longitude">Longitude <span class="required">*</span></label>
                        <input type="number" id="longitude" name="longitude" required 
                               step="0.00000001" min="-180" max="180"
                               placeholder="e.g., 106.771922">
                        <small>Decimal format (e.g., 106.771922)</small>
                    </div>
                </div>

                <div class="form-group">
                    <label for="serviceHours">Service Hours</label>
                    <input type="text" id="serviceHours" name="serviceHours" 
                           placeholder="e.g., 7h-21h, 24/7, 24/24">
                    <small>Operating hours of the station</small>
                </div>

                <div class="form-group">
                    <label for="status">Status <span class="required">*</span></label>
                    <select id="status" name="status" required>
                        <option value="Active" selected>Active</option>
                        <option value="Inactive">Inactive</option>
                        <option value="Maintenance">Maintenance</option>
                    </select>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-modal btn-cancel" onclick="closeCreateModal()">Cancel</button>
                <button type="submit" class="btn-modal btn-submit">
                    <i class="fas fa-save"></i>
                    Create Station
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Station Detail Modal (Poles & Connectors) -->
<div id="stationDetailModal" class="modal">
    <div class="modal-content" style="max-width: 1200px; max-height: 90vh; overflow-y: auto;">
        <div class="modal-header">
            <h3 id="stationDetailTitle"><i class="fas fa-charging-station"></i> Station Details</h3>
            <button type="button" class="modal-close" onclick="closeDetailModal()">&times;</button>
        </div>

        <div class="modal-body">
            <!-- Date Filter Section -->
            <div class="date-filter-section">
                <div class="date-filter-header">
                    <div class="date-filter-title">
                        <i class="fas fa-calendar-alt"></i>
                        Filter Statistics by Date Range
                    </div>
                    <div class="date-range-display" id="currentDateRange">
                        <i class="fas fa-clock"></i>
                        <span id="dateRangeText">All Time</span>
                    </div>
                </div>

                <div class="date-inputs-row">
                    <div class="date-input-group">
                        <label for="filterFromDate">From Date</label>
                        <input type="date" id="filterFromDate" name="fromDate">
                    </div>

                    <div class="date-input-group">
                        <label for="filterToDate">To Date</label>
                        <input type="date" id="filterToDate" name="toDate">
                    </div>

                    <button type="button" class="btn-apply-filter" onclick="applyDateFilter()">
                        <i class="fas fa-filter"></i>
                        Apply Filter
                    </button>
                </div>

                <div class="quick-filters">
                    <button type="button" class="quick-filter-btn" onclick="setQuickFilter('today')">Today</button>
                    <button type="button" class="quick-filter-btn" onclick="setQuickFilter('week')">This Week</button>
                    <button type="button" class="quick-filter-btn" onclick="setQuickFilter('month')">This Month</button>
                    <button type="button" class="quick-filter-btn active" onclick="setQuickFilter('all')">All Time</button>
                </div>
            </div>

            <!-- Station Statistics Section -->
            <div class="station-stats-grid" id="stationStatsGrid">
                <!-- Stats will be populated by JavaScript -->
            </div>

            <!-- Station Info Section -->
            <div class="info-section" id="stationInfoSection">
                <h4 style="color: #10b981; font-size: 16px; font-weight: 600; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid #e5e7eb;">
                    <i class="fas fa-info-circle"></i> Station Information
                </h4>
                <div id="stationInfoContent"></div>
            </div>

            <!-- Poles & Connectors Section -->
            <div class="info-section" style="margin-top: 32px;">
                <h4 style="color: #10b981; font-size: 16px; font-weight: 600; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid #e5e7eb;">
                    <i class="fas fa-plug"></i> Poles & Connectors
                </h4>
                <div id="polesConnectorsContent"></div>
            </div>
        </div>

        <div class="modal-footer">
            <button type="button" class="btn-modal btn-cancel" onclick="closeDetailModal()">Close</button>
        </div>
    </div>
</div>

<div id="addPoleModal" class="modal">
    <div class="modal-content" style="max-width: 600px;">
        <form id="addPoleForm">
            <input type="hidden" id="poleStationId" name="stationId">

            <div class="modal-header">
                <h3><i class="fas fa-plus-circle"></i> Add New Pole</h3>
                <button type="button" class="modal-close" onclick="closeAddPoleModal()">&times;</button>
            </div>

            <div class="modal-body">
                <div class="form-group">
                    <label for="poleName">Pole Name <span class="required">*</span></label>
                    <input type="text" id="poleName" name="poleName" required 
                           placeholder="e.g., Pole A, Pole 01">
                </div>

                <div class="form-group">
                    <label for="poleStatus">Status <span class="required">*</span></label>
                    <select id="poleStatus" name="status" required>
                        <option value="Active" selected>Active</option>
                        <option value="Inactive">Inactive</option>
                        <option value="Maintenance">Maintenance</option>
                    </select>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-modal btn-cancel" onclick="closeAddPoleModal()">Cancel</button>
                <button type="submit" class="btn-modal btn-submit">
                    <i class="fas fa-save"></i>
                    Add Pole
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Add Connector Modal - FIXED CHARGING LEVEL -->
<div id="addConnectorModal" class="modal">
    <div class="modal-content" style="max-width: 700px;">
        <form id="addConnectorForm">
            <input type="hidden" id="connectorPoleId" name="poleId">
            <input type="hidden" id="connectorStationId" name="stationId">

            <div class="modal-header">
                <h3><i class="fas fa-plug"></i> Add New Connector</h3>
                <button type="button" class="modal-close" onclick="closeAddConnectorModal()">&times;</button>
            </div>

            <div class="modal-body">
                <div class="form-row">
                    <div class="form-group">
                        <label for="chargingType">Charging Type <span class="required">*</span></label>
                        <select id="chargingType" name="chargingType" required>
                            <option value="Type1">Type1</option>
                            <option value="Type2" selected>Type2</option>
                            <option value="CHAdeMO">CHAdeMO</option>
                            <option value="CCS1">CCS1</option>
                            <option value="CCS2">CCS2</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="chargingLevel">Charging Level <span class="required">*</span></label>
                        <select id="chargingLevel" name="chargingLevel" required>
                            <option value="AC" selected>AC</option>
                            <option value="DC">DC</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="maxPowerKW">Max Power (kW) <span class="required">*</span></label>
                        <input type="number" id="maxPowerKW" name="maxPowerKW" required 
                               step="0.1" min="0" placeholder="e.g., 7.4, 22, 50, 150">
                        <small id="powerHint">
                            • AC: 3.7-22 kW (slow/medium)<br>
                            • DC: 50-500 kW (fast)
                        </small>
                    </div>

                    <div class="form-group">
                        <label for="basePricePerKWH">Price (VND/kWh) <span class="required">*</span></label>
                        <input type="number" id="basePricePerKWH" name="basePricePerKWH" required 
                               step="100" min="0" placeholder="e.g., 3000, 3500, 4000">
                        <small>Typical range: 2,500-4,500 VND/kWh</small>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="position">Position <span class="required">*</span></label>
                        <select id="position" name="position" required>
                            <option value="Left" selected>Left</option>
                            <option value="Right">Right</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="connectorStatus">Status <span class="required">*</span></label>
                        <select id="connectorStatus" name="status" required>
                            <option value="Available" selected>Available</option>
                            <option value="Unavailable">Unavailable</option>
                            <option value="Maintenance">Maintenance</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label for="typeDescription">Description</label>
                    <textarea id="typeDescription" name="typeDescription" rows="2"
                              placeholder="Optional: Additional notes about this connector..."></textarea>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-modal btn-cancel" onclick="closeAddConnectorModal()">Cancel</button>
                <button type="submit" class="btn-modal btn-submit">
                    <i class="fas fa-save"></i>
                    Add Connector
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Station Modal -->
<div id="editStationModal" class="modal">
    <div class="modal-content" style="max-width: 700px;">
        <form id="editStationForm">
            <input type="hidden" id="editStationId" name="stationId">

            <div class="modal-header">
                <h3><i class="fas fa-edit"></i> Edit Station Information</h3>
                <button type="button" class="modal-close" onclick="closeEditStationModal()">&times;</button>
            </div>

            <div class="modal-body">
                <div class="form-group">
                    <label for="editStationName">Station Name <span class="required">*</span></label>
                    <input type="text" id="editStationName" name="stationName" required 
                           placeholder="e.g., Gigamall Thủ Đức Charging Station">
                </div>

                <div class="form-group">
                    <label for="editAddress">Address <span class="required">*</span></label>
                    <textarea id="editAddress" name="address" required rows="3"
                              placeholder="Enter full address..."></textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="editLatitude">Latitude <span class="required">*</span></label>
                        <input type="number" id="editLatitude" name="latitude" required 
                               step="0.00000001" min="-90" max="90"
                               placeholder="e.g., 10.850769">
                        <small>Decimal format (e.g., 10.850769)</small>
                    </div>

                    <div class="form-group">
                        <label for="editLongitude">Longitude <span class="required">*</span></label>
                        <input type="number" id="editLongitude" name="longitude" required 
                               step="0.00000001" min="-180" max="180"
                               placeholder="e.g., 106.771922">
                        <small>Decimal format (e.g., 106.771922)</small>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="editServiceHours">Service Hours</label>
                        <input type="text" id="editServiceHours" name="serviceHours" 
                               placeholder="e.g., 7h-21h, 24/7, 24/24">
                        <small>Operating hours of the station</small>
                    </div>

                    <div class="form-group">
                        <label for="editBookingFee">Booking Fee (VND) <span class="required">*</span></label>
                        <input type="number" id="editBookingFee" name="bookingFee" required 
                               step="1000" min="0" placeholder="e.g., 15000">
                        <small>Fee charged for making a booking</small>
                    </div>
                </div>

                <div class="form-group">
                    <label for="editStatus">Status <span class="required">*</span></label>
                    <select id="editStatus" name="status" required>
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                        <option value="Maintenance">Maintenance</option>
                    </select>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-modal btn-cancel" onclick="closeEditStationModal()">Cancel</button>
                <button type="submit" class="btn-modal btn-submit">
                    <i class="fas fa-save"></i>
                    Save Changes
                </button>
            </div>
        </form>
    </div>
</div>

<script>
// ✅ Open create modal
    function openCreateModal() {
        document.getElementById('createStationForm').reset();
        document.getElementById('createStationModal').classList.add('show');
        document.body.style.overflow = 'hidden';
    }

// ✅ Close create modal
    function closeCreateModal() {
        document.getElementById('createStationModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

// ✅ Close detail modal
    function closeDetailModal() {
        document.getElementById('stationDetailModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

// ✅ Close modals when clicking outside
    window.onclick = function (event) {
        const createModal = document.getElementById('createStationModal');
        const detailModal = document.getElementById('stationDetailModal');

        if (event.target === createModal) {
            closeCreateModal();
        }
        if (event.target === detailModal) {
            closeDetailModal();
        }
    }

// ✅ Close modals with ESC key
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            closeCreateModal();
            closeDetailModal();
        }
    });

// ✅ ADD CLICK EVENT TO STATION CARDS (SAO THIẾU CÁI NÀY!)
    document.addEventListener('DOMContentLoaded', function () {
        console.log('[INIT] Setting up station card click handlers...');

        document.querySelectorAll('.station-card').forEach(card => {
            card.style.cursor = 'pointer';

            card.addEventListener('click', function (e) {
                // Prevent opening if clicking on menu button
                if (e.target.closest('.station-menu-btn')) {
                    console.log('[DEBUG] Menu button clicked, ignoring card click');
                    return;
                }

                const stationId = this.getAttribute('data-station-id');
                console.log('[DEBUG] Station card clicked:', stationId);

                if (stationId) {
                    openStationDetail(stationId);
                } else {
                    console.error('[ERROR] No stationId found on card');
                }
            });
        });

        console.log('[INIT] Station cards initialized:', document.querySelectorAll('.station-card').length);
    });

    // Global variable to store current station ID for filtering
    let currentStationId = null;

    function openStationDetail(stationId) {
        console.log('[DEBUG] Opening station detail for:', stationId);

        currentStationId = stationId; // Store for filter usage

        const modal = document.getElementById('stationDetailModal');
        modal.classList.add('show');
        document.body.style.overflow = 'hidden';

        // Reset date filters
        document.getElementById('filterFromDate').value = '';
        document.getElementById('filterToDate').value = '';
        document.getElementById('dateRangeText').textContent = 'All Time';
        document.querySelectorAll('.quick-filter-btn').forEach(btn => btn.classList.remove('active'));
        document.querySelector('.quick-filter-btn[onclick*="all"]').classList.add('active');

        document.getElementById('stationInfoContent').innerHTML = '<p style="text-align:center; color:#6b7280;"><i class="fas fa-spinner fa-spin"></i> Loading...</p>';
        document.getElementById('polesConnectorsContent').innerHTML = '';

        loadStationData(stationId, null, null); // Load without date filter initially
    }

    function loadStationData(stationId, fromDate, toDate) {
        let url = '${pageContext.request.contextPath}/StationAdminController?action=getStationDetail&stationId=' + stationId;
        
        // Add date parameters if provided
        if (fromDate && toDate) {
            url += '&fromDate=' + fromDate + '&toDate=' + toDate;
        }

        fetch(url)
                .then(response => {
                    console.log('[DEBUG] Response status:', response.status);
                    if (!response.ok) {
                        throw new Error('Network response was not ok: ' + response.status);
                    }
                    return response.json();
                })
                .then(data => {
                    console.log('[DEBUG] Station data:', data);

                    document.getElementById('stationDetailTitle').innerHTML =
                            '<i class="fas fa-charging-station"></i> ' + data.stationName;

                    // ========== RENDER STATION STATISTICS ==========
                    // Generate stats based on date filter
                    // In real implementation, backend should calculate these based on fromDate & toDate
                    const baseRevenue = Math.floor(Math.random() * 500000000) + 100000000;
                    const baseSessions = Math.floor(Math.random() * 5000) + 500;
                    const baseKWh = (Math.random() * 50000 + 10000).toFixed(2);

                    // Apply date filter multiplier for demo
                    let multiplier = 1;
                    if (fromDate && toDate) {
                        const days = Math.ceil((new Date(toDate) - new Date(fromDate)) / (1000 * 60 * 60 * 24));
                        multiplier = Math.min(days / 365, 1); // Proportional to date range
                    }

                    const stats = {
                        totalRevenue: Math.floor(baseRevenue * multiplier),
                        totalSessions: Math.floor(baseSessions * multiplier),
                        totalKWh: (baseKWh * multiplier).toFixed(2)
                    };

                    let statsHtml = '';
                    
                    // Total Revenue Card
                    statsHtml += '<div class="station-stat-card revenue">';
                    statsHtml += '  <div class="station-stat-icon"><i class="fas fa-dollar-sign"></i></div>';
                    statsHtml += '  <div class="station-stat-value">' + stats.totalRevenue.toLocaleString('vi-VN') + ' ₫</div>';
                    statsHtml += '  <div class="station-stat-label">Total Revenue</div>';
                    statsHtml += '</div>';

                    // Total Sessions Card
                    statsHtml += '<div class="station-stat-card sessions">';
                    statsHtml += '  <div class="station-stat-icon"><i class="fas fa-charging-station"></i></div>';
                    statsHtml += '  <div class="station-stat-value">' + stats.totalSessions.toLocaleString('vi-VN') + '</div>';
                    statsHtml += '  <div class="station-stat-label">Total Charging Sessions</div>';
                    statsHtml += '</div>';

                    // Total kWh Card
                    statsHtml += '<div class="station-stat-card">';
                    statsHtml += '  <div class="station-stat-icon"><i class="fas fa-bolt"></i></div>';
                    statsHtml += '  <div class="station-stat-value">' + parseFloat(stats.totalKWh).toLocaleString('vi-VN') + ' kWh</div>';
                    statsHtml += '  <div class="station-stat-label">Total Energy Consumed</div>';
                    statsHtml += '</div>';

                    document.getElementById('stationStatsGrid').innerHTML = statsHtml;

                    // ========== RENDER STATION INFO ==========
                    let infoHtml = '';
                    infoHtml += '<div class="info-row"><span class="info-label">Address:</span><span class="info-value">' + data.address + '</span></div>';
                    infoHtml += '<div class="info-row"><span class="info-label">Coordinates:</span><span class="info-value">' + data.latitude + ', ' + data.longitude + '</span></div>';
                    infoHtml += '<div class="info-row"><span class="info-label">Service Hours:</span><span class="info-value">' + (data.serviceHours || 'N/A') + '</span></div>';
                    if (data.bookingFee !== undefined) {
                        infoHtml += '<div class="info-row"><span class="info-label">Booking Fee:</span><span class="info-value">' +
                                data.bookingFee.toLocaleString('vi-VN') + ' VND</span></div>';
                    }

                    // Status dropdown
                    infoHtml += '<div class="info-row">';
                    infoHtml += '  <span class="info-label">Status:</span>';
                    infoHtml += '  <span class="info-value">';
                    infoHtml += '    <select class="status-select" onchange="updateStationStatus(\'' + data.stationId + '\', this.value)">';
                    infoHtml += '      <option value="Active" ' + (data.status === 'Active' ? 'selected' : '') + '>Active</option>';
                    infoHtml += '      <option value="Inactive" ' + (data.status === 'Inactive' ? 'selected' : '') + '>Inactive</option>';
                    infoHtml += '      <option value="Maintenance" ' + (data.status === 'Maintenance' ? 'selected' : '') + '>Maintenance</option>';
                    infoHtml += '    </select>';
                    infoHtml += '  </span>';
                    infoHtml += '</div>';

                    // Action buttons
                    infoHtml += '<div class="info-row" style="padding-top:16px; gap:8px; justify-content:flex-end; display:flex;">';
                    infoHtml += '  <button class="btn-action btn-edit" onclick="editStation(\'' + data.stationId + '\')"><i class="fas fa-edit"></i> Edit Info</button>';
                    infoHtml += '  <button class="btn-action btn-delete" onclick="deleteStation(\'' + data.stationId + '\')"><i class="fas fa-trash"></i> Delete Station</button>';
                    infoHtml += '</div>';

                    document.getElementById('stationInfoContent').innerHTML = infoHtml;

                    // ========== RENDER POLES & CONNECTORS ==========
                    let polesHtml = '';

                    // ✅ Add Pole Button (ĐẶT Ở ĐẦU)
                    polesHtml += '<button class="btn-action btn-edit" onclick="openAddPoleModal(\'' + data.stationId + '\')" style="margin-bottom:16px;">';
                    polesHtml += '  <i class="fas fa-plus"></i> Add New Pole';
                    polesHtml += '</button>';

                    if (data.poles && data.poles.length > 0) {
                        data.poles.forEach(pole => {
                            polesHtml += '<div class="pole-card-modal">';

                            // ✅ POLE HEADER (CHỈ MỞ 1 LẦN!)
                            polesHtml += '  <div class="pole-header-modal">';
                            polesHtml += '    <div class="pole-name-modal">⚡ ' + pole.poleName + '</div>';
                            polesHtml += '    <div style="display:flex; gap:8px; align-items:center;">';

                            // Add Connector Button
                            polesHtml += '      <button class="btn-action btn-edit" onclick="openAddConnectorModal(\'' + pole.poleId + '\', \'' + data.stationId + '\')" style="padding:4px 8px; font-size:12px;">';
                            polesHtml += '        <i class="fas fa-plus"></i> Add Connector';
                            polesHtml += '      </button>';

                            // Pole Status Dropdown
                            polesHtml += '      <select class="status-select-inline" onchange="updatePoleStatus(\'' + pole.poleId + '\', this.value)">';
                            polesHtml += '        <option value="Active" ' + (pole.status === 'Active' ? 'selected' : '') + '>Active</option>';
                            polesHtml += '        <option value="Inactive" ' + (pole.status === 'Inactive' ? 'selected' : '') + '>Inactive</option>';
                            polesHtml += '        <option value="Maintenance" ' + (pole.status === 'Maintenance' ? 'selected' : '') + '>Maintenance</option>';
                            polesHtml += '      </select>';

                            // Delete Pole Button
                            polesHtml += '      <button class="btn-icon-delete" onclick="deletePole(\'' + pole.poleId + '\', \'' + data.stationId + '\')" title="Delete Pole">';
                            polesHtml += '        <i class="fas fa-trash"></i>';
                            polesHtml += '      </button>';

                            polesHtml += '    </div>';
                            polesHtml += '  </div>'; // ✅ ĐÓNG pole-header-modal

                            // ✅ CONNECTOR LIST
                            if (pole.connectors && pole.connectors.length > 0) {
                                pole.connectors.forEach(conn => {
                                    polesHtml += '  <div class="connector-item-modal">';
                                    polesHtml += '    <div class="connector-header-modal">';
                                    polesHtml += '      <div>';
                                    polesHtml += '        <div class="connector-info-modal">' + conn.type + ' - ' + conn.position + '</div>';
                                    polesHtml += '        <div class="connector-specs-modal">';
                                    polesHtml += '          ' + conn.power.toFixed(1) + ' kW • ' + conn.level + ' • ';

                                    // Editable Price
                                    polesHtml += '          <span class="price-editable" onclick="editConnectorPrice(\'' + conn.connectorId + '\', ' + conn.price + ')">';
                                    polesHtml += '            ' + conn.price.toLocaleString('vi-VN') + ' VND/kWh';
                                    polesHtml += '            <i class="fas fa-edit" style="font-size:10px; margin-left:4px; opacity:0.6;"></i>';
                                    polesHtml += '          </span>';

                                    polesHtml += '        </div>';
                                    polesHtml += '      </div>';
                                    polesHtml += '      <div style="display:flex; gap:8px; align-items:center;">';

                                    // Connector Status Dropdown
                                    polesHtml += '        <select class="status-select-inline" onchange="updateConnectorStatus(\'' + conn.connectorId + '\', this.value)">';
                                    polesHtml += '          <option value="Available" ' + (conn.status === 'Available' ? 'selected' : '') + '>Available</option>';
                                    polesHtml += '          <option value="Charging" ' + (conn.status === 'Charging' ? 'selected' : '') + '>Charging</option>';
                                    polesHtml += '          <option value="Booking" ' + (conn.status === 'Booking' ? 'selected' : '') + '>Booking</option>';
                                    polesHtml += '          <option value="Unavailable" ' + (conn.status === 'Unavailable' ? 'selected' : '') + '>Unavailable</option>';
                                    polesHtml += '          <option value="Maintenance" ' + (conn.status === 'Maintenance' ? 'selected' : '') + '>Maintenance</option>';
                                    polesHtml += '        </select>';

                                    // Delete Connector Button
                                    polesHtml += '        <button class="btn-icon-delete" onclick="deleteConnector(\'' + conn.connectorId + '\', \'' + data.stationId + '\')" title="Delete Connector">';
                                    polesHtml += '          <i class="fas fa-trash"></i>';
                                    polesHtml += '        </button>';

                                    polesHtml += '      </div>';
                                    polesHtml += '    </div>'; // Close connector-header-modal
                                    polesHtml += '  </div>'; // Close connector-item-modal
                                });
                            } else {
                                polesHtml += '  <div class="empty-state-modal">No connectors in this pole</div>';
                            }

                            polesHtml += '</div>'; // ✅ ĐÓNG pole-card-modal
                        });

                        document.getElementById('polesConnectorsContent').innerHTML = polesHtml;
                    } else {
                        // ✅ Khi KHÔNG có poles
                        polesHtml += '<div class="empty-state-modal">';
                        polesHtml += '  <i class="fas fa-plug" style="font-size:48px; opacity:0.3; margin-bottom:16px;"></i>';
                        polesHtml += '  <p>No poles found in this station</p>';
                        polesHtml += '</div>';

                        document.getElementById('polesConnectorsContent').innerHTML = polesHtml;
                    }
                })
                .catch(error => {
                    console.error('[ERROR] Loading station detail:', error);
                    document.getElementById('stationInfoContent').innerHTML =
                            '<p style="text-align:center; color:#ef4444;">❌ Failed to load station details<br><small>' + error.message + '</small></p>';
                });
    }

// Update station status
    function updateStationStatus(stationId, newStatus) {
        if (!confirm('Update station status to ' + newStatus + '?')) {
            // Reset select if canceled
            location.reload();
            return;
        }

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=updateStationStatus&stationId=' + stationId + '&status=' + newStatus
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Station status updated successfully!');
                        location.reload();
                    } else {
                        alert('❌ Failed to update status: ' + data.message);
                        location.reload();
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating status');
                    location.reload();
                });
    }

// Delete station
    function deleteStation(stationId) {
        if (!confirm('⚠️ Delete this station?\n\nThis will set status to Inactive (Soft Delete).\n\nPoles and connectors will remain.')) {
            return;
        }

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=deleteStation&stationId=' + stationId + '&deleteType=soft'
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Station deleted successfully!');
                        closeDetailModal();
                        location.reload();
                    } else {
                        alert('❌ Failed to delete station: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error deleting station');
                });
    }

// Update pole status
    function updatePoleStatus(poleId, newStatus) {
        console.log('[DEBUG] Updating pole status:', poleId, newStatus);

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=updatePoleStatus&poleId=' + poleId + '&status=' + newStatus
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        console.log('[INFO] Pole status updated');
                        alert('✅ Pole status updated!');
                    } else {
                        alert('❌ Failed to update pole status: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating pole status');
                });
    }

// Delete pole
    function deletePole(poleId, stationId) {
        if (!confirm('⚠️ Delete this pole and all its connectors?')) {
            return;
        }

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=deletePole&poleId=' + poleId
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Pole deleted successfully!');
                        openStationDetail(stationId); // Reload detail
                    } else {
                        alert('❌ Failed to delete pole: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error deleting pole');
                });
    }

// Edit connector price
    function editConnectorPrice(connectorId, currentPrice) {
        const newPrice = prompt('Enter new price (VND/kWh):', currentPrice);

        if (newPrice === null || newPrice.trim() === '') {
            return;
        }

        const priceValue = parseFloat(newPrice);
        if (isNaN(priceValue) || priceValue < 0) {
            alert('❌ Invalid price value');
            return;
        }

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=updateConnectorPrice&connectorId=' + connectorId + '&price=' + priceValue
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Price updated successfully!');
                        location.reload();
                    } else {
                        alert('❌ Failed to update price: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating price');
                });
    }

// Update connector status
    function updateConnectorStatus(connectorId, newStatus) {
        console.log('[DEBUG] Updating connector status:', connectorId, newStatus);

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=updateConnectorStatus&connectorId=' + connectorId + '&status=' + newStatus
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        console.log('[INFO] Connector status updated');
                        alert('✅ Connector status updated!');
                    } else {
                        alert('❌ Failed to update connector status: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating connector status');
                });
    }

// Delete connector
    function deleteConnector(connectorId, stationId) {
        if (!confirm('⚠️ Delete this connector?')) {
            return;
        }

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=deleteConnector&connectorId=' + connectorId
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Connector deleted successfully!');
                        openStationDetail(stationId); // Reload detail
                    } else {
                        alert('❌ Failed to delete connector: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error deleting connector');
                });
    }

// Placeholder for edit station
    function editStation(stationId) {
        alert('🚧 Edit station feature - coming soon!\nStation ID: ' + stationId);
    }

// ========== DATE FILTER FUNCTIONS ==========
    function applyDateFilter() {
        const fromDate = document.getElementById('filterFromDate').value;
        const toDate = document.getElementById('filterToDate').value;

        if (!fromDate || !toDate) {
            alert('⚠️ Please select both From Date and To Date');
            return;
        }

        if (new Date(fromDate) > new Date(toDate)) {
            alert('⚠️ From Date cannot be later than To Date');
            return;
        }

        // Clear quick filter active state
        document.querySelectorAll('.quick-filter-btn').forEach(btn => btn.classList.remove('active'));

        // Update date range display
        const fromFormatted = new Date(fromDate).toLocaleDateString('vi-VN');
        const toFormatted = new Date(toDate).toLocaleDateString('vi-VN');
        document.getElementById('dateRangeText').textContent = fromFormatted + ' - ' + toFormatted;

        // Reload statistics with date filter
        loadStationData(currentStationId, fromDate, toDate);
    }

    function setQuickFilter(period) {
        const today = new Date();
        let fromDate, toDate;

        toDate = today.toISOString().split('T')[0]; // Today

        switch(period) {
            case 'today':
                fromDate = toDate;
                document.getElementById('dateRangeText').textContent = 'Today';
                break;
            case 'week':
                const weekAgo = new Date(today);
                weekAgo.setDate(today.getDate() - 7);
                fromDate = weekAgo.toISOString().split('T')[0];
                document.getElementById('dateRangeText').textContent = 'Last 7 Days';
                break;
            case 'month':
                const monthAgo = new Date(today);
                monthAgo.setMonth(today.getMonth() - 1);
                fromDate = monthAgo.toISOString().split('T')[0];
                document.getElementById('dateRangeText').textContent = 'Last 30 Days';
                break;
            case 'all':
                fromDate = null;
                toDate = null;
                document.getElementById('dateRangeText').textContent = 'All Time';
                document.getElementById('filterFromDate').value = '';
                document.getElementById('filterToDate').value = '';
                break;
        }

        // Update input fields
        if (fromDate) {
            document.getElementById('filterFromDate').value = fromDate;
            document.getElementById('filterToDate').value = toDate;
        }

        // Update active state
        document.querySelectorAll('.quick-filter-btn').forEach(btn => btn.classList.remove('active'));
        event.target.classList.add('active');

        // Reload data
        loadStationData(currentStationId, fromDate, toDate);
    }
// ========== END DATE FILTER FUNCTIONS ==========

    function openAddPoleModal(stationId) {
        document.getElementById('poleStationId').value = stationId;
        document.getElementById('addPoleForm').reset();
        document.getElementById('poleStationId').value = stationId; // Reset lại sau khi form reset
        document.getElementById('addPoleModal').classList.add('show');
        document.body.style.overflow = 'hidden';
    }

    function closeAddPoleModal() {
        document.getElementById('addPoleModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

    document.getElementById('addPoleForm').addEventListener('submit', function (e) {
        e.preventDefault();

        const formData = new FormData(this);
        formData.append('action', 'createPole');

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            body: new URLSearchParams(formData)
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Pole created successfully!');
                        closeAddPoleModal();
                        const stationId = document.getElementById('poleStationId').value;
                        openStationDetail(stationId); // Reload station detail
                    } else {
                        alert('❌ Failed to create pole: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error creating pole');
                });
    });

// ========== ADD CONNECTOR FUNCTIONS ==========
    function openAddConnectorModal(poleId, stationId) {
        document.getElementById('connectorPoleId').value = poleId;
        document.getElementById('connectorStationId').value = stationId;
        document.getElementById('addConnectorForm').reset();
        document.getElementById('connectorPoleId').value = poleId; // Reset lại
        document.getElementById('connectorStationId').value = stationId;
        document.getElementById('addConnectorModal').classList.add('show');
        document.body.style.overflow = 'hidden';
    }

    function closeAddConnectorModal() {
        document.getElementById('addConnectorModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

    document.getElementById('addConnectorForm').addEventListener('submit', function (e) {
        e.preventDefault();

        const formData = new FormData(this);
        formData.append('action', 'createConnector');

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            body: new URLSearchParams(formData)
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Connector created successfully!');
                        closeAddConnectorModal();
                        const stationId = document.getElementById('connectorStationId').value;
                        openStationDetail(stationId); // Reload station detail
                    } else {
                        alert('❌ Failed to create connector: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error creating connector');
                });
    });

// Close modals when clicking outside
    window.onclick = function (event) {
        const createModal = document.getElementById('createStationModal');
        const detailModal = document.getElementById('stationDetailModal');
        const poleModal = document.getElementById('addPoleModal');
        const connectorModal = document.getElementById('addConnectorModal');

        if (event.target === createModal)
            closeCreateModal();
        if (event.target === detailModal)
            closeDetailModal();
        if (event.target === poleModal)
            closeAddPoleModal();
        if (event.target === connectorModal)
            closeAddConnectorModal();
    }

// Close with ESC
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            closeCreateModal();
            closeDetailModal();
            closeAddPoleModal();
            closeAddConnectorModal();
        }
    });

    function openEditStationModal(stationId) {
        console.log('[DEBUG] Opening edit modal for station:', stationId);

        // Show modal with loading state
        document.getElementById('editStationModal').classList.add('show');
        document.body.style.overflow = 'hidden';

        // Disable form while loading
        const form = document.getElementById('editStationForm');
        form.querySelectorAll('input, textarea, select, button').forEach(el => el.disabled = true);

        // Fetch station data
        fetch('${pageContext.request.contextPath}/StationAdminController?action=getStationForEdit&stationId=' + stationId)
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to fetch station data');
                    }
                    return response.json();
                })
                .then(data => {
                    console.log('[DEBUG] Station data loaded:', data);

                    // Populate form
                    document.getElementById('editStationId').value = data.stationId;
                    document.getElementById('editStationName').value = data.stationName;
                    document.getElementById('editAddress').value = data.address;
                    document.getElementById('editLatitude').value = data.latitude;
                    document.getElementById('editLongitude').value = data.longitude;
                    document.getElementById('editServiceHours').value = data.serviceHours || '';
                    document.getElementById('editBookingFee').value = data.bookingFee;
                    document.getElementById('editStatus').value = data.status;

                    // Re-enable form
                    form.querySelectorAll('input, textarea, select, button').forEach(el => el.disabled = false);
                })
                .catch(error => {
                    console.error('[ERROR] Loading station for edit:', error);
                    alert('❌ Failed to load station data: ' + error.message);
                    closeEditStationModal();
                });
    }

    function closeEditStationModal() {
        document.getElementById('editStationModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

// Handle edit station form submission
    document.getElementById('editStationForm').addEventListener('submit', function (e) {
        e.preventDefault();

        const formData = new FormData(this);
        formData.append('action', 'updateStationFull');

        // Disable submit button
        const submitBtn = this.querySelector('button[type="submit"]');
        const originalText = submitBtn.innerHTML;
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            body: new URLSearchParams(formData)
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('✅ Station updated successfully!');
                        closeEditStationModal();
                        location.reload(); // Reload to see changes
                    } else {
                        alert('❌ Failed to update station: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating station: ' + error.message);
                })
                .finally(() => {
                    // Re-enable submit button
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = originalText;
                });
    });

// Update editStation function (thay thế placeholder cũ)
    function editStation(stationId) {
        openEditStationModal(stationId);
    }

// Close edit modal when clicking outside
    window.onclick = function (event) {
        const createModal = document.getElementById('createStationModal');
        const detailModal = document.getElementById('stationDetailModal');
        const poleModal = document.getElementById('addPoleModal');
        const connectorModal = document.getElementById('addConnectorModal');
        const editModal = document.getElementById('editStationModal'); // ✅ ADD

        if (event.target === createModal)
            closeCreateModal();
        if (event.target === detailModal)
            closeDetailModal();
        if (event.target === poleModal)
            closeAddPoleModal();
        if (event.target === connectorModal)
            closeAddConnectorModal();
        if (event.target === editModal)
            closeEditStationModal(); // ✅ ADD
    }

// Close with ESC
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            closeCreateModal();
            closeDetailModal();
            closeAddPoleModal();
            closeAddConnectorModal();
            closeEditStationModal(); // ✅ ADD
        }
    });
</script>
