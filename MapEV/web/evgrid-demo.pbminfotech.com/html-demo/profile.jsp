<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User information</title>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

        <!-- Select2 for enhanced dropdowns -->
        <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

        <style>
            /* Reset & Base */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background-color: #f8f9fa;
                color: #1f2937;
            }

            .app-container {
                display: flex;
                min-height: 100vh;
                width: 100%;
            }

            .main-content {
                flex: 1;
                margin-left: 256px;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }

            .content-wrapper {
                padding: 32px;
                max-width: 1400px;
                width: 100%;
                margin: 0 auto;
            }

            /* Messages */
            .success-msg {
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 14px;
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
                border-left: 4px solid #10b981;
            }

            .error-msg {
                padding: 14px 18px;
                border-radius: 10px;
                margin-bottom: 20px;
                font-size: 14px;
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
                border-left: 4px solid #ef4444;
            }

            /* Profile Header */
            .profile-header {
                background: white;
                border-radius: 16px;
                padding: 32px;
                margin-bottom: 32px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
                display: flex;
                align-items: center;
                justify-content: space-between;
            }

            .profile-info {
                display: flex;
                align-items: center;
                gap: 24px;
            }

            .avatar-wrapper {
                position: relative;
                width: 88px;
                height: 88px;
                flex-shrink: 0;
            }

            .avatar-wrapper img,
            .avatar-wrapper svg {
                width: 88px;
                height: 88px;
                border-radius: 50%;
                object-fit: cover;
                border: 4px solid #ecfdf5;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);
            }

            .avatar-wrapper svg {
                background: linear-gradient(135deg, #10b981, #059669);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                padding: 20px;
            }

            .avatar-edit-btn {
                position: absolute;
                bottom: 0;
                right: 0;
                width: 32px;
                height: 32px;
                border-radius: 50%;
                background: #1f2937;
                border: 3px solid white;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 2px 8px rgba(31, 41, 55, 0.3);
            }

            .avatar-edit-btn:hover {
                transform: scale(1.1);
                background: #111827;
                box-shadow: 0 4px 12px rgba(31, 41, 55, 0.5);
            }

            .avatar-edit-btn i {
                font-size: 14px;
                color: white;
            }

            .user-details h2 {
                font-size: 26px;
                font-weight: 700;
                color: #1f2937;
                margin-bottom: 6px;
            }

            .member-since {
                display: flex;
                align-items: center;
                gap: 8px;
                color: #6b7280;
                font-size: 14px;
                margin-top: 8px;
            }

            .member-since i {
                flex-shrink: 0;
                color: #10b981;
            }

            .edit-profile-btn {
                display: flex;
                align-items: center;
                gap: 8px;
                padding: 12px 24px;
                background: #1f2937;
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .edit-profile-btn:hover {
                background: #111827;
                box-shadow: 0 4px 12px rgba(31, 41, 55, 0.25);
                transform: translateY(-2px);
            }

            .edit-profile-btn svg {
                color: white;
                stroke: white;
            }

            /* Stats Grid */
            .stats-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 24px;
                margin-bottom: 32px;
            }

            .stat-card {
                background: white;
                border-radius: 16px;
                padding: 28px;
                text-align: center;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
            }

            .stat-card:hover {
                box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
                transform: translateY(-4px);
            }

            .stat-icon {
                width: 56px;
                height: 56px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 16px;
                font-size: 24px;
            }

            .stat-icon.energy,
            .stat-icon.sessions,
            .stat-icon.time {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #059669;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);
            }

            .stat-icon svg {
                color: inherit;
                stroke: currentColor;
            }

            .stat-label {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
                margin-bottom: 12px;
                margin-top: 16px;
            }

            .stat-value {
                font-size: 32px;
                font-weight: 700;
                color: #1f2937;
                line-height: 1.2;
            }

            /* Vehicle Section */
            .vehicle-section {
                background: white;
                border-radius: 16px;
                padding: 28px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
            }

            .section-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 24px;
            }

            .section-title {
                font-size: 20px;
                font-weight: 600;
                color: #1f2937;
                margin: 0;
            }

            .add-vehicle-btn {
                display: flex;
                align-items: center;
                gap: 8px;
                padding: 12px 24px;
                background: #1f2937;
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            .add-vehicle-btn:hover {
                background: #111827;
                box-shadow: 0 4px 12px rgba(31, 41, 55, 0.25);
                transform: translateY(-2px);
            }

            .add-vehicle-btn svg {
                color: white;
                stroke: white;
            }

            .vehicle-grid {
                display: flex;
                flex-direction: column;
                gap: 16px;
            }

            .vehicle-card {
                display: flex;
                align-items: center;
                gap: 20px;
                padding: 24px;
                background: #f9fafb;
                border: 1px solid #e5e7eb;
                border-radius: 14px;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
            }

            .vehicle-card:hover {
                background: white;
                box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
                transform: translateX(4px);
            }

            .vehicle-icon {
                width: 64px;
                height: 64px;
                background: linear-gradient(135deg, #10b981, #059669);
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            .vehicle-icon i {
                font-size: 32px;
                color: white;
            }

            .vehicle-info {
                flex: 1;
            }

            .vehicle-brand {
                font-size: 18px;
                font-weight: 700;
                color: #1f2937;
                margin: 0 0 4px 0;
            }

            .vehicle-model {
                font-size: 16px;
                color: #374151;
                margin-bottom: 8px;
            }

            .vehicle-details {
                font-size: 14px;
                color: #6b7280;
                line-height: 1.6;
            }

            .vehicle-actions {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .status-badge {
                padding: 6px 14px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                letter-spacing: 0.3px;
            }

            .status-badge.default {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
            }

            .status-badge.non-default {
                background: linear-gradient(135deg, #fee2e2, #fecaca);
                color: #991b1b;
            }

            .status-badge.clickable-badge {
                cursor: pointer;
                transition: all 0.2s ease;
                user-select: none;
            }

            .status-badge.clickable-badge:hover {
                transform: scale(1.05);
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
            }

            .action-btn {
                width: 36px;
                height: 36px;
                border: none;
                border-radius: 8px;
                background: transparent;
                color: #6b7280;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.3s ease;
            }

            .action-btn:hover {
                background: #f3f4f6;
                color: #10b981;
            }

            .action-btn:hover svg {
                color: #10b981;
                stroke: #10b981;
            }

            .action-btn svg {
                color: #10b981;
                stroke: #10b981;
            }

            .action-btn.delete:hover {
                background: #fee2e2;
                color: #dc2626;
            }

            .action-btn.delete:hover svg {
                color: #dc2626;
                stroke: #dc2626;
            }

            .no-vehicles {
                text-align: center;
                font-style: italic;
                color: #9ca3af;
                padding: 60px 20px;
                font-size: 16px;
            }

            /* Edit Form */
            .edit-vehicle-form {
                display: none;
                margin-top: 16px;
                padding: 24px;
                background: white;
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            }

            .form-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
                margin-bottom: 16px;
            }

            .form-group {
                display: flex;
                flex-direction: column;
                gap: 6px;
            }

            .form-group label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
            }

            .form-group input,
            .form-group textarea {
                padding: 10px 14px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #1f2937;
                transition: all 0.3s ease;
            }

            .form-group input:focus,
            .form-group textarea:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .form-actions {
                display: flex;
                gap: 12px;
                margin-top: 16px;
            }

            .btn-primary {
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

            .btn-primary:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            .btn-secondary {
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

            .btn-secondary:hover {
                background: #f9fafb;
                color: #374151;
            }

            /* Modal */
            .modal {
                display: none;
                position: fixed;
                z-index: 2000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(4px);
            }

            .modal-content {
                background-color: white;
                margin: 5% auto;
                padding: 32px;
                border-radius: 16px;
                width: 90%;
                max-width: 500px;
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            }

            /* Wider modal for Add Vehicle */
            #addVehicleModal .modal-content {
                max-width: 700px;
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

            .modal-form {
                display: flex;
                flex-direction: column;
                gap: 16px;
            }

            /* Two column grid for Add Vehicle form */
            #addVehicleForm {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 16px;
                column-gap: 20px;
            }

            /* Full width items in Add Vehicle form - Supported Connectors & Vehicle Status */
            #addVehicleForm > div:nth-child(9),
            #addVehicleForm > div:nth-child(10),
            #addVehicleForm > button {
                grid-column: span 2;
            }

            /* Form groups in Add Vehicle */
            #addVehicleForm > div {
                display: flex;
                flex-direction: column;
                gap: 6px;
            }

            /* Form inputs in Add Vehicle */
            #addVehicleForm input,
            #addVehicleForm select {
                padding: 10px 14px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                transition: all 0.3s ease;
            }

            #addVehicleForm input:focus,
            #addVehicleForm select:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            #addVehicleForm label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
            }

            /* Select2 styling in Add Vehicle form */
            #addVehicleForm .select2-container {
                width: 100% !important;
            }

            #addVehicleForm .select2-container .select2-selection--multiple {
                min-height: 42px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                padding: 4px 8px;
            }

            #addVehicleForm .select2-container--focus .select2-selection--multiple {
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .modal-form label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
                margin-bottom: 6px;
            }

            .modal-form input,
            .modal-form textarea {
                padding: 10px 14px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                transition: all 0.3s ease;
            }

            .modal-form input:focus,
            .modal-form textarea:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .modal-submit-btn {
                width: 100%;
                padding: 12px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 15px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                margin-top: 8px;
            }

            .modal-submit-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 16px rgba(16, 185, 129, 0.35);
                transform: translateY(-2px);
            }

            .modal-submit-btn:disabled {
                opacity: 0.6;
                cursor: not-allowed;
            }

            .error-text {
                color: #ef4444;
                font-size: 12px;
                display: none;
                margin-top: 4px;
            }

            /* Form sections */
            .form-section {
                margin-bottom: 24px;
            }

            .form-section h4 {
                margin: 0 0 12px 0;
                color: #374151;
                border-bottom: 1px solid #e5e7eb;
                padding-bottom: 8px;
            }

            /* Radio group */
            .radio-group {
                margin-top: 8px;
            }

            .radio-option {
                display: flex;
                align-items: center;
                gap: 8px;
                cursor: pointer;
                padding: 8px 12px;
                border-radius: 8px;
                transition: background 0.2s;
            }

            .radio-option:hover {
                background: #f3f4f6;
            }

            .radio-option input[type="radio"] {
                margin: 0;
                width: 16px;
                height: 16px;
            }

            /* CCCD preview */
            #cccdEditPreview {
                display: none;
                margin-top: 16px;
            }

            #frontPreviewContainer,
            #backPreviewContainer {
                display: none;
                text-align: center;
            }

            /* Avatar Upload Modal */
            .avatar-preview-container {
                display: flex;
                flex-direction: column;
                align-items: center;
                margin-bottom: 24px;
            }

            .avatar-preview {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background: linear-gradient(135deg, #10b981, #059669);
                display: flex;
                align-items: center;
                justify-content: center;
                overflow: hidden;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            .avatar-preview img {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }

            .avatar-preview svg {
                color: white;
            }

            .file-upload-label {
                display: inline-flex;
                cursor: pointer;
            }

            .file-upload-btn {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 20px;
                background: linear-gradient(135deg, #f3f4f6, #e5e7eb);
                color: #374151;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                transition: all 0.3s ease;
            }

            .file-upload-btn:hover {
                background: linear-gradient(135deg, #e5e7eb, #d1d5db);
                border-color: #10b981;
            }

            .file-upload-btn svg {
                width: 18px;
                height: 18px;
                color: #10b981;
                stroke: #10b981;
            }

            .spinner {
                animation: spin 1s linear infinite;
            }

            @keyframes spin {
                from {
                    transform: rotate(0deg);
                }
                to {
                    transform: rotate(360deg);
                }
            }

            /* Image view modal */
            #imageViewModal .modal-content {
                text-align: center;
                width: auto;
                max-width: 800px;
            }

            #fullImage {
                max-width: 100%;
                max-height: 70vh;
                border-radius: 8px;
            }

            /* Responsive */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }

                .form-grid {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 768px) {
                .content-wrapper {
                    padding: 20px;
                }

                .stats-grid {
                    grid-template-columns: 1fr;
                }

                .profile-header {
                    flex-direction: column;
                    text-align: center;
                    gap: 20px;
                }

                .profile-info {
                    flex-direction: column;
                    text-align: center;
                }

                .vehicle-card {
                    flex-direction: column;
                    text-align: center;
                }

                .vehicle-actions {
                    justify-content: center;
                }

                /* Add Vehicle form mobile - back to 1 column */
                #addVehicleForm {
                    grid-template-columns: 1fr;
                }

                #addVehicleForm > div:nth-child(9),
                #addVehicleForm > div:nth-child(10),
                #addVehicleForm > button {
                    grid-column: span 1;
                }

                #addVehicleModal .modal-content {
                    max-width: 90%;
                }
            }
 
            .cccd-image-wrapper {
                display: inline-block;
                width: 150px;
                height: 100px;
                position: relative;
                background: #f3f4f6;
                border-radius: 8px;
                overflow: hidden;
            }

            .cccd-image-wrapper img {
                width: 100%;
                height: 100%;
                object-fit: contain; /* Giữ tỷ lệ, không crop */
                border-radius: 8px;
            }

            /* Alternative: Cover mode (crop to fill) */
            .cccd-image-wrapper.cover img {
                object-fit: cover;
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="profile" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="main-content">
                <div class="content-wrapper">

                    <c:if test="${not empty error}">
                        <div class="error-msg">${error}</div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">${SUCCESS}</div>
                    </c:if>

                    <div class="profile-header">
                        <div class="profile-info">
                            <div class="avatar-wrapper">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                        <c:choose>
                                            <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                                <img id="headerAvatar" src="${sessionScope.user.avatarUrl}" 
                                                     alt="User Avatar"
                                                     onerror="this.style.display='none'" />
                                            </c:when>
                                            <c:otherwise>
                                                <img id="headerAvatar" src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" 
                                                     alt="User Avatar"
                                                     onerror="this.style.display='none'" />
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <!-- Default User Icon with Emerald Background -->
                                        <svg id="headerAvatar" width="44" height="44" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                        <circle cx="12" cy="7" r="4"/>
                                        </svg>
                                    </c:otherwise>
                                </c:choose>
                                <button type="button" class="avatar-edit-btn" id="avatarEditBtn">
                                    <i class="fas fa-camera"></i>
                                </button>
                            </div>

                            <div class="user-details">
                                <h2 id="headerFullName">
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user.fullName}">
                                            ${sessionScope.user.fullName}
                                        </c:when>
                                        <c:otherwise>
                                            Nguyễn Văn A
                                        </c:otherwise>
                                    </c:choose>
                                </h2>
                                <div style="color: #6b7280; font-size: 16px;">
                                    ${sessionScope.user.email}
                                </div>
                                <div class="member-since">
                                    <i class="fas fa-calendar"></i>
                                    <span>Participate from: 
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user.createdAt}">
                                                <fmt:formatDate value="${sessionScope.user.createdAt}" pattern="dd/MM/yyyy" />
                                            </c:when>
                                            <c:otherwise>
                                                15/03/2023
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>
                        </div>

                        <button type="button" id="editProfileBtn" class="edit-profile-btn">
                            <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                            </svg>
                            Edit profile
                        </button>
                    </div>

                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon energy">
                                <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                                <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/>
                                </svg>
                            </div>
                            <div class="stat-label">Total Energy Consumed</div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalKWhConsumed}">
                                        ${sessionScope.totalKWhConsumed} kWh
                                    </c:when>
                                    <c:otherwise>
                                        1,245 kWh
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon sessions">
                                <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                                <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
                                <polyline points="22 4 12 14.01 9 11.01"/>
                                </svg>
                            </div>
                            <div class="stat-label">Completed Sessions</div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalChargingSession}">
                                        ${sessionScope.totalChargingSession}
                                    </c:when>
                                    <c:otherwise>
                                        127
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon time">
                                <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="10"/>
                                <polyline points="12 6 12 12 16 14"/>
                                </svg>
                            </div>
                            <div class="stat-label">Total Charging Time</div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalChargingTime}">
                                        ${sessionScope.totalChargingTime}
                                    </c:when>
                                    <c:otherwise>
                                        89h 32m
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <div class="vehicle-section">
                        <div class="section-header">
                            <h3 class="section-title">Vehicle Information</h3>
                            <button type="button" id="addVehicleBtn" class="add-vehicle-btn">
                                <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <line x1="12" y1="5" x2="12" y2="19"/>
                                <line x1="5" y1="12" x2="19" y2="12"/>
                                </svg>
                                Add Vehicle
                            </button>
                        </div>

                        <div class="vehicle-grid">
                            <c:choose>
                                <c:when test="${not empty requestScope.vehicles}">
                                    <c:forEach var="vehicle" items="${requestScope.vehicles}">
                                        <div class="vehicle-card">
                                            <div class="vehicle-icon">
                                                <i class="fas fa-car"></i>
                                            </div>
                                            <div class="vehicle-info">
                                                <h4 class="vehicle-brand">${vehicle.brandName}</h4>
                                                <div class="vehicle-model">${vehicle.modelName}</div>
                                                <div class="vehicle-details">
                                                    License Plate: ${vehicle.licensePlate}<br>
                                                    Battery: ${vehicle.batteryCapacityKWH} kWh<br>
                                                    Connector Type: 
                                                    <c:choose>
                                                        <c:when test="${fn:startsWith(vehicle.supportedConnectors, '[') and fn:endsWith(vehicle.supportedConnectors, ']')}">
                                                            ${fn:substring(vehicle.supportedConnectors, 1, fn:length(vehicle.supportedConnectors) - 1)}
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${vehicle.supportedConnectors}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                            <div class="vehicle-actions">
                                                <span class="status-badge ${vehicle.isDefault ? 'default' : 'non-default'} clickable-badge" 
                                                      onclick="toggleVehicleDefault('${vehicle.vehicleId}', '${vehicle.isDefault}')"
                                                      title="Click to change default status">
                                                    ${vehicle.isDefault ? 'Default' : 'Non-default'}
                                                </span>
                                                <button type="button" class="action-btn" onclick="showEditForm('${vehicle.vehicleId}')">
                                                    <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                                                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                                                    </svg>
                                                </button>
                                                <form action="${pageContext.request.contextPath}/MainController" method="post" style="display: inline;">
                                                    <input type="hidden" name="action" value="deleteVehicle">
                                                    <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                                                    <button type="submit" class="action-btn delete" onclick="return confirm('Delete this vehicle?')">
                                                        <svg width="16" height="16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2m3 0v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6h14zM10 11v6M14 11v6"/>
                                                        </svg>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>

                                        <div id="editForm_${vehicle.vehicleId}" class="edit-vehicle-form">
                                            <form action="${pageContext.request.contextPath}/MainController" method="post">
                                                <input type="hidden" name="action" value="updateVehicle">
                                                <input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">
                                                <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                                                <div class="form-grid">
                                                    <div class="form-group">
                                                        <label>License Plate:</label>
                                                        <input type="text" name="licensePlate" value="${vehicle.licensePlate}" required
                                                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                                                               title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Brand:</label>
                                                        <input type="text" name="brandName" value="${vehicle.brandName}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Model:</label>
                                                        <input type="text" name="modelName" value="${vehicle.modelName}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Battery Capacity (kWh):</label>
                                                        <input type="number" step="0.01" name="batteryCapacityKWH" value="${vehicle.batteryCapacityKWH}" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Max AC Charging Power (kW):</label>
                                                        <input type="number" step="0.01" name="maxChargingPowerKW_AC" value="${vehicle.maxChargingPowerKW_AC}">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Max DC Charging Power (kW):</label>
                                                        <input type="number" step="0.01" name="maxChargingPowerKW_DC" value="${vehicle.maxChargingPowerKW_DC}">
                                                    </div>
                                                </div>
                                                <div class="form-group">
                                                    <label>Supported Connectors:</label>
                                                    <textarea name="supportedConnectors" rows="2">${vehicle.supportedConnectors}</textarea>
                                                </div>
                                                <div class="form-actions">
                                                    <button type="submit" class="btn-primary">Update</button>
                                                    <button type="button" class="btn-secondary" onclick="hideEditForm('${vehicle.vehicleId}')">Cancel</button>
                                                </div>
                                            </form>
                                        </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <div class="no-vehicles">No vehicles registered yet.</div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <div class="vehicle-section" style="margin-top: 24px;">
                        <div class="section-header">
                            <h3 class="section-title">CCCD Information</h3>
                        </div>
                        <c:choose>
                            <c:when test="${not empty sessionScope.user.cccd}">
                                <div class="cccd-info">
                                    <div style="display: flex; align-items: center; gap: 20px; padding: 20px; background: #f9fafb; border-radius: 12px;">
                                        <div style="flex: 1;">
                                            <h4 style="margin: 0 0 8px 0; color: #111827;">CCCD Number: ${sessionScope.user.cccd}</h4>
                                            <p style="margin: 0; color: #6b7280; font-size: 14px;">
                                                <c:choose>
                                                    <c:when test="${sessionScope.user.status == 'ACTIVE'}">
                                                        CCCD has been verified
                                                    </c:when>
                                                    <c:when test="${sessionScope.user.status == 'REJECTED'}">
                                                        CCCD has been rejected. You need to upload CCCD again.
                                                    </c:when>
                                                    <c:when test="${sessionScope.user.status == 'REJECTED'}">
                                                        CCCD is being reviewed by admin.
                                                    </c:when>
                                                    <c:otherwise>
                                                        Waiting for verification
                                                    </c:otherwise>
                                                </c:choose>
                                            </p>
                                        </div>
                                        <div style="display: flex; gap: 12px;">
                                            <!-- CCCD Images - Cả thumbnail và full size đều có watermark -->
                                            <!-- Sử dụng wrapper cho CCCD Front -->
                                            <c:if test="${not empty sessionScope.user.cccdFront}">
                                                <div style="flex: 1; text-align: center;">
                                                    <h4 style="margin-bottom: 10px; color: #1f2937;">CCCD Front</h4>
                                                    <div class="cccd-image-wrapper">
                                                        <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front&thumbnail=true" 
                                                             alt="CCCD Front" 
                                                             title="Click to view full size" 
                                                             style="cursor: pointer; transition: transform 0.2s;"
                                                             onmouseover="this.style.transform = 'scale(1.05)'"
                                                             onmouseout="this.style.transform = 'scale(1)'"
                                                             onclick="openWatermarkedImage('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front', 'CCCD Front')">
                                                    </div>
                                                </div>
                                            </c:if>

                                            <!-- Sử dụng wrapper cho CCCD Back -->
                                            <c:if test="${not empty sessionScope.user.cccdBack}">
                                                <div style="flex: 1; text-align: center;">
                                                    <h4 style="margin-bottom: 10px; color: #1f2937;">CCCD Back</h4>
                                                    <div class="cccd-image-wrapper">
                                                        <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back&thumbnail=true" 
                                                             alt="CCCD Back" 
                                                             title="Click to view full size"
                                                             style="cursor: pointer; transition: transform 0.2s;"
                                                             onmouseover="this.style.transform = 'scale(1.05)'"
                                                             onmouseout="this.style.transform = 'scale(1)'"
                                                             onclick="openWatermarkedImage('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back', 'CCCD Back')">
                                                    </div>
                                                </div>
                                            </c:if>

                                            <c:if test="${empty sessionScope.user.cccdFront && empty sessionScope.user.cccdBack}">
                                                <div style="text-align: center; padding: 20px; color: #6b7280;">
                                                    <p>No CCCD images uploaded yet</p>
                                                </div>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="no-vehicles" style="text-align: center; padding: 40px; color: #6b7280;">
                                    No CCCD uploaded yet. <br>
                                    <small>Use the "Edit Profile" button to upload your CCCD for verification.</small>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                </div>
            </div>
        </div>

        <!-- Edit Profile Modal -->
        <div id="editProfileModal" class="modal">
            <div class="modal-content" style="width: 600px; max-height: 90vh; overflow-y: auto;">
                <span class="close-btn" onclick="closeModal('editProfileModal')">&times;</span>
                <h3>Edit Personal Information</h3>
                <form action="${pageContext.request.contextPath}/UpdateController" method="post" 
                      class="modal-form" enctype="multipart/form-data" onsubmit="return validateProfileForm()">

                    <div class="form-section">
                        <h4>Basic Information</h4>
                        <div>
                            <label>Full Name:</label>
                            <input type="text" name="fullName" id="editFullName" value="${sessionScope.user.fullName}" required>
                            <div id="fullNameError" class="error-text"></div>
                        </div>
                        <div>
                            <label>Phone Number:</label>
                            <input type="tel" name="phoneNumber" id="editPhoneNumber" value="${sessionScope.user.phoneNumber}" required>
                            <div id="phoneError" class="error-text"></div>
                        </div>
                        <div>
                            <label>Email:</label>
                            <input type="email" name="email" id="editEmail" value="${sessionScope.user.email}" readonly style="background-color: #f3f4f6; cursor: not-allowed;">
                            <div id="emailError" class="error-text"></div>
                            <small style="color: #6b7280;">Email cannot be changed</small>
                        </div>
                    </div>

                    <div class="form-section">
                        <h4>
                            CCCD Information
                            <span style="font-size: 12px; color: #6b7280; font-weight: normal;">(Required for identity verification)</span>
                        </h4>
                        <div>
                            <label>CCCD Number:</label>
                            <input type="text" name="cccdNumber" id="editCccdNumber" value="${sessionScope.user.cccd}" placeholder="Enter 12-digit CCCD number" maxlength="12">
                            <small style="color: #6b7280;">Must be exactly 12 digits (leave empty to remove).</small>
                        </div>
                        <c:if test="${not empty sessionScope.user.cccd}">
                            <div style="margin: 12px 0;">
                                <p style="margin: 0 0 8px 0; font-weight: 500; color: #374151;">Current CCCD Images:</p>
                                <div style="display: flex; gap: 12px;">
                                    <c:if test="${sessionScope.user.cccdFront != null}">
                                        <div style="text-align: center;">
                                            <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front&thumbnail=true" 
                                                 alt="Current CCCD Front" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;" onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front', 'Current CCCD Front')">
                                            <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">Front</p>
                                        </div>
                                    </c:if>
                                    <c:if test="${sessionScope.user.cccdBack != null}">
                                        <div style="text-align: center;">
                                            <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back&thumbnail=true" 
                                                 alt="Current CCCD Back" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;" onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back', 'Current CCCD Back')">
                                            <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">Back</p>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </c:if>
                        <div>
                            <label>CCCD Front Image:</label>
                            <input type="file" name="cccdFrontImage" id="editCccdFrontImage" accept="image/jpeg,image/jpg,image/png">
                            <small style="color: #6b7280;">JPG, JPEG, PNG only. Max 10MB. Leave empty to keep current image.</small>
                        </div>
                        <div>
                            <label>CCCD Back Image:</label>
                            <input type="file" name="cccdBackImage" id="editCccdBackImage" accept="image/jpeg,image/jpg,image/png">
                            <small style="color: #6b7280;">JPG, JPEG, PNG only. Max 10MB. Leave empty to keep current image.</small>
                        </div>
                        <div id="cccdEditPreview">
                            <p style="margin: 0 0 8px 0; font-weight: 500; color: #374151;">New Images Preview:</p>
                            <div style="display: flex; gap: 12px;">
                                <div id="frontPreviewContainer">
                                    <img id="editFrontPreview" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb;">
                                    <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">New Front</p>
                                </div>
                                <div id="backPreviewContainer">
                                    <img id="editBackPreview" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb;">
                                    <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">New Back</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <button type="submit" class="modal-submit-btn">
                        Save Changes
                    </button>
                </form>
            </div>
        </div>

        <!-- Add Vehicle Modal -->
        <div id="addVehicleModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('addVehicleModal')">&times;</span>
                <h3>Add New Vehicle</h3>
                <form id="addVehicleForm" action="${pageContext.request.contextPath}/MainController" method="post">
                    <input type="hidden" name="action" value="addVehicle">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <!-- Column 1 fields -->
                    <div>
                        <label>License Plate:</label>
                        <input type="text" name="licensePlate" required
                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                               title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
                    </div>
                    <div>
                        <label>Brand:</label>
                        <input type="text" name="brandName" required>
                    </div>

                    <!-- Column 2 fields -->
                    <div>
                        <label>Model:</label>
                        <input type="text" name="modelName" required>
                    </div>
                    <div>
                        <label>Battery Capacity (kWh):</label>
                        <input type="number" step="0.01" name="batteryCapacityKWH" required>
                    </div>

                    <!-- Power fields -->
                    <div>
                        <label>Max AC Power (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_AC" placeholder="AC charging power">
                    </div>
                    <div>
                        <label>Max DC Power (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_DC" placeholder="DC charging power">
                    </div>

                    <!-- Full width fields -->
                    <div>
                        <label>Supported Connectors:</label>
                        <input type="hidden" name="supportedConnectors" id="add_supportedConnectors" value="" />
                        <select id="add_connectors_select" class="connectors-select" multiple="multiple" style="width:100%;" aria-label="Add supported connectors"></select>
                        <small style="color:#6b7280; display:block; margin-top:6px;">Type and press Enter to add, or select from the list.</small>
                    </div>
                    <div>
                        <label>Vehicle Status:</label>
                        <div class="radio-group" style="display: flex; gap: 20px; margin-top: 8px;">
                            <label class="radio-option" style="display: flex; align-items: center; gap: 8px; cursor: pointer;">
                                <input type="radio" name="isDefault" value="1" style="margin: 0;">
                                <span>Default Vehicle</span>
                            </label>
                            <label class="radio-option" style="display: flex; align-items: center; gap: 8px; cursor: pointer;">
                                <input type="radio" name="isDefault" value="0" checked style="margin: 0;">
                                <span>Non-default Vehicle</span>
                            </label>
                        </div>
                        <small style="color:#6b7280; display:block; margin-top:6px;">
                            Only one vehicle can be default. Setting a new default will change your current one.
                        </small>
                    </div>
                    <button type="submit" class="modal-submit-btn">Add Vehicle</button>
                </form>
            </div>
        </div>

        <!-- Upload Avatar Modal -->
        <div id="uploadAvatarModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('uploadAvatarModal')">&times;</span>
                <h3>Change Profile Picture</h3>
                <form id="uploadAvatarForm" class="modal-form">
                    <div class="avatar-preview-container">
                        <div class="avatar-preview" id="avatarPreview">
                            <c:choose>
                                <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                    <c:choose>
                                        <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
                                            <img id="previewImage" src="${sessionScope.user.avatarUrl}" alt="Avatar Preview">
                                        </c:when>
                                        <c:otherwise>
                                            <img id="previewImage" src="${pageContext.request.contextPath}/${sessionScope.user.avatarUrl}" alt="Avatar Preview">
                                        </c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>
                                    <svg id="previewImage" width="60" height="60" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                    <circle cx="12" cy="7" r="4"/>
                                    </svg>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <p style="color: #6b7280; font-size: 14px; margin-top: 12px;">Recommended: Square image, max 5MB</p>
                    </div>

                    <div class="form-group">
                        <label class="file-upload-label">
                            <input type="file" name="avatar" id="avatarInput" accept="image/*" onchange="previewAvatar(event)" style="display: none;">
                            <span class="file-upload-btn">
                                <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                                <polyline points="17 8 12 3 7 8"/>
                                <line x1="12" y1="3" x2="12" y2="15"/>
                                </svg>
                                Choose Image
                            </span>
                        </label>
                        <span id="fileName" style="color: #6b7280; font-size: 14px; margin-left: 12px;">No file selected</span>
                    </div>

                    <div id="uploadError" style="color: #ef4444; font-size: 14px; display: none; margin-top: 8px;"></div>
                    <div id="uploadSuccess" style="color: #10b981; font-size: 14px; display: none; margin-top: 8px;"></div>

                    <button type="button" onclick="uploadAvatar()" class="modal-submit-btn" id="uploadBtn">
                        <span id="uploadBtnText">Upload Avatar</span>
                        <span id="uploadSpinner" style="display: none;">
                            <svg class="spinner" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor">
                            <circle cx="12" cy="12" r="10" stroke-width="3" stroke-dasharray="32" stroke-dashoffset="32">
                            <animate attributeName="stroke-dashoffset" dur="1s" from="32" to="0" repeatCount="indefinite"/>
                            </circle>
                            </svg>
                            Uploading...
                        </span>
                    </button>
                </form>
            </div>
        </div>

        <!-- Image View Modal -->
        <div id="imageViewModal" class="modal">
            <div class="modal-content" style="text-align: center; width: auto; max-width: 800px;">
                <span class="close-btn" onclick="closeModal('imageViewModal')">&times;</span>
                <h3 id="imageTitle" style="margin-bottom: 20px;">Image</h3>
                <img id="fullImage" src="" alt="Full size image" style="max-width: 100%; max-height: 70vh; border-radius: 8px;">
            </div>
        </div>
        <script>
            // ===== MODAL FUNCTIONS =====
            function openModal(modalId) {
                const modal = document.getElementById(modalId);
                if (modal) {
                    modal.style.display = 'block';
                }
            }

            function closeModal(modalId) {
                const modal = document.getElementById(modalId);
                if (modal) {
                    modal.style.display = 'none';
                    clearErrors();
                }
            }

            // Close modal when clicking outside
            window.onclick = function (event) {
                if (event.target.classList.contains('modal')) {
                    event.target.style.display = 'none';
                }
            }

            // ===== VALIDATION FUNCTIONS =====
            function showError(elementId, message) {
                const errorElement = document.getElementById(elementId);
                if (errorElement) {
                    errorElement.textContent = message;
                    errorElement.style.display = 'block';
                }
            }

            function clearErrors() {
                const errorElements = document.querySelectorAll('.error-text');
                errorElements.forEach(element => {
                    element.style.display = 'none';
                    element.textContent = '';
                });
            }

            function validateProfileForm() {
                clearErrors();

                const fullName = document.getElementById('editFullName').value.trim();
                const email = document.getElementById('editEmail').value.trim();
                const phone = document.getElementById('editPhoneNumber').value.trim();

                let isValid = true;

                if (!fullName) {
                    showError('fullNameError', 'Please enter your full name.');
                    isValid = false;
                } else if (fullName.length < 2) {
                    showError('fullNameError', 'Full name must have at least 2 characters.');
                    isValid = false;
                }

                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!email) {
                    showError('emailError', 'Please enter your email.');
                    isValid = false;
                } else if (!emailRegex.test(email)) {
                    showError('emailError', 'Invalid email format.');
                    isValid = false;
                }

                const phoneRegex = /^0\d{9}$/;
                if (!phone) {
                    showError('phoneError', 'Please enter your phone number.');
                    isValid = false;
                } else if (!phoneRegex.test(phone)) {
                    showError('phoneError', 'Phone number must have 10 digits and start with 0.');
                    isValid = false;
                }

                return isValid;
            }

            // ===== VEHICLE FUNCTIONS =====
            function showEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'block';
            }

            function hideEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'none';
            }

            function toggleVehicleDefault(vehicleId, currentIsDefault) {
                const action = currentIsDefault === 'true' ? 'remove default status from' : 'set as default';
                if (!confirm('Are you sure you want to ' + action + ' this vehicle?')) {
                    return;
                }

                const form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/MainController';
                form.style.display = 'none';

                const inputs = {
                    action: 'toggleVehicleDefault',
                    vehicleId: vehicleId,
                    userId: '${sessionScope.user.userId}',
                    newIsDefault: currentIsDefault === 'true' ? '0' : '1'
                };

                for (const key in inputs) {
                    const input = document.createElement('input');
                    input.type = 'hidden';
                    input.name = key;
                    input.value = inputs[key];
                    form.appendChild(input);
                }

                document.body.appendChild(form);
                form.submit();
            }

            // ===== CCCD PREVIEW FUNCTIONS =====
            function previewEditImage(input, previewId, containerId) {
                const container = document.getElementById(containerId);
                const preview = document.getElementById(previewId);

                if (input.files && input.files[0]) {
                    const reader = new FileReader();
                    reader.onload = function (e) {
                        preview.src = e.target.result;
                        container.style.display = 'block';
                    };
                    reader.readAsDataURL(input.files[0]);
                } else {
                    container.style.display = 'none';
                }
            }

            function toggleEditPreviewVisibility() {
                const frontFile = document.getElementById('editCccdFrontImage').files[0];
                const backFile = document.getElementById('editCccdBackImage').files[0];
                const preview = document.getElementById('cccdEditPreview');

                if (frontFile || backFile) {
                    preview.style.display = 'block';
                } else {
                    preview.style.display = 'none';
                }
            }

            function showImageModal(imageSrc, title) {
                const modal = document.getElementById('imageViewModal');
                const modalContent = modal.querySelector('.modal-content');
                const fullImage = document.getElementById('fullImage');
                const imageTitle = document.getElementById('imageTitle');

                // Update image and title
                fullImage.src = imageSrc;
                imageTitle.textContent = title;

                // Add watermark notice if not exists
                let notice = modalContent.querySelector('.watermark-notice');
                if (!notice) {
                    notice = document.createElement('div');
                    notice.className = 'watermark-notice';
                    notice.style.cssText = 'background: #fef3c7; padding: 12px 20px; border-radius: 8px; border-left: 4px solid #f59e0b; margin-top: 16px;';
                    notice.innerHTML = `
            <p style="color: #92400e; margin: 0; font-size: 14px; display: flex; align-items: center; justify-content: center; gap: 8px;">
                <i class="fas fa-shield-alt" style="color: #f59e0b;"></i>
                <span>This image is watermarked for security purposes</span>
            </p>
        `;
                    modalContent.appendChild(notice);
                }

                // Show modal
                modal.style.display = 'block';
            }

            // ===== AVATAR UPLOAD FUNCTIONS =====
            function previewAvatar(event) {
                const file = event.target.files[0];
                const fileName = document.getElementById('fileName');
                const uploadError = document.getElementById('uploadError');

                uploadError.style.display = 'none';

                if (file) {
                    // Validate file size (5MB)
                    if (file.size > 5 * 1024 * 1024) {
                        uploadError.textContent = 'File size must be less than 5MB';
                        uploadError.style.display = 'block';
                        event.target.value = '';
                        fileName.textContent = 'No file selected';
                        return;
                    }

                    // Validate file type
                    if (!file.type.startsWith('image/')) {
                        uploadError.textContent = 'Please select an image file';
                        uploadError.style.display = 'block';
                        event.target.value = '';
                        fileName.textContent = 'No file selected';
                        return;
                    }

                    fileName.textContent = file.name;

                    // Preview image
                    const reader = new FileReader();
                    reader.onload = function (e) {
                        const preview = document.getElementById('avatarPreview');
                        preview.innerHTML = '<img id="previewImage" src="' + e.target.result + '" alt="Avatar Preview">';
                    };
                    reader.readAsDataURL(file);
                }
            }



            function uploadAvatar() {
                const fileInput = document.getElementById('avatarInput');
                const file = fileInput.files[0];
                const uploadError = document.getElementById('uploadError');
                const uploadSuccess = document.getElementById('uploadSuccess');

                if (!file) {
                    uploadError.textContent = 'Please select an image';
                    uploadError.style.display = 'block';
                    return;
                }

                // Hide previous messages
                uploadError.style.display = 'none';
                uploadSuccess.style.display = 'none';

                // Show loading state
                document.getElementById('uploadBtnText').style.display = 'none';
                document.getElementById('uploadSpinner').style.display = 'inline-block';
                document.getElementById('uploadBtn').disabled = true;

                // Create FormData for multipart upload
                const formData = new FormData();
                formData.append('avatarFile', file);

                // Upload to servlet
                fetch('${pageContext.request.contextPath}/UpdateAvtController', {
                    method: 'POST',
                    body: formData
                })
                        .then(response => {
                            // Check if redirect occurred (success/error)
                            if (response.redirected) {
                                const url = new URL(response.url);
                                const success = url.searchParams.get('success');
                                const error = url.searchParams.get('error');

                                if (success) {
                                    // Success - update UI immediately with preview
                                    const reader = new FileReader();
                                    reader.onload = function (e) {
                                        // Update header avatar
                                        const headerAvatar = document.getElementById('headerAvatar');
                                        if (headerAvatar.tagName === 'IMG') {
                                            headerAvatar.src = e.target.result;
                                        } else {
                                            // Replace SVG with IMG
                                            const img = document.createElement('img');
                                            img.id = 'headerAvatar';
                                            img.src = e.target.result;
                                            img.alt = 'User Avatar';
                                            img.style.cssText = 'width: 88px; height: 88px; border-radius: 50%; object-fit: cover; border: 4px solid #ecfdf5; box-shadow: 0 4px 12px rgba(16, 185, 129, 0.15);';
                                            headerAvatar.parentNode.replaceChild(img, headerAvatar);
                                        }
                                    };
                                    reader.readAsDataURL(file);

                                    // Show success message
                                    uploadSuccess.textContent = 'Avatar updated successfully!';
                                    uploadSuccess.style.display = 'block';

                                    // Reset button state
                                    document.getElementById('uploadBtnText').style.display = 'inline-block';
                                    document.getElementById('uploadSpinner').style.display = 'none';
                                    document.getElementById('uploadBtn').disabled = false;

                                    // Close modal and reload after 1.5 seconds
                                    setTimeout(() => {
                                        closeModal('uploadAvatarModal');
                                        window.location.reload();
                                    }, 1500);

                                } else if (error) {
                                    // Error handling
                                    let errorMsg = 'Upload failed. Please try again.';
                                    if (error === 'no_file')
                                        errorMsg = 'No file selected.';
                                    else if (error === 'invalid_file')
                                        errorMsg = 'Invalid file type. Please select JPG, PNG, or GIF.';
                                    else if (error === 'db_error')
                                        errorMsg = 'Database error. Please try again.';
                                    else if (error === 'system_error')
                                        errorMsg = 'System error. Please try again.';

                                    uploadError.textContent = errorMsg;
                                    uploadError.style.display = 'block';

                                    // Reset button state
                                    document.getElementById('uploadBtnText').style.display = 'inline-block';
                                    document.getElementById('uploadSpinner').style.display = 'none';
                                    document.getElementById('uploadBtn').disabled = false;
                                }
                            } else {
                                throw new Error('Upload failed');
                            }
                        })
                        .catch(error => {
                            console.error('Upload error:', error);
                            uploadError.textContent = 'Upload failed. Please check your connection and try again.';
                            uploadError.style.display = 'block';

                            // Reset button state
                            document.getElementById('uploadBtnText').style.display = 'inline-block';
                            document.getElementById('uploadSpinner').style.display = 'none';
                            document.getElementById('uploadBtn').disabled = false;
                        });
            }

            function openWatermarkedImage(imageUrl, title) {
                showImageModal(imageUrl, title);
            }


            document.addEventListener('DOMContentLoaded', function () {
                // Button event listeners
                const editProfileBtn = document.getElementById('editProfileBtn');
                const addVehicleBtn = document.getElementById('addVehicleBtn');
                const avatarEditBtn = document.getElementById('avatarEditBtn');

                if (editProfileBtn) {
                    editProfileBtn.addEventListener('click', function () {
                        openModal('editProfileModal');
                    });
                }

                if (addVehicleBtn) {
                    addVehicleBtn.addEventListener('click', function () {
                        openModal('addVehicleModal');
                    });
                }

                if (avatarEditBtn) {
                    avatarEditBtn.addEventListener('click', function () {
                        openModal('uploadAvatarModal');
                    });
                }

                // Real-time phone number formatting
                const phoneInput = document.getElementById('editPhoneNumber');
                if (phoneInput) {
                    phoneInput.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\D/g, '');
                        if (value.length > 10) {
                            value = value.substring(0, 10);
                        }
                        e.target.value = value;
                    });
                }

                // SELECT2 initialization for connectors
                const commonConnectors = ['Type 2', 'CCS2', 'CHAdeMO', 'GB/T', 'Type 1'];
                const $addSelect = $('#add_connectors_select');

                if ($addSelect.length) {
                    // Add default options
                    commonConnectors.forEach(function (c) {
                        if (!$addSelect.find('option[value="' + c + '"]').length) {
                            $addSelect.append(new Option(c, c, false, false));
                        }
                    });

                    // Initialize Select2
                    $addSelect.select2({
                        tags: true,
                        tokenSeparators: [',', ';'],
                        placeholder: 'Type or choose connectors'
                    });
                }

                // Handle Add Vehicle form submission
                const addForm = document.getElementById('addVehicleForm');
                if (addForm) {
                    addForm.addEventListener('submit', function (e) {
                        const vals = $addSelect.val() || [];
                        const hiddenInput = document.getElementById('add_supportedConnectors');
                        if (hiddenInput) {
                            hiddenInput.value = vals.join(', ');
                        }
                    });
                }

                // CCCD number validation (allow only 12 digits)
                const cccdInput = document.getElementById('editCccdNumber');
                if (cccdInput) {
                    cccdInput.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\D/g, '');
                        if (value.length > 12) {
                            value = value.substring(0, 12);
                        }
                        e.target.value = value;
                    });
                }

                // File preview functionality for CCCD images
                const frontImageInput = document.getElementById('editCccdFrontImage');
                if (frontImageInput) {
                    frontImageInput.addEventListener('change', function (e) {
                        previewEditImage(e.target, 'editFrontPreview', 'frontPreviewContainer');
                        toggleEditPreviewVisibility();
                    });
                }

                const backImageInput = document.getElementById('editCccdBackImage');
                if (backImageInput) {
                    backImageInput.addEventListener('change', function (e) {
                        previewEditImage(e.target, 'editBackPreview', 'backPreviewContainer');
                        toggleEditPreviewVisibility();
                    });
                }
            });

        </script>
    </body>
</html>
