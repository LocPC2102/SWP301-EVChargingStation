<!-- filepath: d:\EV\SWP301-EVChargingStation\MapEV\web\evgrid-demo-admin\assets\vehicle-template.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Vehicle Templates Management</title>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.datatables.net/1.11.5/css/dataTables.bootstrap5.min.css">
        <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />

        <style>
            /* Layout chính */
            body {
                margin: 0;
                padding: 0;
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background-color: #ffffff;
            }

            .admin-layout {
                display: flex;
                min-height: 100vh;
            }

            /* Main content area - Tone trắng xanh lá */
            .main-content {
                flex: 1;
                margin-top: 65px;
                padding: 24px;
                /*background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);*/
                min-height: calc(100vh - 65px);
            }

            /* Page Header - Trắng với viền xanh lá */
            .page-header {
                background: #ffffff;
                padding: 24px;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.1);
                border: 2px solid #10b981;
                margin-bottom: 24px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .page-title {
                display: flex;
                align-items: center;
                gap: 12px;
                margin: 0;
            }

            .page-title i {
                font-size: 28px;
                color: #10b981;
            }

            .page-title h1 {
                font-size: 24px;
                font-weight: 600;
                color: #1f2937;
                margin: 0;
            }

            .total-count {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                padding: 10px 20px;
                border-radius: 25px;
                font-size: 14px;
                font-weight: 600;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            /* Card Container - Trắng */
            .card {
                border: 2px solid #10b981;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);
                background: #ffffff;
                overflow: hidden;
            }

            /* Alert Messages */
            .alert {
                border-radius: 10px;
                border: none;
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                gap: 12px;
                padding: 14px 18px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            }

            .alert i {
                font-size: 20px;
            }

            .alert-danger {
                background-color: #1f2937;
                color: white;
            }

            .alert-success {
                background-color: #10b981;
                color: white;
            }

            /* Table Styling */
            table.dataTable tbody td,
            table.dataTable thead th {
                text-align: center; /* Căn giữa nội dung */
                vertical-align: middle; /* Căn giữa theo chiều dọc */
            }

            .table-container {
                padding: 0;
                /*margin-bottom: 50px;*/
            }

            table.dataTable {
                width: 100% !important;
                margin: 0 !important;
                border-collapse: separate;
                border-spacing: 0;
            }

            /* Header Table - Xanh lá đậm */
            table.dataTable thead th {
                background: #10b981;
                color: white;
                font-weight: 600;
                font-size: 13px;
                padding: 16px 12px;
                text-align: center;
                border: none;
                white-space: nowrap;
                position: sticky;
                top: 0;
                z-index: 10;
            }

            table.dataTable thead th:first-child {
                border-top-left-radius: 10px;
            }

            table.dataTable thead th:last-child {
                border-top-right-radius: 10px;
            }

            /* Body Table */
            table.dataTable tbody td {
                padding: 14px 12px;
                vertical-align: middle;
                border-bottom: 1px solid #e5e7eb;
                font-size: 13px;
                color: #1f2937;
            }

            table.dataTable tbody tr {
                transition: all 0.3s ease;
                background-color: #ffffff;
            }

            table.dataTable tbody tr:hover {
                background-color: #f0fdf4;
                transform: scale(1.01);
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.2);
            }

            table.dataTable tbody tr:nth-child(even) {
                background-color: #f9fafb;
            }

            table.dataTable tbody tr:nth-child(even):hover {
                background-color: #f0fdf4;
            }

            /* Column Widths */
            .col-brand {
                width: 120px;
                font-size: 15px !important;
                font-weight: 400 !important;
                overflow: hidden;
                text-overflow: ellipsis;
                white-space: nowrap;
            }
            .col-model {
                width: 80px;
                font-size: 16px !important;
                font-weight: 400 !important;
            }
            .col-battery {
                width: 130px;
            }
            .col-power {
                width: 130px;
            }
            .col-connectors {
                width: 180px;
            }
            .col-date {
                width: 100px;
            }
            .col-action {
                width: 80px; /* Giảm từ mặc định xuống 80px */
            }
            /* Badges - Màu xanh lá, đen, trắng */
            .badge {
                /*padding: 7px 14px;*/
                /*border-radius: 8px;*/
                font-size: 16px;
                font-weight: 400;
                display: inline-block;
                /*box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);*/
            }

            .badge-connector {
                margin: 3px;
                /*background-color: #1f2937;*/
                color: black;
                /*border: 2px solid #374151;*/
            }

            .badge-info {
                /*background-color: #10b981;*/
                color: black;
            }

            .badge-ac-power {
                /*background-color: #059669;*/
                color: black;
            }

            .badge-dc-power {
                /*background-color: #1f2937;*/
                color: black;
            }

            .badge-success {
                background-color: #059669;
                color: white;
            }

            .badge-danger {
                background-color: #374151;
                color: white;
            }

            /* DataTables Controls */
            .dataTables_wrapper .dataTables_length,
            .dataTables_wrapper .dataTables_filter {
                padding: 20px 24px 10px;
            }

            .dataTables_wrapper .dataTables_length label,
            .dataTables_wrapper .dataTables_filter label {
                color: #1f2937;
                font-weight: 500;
            }

            .dataTables_wrapper .dataTables_length select {
                padding: 8px 36px 8px 14px;
                border: 2px solid #10b981;
                border-radius: 8px;
                font-size: 14px;
                margin: 0 8px;
                color: #1f2937;
                font-weight: 500;
            }

            .dataTables_wrapper .dataTables_filter input {
                padding: 10px 14px;
                border: 2px solid #10b981;
                border-radius: 8px;
                font-size: 14px;
                margin-left: 8px;
                width: 280px;
                color: #1f2937;
                font-weight: 500;
            }

            .dataTables_wrapper .dataTables_filter input:focus {
                outline: none;
                border-color: #059669;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.2);
            }

            .dataTables_wrapper .dataTables_info {
                padding: 16px 24px;
                color: #1f2937;
                font-weight: 500;
            }

            .dataTables_wrapper .dataTables_paginate {
                padding: 16px 24px;
            }

            .dataTables_wrapper .dataTables_paginate .paginate_button {
                padding: 8px 14px;
                margin: 0 3px;
                border-radius: 8px;
                border: 2px solid #10b981;
                background: white;
                color: #1f2937;
                font-weight: 600;
            }

            .dataTables_wrapper .dataTables_paginate .paginate_button.current {
                background: #10b981;
                color: white;
                border-color: #10b981;
            }

            .dataTables_wrapper .dataTables_paginate .paginate_button:hover:not(.disabled) {
                background: #1f2937;
                color: white;
                border-color: #1f2937;
            }

            /* Empty State */
            .empty-state {
                padding: 60px 20px;
                text-align: center;
            }

            .empty-state i {
                font-size: 64px;
                color: #10b981;
                margin-bottom: 16px;
            }

            .empty-state p {
                color: #1f2937;
                font-size: 16px;
                margin: 0;
                font-weight: 500;
            }

            /* Responsive */
            @media (max-width: 768px) {
                .main-content {
                    margin-left: 0;
                    padding: 16px;
                }

                .page-header {
                    flex-direction: column;
                    gap: 12px;
                    align-items: flex-start;
                }

                .dataTables_wrapper .dataTables_filter input {
                    width: 100%;
                }

                table.dataTable thead th {
                    font-size: 12px;
                    padding: 12px 8px;
                }
            }

            /* add btn*/
            .add-template-btn {
                display: flex;
                align-items: center;
                gap: 8px;
                padding: 12px 24px;
                background: linear-gradient(135deg, #10b981, #059669); /* Màu xanh */
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25); /* Thêm shadow để nổi bật */
                margin-left: 16px;
            }

            .add-template-btn:hover {
                background: linear-gradient(135deg, #059669, #047857); /* Màu xanh đậm hơn khi hover */
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.35); /* Shadow đậm hơn khi hover */
                transform: translateY(-2px);
            }

            .add-template-btn svg {
                color: white;
                stroke: white;
            }

            /*  modal*/
            .modal {
                display: none;
                position: fixed;
                z-index: 2000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                /*overflow: auto;*/
                overflow: hidden;
                background-color: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(4px);
            }

            .modal-content {
                background-color: white;
                margin: 1.3% auto;
                margin: 5% auto;
                padding: 32px;
                border-radius: 16px;
                width: 90%;
                max-width: 600px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);

            }

            .close-btn {
                color: #9ca3af;
                float: right;
                font-size: 28px;
                font-weight: bold;
                cursor: pointer;
                transition: color 0.3s ease;
                line-height: 1;
            }

            .close-btn:hover {
                color: #1f2937;
            }

            .modal-content h3 {
                font-size: 22px;
                font-weight: 700;
                color: #1f2937;
                margin-bottom: 24px;
            }

            .modal-content .form-group {
                margin-bottom: 16px;
            }

            .modal-content .form-group label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
                margin-bottom: 6px;
                display: block;
            }

            .modal-content .form-group input,
            .modal-content .form-group select {
                width: 100%;
                padding: 10px 14px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #1f2937;
                transition: all 0.3s ease;
            }

            .modal-content .form-group input:focus,
            .modal-content .form-group select:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .modal-content .form-actions {
                display: flex;
                gap: 12px;
                margin-top: 16px;
            }

            .modal-content .btn-primary {
                padding: 10px 24px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .modal-content .btn-primary:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            .modal-content .btn-secondary {
                padding: 10px 24px;
                background: white;
                color: #6b7280;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .modal-content .btn-secondary:hover {
                background: #f9fafb;
                color: #374151;
            }

            /* Toast Notification - GIỐNG DASHBOARDDRIVER.JSP */
            .toast-container {
                position: fixed;
                top: 24px;
                right: 24px;
                z-index: 9999;
                display: flex;
                flex-direction: column;
                gap: 12px;
                pointer-events: none;
            }

            .toast {
                pointer-events: auto;
                background: rgba(255, 255, 255, 1);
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
                position: relative;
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
                color: #6b7280;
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

            /*update delete btn*/
            .btn-action {
                background: none;
                border: none;
                cursor: pointer;
                font-size: 18px;
                color: #6b7280;
                transition: color 0.3s ease, transform 0.2s ease;
            }

            .btn-action:hover {
                color: #10b981;
                transform: scale(1.1);
            }

            .btn-action.btn-delete:hover {
                color: #ef4444;
            }

            /* Connectors Display */
            .connectors-container {
                display: flex;
                align-items: center;
                gap: 4px;
                flex-wrap: wrap;
                position: relative;
            }

            .connector-more {
                background-color: #10b981; /* Màu xanh lá nổi bật */
                color: white;
                padding: 4px 10px; /* Giảm padding để nhỏ gọn hơn */
                border-radius: 12px; /* Bo góc mềm mại hơn */
                font-size: 12px; /* Giảm font-size */
                font-weight: 500; /* Font-weight vừa phải */
                cursor: pointer;
                position: relative;
                display: inline-block;
                transition: all 0.3s ease; /* Hiệu ứng khi hover */
                box-shadow: 0 2px 6px rgba(16, 185, 129, 0.3); /* Thêm shadow nhẹ */
            }

            .connector-more:hover {
                background-color: #059669; /* Màu xanh đậm hơn khi hover */
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.4); /* Shadow đậm hơn khi hover */
                transform: translateY(-2px); /* Hiệu ứng nổi lên khi hover */
            }

            /* Tooltip Styles */
            .connector-tooltip {
                visibility: hidden;
                opacity: 0;
                position: absolute;
                bottom: calc(100% + 8px);
                left: 50%;
                transform: translateX(-50%);
                background-color: #1f2937;
                color: white;
                padding: 12px 16px;
                border-radius: 8px;
                font-size: 13px;
                white-space: nowrap;
                z-index: 1000;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
                transition: opacity 0.3s ease, visibility 0.3s ease;
                pointer-events: none;
            }

            .connector-tooltip::after {
                content: '';
                position: absolute;
                top: 100%;
                left: 50%;
                transform: translateX(-50%);
                border: 6px solid transparent;
                border-top-color: #1f2937;
            }

            .connector-more:hover .connector-tooltip {
                visibility: visible;
                opacity: 1;
            }

            .connector-tooltip .badge {
                margin: 2px;
                background-color: #374151;
                color: white;
                border: 1px solid #4b5563;
            }

            /* FIX: Select2 dropdown trong modal */
            .select2-container {
                z-index: 9999 !important; /* Cao hơn modal z-index */
            }

            .select2-dropdown {
                z-index: 9999 !important;
            }

            /* Select2 custom styling cho Add Template Modal */
            .select2-container--default .select2-selection--multiple {
                min-height: 42px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                padding: 4px 8px;
                background-color: white;
            }

            .select2-container--default.select2-container--focus .select2-selection--multiple {
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            /* Style cho các tag đã chọn */
            .select2-container--default .select2-selection--multiple .select2-selection__choice {
                background-color: #e5e7eb !important;
                border: 1px solid #d1d5db !important;
                border-radius: 6px !important;
                padding: 4px 8px !important;
                margin: 4px 4px 0 0 !important;
                color: #374151 !important;
                font-size: 14px !important;
            }

            /* Style cho nút X xóa tag */
            .select2-container--default .select2-selection--multiple .select2-selection__choice__remove {
                color: #6b7280 !important;
                font-weight: bold !important;
                margin-right: 6px !important;
                transition: color 0.2s ease !important;
            }

            .select2-container--default .select2-selection--multiple .select2-selection__choice__remove:hover {
                color: #1f2937 !important;
            }

            /* Style cho input field bên trong Select2 */
            .select2-container--default .select2-search--inline .select2-search__field {
                margin-top: 4px !important;
                padding: 4px !important;
                font-size: 14px !important;
            }

            /* Style cho dropdown */
            .select2-container--default .select2-results__option--highlighted[aria-selected] {
                background-color: #10b981 !important;
                color: white !important;
            }

            .select2-container--default .select2-results__option[aria-selected=true] {
                background-color: #d1fae5 !important;
                color: #065f46 !important;
            }

            /* Style cho dropdown list */
            .select2-results__option {
                padding: 8px 12px !important;
                font-size: 14px !important;
            }
        </style>
    </head>
    <body>
        <!-- Toast Container -->
        <div class="toast-container" id="toastContainer"></div>

        <!-- Set active page cho sidebar -->
        <c:set var="activePage" value="vehicle-template" scope="request"/>

        <!-- Include Admin Header -->
        <%@ include file="admin-header.jsp" %>

        <div class="admin-layout">
            <!-- Include Admin Sidebar -->
            <c:set var="activePage" value="vehicleTemplates" scope="request"/>
            <%@ include file="admin-sidebar.jsp" %>

            <!-- Main Content -->
            <div class="main-content">
                <!-- Page Header -->
                <div class="page-header">
                    <div class="page-title">
                        <i class="fas fa-car-side"></i>
                        <h1>Vehicle Templates</h1>
                    </div>
                    <div class="header-actions">
                        <c:if test="${not empty templates}">
                            <div class="total-count">
                                <i class="fas fa-database"></i> ${templates.size()} Templates
                            </div>
                        </c:if>
                        <!-- Nút Add Template -->
                        <button type="button" id="addTemplateBtn" class="add-template-btn" onclick="openModal('addTemplateModal')">
                            <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <line x1="12" y1="5" x2="12" y2="19"/>
                            <line x1="5" y1="12" x2="19" y2="12"/>
                            </svg>
                            Add Template
                        </button>
                    </div>
                </div>

                <!-- Alerts -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-triangle"></i>
                        <span>${error}</span>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:if test="${not empty success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="fas fa-check-circle"></i>
                        <span>${success}</span>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Table Card -->
                <div class="card">
                    <div class="table-container">
                        <table class="table table-hover" id="dataTable">
                            <thead>
                                <tr>
                                    <th class="col-brand">Brand</th>
                                    <th class="col-model">Model</th>
                                    <th class="col-battery">Battery</th>
                                    <th class="col-power">AC Power</th>
                                    <th class="col-power">DC Power</th>
                                    <th class="col-connectors">Connectors</th>
                                    <th class="col-date">Created</th>
                                    <th class="col-action">Action</th> <!-- Cột Action -->
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty templates}">
                                        <tr>
                                            <td colspan="9" class="empty-state">
                                                <i class="fas fa-inbox"></i>
                                                <p>No vehicle templates found</p>
                                            </td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach items="${templates}" var="template" varStatus="status">
                                            <tr>
                                                <td class="col-brand"><strong>${template.brandName}</strong></td>
                                                <td class="col-model">${template.modelName}</td>
                                                <td class="col-battery">
                                                    <span class="badge badge-info">
                                                        <fmt:formatNumber value="${template.batteryCapacityKWH}" pattern="#,##0.0"/> kWh
                                                    </span>
                                                </td>
                                                <td class="col-power">
                                                    <c:choose>
                                                        <c:when test="${not empty template.maxChargingPowerKW_AC}">
                                                            <span class="badge badge-ac-power">
                                                                <fmt:formatNumber value="${template.maxChargingPowerKW_AC}" pattern="#,##0.0"/> kW
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">-</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="col-power">
                                                    <c:choose>
                                                        <c:when test="${not empty template.maxChargingPowerKW_DC}">
                                                            <span class="badge badge-dc-power">
                                                                <fmt:formatNumber value="${template.maxChargingPowerKW_DC}" pattern="#,##0.0"/> kW
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">-</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="col-connectors">
                                                    <div class="connectors-container">
                                                        <c:set var="connectorList" value="${fn:split(template.supportedConnectors, ',')}" />
                                                        <c:set var="totalConnectors" value="${fn:length(connectorList)}" />

                                                        <c:forEach items="${connectorList}" var="connector" varStatus="connStatus">
                                                            <c:if test="${connStatus.index < 2}">
                                                                <span class="badge badge-connector">
                                                                    ${fn:trim(connector)}
                                                                </span>
                                                            </c:if>
                                                        </c:forEach>

                                                        <c:if test="${totalConnectors > 2}">
                                                            <span class="connector-more">
                                                                +${totalConnectors - 2}
                                                                <div class="connector-tooltip">
                                                                    <c:forEach items="${connectorList}" var="connector" varStatus="connStatus">
                                                                        <c:if test="${connStatus.index >= 2}">
                                                                            <span class="badge badge-connector">
                                                                                ${fn:trim(connector)}
                                                                            </span>
                                                                        </c:if>
                                                                    </c:forEach>
                                                                </div>
                                                            </span>
                                                        </c:if>
                                                    </div>
                                                </td>
                                                <td class="col-date">
                                                    <fmt:formatDate value="${template.createdAt}" pattern="dd/MM/yyyy"/>
                                                    <br>
                                                    <small style="color: #10b981; font-weight: 600;">
                                                        <fmt:formatDate value="${template.createdAt}" pattern="HH:mm"/>
                                                    </small>
                                                </td>
                                                <td class="col-action">
                                                    <!-- Nút Update -->
                                                    <button class="btn-action" title="Update" onclick="updateTemplate('${template.templateId}')">
                                                        <i class='bx bx-edit'></i>
                                                    </button>
                                                    <!-- Nút Delete -->
                                                    <button class="btn-action btn-delete" title="Delete" onclick="deleteTemplate('${template.templateId}')">
                                                        <i class='bx bx-trash'></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Add Template Modal -->
        <div id="addTemplateModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('addTemplateModal')">&times;</span>
                <h3>Add New Vehicle Template</h3>
                <form id="addTemplateForm" action="${pageContext.request.contextPath}/VehicleTemplateController" method="post">
                    <input type="hidden" name="action" value="saveTemplate">

                    <!-- Brand Name -->
                    <div class="form-group">
                        <label for="brandName">Brand Name: <span style="color: red;">*</span></label>
                        <input type="text" id="brandName" name="brandName" placeholder="Enter brand name" required>
                    </div>

                    <!-- Model Name -->
                    <div class="form-group">
                        <label for="modelName">Model Name: <span style="color: red;">*</span></label>
                        <input type="text" id="modelName" name="modelName" placeholder="Enter model name" required>
                    </div>

                    <!-- Battery Capacity -->
                    <div class="form-group">
                        <label for="batteryCapacity">Battery Capacity (kWh): <span style="color: red;">*</span></label>
                        <input type="number" id="batteryCapacity" name="batteryCapacityKWH" step="0.01" min="0.01" placeholder="Enter battery capacity" required>
                    </div>

                    <!-- Max AC Power -->
                    <div class="form-group">
                        <label for="maxACPower">Max AC Power (kW):</label>
                        <input type="number" id="maxACPower" name="maxChargingPowerKW_AC" step="0.01" min="0" placeholder="Enter max AC power">
                    </div>

                    <!-- Max DC Power -->
                    <div class="form-group">
                        <label for="maxDCPower">Max DC Power (kW):</label>
                        <input type="number" id="maxDCPower" name="maxChargingPowerKW_DC" step="0.01" min="0" placeholder="Enter max DC power">
                    </div>

                    <!-- Supported Connectors -->
                    <div class="form-group">
                        <label for="supportedConnectors">Supported Connectors: <span style="color: red;">*</span></label>
                        <input type="hidden" name="supportedConnectors" id="supportedConnectorsHidden" required>
                        <select id="supportedConnectorsSelect" class="form-control" multiple="multiple" style="width: 100%;">
                            <option value="Type 1">Type 1</option>
                            <option value="Type 2">Type 2</option>
                            <option value="CCS1">CCS1</option>
                            <option value="CCS2">CCS2</option>
                            <option value="CHAdeMO">CHAdeMO</option>
                        </select>
                    </div>

                    <input type="hidden" name="isActive" value="1">

                    <!-- Submit Button -->
                    <div class="form-actions">
                        <button type="submit" class="btn-primary">Save Template</button>
                        <button type="button" class="btn-secondary" onclick="closeModal('addTemplateModal')">Cancel</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Edit Template Modal -->
        <div id="editTemplateModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('editTemplateModal')">&times;</span>
                <h3>Edit Vehicle Template</h3>
                <form id="editTemplateForm" action="${pageContext.request.contextPath}/VehicleTemplateController" method="post">
                    <input type="hidden" name="action" value="updateTemplate">
                    <input type="hidden" id="editTemplateId" name="templateId">

                    <!-- Brand Name -->
                    <div class="form-group">
                        <label for="editBrandName">Brand Name: <span style="color: red;">*</span></label>
                        <input type="text" id="editBrandName" name="brandName" placeholder="Enter brand name" required>
                    </div>

                    <!-- Model Name -->
                    <div class="form-group">
                        <label for="editModelName">Model Name: <span style="color: red;">*</span></label>
                        <input type="text" id="editModelName" name="modelName" placeholder="Enter model name" required>
                    </div>

                    <!-- Battery Capacity -->
                    <div class="form-group">
                        <label for="editBatteryCapacity">Battery Capacity (kWh): <span style="color: red;">*</span></label>
                        <input type="number" id="editBatteryCapacity" name="batteryCapacityKWH" step="0.01" min="0.01" placeholder="Enter battery capacity" required>
                    </div>

                    <!-- Max AC Power -->
                    <div class="form-group">
                        <label for="editMaxACPower">Max AC Power (kW):</label>
                        <input type="number" id="editMaxACPower" name="maxChargingPowerKW_AC" step="0.01" min="0" placeholder="Enter max AC power">
                    </div>

                    <!-- Max DC Power -->
                    <div class="form-group">
                        <label for="editMaxDCPower">Max DC Power (kW):</label>
                        <input type="number" id="editMaxDCPower" name="maxChargingPowerKW_DC" step="0.01" min="0" placeholder="Enter max DC power">
                    </div>

                    <!-- Supported Connectors -->
                    <div class="form-group">
                        <label for="editSupportedConnectors">Supported Connectors: <span style="color: red;">*</span></label>
                        <input type="text" id="editSupportedConnectors" name="supportedConnectors" placeholder="e.g., Type 2, CCS2, CHAdeMO" required>
                    </div>

                    <!-- Submit Button -->
                    <div class="form-actions">
                        <button type="submit" class="btn-primary">Update Template</button>
                        <button type="button" class="btn-secondary" onclick="closeModal('editTemplateModal')">Cancel</button>
                    </div>
                </form>
            </div>
        </div>

        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.datatables.net/1.11.5/js/jquery.dataTables.min.js"></script>
        <script src="https://cdn.datatables.net/1.11.5/js/dataTables.bootstrap5.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

        <script>
                            $(document).ready(function () {
                                $('#dataTable').DataTable({
                                    "pageLength": 10,
                                    "ordering": false, // TẮT SORTING
                                    "searching": true,
                                    "responsive": true,
                                    "language": {
                                        "search": "Search:",
                                        "lengthMenu": "Show _MENU_ entries",
                                        "info": "Showing _START_ to _END_ of _TOTAL_ entries",
                                        "infoEmpty": "No entries available",
                                        "infoFiltered": "(filtered from _MAX_ total entries)",
                                        "zeroRecords": "No matching records found",
                                        "paginate": {
                                            "first": "First",
                                            "last": "Last",
                                            "next": "Next",
                                            "previous": "Previous"
                                        }
                                    }
                                });
// KHỞI TẠO SELECT2 KHI CLICK VÀO FIELD
                                let select2Initialized = false;

                                $('#supportedConnectorsSelect').on('click focus', function () {
                                    if (!select2Initialized) {
                                        initializeSelect2();
                                        select2Initialized = true;
                                    }
                                });

                                // Hàm khởi tạo Select2
                                function initializeSelect2() {
                                    $('#supportedConnectorsSelect').select2({
                                        placeholder: "Select or type connectors (e.g., CCS2, CHAdeMO)",
                                        allowClear: true,
                                        tags: true,
                                        tokenSeparators: [','],
                                        width: '100%',
                                        dropdownParent: $('#addTemplateModal')
                                    });
                                }

                                // Khi form submit, chuyển giá trị từ Select2 sang hidden input
                                $('#addTemplateForm').on('submit', function (e) {
                                    const selectedValues = $('#supportedConnectorsSelect').val();
                                    if (selectedValues && selectedValues.length > 0) {
                                        $('#supportedConnectorsHidden').val(selectedValues.join(', '));
                                    } else {
                                        e.preventDefault();
                                        showToast('Error', 'Please select at least one connector type.', 'error');
                                        return false;
                                    }
                                });
                            });

                            function openModal(modalId) {
                                const modal = document.getElementById(modalId);
                                if (modal) {
                                    modal.style.display = 'block';
                                    // Khởi tạo Select2 cho Add Template Modal sau khi modal được hiển thị
                                    if (modalId === 'addTemplateModal') {
                                        // Destroy Select2 cũ nếu có
                                        if ($('#supportedConnectorsSelect').hasClass("select2-hidden-accessible")) {
                                            $('#supportedConnectorsSelect').select2('destroy');
                                        }

                                        // Khởi tạo Select2 mới
                                        setTimeout(function () {
                                            $('#supportedConnectorsSelect').select2({
                                                placeholder: "Select or type connectors (e.g., CCS2, CHAdeMO)",
                                                allowClear: true,
                                                tags: true,
                                                tokenSeparators: [','],
                                                width: '100%',
                                                dropdownParent: $('#addTemplateModal') // Quan trọng: Set parent là modal
                                            });
                                        }, 100);
                                    }
                                }
                            }

                            function closeModal(modalId) {
                                const modal = document.getElementById(modalId);
                                if (modal) {
                                    modal.style.display = 'none';
                                    // Destroy Select2 khi đóng modal để tránh conflict
                                    if (modalId === 'addTemplateModal') {
                                        if ($('#supportedConnectorsSelect').hasClass("select2-hidden-accessible")) {
                                            $('#supportedConnectorsSelect').select2('destroy');
                                        }
                                        // Reset form
                                        $('#addTemplateForm')[0].reset();
                                    }
                                }
                            }

                            // Đóng modal khi nhấn bên ngoài
                            window.onclick = function (event) {
                                const modals = document.querySelectorAll('.modal');
                                modals.forEach(modal => {
                                    if (event.target === modal) {
                                        modal.style.display = 'none';
                                    }
                                });
                            };

                            // Form validation
                            document.getElementById('addTemplateForm').addEventListener('submit', function (e) {
                                const brandName = document.getElementById('brandName').value.trim();
                                const modelName = document.getElementById('modelName').value.trim();
                                const batteryCapacity = document.getElementById('batteryCapacity').value.trim();
                                const supportedConnectors = document.getElementById('supportedConnectors').value.trim();

                                if (!brandName || !modelName || !batteryCapacity || !supportedConnectors) {
                                    e.preventDefault();
                                    showToast('Error', 'Please fill in all required fields.', 'error');
                                    return false;
                                }

                                if (parseFloat(batteryCapacity) <= 0) {
                                    e.preventDefault();
                                    showToast('Error', 'Battery capacity must be greater than 0.', 'error');
                                    return false;
                                }

                                return true;
                            });

                            function updateTemplate(templateId) {
                                // Gọi API để lấy thông tin template
                                fetch('${pageContext.request.contextPath}/VehicleTemplateController?action=getTemplateById&templateId=' + templateId)
                                        .then(response => {
                                            if (!response.ok) {
                                                throw new Error('Network response was not ok');
                                            }
                                            return response.json();
                                        })
                                        .then(data => {
                                            if (data.success) {
                                                // Điền dữ liệu vào form edit
                                                document.getElementById('editTemplateId').value = data.template.templateId;
                                                document.getElementById('editBrandName').value = data.template.brandName;
                                                document.getElementById('editModelName').value = data.template.modelName;
                                                document.getElementById('editBatteryCapacity').value = data.template.batteryCapacityKWH;

                                                // Xử lý giá trị null cho AC/DC Power
                                                if (data.template.maxChargingPowerKW_AC !== null && data.template.maxChargingPowerKW_AC !== undefined) {
                                                    document.getElementById('editMaxACPower').value = data.template.maxChargingPowerKW_AC;
                                                } else {
                                                    document.getElementById('editMaxACPower').value = '';
                                                }

                                                if (data.template.maxChargingPowerKW_DC !== null && data.template.maxChargingPowerKW_DC !== undefined) {
                                                    document.getElementById('editMaxDCPower').value = data.template.maxChargingPowerKW_DC;
                                                } else {
                                                    document.getElementById('editMaxDCPower').value = '';
                                                }

                                                document.getElementById('editSupportedConnectors').value = data.template.supportedConnectors;

                                                // Hiển thị modal
                                                openModal('editTemplateModal');
                                            } else {
                                                showToast('Error', data.message || 'Failed to load template data', 'error');
                                            }
                                        })
                                        .catch(error => {
                                            console.error('Error:', error);
                                            showToast('Error', 'Failed to load template data: ' + error.message, 'error');
                                        });
                            }

                            function deleteTemplate(templateId) {
                                if (confirm('Are you sure you want to delete this template?')) {
                                    window.location.href = '${pageContext.request.contextPath}/VehicleTemplateController?action=deleteTemplate&templateId=' + templateId;
                                }
                            }

                            // Form validation cho edit form
                            document.getElementById('editTemplateForm').addEventListener('submit', function (e) {
                                const brandName = document.getElementById('editBrandName').value.trim();
                                const modelName = document.getElementById('editModelName').value.trim();
                                const batteryCapacity = document.getElementById('editBatteryCapacity').value.trim();
                                const supportedConnectors = document.getElementById('editSupportedConnectors').value.trim();

                                if (!brandName || !modelName || !batteryCapacity || !supportedConnectors) {
                                    e.preventDefault();
                                    showToast('Error', 'Please fill in all required fields.', 'error');
                                    return false;
                                }

                                if (parseFloat(batteryCapacity) <= 0) {
                                    e.preventDefault();
                                    showToast('Error', 'Battery capacity must be greater than 0.', 'error');
                                    return false;
                                }

                                // Kiểm tra AC/DC power nếu có nhập
                                const acPower = document.getElementById('editMaxACPower').value.trim();
                                const dcPower = document.getElementById('editMaxDCPower').value.trim();

                                if (acPower && parseFloat(acPower) < 0) {
                                    e.preventDefault();
                                    showToast('Error', 'AC Power must be greater than or equal to 0.', 'error');
                                    return false;
                                }

                                if (dcPower && parseFloat(dcPower) < 0) {
                                    e.preventDefault();
                                    showToast('Error', 'DC Power must be greater than or equal to 0.', 'error');
                                    return false;
                                }

                                return true;
                            });
        </script>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Check for success/error messages from the server
            <c:if test="${not empty sessionScope.SUCCESS}">
                showToast('Success', '${sessionScope.SUCCESS}', 'success');
            </c:if>
            <c:if test="${not empty sessionScope.ERROR}">
                showToast('Error', '${sessionScope.ERROR}', 'error');
            </c:if>
            <c:if test="${not empty sessionScope.SUCCESS}">
                <c:remove var="SUCCESS" scope="session" />
            </c:if>
            <c:if test="${not empty sessionScope.ERROR}">
                <c:remove var="ERROR" scope="session" />
            </c:if>
            });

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
        </script>
    </body>
</html>