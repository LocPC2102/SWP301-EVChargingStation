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

    .cascading-update {
        animation: pulse 1.5s ease-in-out infinite;
        background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
        border-left: 4px solid #10b981;
        padding: 16px 20px;
        border-radius: 8px;
        margin: 20px 0;
        text-align: center;
        font-size: 16px;
        font-weight: 600;
        color: #065f46;
    }

    .cascading-update i {
        color: #10b981;
        margin-right: 10px;
        font-size: 18px;
    }

    @keyframes pulse {
        0%, 100% {
            opacity: 1;
            transform: scale(1);
        }
        50% {
            opacity: 0.8;
            transform: scale(1.02);
        }
    }

    /* Status badge colors */
    .status-badge.status-active {
        background: #d1fae5;
        color: #065f46;
    }

    .status-badge.status-inactive {
        background: #fee2e2;
        color: #991b1b;
    }

    .status-badge.status-maintenance {
        background: #fef3c7;
        color: #92400e;
    }

    .connector-box {
        transition: all 0.2s ease;
    }

    .connector-box:hover {
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    }

    /* Dark mode */
    body.dark-mode .connector-box {
        background: #374151 !important;
        border-color: rgba(255, 255, 255, 0.1) !important;
    }

    body.dark-mode .connector-box span,
    body.dark-mode .connector-box div {
        color: #e0e0e0 !important;
    }

    body.dark-mode .connector-box .status-select-inline {
        background: #1f2937;
        color: #e0e0e0;
        border-color: rgba(255, 255, 255, 0.1);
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
        border-radius: 12px;
        padding: 20px;
        text-align: center;
        transition: all 0.3s;
    }

    body.dark-mode .station-stat-card {
        background: linear-gradient(135deg, #047857 0%, #059669 100%);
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
        background: linear-gradient(135deg, #fda085 0%, #f6d365 100%);
    }

    body.dark-mode .station-stat-card.revenue {
        background: linear-gradient(135deg, #f59e0b 0%, #b45309 100%);
    }

    .station-stat-card.revenue .station-stat-icon {
        color: white;
    }

    .station-stat-card.revenue .station-stat-value {
        color: white;
    }

    body.dark-mode .station-stat-card.revenue .station-stat-value {
        color: white;
    }

    .station-stat-card.revenue .station-stat-label {
        color: white;
    }

    body.dark-mode .station-stat-card.revenue .station-stat-label {
        color: white;
    }

    .station-stat-card.sessions {
        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    }

    body.dark-mode .station-stat-card.sessions {
        background: linear-gradient(135deg, #0e7490 0%, #0891b2 100%);
    }

    .station-stat-card.sessions .station-stat-icon {
        color: white;
    }

    .station-stat-card.sessions .station-stat-value {
        color: white;
    }

    body.dark-mode .station-stat-card.sessions .station-stat-value {
        color: white;
    }

    .station-stat-card.sessions .station-stat-label {
        color: white;
    }

    body.dark-mode .station-stat-card.sessions .station-stat-label {
        color: white;
    }

    .station-stat-card.energy {
        background: linear-gradient(to bottom right, #1abc9c 0%, #3ee98a 100%);
    }

    body.dark-mode .station-stat-card.energy {
        background: linear-gradient(to bottom right, #1abc9c 0%, #3ee98a 100%);
    }

    .station-stat-card.energy .station-stat-icon {
        color: white;
    }

    .station-stat-card.energy .station-stat-value {
        color: white;
    }

    body.dark-mode .station-stat-card.energy .station-stat-value {
        color: white;
    }

    .station-stat-card.energy .station-stat-label {
        color: white;
    }

    body.dark-mode .station-stat-card.energy .station-stat-label {
        color: white;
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

    /* Edit Connector Warning */
    #editConnectorWarning {
        background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
        border-left: 4px solid #f59e0b;
        padding: 12px 16px;
        border-radius: 8px;
        margin-top: 12px;
        animation: slideIn 0.3s ease;
    }

    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateY(-10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    #editConnectorWarning p {
        margin: 0;
        color: #92400e;
        font-size: 13px;
        line-height: 1.6;
    }

    #editConnectorWarning i {
        color: #f59e0b;
        margin-right: 8px;
    }

    #editCurrentStatus {
        color: #dc2626;
        font-weight: 700;
        text-transform: uppercase;
    }

    /* Dark mode */
    body.dark-mode #editConnectorWarning {
        background: rgba(251, 191, 36, 0.15);
        border-color: #fbbf24;
    }

    body.dark-mode #editConnectorWarning p {
        color: #fbbf24;
    }

    .pole-full-badge {
        font-size: 11px;
        padding: 4px 8px;
        background: linear-gradient(135deg, #e5e7eb, #d1d5db);
        color: #6b7280;
        border-radius: 6px;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 4px;
    }

    .pole-full-badge i {
        color: #10b981;
    }

    body.dark-mode .pole-full-badge {
        background: rgba(107, 114, 128, 0.2);
        color: #9ca3af;
    }

    body.dark-mode .pole-full-badge i {
        color: #34d399;
    }
    /* ========== REVENUE STATS SECTION ========== */
    .revenue-stats-section {
        margin: 30px 0 20px 0;
    }

    .revenue-stats-section h3 {
        font-size: 1.2rem;
        font-weight: 600;
        margin-bottom: 16px;
        color: #1f2937;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    body.dark-mode .revenue-stats-section h3 {
        color: #e0e0e0;
    }

    .revenue-stats-section h3 i {
        color: #10b981;
        font-size: 1.3rem;
    }

    body.dark-mode .revenue-stats-section h3 i {
        color: #34d399;
    }

    .revenue-stats-container {
        display: flex;
        flex-wrap: wrap;
        gap: 24px;
        margin-bottom: 30px;
    }

    .revenue-stat-card {
        flex-grow: 1;
        flex-basis: 250px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 12px;
        padding: 24px;
        box-shadow: 0 4px 12px rgba(102, 126, 234, 0.25);
        transition: all 0.3s ease;
        color: white;
        position: relative;
        overflow: hidden;
    }

    .revenue-stat-card::before {
        content: '';
        position: absolute;
        top: -50%;
        right: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
        opacity: 0;
        transition: opacity 0.3s ease;
    }

    .revenue-stat-card:hover::before {
        opacity: 1;
    }

    .revenue-stat-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(102, 126, 234, 0.35);
    }

    body.dark-mode .revenue-stat-card {
        background: linear-gradient(135deg, #4c1d95 0%, #5b21b6 100%);
        box-shadow: 0 4px 12px rgba(91, 33, 182, 0.3);
    }

    body.dark-mode .revenue-stat-card:hover {
        box-shadow: 0 8px 20px rgba(91, 33, 182, 0.4);
    }

    .revenue-stat-card.revenue-card {
        background: linear-gradient(135deg, #fda085 0%, #f6d365 100%);
    }

    body.dark-mode .revenue-stat-card.revenue-card {
        background: linear-gradient(135deg, #f59e0b 0%, #b45309 100%);
    }

    .revenue-stat-card.sessions-card {
        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    }

    body.dark-mode .revenue-stat-card.sessions-card {
        background: linear-gradient(135deg, #0e7490 0%, #0891b2 100%);
    }

    .revenue-stat-card.energy-card {
        background: linear-gradient(to bottom right, #1abc9c 0%, #3ee98a 100%);
    }

    body.dark-mode .revenue-stat-card.energy-card {
        background: linear-gradient(to bottom right, #1abc9c 0%, #3ee98a 100%);
    }

    .revenue-stat-card h4 {
        font-size: 0.85rem;
        font-weight: 600;
        text-transform: uppercase;
        margin: 0 0 12px 0;
        opacity: 0.9;
        letter-spacing: 0.5px;
    }

    .revenue-stat-card .stat-content {
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .revenue-stat-card .stat-main p {
        font-size: 1.8rem;
        font-weight: 700;
        margin: 0;
        line-height: 1;
    }

    .revenue-stat-card .stat-from {
        display: block;
        font-size: 0.75rem;
        margin-top: 8px;
        opacity: 0.8;
    }

    .revenue-stat-icon {
        font-size: 2.5rem;
        opacity: 0.3;
    }

    /* ========== STATION STATS SECTION ========== */
    .station-stats-section {
        margin: 20px 0 30px 0;
    }

    .station-stats-section h3 {
        font-size: 1.2rem;
        font-weight: 600;
        margin-bottom: 16px;
        color: #1f2937;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    body.dark-mode .station-stats-section h3 {
        color: #e0e0e0;
    }

    .station-stats-section h3 i {
        color: #3b82f6;
        font-size: 1.3rem;
    }

    body.dark-mode .station-stats-section h3 i {
        color: #60a5fa;
    }

    /* ========== STATISTICS DATE FILTER ========== */
    .statistics-date-filter {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 20px;
        padding: 16px;
        background: rgba(255, 255, 255, 0.5);
        border-radius: 8px;
        backdrop-filter: blur(10px);
    }

    body.dark-mode .statistics-date-filter {
        background: rgba(31, 41, 55, 0.5);
    }

    .statistics-date-filter label {
        font-size: 0.9rem;
        font-weight: 600;
        color: #374151;
        white-space: nowrap;
    }

    body.dark-mode .statistics-date-filter label {
        color: #e0e0e0;
    }

    .statistics-date-filter input[type="date"] {
        padding: 8px 12px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 0.9rem;
        background: white;
        color: #374151;
    }

    body.dark-mode .statistics-date-filter input[type="date"] {
        background: #1f2937;
        border-color: #374151;
        color: #e0e0e0;
    }

    .statistics-date-filter .btn-apply {
        padding: 8px 20px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 6px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
        white-space: nowrap;
    }

    .statistics-date-filter .btn-apply:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
    }

    .statistics-date-filter .btn-reset {
        padding: 8px 16px;
        background: #6b7280;
        color: white;
        border: none;
        border-radius: 6px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
        white-space: nowrap;
    }

    .statistics-date-filter .btn-reset:hover {
        background: #4b5563;
    }

    /* Filter bar with create button */
    .filter-bar-with-create {
        display: flex;
        gap: 16px;
        /*align-items: center;*/
        margin-bottom: 24px;
    }

    .filter-bar-with-create .filter-bar {
        flex: 1;
        margin: 0;
    }

    .filter-bar-with-create .btn-create {
        flex-shrink: 0;
        margin: 0;
        /*height: 1000*/
    }

    .new-filter-form {
        margin: 0;
    }

    .content-card h2 {
        padding-bottom: 0 !important;
        margin-bottom: 0 !important;
    }
</style>
<div>
    <h2><fmt:message key="sidebar.station" /> (${stationList.size()})</h2>

    <%-- ============================================= --%>
    <%-- REVENUE STATISTICS SECTION --%>
    <%-- ============================================= --%>
    <div class="revenue-stats-section">
        <h3>
            Revenue & Usage Statistics
        </h3>

        <%-- Date Filter for Statistics --%>
        <div class="statistics-date-filter">
            <label><i class="fas fa-calendar-alt"></i> From:</label>
            <input type="date" id="statisticsFromDate" />

            <label>To:</label>
            <input type="date" id="statisticsToDate" />

            <button class="btn-apply" onclick="applyStatisticsFilter()">
                <i class="fas fa-filter"></i> Apply
            </button>

            <button class="btn-reset" onclick="resetStatisticsFilter()">
                <i class="fas fa-refresh"></i> Reset
            </button>
        </div>

        <div class="revenue-stats-container">
            <%-- Card 1: Total Revenue --%>
            <div class="revenue-stat-card revenue-card">
                <h4><i class="fas fa-dollar-sign"></i> Total Revenue</h4>
                <div class="stat-content">
                    <div class="stat-main">
                        <p><fmt:formatNumber value="${totalRevenue}" pattern="#,###" /> VND</p>
                        <c:choose>
                            <c:when test="${not empty statisticsFromDate and not empty statisticsToDate}">
                                <span class="stat-from">${statisticsFromDate} to ${statisticsToDate}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="stat-from">All time</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="revenue-stat-icon">
                        <i class="fas fa-coins"></i>
                    </div>
                </div>
            </div>

            <%-- Card 2: Total Charging Sessions --%>
            <div class="revenue-stat-card sessions-card">
                <h4><i class="fas fa-charging-station"></i> Total Sessions</h4>
                <div class="stat-content">
                    <div class="stat-main">
                        <p><fmt:formatNumber value="${totalSessions}" pattern="#,##0" /></p>
                        <c:choose>
                            <c:when test="${not empty statisticsFromDate and not empty statisticsToDate}">
                                <span class="stat-from">${statisticsFromDate} to ${statisticsToDate}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="stat-from">Completed</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="revenue-stat-icon">
                        <i class="fas fa-plug"></i>
                    </div>
                </div>
            </div>

            <%-- Card 3: Total Energy Consumed --%>
            <div class="revenue-stat-card energy-card">
                <h4><i class="fas fa-bolt"></i> Total Energy</h4>
                <div class="stat-content">
                    <div class="stat-main">
                        <p><fmt:formatNumber value="${totalKWh}" pattern="#,##0.00" /> kWh</p>
                        <c:choose>
                            <c:when test="${not empty statisticsFromDate and not empty statisticsToDate}">
                                <span class="stat-from">${statisticsFromDate} to ${statisticsToDate}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="stat-from">All time</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="revenue-stat-icon">
                        <i class="fas fa-battery-full"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%-- ============================================= --%>
    <%-- STATION STATISTICS SECTION --%>
    <%-- ============================================= --%>
    <div class="station-stats-section">
        <h3>
            Station Overview
        </h3>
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
    </div>
    <%-- ============================================= --%>
    <%-- FILTER BAR WITH CREATE BUTTON --%>
    <%-- ============================================= --%>
    <div class="filter-bar-with-create">
        <div class="filter-bar">
            <%-- Form submits to MainController which forwards to ManageStationController --%>
            <form method="get" action="${pageContext.request.contextPath}/StationAdminController" class="new-filter-form">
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

        <%-- Create Button (Right side) --%>
        <button class="btn-create" onclick="openCreateModal()">
            <i class="fas fa-plus"></i>
            Create New Station
        </button>
    </div>
    <%-- ============================================= --%>
    <%-- END FILTER BAR WITH CREATE BUTTON --%>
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
                               step="0.1" min="1" placeholder="e.g., 7.4, 22, 50, 150">
                        <small id="powerHint">
                            • AC: 3.7-22 kW (slow/medium)<br>
                            • DC: 50-500 kW (fast)
                        </small>
                    </div>

                    <div class="form-group">
                        <label for="basePricePerKWH">Price (VND/kWh) <span class="required">*</span></label>
                        <input type="number" id="basePricePerKWH" name="basePricePerKWH" required 
                               step="1" min="1000" placeholder="e.g., 3000, 3500, 4000">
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
                               step="1" min="1000" placeholder="e.g., 15000">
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
<!-- Edit Connector Modal -->
<div id="editConnectorModal" class="modal">
    <div class="modal-content" style="max-width: 700px;">
        <form id="editConnectorForm">
            <input type="hidden" id="editConnectorId" name="connectorId">
            <input type="hidden" id="editConnectorStationId" name="stationId">

            <div class="modal-header">
                <h3><i class="fas fa-edit"></i> Edit Connector</h3>
                <button type="button" class="modal-close" onclick="closeEditConnectorModal()">&times;</button>
            </div>

            <div class="modal-body">
                <div class="form-row">
                    <div class="form-group">
                        <label for="editChargingType">Charging Type <span class="required">*</span></label>
                        <select id="editChargingType" name="chargingType" required>
                            <option value="Type1">Type1</option>
                            <option value="Type2">Type2</option>
                            <option value="CHAdeMO">CHAdeMO</option>
                            <option value="CCS1">CCS1</option>
                            <option value="CCS2">CCS2</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="editChargingLevel">Charging Level <span class="required">*</span></label>
                        <select id="editChargingLevel" name="chargingLevel" required>
                            <option value="AC">AC</option>
                            <option value="DC">DC</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="editMaxPowerKW">Max Power (kW) <span class="required">*</span></label>
                        <input type="number" id="editMaxPowerKW" name="maxPowerKW" required 
                               step="0.1" min="1" placeholder="e.g., 7.4, 22, 50, 150">
                        <small id="editPowerHint">
                            • AC: 3.7-22 kW (slow/medium)<br>
                            • DC: 50-500 kW (fast)
                        </small>
                    </div>

                    <div class="form-group">
                        <label for="editBasePricePerKWH">Price (VND/kWh) <span class="required">*</span></label>
                        <input type="number" id="editBasePricePerKWH" name="basePricePerKWH" required 
                               step="1" min="1000" placeholder="e.g., 3000, 3500, 4000">
                        <small>Typical range: 2,500-4,500 VND/kWh</small>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="editPosition">Position <span class="required">*</span></label>
                        <select id="editPosition" name="position" required>
                            <option value="Left">Left</option>
                            <option value="Right">Right</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="editConnectorStatus">Status <span class="required">*</span></label>
                        <select id="editConnectorStatus" name="status" required>
                            <option value="Available">Available</option>
                            <option value="Unavailable">Unavailable</option>
                            <option value="Maintenance">Maintenance</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label for="editTypeDescription">Description</label>
                    <textarea id="editTypeDescription" name="typeDescription" rows="2"
                              placeholder="Optional: Additional notes about this connector..."></textarea>
                </div>

                <div id="editConnectorWarning" style="display:none; background:#fef3c7; border-left:4px solid #f59e0b; padding:12px; border-radius:6px; margin-top:12px;">
                    <p style="margin:0; color:#92400e; font-size:13px;">
                        <i class="fas fa-exclamation-triangle"></i>
                        <strong>Warning:</strong> This connector is currently <span id="editCurrentStatus" style="font-weight:700;"></span>.
                        You can only change it to Available/Unavailable/Maintenance.
                    </p>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-modal btn-cancel" onclick="closeEditConnectorModal()">Cancel</button>
                <button type="submit" class="btn-modal btn-submit">
                    <i class="fas fa-save"></i>
                    Save Changes
                </button>
            </div>
        </form>
    </div>
</div>
<script>
// ========== STATISTICS DATE FILTER ==========
    function applyStatisticsFilter() {
        const fromDate = document.getElementById('statisticsFromDate').value;
        const toDate = document.getElementById('statisticsToDate').value;

        if (!fromDate || !toDate) {
            alert('Please select both From and To dates');
            return;
        }

        if (new Date(fromDate) > new Date(toDate)) {
            alert('From date cannot be after To date');
            return;
        }

        // Reload page with date parameters
        const url = new URL(window.location.href);
        url.searchParams.set('statisticsFromDate', fromDate);
        url.searchParams.set('statisticsToDate', toDate);
        window.location.href = url.toString();
    }

    function resetStatisticsFilter() {
        // Remove date parameters and reload
        const url = new URL(window.location.href);
        url.searchParams.delete('statisticsFromDate');
        url.searchParams.delete('statisticsToDate');
        window.location.href = url.toString();
    }

// Set date values from URL parameters on page load
    document.addEventListener('DOMContentLoaded', function () {
        const urlParams = new URLSearchParams(window.location.search);
        const fromDate = urlParams.get('statisticsFromDate');
        const toDate = urlParams.get('statisticsToDate');

        if (fromDate)
            document.getElementById('statisticsFromDate').value = fromDate;
        if (toDate)
            document.getElementById('statisticsToDate').value = toDate;
    });

// ========== END STATISTICS DATE FILTER ==========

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
                    const stats = {
                        totalRevenue: data.totalRevenue || 0,
                        totalSessions: data.totalSessions || 0,
                        totalKWh: data.totalKWh || 0
                    };

                    console.log('[DEBUG] Statistics:', stats);

                    let statsHtml = '';

                    // Total Revenue Card
                    statsHtml += '<div class="station-stat-card revenue">';
                    statsHtml += '  <div class="station-stat-icon"><i class="fas fa-dollar-sign"></i></div>';
                    statsHtml += '  <div class="station-stat-value">'
                            + new Intl.NumberFormat('vi-VN', {maximumFractionDigits: 0}).format(stats.totalRevenue)
                            + ' VND</div>';
                    statsHtml += '  <div class="station-stat-label">Total Revenue</div>';
                    statsHtml += '</div>';

                    // Total Sessions Card
                    statsHtml += '<div class="station-stat-card sessions">';
                    statsHtml += '  <div class="station-stat-icon"><i class="fas fa-charging-station"></i></div>';
                    statsHtml += '  <div class="station-stat-value">' + stats.totalSessions.toLocaleString('vi-VN') + '</div>';
                    statsHtml += '  <div class="station-stat-label">Total Charging Sessions</div>';
                    statsHtml += '</div>';

                    // Total kWh Card
                    statsHtml += '<div class="station-stat-card energy">';
                    statsHtml += '  <div class="station-stat-icon"><i class="fas fa-bolt"></i></div>';
                    statsHtml += '  <div class="station-stat-value">' + parseFloat(stats.totalKWh).toLocaleString('vi-VN', {minimumFractionDigits: 2, maximumFractionDigits: 2}) + ' kWh</div>';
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

                    polesHtml += '<button class="btn-action btn-edit" onclick="openAddPoleModal(\'' + data.stationId + '\')" style="margin-bottom:16px;">';
                    polesHtml += '  <i class="fas fa-plus"></i> Add New Pole';
                    polesHtml += '</button>';

                    if (data.poles && data.poles.length > 0) {
                        data.poles.forEach(pole => {
                            polesHtml += '<div class="pole-card-modal">';

                            // POLE HEADER
                            polesHtml += '  <div class="pole-header-modal">';
                            polesHtml += '    <div class="pole-name-modal">⚡ ' + pole.poleName + '</div>';
                            polesHtml += '    <div style="display:flex; gap:8px; align-items:center;">';

                            const connectorCount = pole.connectors ? pole.connectors.length : 0;

                            if (connectorCount < 2) {
                                polesHtml += '      <button class="btn-action btn-edit" onclick="openAddConnectorModal(\'' + pole.poleId + '\', \'' + data.stationId + '\')" style="padding:4px 8px; font-size:12px;">';
                                polesHtml += '        <i class="fas fa-plus"></i> Add Connector';
                                polesHtml += '      </button>';
                            }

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
                            polesHtml += '  </div>'; // Close pole-header-modal

                            // ========== CONNECTORS ==========
                            if (pole.connectors && pole.connectors.length > 0) {
                                pole.connectors.forEach(conn => {
                                    // Safe data extraction
                                    const chargingType = conn.type || 'Unknown Type';
                                    const power = conn.power && conn.power > 0 ? (' (' + conn.power + ' kW)') : '';
                                    const price = conn.price && conn.price > 0
                                            ? conn.price.toLocaleString('vi-VN') + ' VND/kWh'
                                            : 'N/A';
                                    const position = conn.position || 'N/A';

                                    // ✅ RENDER CONNECTOR BOX
                                    polesHtml += '<div data-connector-id="' + conn.connectorId + '" class="connector-box" style="padding:12px;background:#f9fafb;border-radius:8px;margin-bottom:10px;border:1px solid #e5e7eb;">';

                                    // Header với status
                                    polesHtml += '  <div style="display:flex;justify-content:space-between;align-items:center;font-weight:700;margin-bottom:8px;">';
                                    polesHtml += '    <span style="color:#1f2937;font-size:14px;">' + chargingType + power + '</span>';

                                    // Status badge hoặc dropdown
                                    if (conn.status === 'Charging' || conn.status === 'Booking') {
                                        let badgeColor = conn.status === 'Charging'
                                                ? 'background:#dc2626;color:#fff;'
                                                : 'background:#fd7e14;color:#fff;';

                                        polesHtml += '    <span style="font-size:11px;padding:4px 10px;border-radius:12px;font-weight:600;' + badgeColor + '">';
                                        polesHtml += conn.status;
                                        polesHtml += '    </span>';
                                    } else {
                                        polesHtml += '    <select class="status-select-inline" onchange="updateConnectorStatus(\'' + conn.connectorId + '\', this.value)">';
                                        polesHtml += '      <option value="Available" ' + (conn.status === 'Available' ? 'selected' : '') + '>Available</option>';
                                        polesHtml += '      <option value="Unavailable" ' + (conn.status === 'Unavailable' ? 'selected' : '') + '>Unavailable</option>';
                                        polesHtml += '      <option value="Maintenance" ' + (conn.status === 'Maintenance' ? 'selected' : '') + '>Maintenance</option>';
                                        polesHtml += '    </select>';
                                    }

                                    polesHtml += '  </div>';

                                    // Price
                                    polesHtml += '  <div style="color:#6b7280;font-size:13px;margin-bottom:6px;">Price: ' + price + '</div>';

                                    // Position
                                    polesHtml += '  <div style="color:#9ca3af;font-size:12px;margin-bottom:6px;">Position: ' + position + '</div>';

                                    // Action buttons
                                    polesHtml += '  <div style="display:flex;gap:8px;align-items:center;margin-top:10px;">';
                                    polesHtml += '    <button class="btn-action btn-edit" onclick="editConnector(\'' + conn.connectorId + '\', \'' + data.stationId + '\')" title="Edit Connector" style="padding:6px 10px;font-size:11px;">';
                                    polesHtml += '      <i class="fas fa-edit"></i>';
                                    polesHtml += '    </button>';
                                    polesHtml += '    <button class="btn-icon-delete" onclick="deleteConnector(\'' + conn.connectorId + '\', \'' + data.stationId + '\')" title="Delete Connector">';
                                    polesHtml += '      <i class="fas fa-trash"></i>';
                                    polesHtml += '    </button>';
                                    polesHtml += '  </div>';

                                    polesHtml += '</div>'; // Close connector-box
                                });
                            } else {
                                polesHtml += '  <div class="empty-state-modal">No connectors in this pole</div>';
                            }

                            polesHtml += '</div>'; // Close pole-card-modal
                        });

                        document.getElementById('polesConnectorsContent').innerHTML = polesHtml;
                    } else {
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

    function updateStationStatus(stationId, newStatus) {
        let confirmMessage = '';

        if (newStatus === 'Active') {
            confirmMessage =
                    '✅ ACTIVATE STATION?\n\n' +
                    'This will RESTORE:\n' +
                    '• Station → Active\n' +
                    '• All Poles → Active\n' +
                    '• All Connectors → Available\n\n' +
                    'Continue?';
        } else if (newStatus === 'Inactive' || newStatus === 'Maintenance') {
            confirmMessage =
                    '⚠️ DEACTIVATE STATION?\n\n' +
                    'This will CASCADE:\n' +
                    '• Station → ' + newStatus + '\n' +
                    '• All Poles → ' + newStatus + '\n' +
                    '• All Connectors → Unavailable\n\n' +
                    '⚠️ Users cannot charge or book!\n\n' +
                    'Continue?';
        } else {
            confirmMessage = 'Update station status to ' + newStatus + '?';
        }

        if (!confirm(confirmMessage)) {
            location.reload(); // Reset dropdown if canceled
            return;
        }

        // Show loading indicator
        const originalContent = document.getElementById('stationInfoContent').innerHTML;
        document.getElementById('stationInfoContent').innerHTML =
                '<div class="cascading-update">' +
                '<i class="fas fa-spinner fa-spin"></i> ' +
                (newStatus === 'Active' ? 'Restoring station...' : 'Updating station and cascading...') +
                '</div>';

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=updateStationStatus&stationId=' + stationId + '&status=' + newStatus
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        let successMessage = '';
                        if (newStatus === 'Active') {
                            successMessage =
                                    '✅ Station Restored!\n\n' +
                                    '✓ Station: Active\n' +
                                    '✓ All Poles: Active\n' +
                                    '✓ All Connectors: Available\n\n' +
                                    '🎉 Ready to serve users!';
                        } else {
                            successMessage =
                                    '✅ Station Status Updated!\n\n' +
                                    '✓ Station: ' + newStatus + '\n' +
                                    '✓ All Poles: ' + newStatus + '\n' +
                                    '✓ All Connectors: Unavailable';
                        }

                        alert(successMessage);
                        closeDetailModal();
                        location.reload(); // Reload to see changes
                    } else {
                        alert('❌ Failed to update status: ' + data.message);
                        document.getElementById('stationInfoContent').innerHTML = originalContent;
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating status');
                    document.getElementById('stationInfoContent').innerHTML = originalContent;
                });
    }

    function updatePoleStatus(poleId, newStatus) {
        let confirmMessage = '';
        if (newStatus === 'Active') {
            confirmMessage =
                    '✅ ACTIVATE POLE?\n\n' +
                    'This will RESTORE:\n' +
                    '• Pole → Active\n' +
                    '• All Connectors → Available\n\n' +
                    'Continue?';
        } else if (newStatus === 'Inactive') {
            confirmMessage =
                    '⚠️ DEACTIVATE POLE?\n\n' +
                    'This will CASCADE:\n' +
                    '• Pole → Inactive\n' +
                    '• All Connectors → Unavailable\n\n' +
                    'Continue?';
        } else if (newStatus === 'Maintenance') {
            confirmMessage =
                    '🔧 POLE MAINTENANCE?\n\n' +
                    'This will CASCADE:\n' +
                    '• Pole → Maintenance\n' +
                    '• All Connectors → Maintenance\n\n' +
                    'Continue?';
        } else {
            confirmMessage = 'Update pole status to ' + newStatus + '?';
        }

        if (!confirm(confirmMessage)) {
            // Reload current station detail to reset dropdown
            const titleElement = document.getElementById('stationDetailTitle');
            const stationId = titleElement.getAttribute('data-station-id');
            if (stationId) {
                openStationDetail(stationId);
            }
            return;
        }

        console.log('[DEBUG] Updating pole status:', poleId, newStatus);

        fetch('${pageContext.request.contextPath}/StationAdminController', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: 'action=updatePoleStatus&poleId=' + poleId + '&status=' + newStatus
        })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        let successMsg = '';
                        if (newStatus === 'Active') {
                            successMsg = '✅ Pole Restored!\n\n✓ Pole: Active\n✓ Connectors: Available';
                        } else if (newStatus === 'Inactive') {
                            successMsg = '✅ Pole Deactivated!\n\n✓ Pole: Inactive\n✓ Connectors: Unavailable';
                        } else if (newStatus === 'Maintenance') {
                            successMsg = '✅ Pole Under Maintenance!\n\n✓ Pole: Maintenance\n✓ Connectors: Maintenance';
                        }

                        alert(successMsg);

                        // Reload station detail to show changes
                        const titleElement = document.getElementById('stationDetailTitle');
                        const stationId = titleElement.getAttribute('data-station-id');
                        if (stationId) {
                            openStationDetail(stationId);
                        } else {
                            location.reload();
                        }
                    } else {
                        alert('❌ Failed to update pole status: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating pole status');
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

        toDate = today.toLocaleDateString('en-CA');

        switch (period) {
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

    // ========== EDIT CONNECTOR FUNCTIONS ==========
    function openEditConnectorModal(connectorId, stationId) {
        console.log('[DEBUG] Opening edit connector modal:', connectorId);

        // Show modal with loading state
        document.getElementById('editConnectorModal').classList.add('show');
        document.body.style.overflow = 'hidden';

        // Store stationId for reload later
        document.getElementById('editConnectorStationId').value = stationId;

        // Disable form while loading
        const form = document.getElementById('editConnectorForm');
        form.querySelectorAll('input, textarea, select, button').forEach(el => el.disabled = true);

        // Hide warning initially
        document.getElementById('editConnectorWarning').style.display = 'none';

        // Fetch connector data
        fetch('${pageContext.request.contextPath}/StationAdminController?action=getConnectorForEdit&connectorId=' + connectorId)
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to fetch connector data');
                    }
                    return response.json();
                })
                .then(data => {
                    console.log('[DEBUG] Connector data loaded:', data);

                    // Populate form
                    document.getElementById('editConnectorId').value = data.connectorId;
                    document.getElementById('editChargingType').value = data.chargingType;
                    document.getElementById('editChargingLevel').value = data.chargingLevel;
                    document.getElementById('editMaxPowerKW').value = data.maxPowerKW;
                    document.getElementById('editBasePricePerKWH').value = data.basePricePerKWH;
                    document.getElementById('editPosition').value = data.position;
                    document.getElementById('editTypeDescription').value = data.typeDescription || '';

                    // ✅ KIỂM TRA STATUS: Nếu Charging/Booking → Hiển thị warning
                    const currentStatus = data.status;
                    const statusSelect = document.getElementById('editConnectorStatus');

                    if (currentStatus === 'Charging' || currentStatus === 'Booking') {
                        // Show warning
                        document.getElementById('editConnectorWarning').style.display = 'block';
                        document.getElementById('editCurrentStatus').textContent = currentStatus;

                        // Set to Available by default (admin phải chọn Available/Unavailable/Maintenance)
                        statusSelect.value = 'Available';

                        // Highlight status dropdown
                        statusSelect.style.border = '2px solid #f59e0b';
                        statusSelect.style.background = '#fef3c7';

                        console.log('[WARN] Connector is ' + currentStatus + ' - Admin must change status');
                    } else {
                        // Normal status → Set giá trị hiện tại
                        statusSelect.value = currentStatus;
                        statusSelect.style.border = '';
                        statusSelect.style.background = '';
                    }

                    // Trigger power hint update
                    document.getElementById('editChargingLevel').dispatchEvent(new Event('change'));

                    // Re-enable form
                    form.querySelectorAll('input, textarea, select, button').forEach(el => el.disabled = false);
                })
                .catch(error => {
                    console.error('[ERROR] Loading connector for edit:', error);
                    alert('❌ Failed to load connector data: ' + error.message);
                    closeEditConnectorModal();
                });
    }

    function closeEditConnectorModal() {
        document.getElementById('editConnectorModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

// Auto-suggest power based on charging level (for EDIT form)
    document.getElementById('editChargingLevel').addEventListener('change', function () {
        const powerInput = document.getElementById('editMaxPowerKW');
        const powerHint = document.getElementById('editPowerHint');
        const level = this.value;

        if (level === 'AC') {
            powerInput.placeholder = 'e.g., 3.7, 7.4, 11, 22';
            powerInput.min = '0';
            powerInput.max = '22';
            powerHint.innerHTML = '• AC: 3.7-22 kW (slow/medium)<br>Typical: 7.4 kW, 11 kW, 22 kW';
        } else if (level === 'DC') {
            powerInput.placeholder = 'e.g., 50, 100, 150, 350, 500';
            powerInput.min = '50';
            powerInput.max = '400';
            powerHint.innerHTML = '• DC: 50-500 kW (fast charging)<br>Typical: 50 kW, 150 kW, 350 kW';
        }
    });

// Auto-change level when selecting connector type (for EDIT form)
    document.getElementById('editChargingType').addEventListener('change', function () {
        const levelSelect = document.getElementById('editChargingLevel');
        const type = this.value;

        if (type === 'CHAdeMO' || type === 'CCS1' || type === 'CCS2') {
            levelSelect.value = 'DC';
            levelSelect.dispatchEvent(new Event('change'));
        } else if (type === 'Type1' || type === 'Type2') {
            levelSelect.value = 'AC';
            levelSelect.dispatchEvent(new Event('change'));
        }
    });

// Handle edit connector form submission
    document.getElementById('editConnectorForm').addEventListener('submit', function (e) {
        e.preventDefault();

        const status = document.getElementById('editConnectorStatus').value;

        if (status === 'Charging' || status === 'Booking') {
            alert('❌ Cannot set status to Charging or Booking!\n\nThese statuses are auto-managed by the system when users charge or book.');
            return false;
        }

        // Validate power range
        const level = document.getElementById('editChargingLevel').value;
        const power = parseFloat(document.getElementById('editMaxPowerKW').value);

        let valid = true;
        let message = '';

        if (level === 'AC' && power > 22) {
            valid = false;
            message = 'AC charging power should not exceed 22 kW';
        } else if (level === 'DC' && power < 50) {
            valid = false;
            message = 'DC Fast charging should be at least 50 kW';
        }

        if (!valid) {
            alert('⚠️ Invalid power range!\n\n' + message);
            document.getElementById('editMaxPowerKW').focus();
            return false;
        }

        const formData = new FormData(this);
        formData.append('action', 'updateConnectorFull');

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
                        alert('✅ Connector updated successfully!');
                        closeEditConnectorModal();
                        const stationId = document.getElementById('editConnectorStationId').value;
                        openStationDetail(stationId); // Reload station detail
                    } else {
                        alert('❌ Failed to update connector:\n\n' + data.message);
                    }
                })
                .catch(error => {
                    console.error('[ERROR]', error);
                    alert('❌ Error updating connector: ' + error.message);
                })
                .finally(() => {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = originalText;
                });
    });

    function editConnector(connectorId, stationId) {
        openEditConnectorModal(connectorId, stationId);
    }

// Update window.onclick để include editConnectorModal
    window.onclick = function (event) {
        const createModal = document.getElementById('createStationModal');
        const detailModal = document.getElementById('stationDetailModal');
        const poleModal = document.getElementById('addPoleModal');
        const connectorModal = document.getElementById('addConnectorModal');
        const editStationModal = document.getElementById('editStationModal');
        const editConnectorModal = document.getElementById('editConnectorModal'); // ✅ ADD

        if (event.target === createModal)
            closeCreateModal();
        if (event.target === detailModal)
            closeDetailModal();
        if (event.target === poleModal)
            closeAddPoleModal();
        if (event.target === connectorModal)
            closeAddConnectorModal();
        if (event.target === editStationModal)
            closeEditStationModal();
        if (event.target === editConnectorModal)
            closeEditConnectorModal(); // ✅ ADD
    }

// Update ESC key handler
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            closeCreateModal();
            closeDetailModal();
            closeAddPoleModal();
            closeAddConnectorModal();
            closeEditStationModal();
            closeEditConnectorModal(); // ✅ ADD
        }
    });
</script>
