<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@page import="java.util.List"%>
<%@page import="dto.ChargingSessionDTO, dto.User"%>
<%@page import="dao.ChargingSessionDAO"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard - EV Station</title>
        <!-- Boxicons CSS -->
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            html {
                margin: 0;
                padding: 0;
            }

            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9f9f9;
                color: #111827;
                line-height: 1.6;
                margin: 0;
            }

            .app-container {
                display: flex;
                min-height: 10vh; /* Giảm chiều cao tối thiểu cho app-container */
                margin: 0;
                padding: 0;
            }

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

            /*wallet*/
            .wallet-balance {
                display: flex;
                align-items: center;
                gap: 8px; /* thay margin-right cho icon */
                padding: 6px 12px;
                background-color: #fff; /* nền trắng */
                color: #111; /* chữ đen đậm */
                font-weight: 600;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                border-radius: 12px;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
                transition: all 0.3s ease;
                cursor: default;
            }

            .wallet-balance i {
                font-size: 20px;
                color: #28a745; /* xanh lá nổi bật */
                transition: transform 0.3s ease;
            }

            .wallet-balance:hover {
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            }

            .wallet-balance:hover i {
                transform: scale(1.2);
            }

            .wallet-balance span {
                font-size: 16px;
                color: #111; /* chữ đen */
            }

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

            /* ===== MAIN CONTENT ===== */
            .main-content {
                flex: 1;
                margin-left: 256px;
                margin-top: 80px; /* Điều chỉnh margin-top do bỏ header page-header */
                padding: 32px;
                background: #f9f9f9;
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
                animation: fadeInUp 0.8s ease-out;
            }

            /* ===== DASHBOARD CARDS ===== */
            .dashboard-content {
                display: grid;
                grid-template-columns: repeat(3, 1fr); /* 3 cột cho các card đầu tiên */
                gap: 12px;
                margin-bottom: 32px;
            }

            .card {
                background: white;
                padding: 32px;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                text-align: center;
                min-height: 280px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                transition: all 0.3s ease;
                border: 1px solid #e5e7eb;
            }

            .card:hover {
                transform: translateY(-4px);
                box-shadow: 0 12px 24px rgba(0,0,0,0.15);
            }

            .card-icon {
                width: 80px;
                height: 80px;
                margin: 0 auto 24px;
                background: linear-gradient(135deg, #10b981, #34d399);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
                transition: all 0.3s ease;
            }

            .card-icon i {
                color: white;
                font-size: 40px;
            }

            .card:hover .card-icon {
                transform: scale(1.1);
            }

            .card-title {
                font-size: 14px;
                color: #6b7280;
                margin-bottom: 12px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                font-weight: 500;
            }

            .card-value {
                font-size: 48px;
                font-weight: 700;
                color: #111827;
                margin-bottom: 12px;
                line-height: 1;
            }

            .card-value.disconnected {
                color: #9ca3af;
            }

            .card-subtitle {
                font-size: 14px;
                color: #10b981;
                margin-top: 12px;
                font-weight: 500;
            }

            /* ===== BATTERY CARD ===== */
            .battery-card {
                position: relative;
            }

            .battery-icon {
                width: 100px;
                height: 50px;
                border: 3px solid #10b981;
                border-radius: 8px;
                margin: 0 auto 24px;
                position: relative;
                background: white;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
                transition: all 0.3s ease;
            }

            .battery-icon.disconnected {
                border-color: #d1d5db;
            }

            .battery-fill {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                border-radius: 5px;
                transition: width 0.5s ease;
                position: relative;
                overflow: hidden;
            }

            .battery-fill::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.6), transparent);
                animation: batteryShine 2s infinite;
            }

            .battery-fill.disconnected {
                background: #e5e7eb;
                width: 0% !important;
            }

            .battery-tip {
                position: absolute;
                right: -8px;
                top: 50%;
                transform: translateY(-50%);
                width: 4px;
                height: 20px;
                background: #10b981;
                border-radius: 0 2px 2px 0;
            }

            .battery-tip.disconnected {
                background: #d1d5db;
            }

            /* ===== CONTROLS ===== */
            .controls {
                display: flex;
                gap: 16px;
                justify-content: center;
                margin-top: 24px;
                width: 100%;
            }

            .btn {
                padding: 14px 32px;
                border: none;
                background: linear-gradient(135deg, #10b981, #34d399);
                color: white;
                border-radius: 12px;
                cursor: pointer;
                font-size: 15px;
                font-weight: 600;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-block;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            .btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(16, 185, 129, 0.4);
            }

            .time-info {
                font-size: 12px;
                color: #6b7280;
                margin-top: 16px;
                font-style: italic;
            }

            /* ===== CHARGING SESSIONS ===== */
            .charging-sessions {
                margin-top: 32px;
                display: flex;
                flex-direction: column;
                height: 100%;
                /*overflow-y: auto;*/
                overflow: hidden;
            }

            /* Scroll chỉ bên trong nội dung session */
            .charging-sessions-content {
                background-color: white;
                border-radius: 16px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
                border: 1px solid #e5e7eb;
                flex: 1;
                overflow-y: auto;
                padding: 20px;
                scrollbar-width: thin;
                scrollbar-color: #10b981 #f3f4f6;
            }

            /* Tùy chọn: làm đẹp thanh cuộn cho Chrome */
            .charging-sessions-content::-webkit-scrollbar {
                width: 6px;
            }

            .charging-sessions-content::-webkit-scrollbar-thumb {
                background-color: #10b981;
                border-radius: 4px;
            }

            .charging-sessions-content::-webkit-scrollbar-track {
                background-color: #f3f4f6;
                border-radius: 4px;
            }

            .charging-sessions-header {
                background: transparent;
                border-radius: 0;
                padding: 0 0 16px 0;
                margin-bottom: 20px;
                box-shadow: none;
                border-bottom: 2px solid #f3f4f6;
                flex-shrink: 0;
            }

            .charging-sessions-header h2 {
                margin: 0;
                font-size: 20px;
                font-weight: 600;
                color: #111827;
            }

            .session-item {
                background: linear-gradient(135deg, #f9fafb 0%, #ffffff 100%);
                border-radius: 12px;
                margin-bottom: 16px;
                padding: 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                border-left: 4px solid #10b981;
                transition: all 0.3s ease;

            }

            .session-item:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 16px rgba(16, 185, 129, 0.15);
                background: linear-gradient(135deg, #ecfdf5 0%, #ffffff 100%);
            }

            .session-item:last-child {
                margin-bottom: 0;
            }

            .session-info {
                display: flex;
                flex-direction: column;
                align-items: flex-start;
                gap: 4px;
            }

            .station-name {
                font-size: 16px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 0px;
            }

            .session-status {
                font-size: 11px;
                color: #6b7280;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                font-weight: 500;
            }

            .progress-container {
                flex: 1;
                margin: 0 24px;
                height: 24px;
                background: #f3f4f6;
                border-radius: 12px;
                overflow: hidden;
                position: relative;
                box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.06);
            }

            .progress-bar {
                height: 100%;
                background: linear-gradient(90deg, #10b981, #34d399, #6ee7b7);
                border-radius: 12px;
                transition: width 0.8s ease;
                position: relative;
                overflow: hidden;
                box-shadow: 0 2px 4px rgba(16, 185, 129, 0.3);
            }

            .progress-bar::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.6), transparent);
                animation: progressFlow 2s infinite;
            }

            .session-percentage {
                font-size: 24px;
                font-weight: 700;
                color: #111827;
                min-width: 90px;
                text-align: right;
            }

            /* ===== EMPTY STATE ===== */
            .empty-state {
                background: linear-gradient(135deg, #f9fafb 0%, #ffffff 100%);
                border-radius: 12px;
                padding: 48px 32px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
                text-align: center;
                border: 2px dashed #e5e7eb;
            }

            .empty-state p {
                margin: 0 0 8px 0;
                font-size: 16px;
                color: #111827;
                font-weight: 600;
            }

            .empty-state small {
                font-size: 13px;
                color: #6b7280;
            }

            /* ===== COMBINED MODAL (QR + VEHICLE SELECTION) ===== */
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

            .modal-content {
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

            .modal-header {
                padding: 24px 32px;
                border-bottom: 1px solid #e5e7eb;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .modal-header h3 {
                font-size: 24px;
                font-weight: 600;
                color: #111827;
                margin: 0;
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
            }

            .close-btn:hover {
                color: #111827;
            }

            .modal-body {
                display: flex;
                flex: 1;
                overflow: hidden;
            }

            .qr-section {
                flex: 0.65;
                padding: 32px;
                border-right: 1px solid #e5e7eb;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
            }

            .qr-section h4 {
                font-size: 18px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 16px;
            }

            /*khung camera*/
            #reader {
                width: 100% !important;
                max-width: 600px !important;
                height: 500px !important;
                margin: 0 auto;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }
            #reader video {
                transform: scaleX(-1); /* lật ngang */
            }
            .vehicle-section {
                flex: 0.35;
                padding: 32px;
                display: flex;
                flex-direction: column;
                overflow: hidden;
                min-height: 0;
            }

            .vehicle-section h4 {
                font-size: 18px;
                font-weight: 600;
                color: #111827;
                margin-bottom: 16px;
            }

            #vehicleList {
                flex: 1;
                overflow-y: auto;
                padding-right: 8px;
                margin-bottom: 16px;
                max-height: calc(90vh - 300px)
            }

            #vehicleList::-webkit-scrollbar {
                width: 6px;
            }

            #vehicleList::-webkit-scrollbar-thumb {
                background-color: #ccc;
                border-radius: 3px;
            }

            .vehicle-card {
                display: flex;
                gap: 8px;
                align-items: center;
                border: 2px solid #e5e7eb;
                border-radius: 10px;
                padding: 8px;
                margin-bottom: 10px;
                background: #fff;
                cursor: pointer;
                transition: all 0.2s ease;
            }

            .vehicle-card:hover {
                border-color: #10b981;
                background: #f0fdf4;
            }

            .vehicle-card.selected {
                border-color: #10b981;
                background: #f0fdf4;
            }

            /*            .vehicle-card input[type="radio"] {
                            margin-right: 12px;
                            accent-color: #10b981;
                            transform: scale(1.2);
                            cursor: pointer;
                        }*/

            /*            .vehicle-card input[type="radio"] {
                             ẨN RADIO BUTTON
                            position: absolute;
                            opacity: 0;
                            cursor: pointer;
                            height: 0;
                            width: 0;
                        }*/

            .vehicle-card input[type="radio"] {
                display: none;
            }

            .vehicle-details-flex {
                display: flex;
                align-items: center;
                gap: 12px;
                flex: 1;
            }

            .vehicle-icon {
                width: 48px;
                height: 48px;
                background: linear-gradient(135deg, #10b981, #059669);
                border-radius: 12px;
                display: flex;
                align-items: center;
                justify-content: center;
                flex-shrink: 0;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
            }

            .vehicle-icon i {
                font-size: 24px;
                color: white;
            }

            .vehicle-info h4 {
                margin: 0 0 4px 0;
                font-size: 15px;
                display: flex;
                flex-wrap: wrap;
                align-items: baseline;
                gap: 6px;
            }
            .vehicle-info h4 strong {
                font-weight: 600;
                color: #111827;
            }

            .vehicle-info .modal-vehicle-plate {
                font-weight: 400;
                color: #6b7280;
            }
            .vehicle-info .vehicle-model {
                font-size: 12px;
                color: #6b7280;
                line-height: 1.6;
            }

            .modal-footer {
                padding: 20px 32px;
                border-top: 1px solid #e5e7eb;
                display: flex;
                justify-content: flex-end;
                gap: 12px;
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
            }

            .summary-btn.primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
            }

            .summary-btn.secondary {
                background: #f3f4f6;
                color: #374151;
                border: 1px solid #d1d5db;
            }

            .summary-btn.secondary:hover {
                background: #e5e7eb;
            }

            .no-vehicles {
                text-align: center;
                padding: 40px;
                color: #6b7280;
            }

            /* Loading state */
            .qr-loading {
                text-align: center;
                color: #6b7280;
                padding: 20px;
            }
            /* ===== SESSION SUMMARY MODAL ===== */
            .session-summary-modal {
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

            .session-summary-content {
                background: white;
                padding: 32px;
                border-radius: 20px;
                text-align: left;
                box-shadow: 0 20px 60px rgba(0,0,0,0.3);
                animation: fadeInScale 0.3s ease;
                width: 90%;
                max-width: 500px;
                position: relative;
            }

            .session-summary-header {
                text-align: center;
                margin-bottom: 24px;
                padding-bottom: 16px;
                border-bottom: 2px solid #f3f4f6;
            }

            .session-summary-header h3 {
                font-size: 24px;
                font-weight: 700;
                color: #111827;
                margin-bottom: 8px;
            }

            .session-summary-header .status {
                display: inline-block;
                background: linear-gradient(135deg, #10b981, #34d399);
                color: white;
                padding: 6px 16px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .summary-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 12px 0;
                border-bottom: 1px solid #f3f4f6;
            }

            .summary-row:last-child {
                border-bottom: none;
                font-weight: 700;
                font-size: 18px;
                color: #10b981;
                padding-top: 16px;
                margin-top: 8px;
                border-top: 2px solid #f3f4f6;
            }

            .summary-label {
                font-size: 14px;
                color: #6b7280;
                font-weight: 500;
            }

            .summary-value {
                font-size: 14px;
                color: #111827;
                font-weight: 600;
            }

            .summary-close-btn {
                position: absolute;
                top: 16px;
                right: 20px;
                background: none;
                border: none;
                font-size: 24px;
                color: #9ca3af;
                cursor: pointer;
                transition: color 0.2s;
            }

            .summary-close-btn:hover {
                color: #374151;
            }

            .summary-actions {
                margin-top: 24px;
                display: flex;
                gap: 12px;
                justify-content: center;
            }

            .summary-btn {
                padding: 12px 24px;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                text-decoration: none;
                display: inline-block;
            }

            .summary-btn.primary {
                background: linear-gradient(135deg, #10b981, #34d399);
                color: white;
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }

            .summary-btn.secondary {
                background: #f3f4f6;
                color: #374151;
                border: 1px solid #d1d5db;
            }

            .summary-btn:hover {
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

            /* Card vehicles*/
            .vehicles-card {
                padding: 0;
                overflow: hidden;
                align-items: flex-start;
                justify-content: flex-start;
                text-align: center;
                position: relative;
                margin: 0 auto;
                height: 100%;
                display: flex;
                flex-direction: column;
            }

            .vehicle-image {
                width: 100%;
                height: 180px; /* Tăng chiều cao để chứa cả text */
                position: relative; /* Quan trọng để đè text */
                display: flex;
                align-items: center;
                justify-content: center;
                overflow: hidden;
                flex-shrink: 0;
                /*background: linear-gradient(to bottom, #f9fafb 0%, #f3f4f6 100%);  Nền gradient nhẹ */
            }

            .vehicle-image img {
                width: 100%;
                height: 100%;
                object-fit: contain;
                object-position: center;
            }

            /* Overlay text đè lên ảnh */
            .vehicle-header-info {
                position: absolute; /* Đè lên ảnh */
                top: 20px; /* Khoảng cách từ trên xuống */
                left: 0;
                right: 0;
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 0 24px;
                z-index: 2; /* Đảm bảo text nằm trên ảnh */
            }

            .vehicle-name-card {
                font-size: 16px;
                font-weight: 600;
                color: #111827;
                text-align: left;
                text-shadow: 0 1px 3px rgba(255, 255, 255, 0.8); /* Đổ bóng nhẹ để dễ đọc */
                /*background: rgba(255, 255, 255, 0.7);  Nền mờ để text dễ đọc hơn */
                padding: 6px 12px;
                border-radius: 6px;
                /*backdrop-filter: blur(4px);  Hiệu ứng làm mờ nền */
            }

            .vehicle-id-card {
                font-size: 16px;
                color: #6b7280;
                font-weight: 500;
                text-align: right;
                /*background: rgba(255, 255, 255, 0.7);*/
                padding: 6px 12px;
                border-radius: 6px;
                /*backdrop-filter: blur(4px);*/
                /*text-shadow: 0 1px 3px rgba(255, 255, 255, 0.8);*/
                margin-right: -15px;
            }

            .vehicle-info-content {
                padding: 16px 24px 24px 24px;
                text-align: left;
                width: 100%;
                display: flex;
                flex-direction: column;
                gap: 12px;
                overflow-y: auto;
            }

            .vehicle-detail-row {
                display: flex;
                align-items: center;
                gap: 10px;
                font-size: 13px;
                color: #374151;
            }

            .vehicle-detail-row i {
                font-size: 16px;
                color: #10b981;
            }

            .vehicle-detail-row span strong {
                font-weight: 600;
                color: #111827;
            }

            /* Loại bỏ các style không cần thiết từ .vehicle-info cũ */
            .vehicles-card .vehicle-name,
            .vehicles-card .vehicle-plate,
            .vehicles-card .vehicle-details p {
                margin: 0;
                padding: 0;
            }

            /* No default vehicle found styling */
            .card-title-not-found-vehicle {
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                /*padding: 60px 32px;*/
                text-align: center;
                color: #6b7280;
                height: 100%;
            }

            .card-title-not-found-vehicle::before {
                content: '\f1b9'; /* Boxicons car icon code */
                font-family: 'boxicons';
                font-size: 64px;
                color: #d1d5db;
                margin-bottom: 20px;
                display: block;
            }

            .card-title-not-found-vehicle::after {
                content: 'Please add a vehicle to get started';
                display: block;
                font-size: 13px;
                color: #9ca3af;
                margin-top: 12px;
                font-weight: 400;
            }

            /* Alternative: Nếu muốn có nút "Add Vehicle" */
            .no-default-vehicle-container {
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                /*padding: 60px 32px;*/
                text-align: center;
                height: 100%;
            }

            .no-default-vehicle-container i {
                font-size: 32px;
                color: #d1d5db;
                /*margin-bottom: 20px;*/
            }

            .no-default-vehicle-container h4 {
                font-size: 16px;
                font-weight: 600;
                color: #6b7280;
                margin: 0 0 8px 0;
            }

            .no-default-vehicle-container p {
                font-size: 13px;
                color: #9ca3af;
                margin: 0 0 24px 0;
            }

            .add-vehicle-btn {
                padding: 10px 12px;
                background: linear-gradient(135deg, #10b981, #34d399);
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
            }

            .add-vehicle-btn:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
            }
            /* ===== ANIMATIONS ===== */
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            @keyframes batteryShine {
                0% {
                    left: -100%;
                }
                100% {
                    left: 100%;
                }
            }

            @keyframes progressFlow {
                0% {
                    left: -100%;
                }
                100% {
                    left: 100%;
                }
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

            .popup-message {
                display: none; /* ẩn mặc định */
                position: fixed;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                background-color: #f44336; /* đỏ báo lỗi */
                color: white;
                padding: 20px;
                border-radius: 8px;
                z-index: 1001;
                box-shadow: 0 4px 8px rgba(0,0,0,0.2);
                text-align: center;
            }

            .popup-message button {
                margin-top: 10px;
                padding: 5px 15px;
                background-color: white;
                color: #f44336;
                border: none;
                border-radius: 5px;
                cursor: pointer;
            }
            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    padding: 20px;
                    margin-top: 140px;
                }

                .dashboard-content {
                    grid-template-columns: 1fr;
                }

                .session-item {
                    flex-direction: column;
                    align-items: stretch;
                    gap: 16px;
                }

                .progress-container {
                    margin: 0;
                }

                .session-info,
                .session-percentage {
                    text-align: center;
                }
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
                .two-column-layout {
                    grid-template-columns: 1fr; /* Stack columns on smaller screens */
                }
            }
            .sidebar {
                margin-top: 0;
            }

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
            /* New CSS for two-column layout */
            .two-column-layout {
                display: grid;
                grid-template-columns: 1fr 2fr; /* Vehicle card takes 1/3, Charging sessions takes 2/3 */
                gap: 24px; /* Space between columns */
                margin-top: 32px;
                margin-bottom: 32px; /* Thêm khoảng cách đáy */
                height: calc(100vh - 650px); /* Điều chỉnh chiều cao dựa trên viewport */
                min-height: 400px; /* Đảm bảo chiều cao tối thiểu */
            }

            .two-column-layout .charging-sessions {
                margin-top: 0; /* Remove top margin as it's now part of the grid */
                height: 100%;
                display: flex;
                flex-direction: column;
                overflow: hidden; /* Ẩn overflow của container chính */
            }

            .two-column-layout .vehicles-card-wrapper {
                margin-top: 0; /* Remove top margin */
                height: 100%; /* Chiếm full chiều cao */

            }

            .vehicles-card-wrapper .card {
                min-height: auto; /* Allow vehicle card to adjust height based on content */
                height: 100%; /* Make it fill the available height in the grid */
                padding: 0; /* Reset padding as content has its own padding */
                align-items: stretch; /* Stretch content vertically */
                /*overflow: hidden;*/
                overflow-y: auto;
                background: white;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            }
            /* ===== RESPONSIVE ===== */
            @media (max-width: 1024px) {
                .two-column-layout {
                    grid-template-columns: 1fr;
                    height: auto;
                    min-height: auto;
                    gap: 20px;
                }

                .two-column-layout .charging-sessions {
                    min-height: 400px;
                }

                .two-column-layout .vehicles-card-wrapper {
                    height: auto;
                    min-height: 350px;
                }

                .session-item {
                    flex-direction: column;
                    align-items: stretch;
                    gap: 12px;
                    padding: 16px;
                }

                .progress-container {
                    margin: 0;
                    height: 20px;
                }

                .session-info,
                .session-percentage {
                    text-align: center;
                }

                .session-percentage {
                    font-size: 20px;
                    min-width: auto;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="charging" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>

            <div class="page-header-top">
                <div class="page-header-left">
                    <p class="page-breadcrumb">Pages / Dashboard</p>
                    <div class="page-title-wrapper">
                        <h1 class="page-title-main">Dashboard</h1>
                    </div>
                </div>
                <div class="page-header-right">
                    <button type="button" class="find-station-btn" onclick="window.location.href = 'map.jsp'">
                        <i class='bx bx-map'></i>
                        <span>Find Station</span>
                    </button>
                    <!-- Wallet Balance -->
                    <div class="wallet-balance" onclick="openTopupModal()" style="cursor: pointer;" title="Click to top up">
                        <i class='bx bx-wallet'></i>
                        <span>
                            <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,### ₫"/>
                        </span>
                    </div>
                    <div class="user-menu">
                        <button type="button" class="user-menu-trigger" onclick="toggleUserMenu()">
                            <c:choose>
                                <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                                    <c:choose>
                                        <c:when test="${fn:startsWith(sessionScope.user.avatarUrl, 'http')}">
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
                            <span class="user-menu-name">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.user.fullName}">
                                        ${sessionScope.user.fullName}
                                    </c:when>
                                    <c:otherwise>
                                        User
                                    </c:otherwise>
                                </c:choose>
                            </span>
                            <i class='bx bx-chevron-down'></i>
                        </button>
                        <div class="user-menu-dropdown" id="userMenuDropdown">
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

            <!-- Main Content -->
            <div class="main-content">
                <div class="container">
                    <!-- Dashboard Cards -->
                    <div class="dashboard-content">
                        <!-- Number of charges today -->
                        <div class="card">
                            <div class="card-icon sessions">
                                <i class='bx bxs-ev-station'></i>
                            </div>
                            <div class="card-title">Number of charges today</div>
                            <div class="card-value">${todayChargingCount}</div>
                            <div class="card-subtitle">Completed</div>
                        </div>

                        <!-- Current battery -->
                        <div class="card battery-card">
                            <div class="battery-icon ${!hasActiveSession ? 'disconnected' : ''}">
                                <div class="battery-fill ${!hasActiveSession ? 'disconnected' : ''}"
                                     style="width: ${hasActiveSession ? activeSession.currentSOC : 0}%"></div>
                                <div class="battery-tip ${!hasActiveSession ? 'disconnected' : ''}"></div>
                            </div>

                            <div class="card-title">Current battery</div>
                            <div class="card-value ${!hasActiveSession ? 'disconnected' : ''}">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        <fmt:formatNumber value="${activeSession.currentSOC}" type="number" maxFractionDigits="0" />%
                                    </c:when>
                                    <c:otherwise>--</c:otherwise>
                                </c:choose>
                            </div>

                            <div class="controls">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        <button type="button" class="btn" onclick="confirmStopCharging('${activeSession.sessionId}')">
                                            Stop Charging
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.user}">
                                                <button type="button" class="btn" id="startBtn">
                                                    <i class='bx bx-qr-scan'></i> Scan QR to Start
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="login.jsp" class="btn">Login to Charge</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="time-info">
                                <c:choose>
                                    <c:when test="${hasActiveSession}">
                                        Estimated time remaining: ${activeSession.estimatedTimeRemaining}
                                    </c:when>
                                    <c:otherwise>
                                        Not connected to charging station
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Monthly expenses -->
                        <div class="card">
                            <div class="card-icon cost">
                                <i class='bx bxs-wallet'></i>
                            </div>
                            <div class="card-title">Expenses</div>
                            <div class="card-value">
                                <fmt:formatNumber
                                    value="${sessionScope.totalChargingCost}"
                                    type="number"
                                    groupingUsed="true"
                                    maxFractionDigits="0"
                                    /> ₫
                            </div>

                            <div class="card-subtitle">
                                This Month:
                                <fmt:formatNumber
                                    value="${sessionScope.thisMonthTotalCost}"
                                    type="number"
                                    groupingUsed="true"
                                    maxFractionDigits="0"
                                    /> ₫ |
                                Today:
                                <fmt:formatNumber
                                    value="${sessionScope.todayTotalCost}"
                                    type="number"
                                    groupingUsed="true"
                                    maxFractionDigits="0"
                                    /> ₫
                            </div>
                        </div>
                    </div>

                    <!-- New Two-Column Layout for Charging Sessions and Vehicle Card -->
                    <div class="two-column-layout">
                        <!-- Vehicles used (moved to the left column) -->
                        <div class="vehicles-card-wrapper">
                            <c:if test="${not empty sessionScope.defaultVehicle}">
                                <div class="card vehicles-card">
                                    <div class="vehicle-image">
                                        <img src="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/images/EVCar1-removebg-preview.png" alt="Vehicles">

                                        <!-- Overlay text đè lên ảnh -->
                                        <div class="vehicle-header-info">
                                            <div class="vehicle-name-card">
                                                ${sessionScope.defaultVehicle.brandName} ${sessionScope.defaultVehicle.modelName}
                                            </div>
                                            <div class="vehicle-id-card">
                                                ${sessionScope.defaultVehicle.licensePlate}
                                            </div>
                                        </div>
                                    </div>
                                    <!-- Thông tin chi tiết -->
                                    <div class="vehicle-info-content">
                                        <div class="vehicle-detail-row">
                                            <i class='bx bx-battery'></i>
                                            <span>Battery Capacity: <strong>${sessionScope.defaultVehicle.batteryCapacityKWH} kWh</strong></span>
                                        </div>
                                        <div class="vehicle-detail-row">
                                            <i class='bx bx-cloud-download'></i>
                                            <span>Consumed: <strong>${sessionScope.vehicleTotalKwh} kWh</strong></span>
                                        </div>
                                        <div class="vehicle-detail-row">
                                            <i class='bx bx-bolt-circle'></i>
                                            <span>Max AC: <strong>${sessionScope.defaultVehicle.maxChargingPowerKW_AC} kW</strong></span>
                                        </div>
                                        <div class="vehicle-detail-row">
                                            <i class='bx bx-bolt-circle'></i> <!-- Icon mới cho Max DC -->
                                            <span>Max DC: <strong>${sessionScope.defaultVehicle.maxChargingPowerKW_DC} kW</strong></span>
                                        </div>
                                        <div class="vehicle-detail-row">
                                            <i class='bx bx-plug'></i>
                                            <span>Connectors: <strong>${sessionScope.defaultVehicle.supportedConnectors}</strong></span>
                                        </div>
                                    </div>
                                </div>
                            </c:if>

                            <c:if test="${empty sessionScope.defaultVehicle}">
                                <div class="card vehicles-card">
                                    <div class="no-default-vehicle-container">
                                        <i class='bx bxs-car'></i>
                                        <h4>No Default Vehicle Found</h4>
                                        <p>Add your first vehicle to start charging</p>
                                        <a href="ViewProfileController" class="add-vehicle-btn">
                                            <i class='bx  bx-plus'  ></i> 
                                            <span>Add Vehicle</span>
                                        </a>
                                    </div>
                                </div>
                            </c:if>
                        </div>

                        <!-- Charging Sessions Today -->
                        <div class="charging-sessions">
                            <div class="charging-sessions-content">
                                <c:choose>
                                    <c:when test="${not empty todaySessions}">
                                        <div class="charging-sessions-header">
                                            <h2>Today's Charging Sessions</h2>
                                        </div>

                                        <c:forEach var="todaySession" items="${todaySessions}">
                                            <div class="session-item">
                                                <div class="session-info">
                                                    <div class="station-name">${todaySession.stationName}</div>
                                                    <div class="session-status">${todaySession.status}</div>
                                                </div>

                                                <div class="progress-container">
                                                    <div class="progress-bar"
                                                         style="width: ${todaySession.currentSOC}%">
                                                    </div>
                                                </div>

                                                <div class="session-percentage">
                                                    <fmt:formatNumber value="${todaySession.currentSOC}" type="number" maxFractionDigits="0" />%
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="empty-state">
                                            <p>No charging sessions today</p>
                                            <small>Start your first charging session!</small>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div> <!-- End two-column-layout -->
                </div>
            </div>
        </div>

        <!-- QR Scanner Modal -->
        <div id="combinedModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h3>Start Charging Session</h3>
                    <button class="close-btn" onclick="closeCombinedModal()">&times;</button>
                </div>

                <div class="modal-body">
                    <!-- Left: QR Scanner -->
                    <div class="qr-section">
                        <h4>Scan QR Code</h4>
                        <div id="reader"></div>
                        <p class="qr-loading" id="qrStatus">Point camera at QR code</p>
                    </div>

                    <!-- Right: Vehicle Selection -->
                    <div class="vehicle-section">
                        <h4>Select Your Vehicle</h4>
                        <form id="vehicleForm">
                            <div id="vehicleList">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.vehicles}">
                                        <c:forEach var="vehicle" items="${sessionScope.vehicles}">
                                            <label class="vehicle-card selectable">
                                                <input type="radio" name="selectedVehicle" value="${vehicle.vehicleId}"
                                                       ${vehicle.isDefault ? 'checked' : ''}
                                                       onchange="handleVehicleSelection()">

                                                <div class="vehicle-details-flex">
                                                    <div class="vehicle-icon"><i class="fas fa-car"></i></div>
                                                    <div class="vehicle-info">
                                                        <h4>
                                                            <strong>${vehicle.brandName} ${vehicle.modelName}</strong>
                                                            <span class="modal-vehicle-plate"> ${vehicle.licensePlate}</span>
                                                        </h4>
                                                        <div class="vehicle-model">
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
                                                </div>
                                            </label>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="no-vehicles">
                                            <i class="fas fa-car" style="font-size: 48px; color: #d1d5db; margin-bottom: 16px;"></i>
                                            <p>No vehicles registered yet.</p>
                                            <a href="ViewProfileController" class="summary-btn primary" style="margin-top: 16px; display: inline-block;">
                                                Add Vehicle
                                            </a>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-footer">
                    <button class="summary-btn secondary" onclick="closeCombinedModal()">Cancel</button>
                </div>
            </div>
        </div>

        <!-- Session Summary Modal -->
        <div id="sessionSummaryModal" class="session-summary-modal">
            <div class="session-summary-content">
                <button class="summary-close-btn" onclick="closeSessionSummaryModal()">&times;</button>

                <div class="session-summary-header">
                    <h3>Charging Complete</h3>
                    <span class="status">Session Ended</span>
                </div>

                <c:if test="${not empty sessionScope.stoppedSessionInfo}">
                    <div id="sessionSummaryDetails">
                        <div class="summary-row">
                            <span class="summary-label">Vehicle</span>
                            <span class="summary-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.stoppedSessionInfo.vehicleName}">
                                        ${sessionScope.stoppedSessionInfo.vehicleName}
                                    </c:when>
                                    <c:otherwise>Unknown Vehicle</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">License Plate</span>
                            <span class="summary-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.stoppedSessionInfo.licensePlate}">
                                        ${sessionScope.stoppedSessionInfo.licensePlate}
                                    </c:when>
                                    <c:otherwise>N/A</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">Station</span>
                            <span class="summary-value">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.stoppedSessionInfo.stationName}">
                                        ${sessionScope.stoppedSessionInfo.stationName}
                                    </c:when>
                                    <c:otherwise>Unknown Station</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">Start Time</span>
                            <span class="summary-value">
                                <fmt:formatDate value="${sessionScope.stoppedSessionInfo.startTime}"
                                                pattern="dd/MM/yyyy HH:mm:ss" />
                            </span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">End Time</span>
                            <span class="summary-value">
                                <fmt:formatDate value="${sessionScope.stoppedSessionInfo.endTime}"
                                                pattern="dd/MM/yyyy HH:mm:ss" />
                            </span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">Duration</span>
                            <span class="summary-value">${sessionScope.stoppedSessionInfo.chargingDuration}</span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">Energy Consumed</span>
                            <span class="summary-value">
                                <fmt:formatNumber value="${sessionScope.stoppedSessionInfo.energyDeliveredKWH}"
                                                  type="number" maxFractionDigits="2" /> kWh
                            </span>
                        </div>
                        <div class="summary-row highlight-row">
                            <span class="summary-label">Battery</span>
                            <span class="summary-value battery-level">
                                ${sessionScope.stoppedSessionInfo.SOCSummary}
                            </span>
                        </div>
                        <div class="summary-row">
                            <span class="summary-label">Total Cost</span>
                            <span class="summary-value">
                                <fmt:formatNumber value="${sessionScope.stoppedSessionInfo.totalCost}"
                                                  type="number" groupingUsed="true" maxFractionDigits="0"/> ₫
                            </span>
                        </div>
                    </div>
                </c:if>
                <div class="summary-actions">
                    <button class="summary-btn primary" onclick="closeSessionSummaryModal()">
                        Continue
                    </button>
                    <a href="ChargingSessionController?action=history"
                       class="summary-btn secondary">
                        View History
                    </a>
                </div>
            </div>
        </div>

        <div id="errorPopup" class="popup-message">
            <span id="errorText"></span>
            <button onclick="closeErrorPopup()">OK</button>
        </div>
        <!-- Wallet Topup Modal -->
        <div id="topupModal" class="modal">
            <div class="modal-content" style="max-width: 500px;">
                <div class="modal-header">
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
                                <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,### ₫"/>
                            </div>
                        </div>

                        <div style="margin-bottom: 24px;">
                            <label for="topupAmount" style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                                Top-up Amount <span style="color: #ef4444;">*</span>
                            </label>
                            <input type="number" 
                                   id="topupAmount" 
                                   name="amount" 
                                   min="10000" 
                                   step="1000"
                                   placeholder="Enter amount (minimum 10,000 ₫)"
                                   required
                                   style="width: 100%; padding: 12px 16px; border: 2px solid #e5e7eb; border-radius: 8px; font-size: 14px; outline: none; transition: border-color 0.3s;">
                            <small style="display: block; margin-top: 4px; color: #6b7280; font-size: 12px;">
                                Minimum amount: 10,000 ₫    
                            </small>
                        </div>

                        <!-- Quick Amount Buttons -->
                        <div style="margin-bottom: 24px;">
                            <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                                Quick Select
                            </label>
                            <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px;">
                                <button type="button" class="quick-amount-btn" onclick="setAmount(50000)">50,000 ₫</button>
                                <button type="button" class="quick-amount-btn" onclick="setAmount(100000)">100,000 ₫</button>
                                <button type="button" class="quick-amount-btn" onclick="setAmount(200000)">200,000 ₫</button>
                                <button type="button" class="quick-amount-btn" onclick="setAmount(500000)">500,000 ₫</button>
                                <button type="button" class="quick-amount-btn" onclick="setAmount(1000000)">1,000,000 ₫</button>
                                <button type="button" class="quick-amount-btn" onclick="setAmount(2000000)">2,000,000 ₫</button>
                            </div>
                        </div>

                        <div style="border-top: 1px solid #e5e7eb; padding-top: 20px; margin-top: 20px;">
                            <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 16px;">
                                <img src="https://sandbox.vnpayment.vn/paymentv2/Images/brands/logo.svg" 
                                     alt="VNPay" 
                                     style="height: 24px;">
                                <span style="font-size: 12px; color: #6b7280;">Payment via VNPay</span>
                            </div>

                            <div style="display: flex; gap: 12px; justify-content: flex-end;">
                                <button type="button" class="summary-btn secondary" onclick="closeTopupModal()">
                                    Cancel
                                </button>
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
        <script>
            // Simplified JavaScript - chỉ show/hide modal
            <c:if test="${not empty sessionScope.stoppedSessionInfo}">
            document.addEventListener('DOMContentLoaded', function () {
                document.getElementById('sessionSummaryModal').style.display = 'flex';
            });
                <c:remove var="stoppedSessionInfo" scope="session" />
            </c:if>

            function closeSessionSummaryModal() {
                document.getElementById('sessionSummaryModal').style.display = 'none';
                window.location.reload();
            }
        </script>
        <script src="https://unpkg.com/html5-qrcode"></script>
        <script>
            // Function to confirm and stop charging
            function confirmStopCharging(sessionId) {
                if (confirm('Are you sure you want to stop charging?')) {
                    stopChargingSession(sessionId);
                }
            }

            // Function to stop charging session
            function stopChargingSession(sessionId) {
                const form = document.createElement("form");
                form.method = "POST";
                form.action = "ChargingSessionController";

                const actionInput = document.createElement("input");
                actionInput.type = "hidden";
                actionInput.name = "action";
                actionInput.value = "stopSession";
                form.appendChild(actionInput);

                const sessionIdInput = document.createElement("input");
                sessionIdInput.type = "hidden";
                sessionIdInput.name = "sessionId";
                sessionIdInput.value = sessionId;
                form.appendChild(sessionIdInput);

                document.body.appendChild(form);
                form.submit();
            }

            // Utility functions
            function formatDateTime(dateTimeString) {
                if (!dateTimeString)
                    return 'N/A';
                try {
                    const date = new Date(dateTimeString);
                    return date.toLocaleString('vi-VN', {
                        year: 'numeric',
                        month: '2-digit',
                        day: '2-digit',
                        hour: '2-digit',
                        minute: '2-digit',
                        second: '2-digit'
                    });
                } catch (e) {
                    return dateTimeString; // Return original if parsing fails
                }
            }

            // Function to close session summary modal
            function closeSessionSummaryModal() {
                document.getElementById('sessionSummaryModal').style.display = 'none';
            }

            // Set battery and progress bar widths from data attributes
            document.addEventListener('DOMContentLoaded', function () {
                // Set battery fill width
                const batteryFills = document.querySelectorAll('.battery-fill[data-width]');
                batteryFills.forEach(function (fill) {
                    const width = fill.getAttribute('data-width');
                    if (width && !isNaN(width)) {
                        fill.style.width = width + '%';
                    }
                });

                // Set progress bar width
                const progressBars = document.querySelectorAll('.progress-bar[data-width]');
                progressBars.forEach(function (bar) {
                    const width = bar.getAttribute('data-width');
                    if (width && !isNaN(width)) {
                        bar.style.width = width + '%';
                    }
                });
            });
        </script>
        <script>
            let html5QrCode = null;
            let scannedQrData = null;
            let selectedVehicleId = null;

            function parseQrDataCompact(qrText) {
                const parts = qrText.trim().split("|");
                if (parts.length < 3) {
                    throw new Error("Invalid QR code");
                }
                return {
                    stationId: parts[0].trim(),
                    poleId: parts[1].trim(),
                    connectorId: parts[2].trim()
                };
            }

            // Handle vehicle selection
            function handleVehicleSelection() {
                const selectedInput = document.querySelector('input[name="selectedVehicle"]:checked');
                if (selectedInput) {
                    selectedVehicleId = selectedInput.value;

                    // Update visual selection
                    document.querySelectorAll(".vehicle-card").forEach(card => {
                        card.classList.remove("selected");
                    });
                    selectedInput.closest(".vehicle-card").classList.add("selected");

                    console.log("Vehicle selected:", selectedVehicleId);

                    // If QR already scanned, auto-start
                    if (scannedQrData) {
                        console.log("Both QR and vehicle ready, auto-starting...");
                        setTimeout(() => {
                            startChargingWithData();
                        }, 500);
                    }
                }
            }

            // QR scan success handler
            function onScanSuccess(decodedText) {
                console.log("QR data:", decodedText);

                // Dừng scanner ngay lập tức để tránh scan nhiều lần
                if (html5QrCode) {
                    html5QrCode.stop().then(() => {
                        console.log("Scanner stopped successfully");
                    }).catch(err => {
                        console.error("Error stopping scanner:", err);
                    });
                }

                try {
                    scannedQrData = parseQrDataCompact(decodedText);
                    const {stationId, poleId, connectorId} = scannedQrData;

                    console.log("Parsed QR:", stationId, poleId, connectorId);

                    // Update UI
                    document.getElementById("qrStatus").innerHTML =
                            '<i class="fas fa-check-circle" style="color: #10b981; font-size: 24px;"></i><br>QR Code Scanned Successfully!';

                    // Check if vehicle is selected
                    const selectedInput = document.querySelector('input[name="selectedVehicle"]:checked');
                    if (selectedInput) {
                        selectedVehicleId = selectedInput.value;
                        console.log("Both QR and vehicle ready, starting session...");

                        // Wait a moment to show success message, then start
                        setTimeout(() => {
                            startChargingWithData();
                        }, 1000);
                    } else {
                        // Prompt user to select vehicle
                        document.getElementById("qrStatus").innerHTML =
                                '<i class="fas fa-check-circle" style="color: #10b981; font-size: 24px;"></i><br>QR Code Scanned! Please select a vehicle.';
                    }

                } catch (e) {
                    alert("Invalid QR code format: " + e.message);
                    document.getElementById("qrStatus").textContent = "Invalid QR code. Please try again.";
                }
            }

            function startChargingWithData() {
                if (!scannedQrData || !selectedVehicleId) {
                    alert("Please scan QR code and select a vehicle.");
                    return;
                }

                const {stationId, poleId, connectorId} = scannedQrData;

                console.log("Starting charging session...");
                console.log("Station:", stationId, "Pole:", poleId, "Connector:", connectorId, "Vehicle:", selectedVehicleId);

                // Close modal
                document.getElementById("combinedModal").style.display = "none";

                // Clear variables
                scannedQrData = null;

                // Submit form
                startQRChargingSession(stationId, poleId, connectorId, selectedVehicleId);
            }

            // Submit charging session form
            function startQRChargingSession(stationId, poleId, connectorId, vehicleId) {
                console.log("Submitting form to start charging session...");

                const form = document.createElement("form");
                form.method = "POST";
                form.action = "ChargingSessionController";

                const params = {
                    action: 'startQRSession',
                    stationId: stationId,
                    poleId: poleId,
                    connectorId: connectorId,
                    vehicleId: vehicleId
                };

                for (const key in params) {
                    const input = document.createElement("input");
                    input.type = "hidden";
                    input.name = key;
                    input.value = params[key];
                    form.appendChild(input);
                }

                document.body.appendChild(form);
                form.submit();
            }

            function onScanError(errorMessage) {
                // Bỏ qua lỗi nhỏ
            }

            // Open combined modal
            const startBtn = document.getElementById("startBtn");
            if (startBtn) {
                startBtn.addEventListener("click", () => {
                    console.log("Opening combined modal...");

                    // Reset state
                    scannedQrData = null;
                    selectedVehicleId = null;

                    // Get default selected vehicle if any
                    const defaultSelected = document.querySelector('input[name="selectedVehicle"]:checked');
                    if (defaultSelected) {
                        selectedVehicleId = defaultSelected.value;
                        defaultSelected.closest(".vehicle-card").classList.add("selected");
                    }

                    // Show modal
                    document.getElementById("combinedModal").style.display = "flex";
                    document.getElementById("qrStatus").textContent = "Point camera at QR code";

                    // Start QR scanner
                    if (!html5QrCode) {
                        html5QrCode = new Html5Qrcode("reader");
                    }

                    html5QrCode.start(
                            {facingMode: "environment"},
                            {fps: 10, qrbox: {width: 400, height: 400}},
                            onScanSuccess,
                            onScanError
                            ).catch(err => {
                        console.error("Camera error:", err);
                        document.getElementById("qrStatus").innerHTML =
                                '<i class="fas fa-exclamation-circle" style="color: #ef4444;"></i><br>Cannot access camera. Please check permissions.';
                    });
                });
            }

            // Close combined modal
            function closeCombinedModal() {
                // Đóng modal ngay lập tức
                document.getElementById("combinedModal").style.display = "none";

                // Clear reader element
                document.getElementById("reader").innerHTML = "";

                // Reset variables
                scannedQrData = null;
                selectedVehicleId = null;

                // Chỉ dừng scanner nếu nó đang chạy
                if (html5QrCode) {
                    html5QrCode.stop().then(() => {
                        console.log("Scanner stopped in closeCombinedModal");
                    }).catch(err => {
                        // Bỏ qua lỗi nếu scanner đã dừng rồi
                        console.log("Scanner already stopped or not running");
                    });
                }
            }
        </script>
        <script>
            function updateBatteryAndSessionInfo() {
                console.log('Fetching session info update...');
                fetch('${pageContext.request.contextPath}/getActiveSessionInfo')
                        .then(res => {
                            console.log('Response status:', res.status);
                            if (!res.ok)
                                throw new Error('Network response was not ok');
                            return res.json();
                        })
                        .then(data => {
                            console.log('Session data received:', data);

                            // Get all battery elements
                            const batteryIcon = document.querySelector('.battery-card .battery-icon');
                            const batteryFill = document.querySelector('.battery-card .battery-fill');
                            const batteryTip = document.querySelector('.battery-card .battery-tip');
                            const batteryValue = document.querySelector('.battery-card .card-value');
                            const timeInfo = document.querySelector('.time-info');

                            if (data.hasActiveSession && data.SOC !== null) {
                                const currentSOC = parseFloat(data.SOC);
                                console.log('Parsed SOC:', currentSOC);
                                // Has active session - update all elements
                                if (batteryFill && batteryValue && batteryIcon && batteryTip) {
                                    // Remove disconnected classes
                                    batteryFill.classList.remove('disconnected');
                                    batteryIcon.classList.remove('disconnected');
                                    batteryTip.classList.remove('disconnected');
                                    batteryValue.classList.remove('disconnected');

                                    // Update values
                                    batteryFill.style.width = data.SOC + '%';
                                    batteryValue.textContent = Math.floor(currentSOC) + '%';
                                }

                                // Update estimated time remaining
                                if (timeInfo) {
                                    timeInfo.textContent = 'Estimated remaining time: ' + data.estimatedTimeRemaining;
                                    console.log('Time remaining updated to:', data.estimatedTimeRemaining);
                                }

                                // === AUTO STOP LOGIC ===
                                if (currentSOC >= 100 && data.sessionId && !window.isStoppingSession) {
                                    console.log("SOC reached 100%, auto-stopping session:", data.sessionId);
                                    window.isStoppingSession = true; // Prevent multiple stop attempts

                                    // Call stop function with confirmation
                                    stopChargingSession(data.sessionId);

                                    // Reset flag after 5 seconds to allow retry if needed
                                    setTimeout(() => {
                                        window.isStoppingSession = false;
                                    }, 5000);
                                }
                            } else {
                                // No active session
                                if (batteryFill && batteryValue && batteryIcon && batteryTip) {
                                    // Add disconnected classes
                                    batteryFill.classList.add('disconnected');
                                    batteryIcon.classList.add('disconnected');
                                    batteryTip.classList.add('disconnected');
                                    batteryValue.classList.add('disconnected');

                                    batteryFill.style.width = '0%';
                                    batteryValue.textContent = '--';
                                }

                                // Update time info
                                if (timeInfo) {
                                    timeInfo.textContent = data.estimatedTimeRemaining;
                                }

                                console.log('No active session - set to disconnected');
                            }
                        })
                        .catch(err => {
                            console.error('Error fetching session info:', err);
                        });
            }

            updateBatteryAndSessionInfo();
//            setInterval(updateBatteryAndSessionInfo, 1000);

            function toggleUserMenu() {
                const dropdown = document.getElementById('userMenuDropdown');
                dropdown.classList.toggle('show');
            }

            // Close dropdown when clicking outside
            window.addEventListener('click', function (e) {
                if (!e.target.matches('.user-menu-trigger') && !e.target.closest('.user-menu-trigger')) {
                    const dropdown = document.getElementById('userMenuDropdown');
                    if (dropdown && dropdown.classList.contains('show')) {
                        dropdown.classList.remove('show');
                    }
                }
            });
        </script>

        <script>
            function openTopupModal() {
                document.getElementById('topupModal').style.display = 'flex';
                document.getElementById('topupAmount').value = '';
            }

            function closeTopupModal() {
                document.getElementById('topupModal').style.display = 'none';
            }

            function setAmount(amount) {
                document.getElementById('topupAmount').value = amount;

                // Update active state for buttons
                document.querySelectorAll('.quick-amount-btn').forEach(btn => {
                    btn.classList.remove('active');
                });
                event.target.classList.add('active');
            }

            // Validate form before submit
            document.getElementById('topupForm').addEventListener('submit', function (e) {
                const amount = parseInt(document.getElementById('topupAmount').value);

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

                return true;
            });

            // Close modal when clicking outside
            window.addEventListener('click', function (e) {
                const modal = document.getElementById('topupModal');
                if (e.target === modal) {
                    closeTopupModal();
                }
            });

//            // Show success/error messages from session
//            <c:if test="${not empty sessionScope.SUCCESS}">
//            alert("${sessionScope.SUCCESS}");
//                <c:remove var="SUCCESS" scope="session" />
//            </c:if>
//
//            <c:if test="${not empty sessionScope.error}">
//            alert("${sessionScope.error}");
//                <c:remove var="error" scope="session" />
//            </c:if>
        </script>
    </body>
</html>