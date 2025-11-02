<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
                margin-top: 80px;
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
                margin-bottom: 16px;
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

            /* Cập nhật màu nút Edit Profile */
            .edit-profile-btn {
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
            }

            .edit-profile-btn:hover {
                background: linear-gradient(135deg, #059669, #047857); /* Màu xanh đậm hơn khi hover */
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.35); /* Shadow đậm hơn khi hover */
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
                margin-bottom: 16px;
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
            .stat-icon.time,
            .stat-icon.cost{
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
                color: #10b981;
                line-height: 1.2;
            }

            /*cccd*/
            .id-section {
                background: white;
                border-radius: 16px;
                padding: 28px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
                border: 1px solid #e5e7eb;
                margin-bottom: 16px;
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

            /* Cập nhật màu nút Add Vehicle */
            .add-vehicle-btn {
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
            }

            .add-vehicle-btn:hover {
                background: linear-gradient(135deg, #059669, #047857); /* Màu xanh đậm hơn khi hover */
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.35); /* Shadow đậm hơn khi hover */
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
                max-width: 700px; /* Adjusted to match image */
                width: 90%;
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
            #addVehicleForm > div.full-width { /* Changed to use class for better specificity */
                grid-column: span 2;
                display: flex !important; /* Ghi đè flex-direction */
                flex-direction: row !important; /* Hiển thị theo chiều ngang */
                align-items: center;
                justify-content: flex-start;
                gap: 8px;
            }

            #addVehicleForm > div.full-width label {
                margin: 0;
                white-space: nowrap;
            }

            /*Form groups in Add Vehicle*/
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
                color: #1f2937;
                transition: all 0.3s ease;
                /*width: 100%;*/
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
                margin-bottom: 6px;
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

            /* Select2 tag styling - Gray tags with X button */
            .select2-container--default .select2-selection--multiple .select2-selection__choice {
                background-color: #e5e7eb !important;
                border: 1px solid #d1d5db !important;
                border-radius: 6px !important;
                padding: 4px 8px !important;
                margin: 4px 4px 0 0 !important;
                color: #374151 !important;
                font-size: 14px !important;
                display: inline-flex !important;
                align-items: center !important;
                gap: 6px !important;
            }

            .select2-container--default .select2-selection--multiple .select2-selection__choice__remove {
                color: #6b7280 !important;
                font-size: 16px !important;
                font-weight: bold !important;
                margin-right: 0 !important;
                order: 2 !important;
                border: none !important;
                background: transparent !important;
                padding: 0 !important;
                transition: color 0.2s ease !important;
            }

            .select2-container--default .select2-selection--multiple .select2-selection__choice__remove:hover {
                color: #1f2937 !important;
                background: transparent !important;
            }

            /* Select2 input field styling */
            .select2-container--default .select2-search--inline .select2-search__field {
                margin-top: 4px !important;
                padding: 4px !important;
                font-size: 14px !important;
                color: #9ca3af !important;
                border: none !important; /* Remove border from search input within select2 */
            }

            .select2-container--default .select2-search--inline .select2-search__field::placeholder {
                color: #9ca3af !important;
            }

            /* Select2 styling for Edit Vehicle forms */
            .edit-vehicle-form .select2-container {
                width: 100% !important;
            }

            .edit-vehicle-form .select2-container .select2-selection--multiple {
                min-height: 42px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                padding: 4px 8px;
                background-color: #f9fafb !important; /* Match readonly input background */
                cursor: not-allowed !important; /* Match readonly input cursor */
            }

            .edit-vehicle-form .select2-container--focus .select2-selection--multiple {
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            /* Apply tag styling to edit forms too */
            .edit-vehicle-form .select2-container--default .select2-selection--multiple .select2-selection__choice {
                background-color: #e5e7eb !important;
                border: 1px solid #d1d5db !important;
                border-radius: 6px !important;
                padding: 4px 8px !important;
                margin: 4px 4px 0 0 !important;
                color: #374151 !important;
                font-size: 14px !important;
            }

            .modal-form label {
                font-size: 14px;
                font-weight: 500;
                color: #374151;
                margin-bottom: 6px;
                display: block;
            }

            .modal-form input,
            .modal-form textarea {
                width: 100%;
                padding: 10px 14px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                transition: all 0.3s ease;
                box-sizing: border-box;
            }

            .modal-form input:focus,
            .modal-form textarea:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            /* Ensure all form groups have consistent spacing */
            .form-section > div {
                margin-bottom: 16px;
            }

            .form-section > div:last-child {
                margin-bottom: 0;
            }

            /* Two-column layout for Edit Profile form */
            #editProfileModal .modal-content {
                width: 900px !important; /* Adjusted to match image */
                max-width: 95vw !important;
                max-height: 90vh; /* Added for scrollability */
                overflow-y: auto; /* Added for scrollability */
            }

            .edit-profile-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 24px;
            }

            .edit-profile-grid .form-section {
                margin-bottom: 0;
            }

            .edit-profile-grid .form-section h4 {
                margin-bottom: 16px;
                padding-bottom: 10px;
                border-bottom: 1px solid #e5e7eb;
            }

            .full-width-button {
                grid-column: 1 / -1;
                margin-top: 8px;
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

            /* CCCD Info on main page */
            .cccd-info {
                padding: 0;
                border: none;
            }
            .cccd-info .info-block {
                display: flex;
                align-items: center;
                gap: 20px;
                padding: 20px;
                background: #f9fafb;
                border-radius: 12px;
                border: 1px solid #e5e7eb; /* Added border */
            }
            .cccd-info .info-text {
                flex: 1;
            }
            .cccd-info .info-text h4 {
                margin: 0 0 8px 0;
                color: #1f2937;
                font-size: 18px; /* Slightly larger for main view */
            }
            .cccd-info .info-text p {
                margin: 0;
                color: #6b7280;
                font-size: 14px;
            }
            .cccd-info .image-gallery {
                display: flex;
                gap: 12px;
            }
            .cccd-info .image-gallery img {
                width: 100px; /* Wider images for main view */
                height: 65px;
                object-fit: cover;
                border-radius: 8px;
                border: 1px solid #d1d5db;
                cursor: pointer;
                transition: transform 0.2s ease, box-shadow 0.2s ease;
            }
            .cccd-info .image-gallery img:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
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

            /* Toast Notification */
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
                background: white;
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
                animation: progress 5s linear forwards;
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

            /* Page Header */
            .page-header {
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

            /* Responsive */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    margin-top: 140px;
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

                #addVehicleForm > div.full-width, /* Changed to use class */
                #addVehicleForm > button { /* Add Vehicle Button */
                    grid-column: span 1;
                }

                #addVehicleModal .modal-content {
                    max-width: 90%;
                    width: 90%;
                }

                /* Toast responsive */
                .toast-container {
                    top: 16px;
                    right: 16px;
                    left: 16px;
                }

                .toast {
                    min-width: auto;
                    width: 100%;
                }

                /* Edit Profile form responsive - back to 1 column on mobile */
                .edit-profile-grid {
                    grid-template-columns: 1fr;
                    gap: 16px;
                }

                #editProfileModal .modal-content {
                    width: 90% !important;
                    max-width: 90% !important;
                }

                .page-header {
                    padding: 16px;
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 12px;
                }

            }
            /*subscription*/
            .membership-badge {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                background: linear-gradient(135deg, #f59e0b, #d97706);
                color: white;
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 14px;
                font-weight: 600;
                margin: 5px 0px 0px ;
            }

            .membership-type {
                color: #f59e0b;
                font-weight: 600;
            }

            .membership-type {
                color: #f59e0b;
                font-weight: 600;
            }

            /* Subscription Tooltip */
            .subscription-tooltip-wrapper {
                position: relative;
                display: inline-flex;
            }

            .subscription-tooltip {
                visibility: hidden;
                opacity: 0;
                position: absolute;
                top: 100%;
                left: 50%;
                transform: translateX(-50%) translateY(8px);
                background: white;
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                padding: 16px;
                min-width: 280px;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
                z-index: 1000;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
                pointer-events: none;
            }

            .subscription-tooltip-wrapper:hover .subscription-tooltip {
                visibility: visible;
                opacity: 1;
                transform: translateX(-50%) translateY(0);
            }

            .subscription-tooltip::before {
                content: '';
                position: absolute;
                bottom: 100%;
                left: 50%;
                transform: translateX(-50%);
                border: 8px solid transparent;
                border-bottom-color: white;
            }

            .subscription-tooltip h4 {
                margin: 0 0 12px 0;
                color: #1f2937;
                font-size: 16px;
                font-weight: 700;
                border-bottom: 2px solid #f59e0b;
                padding-bottom: 8px;
            }

            .tooltip-info-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 8px 0;
                border-bottom: 1px solid #f3f4f6;
            }

            .tooltip-info-row:last-child {
                border-bottom: none;
            }

            .tooltip-label {
                font-size: 13px;
                color: #6b7280;
                font-weight: 500;
                display: flex;
                align-items: center;
                gap: 6px;
            }

            .tooltip-label i {
                color: #f59e0b;
                font-size: 14px;
            }

            .tooltip-value {
                font-size: 14px;
                color: #1f2937;
                font-weight: 600;
            }

            .tooltip-value.highlight {
                color: #10b981;
            }

            .tooltip-value.warning {
                color: #ef4444;
            }

            .tooltip-progress-bar {
                width: 100%;
                height: 6px;
                background: #e5e7eb;
                border-radius: 10px;
                overflow: hidden;
                margin-top: 4px;
            }

            .tooltip-progress-fill {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #059669);
                border-radius: 10px;
                transition: width 0.3s ease;
            }

            .tooltip-progress-fill.warning {
                background: linear-gradient(90deg, #f59e0b, #d97706);
            }

            .tooltip-progress-fill.danger {
                background: linear-gradient(90deg, #ef4444, #dc2626);
            }

            /* Responsive tooltip */
            @media (max-width: 768px) {
                .subscription-tooltip {
                    left: auto;
                    right: 0;
                    transform: translateX(0) translateY(8px);
                    min-width: 260px;
                }

                .subscription-tooltip-wrapper:hover .subscription-tooltip {
                    transform: translateX(0) translateY(0);
                }

                .subscription-tooltip::before {
                    left: auto;
                    right: 20px;
                    transform: none;
                }
            }

            input[type="checkbox"] {
                width: 18px;
                height: 18px;
                accent-color: #10b981; /* Màu xanh lá */
                cursor: pointer;
            }
        </style>
    </head>
    <body>
        <fmt:setLocale value="vi_VN" />
        <!-- Toast Notification Container -->
        <div class="toast-container" id="toastContainer"></div>

        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="profile" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>
            <c:set var="pageTitle" value="Profile" scope="request"/>
            <%@ include file="profile-manage-header.jsp" %>

            <div class="main-content">
                <div class="content-wrapper">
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
                                            User
                                        </c:otherwise>
                                    </c:choose>
                                </h2>
                                <div style="color: #6b7280; font-size: 16px;">
                                    ${sessionScope.user.email}
                                </div>
                                <c:if test="${not empty sessionScope.activeSubscription}">
                                    <div class="subscription-tooltip-wrapper">
                                        <div class="membership-badge">
                                            <i class="fas fa-crown"></i>
                                            <span>${sessionScope.activeSubscription.planName}</span>
                                        </div>

                                        <!-- Tooltip -->
                                        <div class="subscription-tooltip">
                                            <h4>
                                                <i class="fas fa-info-circle"></i>
                                                Subscription Details
                                            </h4>

                                            <!-- Monthly Free kWh -->
                                            <div class="tooltip-info-row">
                                                <span class="tooltip-label">
                                                    <i class="fas fa-bolt"></i>
                                                    Monthly Free kWh:
                                                </span>
                                                <span class="tooltip-value" >
                                                    <fmt:setLocale value="vi_VN" />
                                                    <fmt:formatNumber value="${sessionScope.activeSubscription.monthlyFreeKWH}" pattern="#" /> kWh
                                                </span>
                                            </div>

                                            <!-- Used Free kWh -->
                                            <c:set var="usedKwh" value="${sessionScope.activeSubscription.usedFreeKWH}" />
                                            <c:set var="totalKwh" value="${sessionScope.activeSubscription.monthlyFreeKWH}" />
                                            <c:set var="remainingKwh" value="${totalKwh - usedKwh}" />
                                            <c:set var="usagePercent" value="${(usedKwh / totalKwh) * 100}" />

                                            <div class="tooltip-info-row">
                                                <span class="tooltip-label">
                                                    <i class="fas fa-battery-half"></i>
                                                    Used / Total:
                                                </span>
                                                <span class="tooltip-value ${remainingKwh <= 0 ? 'warning' : 'highlight'}" id="tooltip-used-kwh">
                                                    <fmt:formatNumber value="${usedKwh}" maxFractionDigits="0" /> / 
                                                    <fmt:formatNumber value="${totalKwh}" maxFractionDigits="0" /> kWh
                                                </span>
                                            </div>

                                            <!-- Progress Bar -->
                                            <div style="grid-column: 1 / -1; margin-top: 4px;">
                                                <div class="tooltip-progress-bar">
                                                    <c:choose>
                                                        <c:when test="${usagePercent >= 90}">
                                                            <div class="tooltip-progress-fill danger" id="tooltip-progress-fill" style="width: ${usagePercent}%"></div>
                                                        </c:when>
                                                        <c:when test="${usagePercent >= 70}">
                                                            <div class="tooltip-progress-fill warning" id="tooltip-progress-fill" style="width: ${usagePercent}%"></div>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="tooltip-progress-fill" id="tooltip-progress-fill" style="width: ${usagePercent}%"></div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <small style="color: #6b7280; font-size: 11px; display: block; margin-top: 2px;" id="tooltip-percentage">
                                                    <fmt:formatNumber value="${usagePercent}" maxFractionDigits="0" />% used
                                                </small>
                                            </div>

                                            <div class="tooltip-info-row">
                                                <span class="tooltip-label">
                                                    <i class="fas fa-battery"></i>
                                                    Remaining:
                                                </span>
                                                <span class="tooltip-value ${remainingKwh <= 0 ? 'warning' : 'highlight'}" id="tooltip-remaining-kwh">
                                                    <fmt:formatNumber value="${remainingKwh}" maxFractionDigits="2" /> kWh
                                                </span>
                                            </div>

                                            <!-- Discount -->
                                            <c:if test="${sessionScope.activeSubscription.priceDiscountPercent > 0}">
                                                <div class="tooltip-info-row">
                                                    <span class="tooltip-label">
                                                        <i class="fas fa-tag"></i>
                                                        Charging Discount:
                                                    </span>
                                                    <span class="tooltip-value highlight">
                                                        <fmt:formatNumber value="${sessionScope.activeSubscription.priceDiscountPercent}" maxFractionDigits="0"/>% 
                                                    </span>
                                                </div>
                                            </c:if>

                                            <!-- Start Date -->
                                            <div class="tooltip-info-row">
                                                <span class="tooltip-label">
                                                    <i class="fas fa-calendar-check"></i>
                                                    Start Date:
                                                </span>
                                                <span class="tooltip-value">
                                                    <fmt:formatDate value="${sessionScope.activeSubscription.startDate}" pattern="dd/MM/yyyy" />
                                                </span>
                                            </div>

                                            <!-- End Date -->
                                            <c:set var="now" value="<%= new java.util.Date() %>" />
                                            <c:set var="daysRemaining" value="${(sessionScope.activeSubscription.endDate.time - now.time) / (1000 * 60 * 60 * 24)}" />

                                            <div class="tooltip-info-row">
                                                <span class="tooltip-label">
                                                    <i class="fas fa-calendar-times"></i>
                                                    End Date:
                                                </span>
                                                <span class="tooltip-value ${daysRemaining <= 7 ? 'warning' : ''}">
                                                    <fmt:formatDate value="${sessionScope.activeSubscription.endDate}" pattern="dd/MM/yyyy" />
                                                    <c:if test="${daysRemaining > 0}">
                                                        <small style="display: block; font-size: 11px; color: ${daysRemaining <= 7 ? '#ef4444' : '#6b7280'};">
                                                            (<fmt:formatNumber value="${daysRemaining}" maxFractionDigits="0" /> days left)
                                                        </small>
                                                    </c:if>
                                                </span>
                                            </div>

                                            <!-- Monthly Fee -->
                                            <div class="tooltip-info-row" style="border-top: 2px solid #f3f4f6; padding-top: 12px; margin-top: 8px;">
                                                <span class="tooltip-label">
                                                    <i class="fas fa-money-bill-wave"></i>
                                                    Monthly Fee:
                                                </span>
                                                <span class="tooltip-value" style="font-size: 15px; color: #f59e0b;">
                                                    <fmt:formatNumber value="${sessionScope.activeSubscription.monthlyFee}" pattern="#,###" /> VND
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>
                                <div class="member-since">
                                    <i class="fas fa-calendar"></i>
                                    <span>Participate from: 
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user.createdAt}">
                                                <fmt:formatDate value="${sessionScope.user.createdAt}" pattern="dd/MM/yyyy" />
                                            </c:when>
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

                    <div class="id-section">
                        <div class="section-header">
                            <h3 class="section-title">CCCD Information</h3>
                        </div>
                        <c:choose>
                            <c:when test="${not empty sessionScope.user.cccd}">
                                <div class="cccd-info">
                                    <div class="info-block">
                                        <div class="info-text">
                                            <h4>CCCD Number: ${sessionScope.user.cccd}</h4>
                                            <c:if test="${sessionScope.user.status == 'Active'}">
                                                <p>Verified Account</p>
                                            </c:if>
                                            <c:if test="${sessionScope.user.status == 'Pending'}">
                                                <p>Your account is pending. Please upload your CCCD and wait for us to check your Citizen Identification Card.</p>
                                            </c:if>
                                            <c:if test="${sessionScope.user.status == 'Rejected'}">
                                                <p>Your CCCD is rejected. Please upload CCCD again. Check your mail to see detail.</p>
                                            </c:if>
                                        </div>
                                        <div class="image-gallery">
                                            <c:if test="${sessionScope.user.cccdFront != null}">
                                                <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front" 
                                                     alt="CCCD Front" 
                                                     style="width: 80px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;"
                                                     onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front', 'CCCD Front')"
                                                     title="Click to view full size">
                                            </c:if>
                                            <c:if test="${sessionScope.user.cccdBack != null}">
                                                <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back" 
                                                     alt="CCCD Back" 
                                                     style="width: 80px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;"
                                                     onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back', 'CCCD Back')"
                                                     title="Click to view full size">
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="no-vehicles" style="text-align: center; padding: 40px; color: #6b7280;">
                                    📄 No CCCD uploaded yet. <br>
                                    <small>Use the "Edit Profile" button to upload your CCCD for verification.</small>
                                </div>
                            </c:otherwise>
                        </c:choose>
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
                                        --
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
                            <div class="stat-label">Total Completed Sessions</div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalChargingSession}">
                                        ${sessionScope.totalChargingSession}
                                    </c:when>
                                    <c:otherwise>
                                        --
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
                                        --
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="stat-card">
                            <div class="stat-icon cost">
                                <svg width="24" height="24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                                <path d="M12 1v22M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6" />
                                </svg>
                            </div>
                            <div class="stat-label">Total Cost</div>
                            <div class="stat-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.totalCost}">
                                        <fmt:formatNumber value="${sessionScope.totalCost}" pattern="#,### VND"/>
                                    </c:when>
                                    <c:otherwise>
                                        --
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
                                                        <input type="text" name="brandName" value="${vehicle.brandName}" readonly style="background-color: #f9fafb; cursor: not-allowed;">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Model:</label>
                                                        <input type="text" name="modelName" value="${vehicle.modelName}" readonly style="background-color: #f9fafb; cursor: not-allowed;">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Battery Capacity (kWh):</label>
                                                        <input type="number" step="0.01" name="batteryCapacityKWH" value="${vehicle.batteryCapacityKWH}" readonly style="background-color: #f9fafb; cursor: not-allowed;">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Max AC Charging Power (kW):</label>
                                                        <input type="number" step="0.01" name="maxChargingPowerKW_AC" value="${vehicle.maxChargingPowerKW_AC}" readonly style="background-color: #f9fafb; cursor: not-allowed;">
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Max DC Charging Power (kW):</label>
                                                        <input type="number" step="0.01" name="maxChargingPowerKW_DC" value="${vehicle.maxChargingPowerKW_DC}" readonly style="background-color: #f9fafb; cursor: not-allowed;">
                                                    </div>
                                                </div>
                                                <div class="form-group">
                                                    <label>Supported Connectors:</label>
                                                    <input type="hidden" name="supportedConnectors" id="edit_supportedConnectors_${vehicle.vehicleId}" value="${vehicle.supportedConnectors}" />
                                                    <select id="edit_connectors_select_${vehicle.vehicleId}" class="connectors-select-edit" multiple="multiple" style="width:100%; background-color: #f9fafb;" disabled aria-label="Supported connectors (read-only)" data-vehicle-id="${vehicle.vehicleId}"></select>
                                                    <small style="color:#6b7280; display:block; margin-top:6px;">These fields are read-only. Only License Plate can be edited.</small>
                                                </div>
                                                <div class="form-actions">
                                                    <button type="submit" class="btn-primary">Update License Plate</button>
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
                </div>
            </div>
        </div>

        <!-- Edit Profile Modal -->
        <div id="editProfileModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('editProfileModal')">&times;</span>
                <h3>Edit Personal Information</h3>
                <form action="${pageContext.request.contextPath}/UpdateController" method="post" 
                      class="modal-form" enctype="multipart/form-data" onsubmit="return validateProfileForm()">

                    <div class="edit-profile-grid">
                        <!-- Left Column: Basic Information -->
                        <div class="form-section">
                            <h4>Basic Information</h4>
                            <div>
                                <label>Full Name:</label>
                                <input type="text" name="fullName" id="editFullName" value="${sessionScope.user.fullName}" required>
                                <div id="fullNameError" class="error-text"></div>
                            </div>
                            <div>
                                <label>Phone Number:</label>
                                <input type="tel" name="phoneNumber" id="editPhoneNumber" value="${sessionScope.user.phoneNumber}">
                                <div id="phoneError" class="error-text"></div>
                            </div>
                            <div>
                                <label>Email:</label>
                                <input type="email" 
                                       name="email" 
                                       id="editEmail" 
                                       value="${sessionScope.user.email}" 
                                       readonly 
                                       style="background-color: #f3f4f6; cursor: not-allowed;"
                                       title="Email cannot be changed">
                                <small style="color: #6b7280;">Email cannot be changed</small>
                                <div id="emailError" class="error-text"></div>
                            </div>
                        </div>

                        <!-- Right Column: CCCD Information -->
                        <div class="form-section">
                            <h4>
                                CCCD Information
                                <span style="font-size: 12px; color: #6b7280; font-weight: normal;">(Required for verification)</span>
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
                                                <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front" alt="Current CCCD Front" style="width: 100px; height: 65px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;" onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=front', 'Current CCCD Front')">
                                                <p style="margin: 4px 0 0 0; font-size: 11px; color: #6b7280;">Front</p>
                                            </div>
                                        </c:if>
                                        <c:if test="${sessionScope.user.cccdBack != null}">
                                            <div style="text-align: center;">
                                                <img src="${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back" alt="Current CCCD Back" style="width: 100px; height: 65px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;" onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCDController?userId=${sessionScope.user.userId}&type=back', 'Current CCCD Back')">
                                                <p style="margin: 4px 0 0 0; font-size: 11px; color: #6b7280;">Back</p>
                                            </div>
                                        </c:if>
                                    </div>
                                </div>
                            </c:if>
                            <div>
                                <label>CCCD Front Image:</label>
                                <input type="file" name="cccdFrontImage" id="editCccdFrontImage" accept="image/jpeg,image/jpg,image/png">
                                <small style="color: #6b7280;">Max 10MB. Leave empty to keep current.</small>
                            </div>
                            <div>
                                <label>CCCD Back Image:</label>
                                <input type="file" name="cccdBackImage" id="editCccdBackImage" accept="image/jpeg,image/jpg,image/png">
                                <small style="color: #6b7280;">Max 10MB. Leave empty to keep current.</small>
                            </div>
                            <div id="cccdEditPreview">
                                <p style="margin: 0 0 8px 0; font-weight: 500; color: #374151;">New Images Preview:</p>
                                <div style="display: flex; gap: 12px;">
                                    <div id="frontPreviewContainer">
                                        <img id="editFrontPreview" style="width: 100px; height: 65px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb;">
                                        <p style="margin: 4px 0 0 0; font-size: 11px; color: #6b7280;">New Front</p>
                                    </div>
                                    <div id="backPreviewContainer">
                                        <img id="editBackPreview" style="width: 100px; height: 65px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb;">
                                        <p style="margin: 4px 0 0 0; font-size: 11px; color: #6b7280;">New Back</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Full-width Submit Button -->
                        <button type="submit" class="modal-submit-btn full-width-button">
                            Save Changes
                        </button>
                    </div>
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

                    <!-- License Plate -->
                    <div>
                        <label>License Plate:</label>
                        <input type="text" name="licensePlate" required
                               pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                               title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
                    </div>

                    <!-- Brand Dropdown -->
                    <div>
                        <label for="brandSelect">Brand:</label>
                        <select name="brandName" id="brandSelect" required>
                            <option value="">-- Select Brand --</option>
                            <c:forEach var="brand" items="${brandList}">
                                <option value="${brand}">${brand}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Model Dropdown -->
                    <div>
                        <label for="modelSelect">Model:</label>
                        <select name="modelName" id="modelSelect" required>
                            <option value="">-- Select Model --</option>
                            <c:forEach var="models" items="${brandModelMap}">
                                <c:forEach var="model" items="${models.value}">
                                    <option value="${model}">${model}</option>
                                </c:forEach>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Battery Capacity -->
                    <div>
                        <label for="batteryCapacity">Battery Capacity (kWh):</label>
                        <input type="number" step="0.01" name="batteryCapacity" id="batteryCapacity" readonly>
                    </div>

                    <!-- Max AC Power -->
                    <div>
                        <label for="maxACPower">Max AC Power (kW):</label>
                        <input type="number" step="0.01" name="maxACPower" id="maxACPower" readonly>
                    </div>

                    <!-- Max DC Power -->
                    <div>
                        <label for="maxDCPower">Max DC Power (kW):</label>
                        <input type="number" step="0.01" name="maxDCPower" id="maxDCPower" readonly>
                    </div>

                    <!-- Supported Connectors -->
                    <div>
                        <label for="supportedConnectors">Supported Connectors:</label>
                        <input type="text" name="supportedConnectors" id="supportedConnectors" readonly>
                    </div>

                    <!-- Vehicle Status (Full width) -->
                    <div class="full-width">
                        <label for="isDefaultCheckbox">Set as Default Vehicle:</label>
                        <input type="checkbox" id="isDefaultCheckbox" name="isDefault" value="1">
                    </div>
                    <small style="color:#6b7280; display:block; margin-top:6px;">
                        Only one vehicle can be default. Checking this will set this vehicle as default.
                    </small>
                    <button type="submit" class="modal-submit-btn full-width-button">Add Vehicle</button>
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
            // ===== TOAST NOTIFICATION FUNCTIONS =====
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
                }, 5000);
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

//            function showStatusError(status) {
//                let message = '';
//                if (status === 'Pending') {
//                    document.getElementById('pendingStatusModal').style.display = 'flex';
//                } else if (status === 'Rejected') {
//                    message = 'Your account has been rejected. Please contact support for further assistance.';
//                } else {
//                    message = 'Your account status does not allow you to use this feature.';
//                }
//
//                // Hiển thị thông báo lỗi trong toast
////                showToast('Access Denied', message, 'error');
//            }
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
                const phone = document.getElementById('editPhoneNumber').value.trim();

                let isValid = true;

                if (!fullName) {
                    showError('fullNameError', 'Please enter your full name.');
                    isValid = false;
                } else if (fullName.length < 2) {
                    showError('fullNameError', 'Full name must have at least 2 characters.');
                    isValid = false;
                }

                // Phone validation - only validate if user entered something
                if (phone) {
                    const phoneRegex = /^0\d{9}$/;
                    if (!phoneRegex.test(phone)) {
                        showError('phoneError', 'Phone number must have 10 digits and start with 0.');
                        isValid = false;
                    }
                }

                return isValid;
            }

            // ===== VEHICLE FUNCTIONS =====
            function showEditForm(vehicleId) {
                const editForm = document.getElementById('editForm_' + vehicleId);
                editForm.style.display = 'block';

                // Refresh Select2 when form is shown
                const $editSelect = $('#edit_connectors_select_' + vehicleId);
                if ($editSelect.length && $editSelect.hasClass('select2-hidden-accessible')) {
                    $editSelect.select2('destroy');

                    // Re-initialize with current values
                    const commonConnectors = ['Type 2', 'CCS2', 'CHAdeMO', 'GB/T', 'Type1'];
                    const hiddenInput = document.getElementById('edit_supportedConnectors_' + vehicleId);

                    // Clear and re-add options
                    $editSelect.empty();
                    commonConnectors.forEach(function (c) {
                        $editSelect.append(new Option(c, c, false, false));
                    });

                    // Get current values
                    let currentValues = [];
                    if (hiddenInput && hiddenInput.value) {
                        let rawValue = hiddenInput.value.trim();
                        if (rawValue.startsWith('[') && rawValue.endsWith(']')) {
                            rawValue = rawValue.substring(1, rawValue.length - 1);
                        }
                        currentValues = rawValue.split(',').map(v => v.trim()).filter(v => v);

                        // Add current values as options
                        currentValues.forEach(function (val) {
                            if (!$editSelect.find('option[value="' + val + '"]').length) {
                                $editSelect.append(new Option(val, val, false, false));
                            }
                        });
                    }

                    // Re-initialize Select2
                    $editSelect.select2({
                        tags: true,
                        tokenSeparators: [',', ';'],
                        placeholder: 'Type or choose connectors'
                    });

                    // Set values
                    $editSelect.val(currentValues).trigger('change');
                }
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
                form.action = '${pageContext.request.contextPath}/VehicleController';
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
                document.getElementById('fullImage').src = imageSrc;
                document.getElementById('imageTitle').textContent = title;
                openModal('imageViewModal');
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

            // ===== DOM READY =====
            document.addEventListener('DOMContentLoaded', function () {
                // Check for success/error messages from server
            <c:if test="${not empty SUCCESS}">
                showToast('Success', '${SUCCESS}', 'success');
            </c:if>
            <c:if test="${not empty error}">
                showToast('Error', '${error}', 'error');
            </c:if>

                // Check URL parameters for success/error from redirects
                const urlParams = new URLSearchParams(window.location.search);
                const success = urlParams.get('success');
                const error = urlParams.get('error');

                if (success) {
                    let message = 'Operation completed successfully!';
                    if (success === 'avatar_updated')
                        message = 'Avatar updated successfully!';
                    else if (success === 'profile_updated')
                        message = `Profile updated successfully!<br>(If you upload the same information, no changes will be made.)`;
                    else if (success === 'vehicle_added')
                        message = 'Vehicle added successfully!';
                    else if (success === 'vehicle_updated')
                        message = 'Vehicle updated successfully!';
                    else if (success === 'vehicle_deleted')
                        message = 'Vehicle deleted successfully!';
                    showToast('Success', message, 'success');

                    // Clean URL
                    window.history.replaceState({}, document.title, window.location.pathname);
                }

                if (error) {
                    let message = 'An error occurred. Please try again.';
                    if (error === 'no_file')
                        message = 'No file selected.';
                    else if (error === 'invalid_file')
                        message = 'Invalid file type.';
                    else if (error === 'db_error')
                        message = 'Database error occurred.';
                    else if (error === 'system_error')
                        message = 'System error occurred.';
                    showToast('Error', message, 'error');

                    // Clean URL
                    window.history.replaceState({}, document.title, window.location.pathname);
                }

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

                        // Clear error when user starts typing
                        const phoneError = document.getElementById('phoneError');
                        if (phoneError) {
                            phoneError.style.display = 'none';
                        }
                    });
                }

                // SELECT2 initialization for connectors
                const commonConnectors = ['Type 2', 'CCS2', 'CHAdeMO', 'GB/T', 'Type11'];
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

                    // Pre-select CCS2 and CHAdeMO by default
                    $addSelect.val(['CCS2', 'CHAdeMO']).trigger('change');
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

                // SELECT2 initialization for Edit Vehicle forms
                $('.connectors-select-edit').each(function () {
                    const $editSelect = $(this);
                    const vehicleId = $editSelect.data('vehicle-id');
                    const hiddenInput = document.getElementById('edit_supportedConnectors_' + vehicleId);

                    // Add default options
                    commonConnectors.forEach(function (c) {
                        if (!$editSelect.find('option[value="' + c + '"]').length) {
                            $editSelect.append(new Option(c, c, false, false));
                        }
                    });

                    // Get current values from hidden input
                    let currentValues = [];
                    if (hiddenInput && hiddenInput.value) {
                        // Parse current connectors (handle both comma-separated and bracket format)
                        let rawValue = hiddenInput.value.trim();
                        if (rawValue.startsWith('[') && rawValue.endsWith(']')) {
                            rawValue = rawValue.substring(1, rawValue.length - 1);
                        }
                        currentValues = rawValue.split(',').map(v => v.trim()).filter(v => v);

                        // Add current values as options if not exist
                        currentValues.forEach(function (val) {
                            if (!$editSelect.find('option[value="' + val + '"]').length) {
                                $editSelect.append(new Option(val, val, false, false));
                            }
                        });
                    }

                    // Initialize Select2
                    $editSelect.select2({
                        tags: true,
                        tokenSeparators: [',', ';'],
                        placeholder: 'Type or choose connectors'
                    });

                    // Set current values
                    $editSelect.val(currentValues).trigger('change');

                    // Handle form submission for this edit form
                    const editForm = document.getElementById('editForm_' + vehicleId);
                    if (editForm) {
                        const form = editForm.querySelector('form');
                        if (form) {
                            form.addEventListener('submit', function (e) {
                                const vals = $editSelect.val() || [];
                                if (hiddenInput) {
                                    hiddenInput.value = vals.join(', ');
                                }
                            });
                        }
                    }
                });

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


            // ===== XU LY SELECT BRAND MODEL TEMPALTE =====
            document.addEventListener('DOMContentLoaded', function () {
                const brandSelect = document.getElementById('brandSelect');
                const modelSelect = document.getElementById('modelSelect');

                const batteryCapacityInput = document.getElementById('batteryCapacity');
                const maxACPowerInput = document.getElementById('maxACPower');
                const maxDCPowerInput = document.getElementById('maxDCPower');
                const supportedConnectorsInput = document.getElementById('supportedConnectors');

                // Lấy dữ liệu brand-model từ JSP
                const brandModelMap = JSON.parse('${brandModelJson}');

                // Hàm reset các trường auto-fill
                function resetVehicleFields() {
                    batteryCapacityInput.value = '';
                    maxACPowerInput.value = '';
                    maxDCPowerInput.value = '';
                    supportedConnectorsInput.value = '';
                }

                // Xử lý khi thay đổi Brand
                brandSelect.addEventListener('change', function () {
                    const selectedBrand = this.value;

                    // Xóa các option cũ trong Model
                    modelSelect.innerHTML = '<option value="">-- Select Model --</option>';

                    if (selectedBrand && brandModelMap[selectedBrand]) {
                        // Thêm các model tương ứng với brand đã chọn
                        brandModelMap[selectedBrand].forEach(model => {
                            const option = document.createElement('option');
                            option.value = model;
                            option.textContent = model;
                            modelSelect.appendChild(option);
                        });
                    } else {
                        // Nếu chưa chọn brand, hiển thị tất cả model
                        Object.keys(brandModelMap).forEach(brand => {
                            brandModelMap[brand].forEach(model => {
                                const option = document.createElement('option');
                                option.value = model;
                                option.textContent = model;
                                modelSelect.appendChild(option);
                            });
                        });
                    }
                    // Reset các trường auto-fill
                    resetVehicleFields();
                });

                // Xử lý khi thay đổi Model
                modelSelect.addEventListener('change', function () {
                    const selectedModel = this.value;
                    const selectedBrand = brandSelect.value;

                    if (!selectedModel) {
                        resetVehicleFields();
                        return;
                    }

                    let correspondingBrand = null;
                    // Tìm brand tương ứng với model đã chọn
                    Object.keys(brandModelMap).forEach(brand => {
                        if (brandModelMap[brand].includes(selectedModel)) {
                            correspondingBrand = brand;
                        }
                    });

                    if (selectedModel) {


                        // Nếu tìm thấy brand, tự động chọn brand
                        if (correspondingBrand) {
                            brandSelect.value = correspondingBrand;

                            // Gọi sự kiện "change" để cập nhật lại danh sách model
                            brandSelect.dispatchEvent(new Event('change'));

                            // Đặt lại giá trị của dropdown Model
                            modelSelect.value = selectedModel;
                        }
                    }

                    fetch("ViewProfileController?action=getVehicleTemplate"
                            + "&brandName=" + encodeURIComponent(correspondingBrand)
                            + "&modelName=" + encodeURIComponent(selectedModel))
                            .then(response => {
                                if (!response.ok)
                                    throw new Error("Không tìm thấy template");
                                return response.json();
                            })
                            .then(data => {
                                // Tự động điền dữ liệu vào input
                                batteryCapacityInput.value = data.batteryCapacityKWH || '';
                                maxACPowerInput.value = data.maxChargingPowerKW_AC || '';
                                maxDCPowerInput.value = data.maxChargingPowerKW_DC || '';
                                supportedConnectorsInput.value = data.supportedConnectors || '';
                            })
                            .catch(err => {
                                console.error("Lỗi khi lấy VehicleTemplate:", err);
                                resetVehicleFields();
                            });
                });

                // Nếu cần, có thể tự động load tất cả model khi trang được tải
                brandSelect.dispatchEvent(new Event('change'));
            });
        </script>
        <script>
            // Real-time subscription info update
            function updateSubscriptionTooltip() {
                fetch('${pageContext.request.contextPath}/getSubscriptionInfo')
                        .then(res => {
                            if (!res.ok)
                                throw new Error('Network response was not ok');
                            return res.json();
                        })
                        .then(data => {
                            console.log('Subscription data received:', data);

                            if (data.hasSubscription) {
                                // Update Used / Total kWh
                                const usedKwhElement = document.getElementById('tooltip-used-kwh');
                                if (usedKwhElement) {
                                    usedKwhElement.textContent = data.usedFreeKWH.toFixed(2) + ' / ' + data.monthlyFreeKWH.toFixed(0) + ' kWh';

                                    // Update color based on remaining
                                    if (data.freeKWhRemaining <= 0) {
                                        usedKwhElement.classList.add('warning');
                                        usedKwhElement.classList.remove('highlight');
                                    } else {
                                        usedKwhElement.classList.add('highlight');
                                        usedKwhElement.classList.remove('warning');
                                    }
                                }

                                // Update Remaining kWh
                                const remainingKwhElement = document.getElementById('tooltip-remaining-kwh');
                                if (remainingKwhElement) {
                                    remainingKwhElement.textContent = data.freeKWhRemaining.toFixed(2) + ' kWh';

                                    // Update color based on remaining
                                    if (data.freeKWhRemaining <= 0) {
                                        remainingKwhElement.classList.add('warning');
                                        remainingKwhElement.classList.remove('highlight');
                                    } else {
                                        remainingKwhElement.classList.add('highlight');
                                        remainingKwhElement.classList.remove('warning');
                                    }
                                }

                                // Update Usage Percentage
                                const percentageElement = document.getElementById('tooltip-percentage');
                                if (percentageElement) {
                                    percentageElement.textContent = data.usagePercentage.toFixed(1) + '% used';
                                }

                                // Update Progress Bar
                                const progressFillElement = document.getElementById('tooltip-progress-fill');
                                if (progressFillElement) {
                                    progressFillElement.style.width = data.usagePercentage + '%';

                                    // Update progress bar color
                                    progressFillElement.classList.remove('warning', 'danger');
                                    if (data.usagePercentage >= 90) {
                                        progressFillElement.classList.add('danger');
                                    } else if (data.usagePercentage >= 70) {
                                        progressFillElement.classList.add('warning');
                                    }
                                }
                            }
                        })
                        .catch(err => {
                            console.error('Error fetching subscription info:', err);
                        });
            }

            // Initialize real-time updates when page loads
            document.addEventListener('DOMContentLoaded', function () {
                // Check if subscription exists before starting updates
                const subscriptionTooltip = document.querySelector('.subscription-tooltip-wrapper');
                if (subscriptionTooltip) {
                    // Update immediately on load
                    updateSubscriptionTooltip();

                    // Update every 5 seconds
                    setInterval(updateSubscriptionTooltip, 1000);
                }
            });
        </script>
    </body>
</html>