<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>EV Power-Transaction History</title>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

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
                margin-top: 80px;
                padding: 32px;
                background: #f9f9f9;
            }

            .content-wrapper {
                max-width: 1200px;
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

            /* Filter Section */
            .filter-section {
                background: white;
                border-radius: 16px;
                padding: 24px;
                margin-bottom: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .filter-row {
                display: flex;
                align-items: center;
                flex-wrap: wrap;
                gap: 16px;
            }

            .filter-group {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }

            .filter-label {
                font-size: 14px;
                font-weight: 600;
                color: #374151;
            }

            .filter-tabs {
                display: flex;
                gap: 12px;
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
                scrollbar-width: none;
            }

            .filter-tabs::-webkit-scrollbar {
                display: none;
            }

            .filter-tab {
                padding: 8px 18px;
                border: 1px solid #d1d5db;
                background: white;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
                color: #6b7280;
                cursor: pointer;
                transition: all 0.3s ease;
                margin-bottom: 20px;
                white-space: nowrap;
                flex-shrink: 0;
            }

            .filter-tab:hover {
                background: #f9fafb;
                color: #374151;
            }

            .filter-tab.active {
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border-color: #10b981;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }

            .filter-dropdown {
                appearance: none;
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #374151;
                background: white url('data:image/svg+xml;charset=UTF-8,<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="%236b7280" viewBox="0 0 16 16"><path d="M4.646 6.646a.5.5 0 0 1 .708 0L8 9.293l2.646-2.647a.5.5 0 0 1 .708.708l-3 3a.5.5 0 0 1-.708 0l-3-3a.5.5 0 0 1 0-.708z"/></svg>') no-repeat right 12px center;
                background-size: 16px;
                cursor: pointer;
                transition: all 0.3s ease;
                margin-bottom: 20px;
            }

            .filter-dropdown:hover {
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            .filter-dropdown:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.2);
            }

            .date-filters {
                display: flex;
                align-items: center;
                gap: 12px;
                flex-wrap: wrap;
            }

            .date-range {
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 14px;
                color: #6b7280;
            }

            .date-range svg {
                color: #10b981;
                fill: #10b981;
            }

            .date-input {
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                color: #374151;
                transition: all 0.3s ease;
            }

            .date-input:focus {
                outline: none;
                border-color: #10b981;
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
            }

            /* Transaction Section */
            .transaction-section {
                background: white;
                border-radius: 16px;
                padding: 28px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                overflow: hidden;
            }

            /* Desktop Table */
            .table-container {
                overflow-x: auto;
                display: block;
            }

            .transaction-table {
                width: 100%;
                border-collapse: collapse;
                display: table;
            }

            .transaction-table th {
                background: #f8fafc;
                padding: 16px 20px;
                text-align: left;
                font-size: 13px;
                font-weight: 600;
                color: #374151;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                border-bottom: 1px solid #e5e7eb;
            }

            .transaction-table td {
                padding: 20px;
                border-bottom: 1px solid #f3f4f6;
                font-size: 14px;
                color: #111827;
            }

            .transaction-row {
                transition: background-color 0.2s ease;
            }

            .transaction-row:hover {
                background-color: #f9fafb;
            }

            /* Mobile Cards - Hidden by default */
            .transaction-cards {
                display: none;
                padding: 8px;
            }

            .transaction-card {
                background: white;
                border: 1px solid #e5e7eb;
                border-radius: 12px;
                padding: 12px;
                margin-bottom: 12px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
                transition: transform 0.2s, box-shadow 0.2s;
            }

            .transaction-card:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
            }

            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 8px;
                padding-bottom: 8px;
                border-bottom: 1px solid #f3f4f6;
            }

            .card-date {
                font-size: 12px;
                color: #6b7280;
                font-weight: 500;
            }

            .card-body {
                display: flex;
                flex-direction: column;
                gap: 6px;
            }

            .card-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                font-size: 12px;
            }

            .card-label {
                color: #6b7280;
                font-weight: 500;
            }

            .card-value {
                color: #111827;
                font-weight: 600;
                text-align: right;
                font-size: 12px;
            }

            .card-amount {
                font-size: 15px;
                color: #10b981;
                font-weight: 700;
            }

            .card-footer {
                margin-top: 8px;
                padding-top: 8px;
                border-top: 1px solid #f3f4f6;
            }

            .status-badge {
                font-size: 12px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                display: inline-block;
            }

            .status-badge.completed {
                color: #14b8a6;
            }

            .status-badge.pending {
                color: #f59e0b;
            }

            .status-badge.failed {
                color: #ef4444;
            }

            .status-badge.cancelled {
                color: #9ca3af;
            }

            .payment-badge {
                font-size: 15px;
                color: #6b7280;
                font-weight: 600;
                padding: 6px 12px;
                border-radius: 20px;
                display: inline-block;
                text-align: center;
            }

            .payment-badge.charge-payment,
            .payment-badge.subscription-payment {
                background: linear-gradient(135deg, #bae6fd, #7dd3fc);
                color: #0369a1;
            }

            .payment-badge.wallet-topup {
                background: linear-gradient(135deg, #FFE5D0, #FFC4A3);
                color: #B35C2D;
            }

            .payment-badge.cash-topup {
                background: linear-gradient(135deg, #d1fae5, #a7f3d0);
                color: #065f46;
            }

            .payment-badge.booking {
                background: linear-gradient(135deg, #FFDAD6, #FFB7B2);
                color: #B23A2E;
            }
            /*            .payment-badge.booking-refund {
                            background: linear-gradient(135deg, #343a40, #1f2937);  Nền màu đen 
                            color: white;  Chữ màu trắng 
                        }*/

            .payment-badge.booking-refund {
                background: linear-gradient(135deg, #E8EBFA, #C7CEEA);
                color: #4A5578;
            }

            .detail-btn {
                padding: 10px 18px;
                background: linear-gradient(135deg, #10b981, #059669);
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 500;
                cursor: pointer;
                transition: all 0.3s ease;
                display: inline-flex;
                align-items: center;
                gap: 6px;
            }

            .detail-btn:hover {
                background: linear-gradient(135deg, #059669, #047857);
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
                transform: translateY(-2px);
            }

            .detail-btn i {
                font-size: 18px;
            }

            .empty-state {
                text-align: center;
                padding: 60px 20px;
                color: #6b7280;
            }

            .empty-state i {
                font-size: 64px;
                margin-bottom: 16px;
                color: #d1d5db;
            }

            .empty-state p {
                font-size: 16px;
                font-weight: 500;
                margin-bottom: 8px;
                color: #111827;
            }

            .empty-state small {
                font-size: 14px;
                color: #6b7280;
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
                margin: 4% auto;
                padding: 24px; /* Padding đồng đều để cột trái và phải sát viền như nhau */
                border-radius: 20px;
                width: 90%;
                max-width: 500px; /* Back lại kích thước cũ */
                box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
                max-height: 94vh;
                overflow-y: auto;
                position: relative;
            }

            .close-btn {
                position: absolute;
                top: 16px;
                right: 20px;
                width: 30px;
                height: 30px;
                border: none;
                border-radius: 50%;
                background: #f3f4f6;
                color: #6b7280;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s ease;
                z-index: 10;
            }

            .close-btn:hover {
                background: #808080;
                color: white;
                transform: scale(1.1);
            }

            .close-btn::before {
                content: '';
                position: absolute;
                width: 14px;
                height: 2px;
                background: currentColor;
                border-radius: 1px;
                transform: rotate(45deg);
            }

            .close-btn::after {
                content: '';
                position: absolute;
                width: 14px;
                height: 2px;
                background: currentColor;
                border-radius: 1px;
                transform: rotate(-45deg);
            }

            .modal-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 24px; /* Tăng margin-bottom để tăng chiều cao */
                padding-right: 30px;
            }

            .modal-title {
                font-size: 16px;
                font-weight: 700;
                color: #1f2937;
                margin-bottom: 4px; /* Thêm margin-bottom */
            }

            .switch-container {
                display: flex;
                align-items: center;
            }

            .switch-toggle {
                position: relative;
                background: #f3f4f6;
                border-radius: 10px;
                padding: 3px;
                display: flex;
                gap: 3px;
            }

            .switch-slider {
                position: absolute;
                width: calc(50% - 3px);
                height: calc(100% - 6px);
                background: linear-gradient(135deg, #10b981, #059669);
                border-radius: 8px;
                transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
                top: 3px;
                left: 3px;
                box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
            }

            .switch-slider.bill {
                left: calc(50%);
            }

            .switch-option {
                padding: 6px 16px;
                background: transparent;
                border: none;
                border-radius: 8px;
                font-size: 13px;
                font-weight: 500;
                color: #6b7280;
                cursor: pointer;
                transition: color 0.3s ease;
                position: relative;
                z-index: 1;
            }

            .switch-option.active {
                color: white;
            }

            .detail-content,
            .bill-content {
                display: none;
            }

            .detail-content.active,
            .bill-content.active {
                display: block;
                animation: fadeIn 0.3s ease;
                margin-left: -24px; /* Sát viền trái */
                margin-right: -24px; /* Sát viền phải */
                padding-left: 24px; /* Padding lại cho nội dung */
                padding-right: 24px; /* Padding lại cho nội dung */
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }

            .info-grid {
                display: grid;
                grid-template-columns: repeat(2, 1fr); /* Giữ thiết kế 2 cột */
                gap: 0; /* Xóa gap ngang để sát lề */
                row-gap: 28px; /* Tăng khoảng cách dọc để form cao hơn */
                margin-left: -24px; /* Đẩy ra ngoài để sát viền trái */
                margin-right: -24px; /* Đẩy ra ngoài để sát viền phải */
                padding-left: 24px; /* Padding lại cho item bên trái */
                padding-right: 24px; /* Padding lại cho item bên phải */
            }

            /* 1. Đẩy CẢ KHỐI (label + value) của cột bên phải sang sát lề phải */
            .info-grid .info-item:nth-child(even) {
                align-items: flex-end;
            }

            /* 2. Căn lề CHỮ bên trong khối đó sang phải cho đẹp mắt */
            .info-grid .info-item:nth-child(even) .info-label,
            .info-grid .info-item:nth-child(even) .info-value {
                text-align: right;
            }

            .info-item {
                display: flex;
                flex-direction: column;
                gap: 8px; /* Khoảng cách giữa label và value */
            }

            .info-label {
                font-size: 11px; /* Tăng font size cho dễ nhìn */
                color: #6b7280;
                font-weight: 500;
                text-transform: uppercase;
                letter-spacing: 0.3px;
            }

            .info-value {
                font-size: 14px; /* Tăng font size cho dễ nhìn */
                color: #1f2937;
                font-weight: 600;
                line-height: 1.4;
                word-break: break-word;
            }

            .transaction-id,
            .invoice-number {
                font-family: 'Courier New', monospace;
                font-size: 13px; /* Tăng font size cho dễ nhìn */
                color: #059669;
                background: #ecfdf5;
                padding: 5px 10px;
                border-radius: 4px;
                display: inline-block;
                width: fit-content;
            }

            .amount-highlight {
                font-size: 18px; /* Tăng font size cho dễ nhìn */
                font-weight: 700;
                color: #10b981;
            }

            .bill-summary {
                display: flex;
                flex-direction: column;
                gap: 16px; /* Đồng nhất với Detail */
                margin-left: -24px; /* Đẩy ra ngoài để sát viền trái */
                margin-right: -24px; /* Đẩy ra ngoài để sát viền phải */
                padding-left: 24px; /* Padding lại cho nội dung */
                padding-right: 24px; /* Padding lại cho nội dung */
            }

            .bill-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding-bottom: 16px;
                border-bottom: 1px solid #f3f4f6;
            }

            .bill-label {
                font-size: 11px; /* Tăng font size cho dễ nhìn */
                color: #6b7280;
                font-weight: 500;
                text-transform: uppercase;
                letter-spacing: 0.3px;
            }

            .bill-value {
                font-size: 14px; /* Tăng font size cho dễ nhìn */
                color: #1f2937;
                font-weight: 600;
                text-align: right; /* Căn phải */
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
                background: rgba(255, 255, 255, 0.8);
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

            /* Pagination Styles */
            .pagination-container {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-top: 24px;
                padding: 20px 0;
                border-top: 1px solid #e5e7eb;
                flex-wrap: wrap;
                gap: 16px;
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

            /* Responsive */
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                    margin-top: 140px;
                }

                .info-grid {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 768px) {
                .main-content {
                    padding: 16px;
                }

                .content-wrapper {
                    max-width: 400px;
                }

                .filter-section {
                    padding: 20px;
                    margin-bottom: 20px;
                }

                .transaction-section {
                    padding: 0;
                }

                .filter-row {
                    flex-direction: column;
                    align-items: flex-start;
                }

                .filter-group {
                    width: 100%;
                }

                .filter-tab {
                    padding: 8px 16px;
                    font-size: 13px;
                    margin-bottom: 0;
                }

                .filter-dropdown {
                    width: 100%;
                    padding: 10px 32px 10px 12px;
                    margin-bottom: 0;
                }

                .date-filters {
                    flex-direction: column;
                    align-items: flex-start;
                    width: 100%;
                }

                .date-input {
                    width: 100%;
                    padding: 10px 12px;
                }

                /* Hide table, show cards on mobile */
                .table-container {
                    display: none !important;
                }

                .transaction-cards {
                    display: block !important;
                    padding: 0;
                }

                .transaction-card {
                    max-width: 400px;
                    margin-left: auto;
                    margin-right: auto;
                }

                .modal-content {
                    margin: 5% auto;
                    padding: 20px;
                    width: 95%;
                    max-width: 420px;
                    max-height: 90vh;
                }

                .modal-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 12px;
                    margin-bottom: 16px;
                    padding-right: 30px;
                }

                .modal-title {
                    font-size: 15px;
                }

                .switch-toggle {
                    width: 100%;
                }

                .switch-option {
                    flex: 1;
                    text-align: center;
                    padding: 6px 14px;
                    font-size: 12px;
                }

                .info-grid {
                    grid-template-columns: 1fr 1fr;
                    gap: 6px;
                    row-gap: 20px;
                }

                .info-label {
                    font-size: 10px;
                }

                .info-value {
                    font-size: 12px;
                }

                .transaction-id,
                .invoice-number {
                    font-size: 11px;
                    padding: 2px 6px;
                }

                .amount-highlight {
                    font-size: 14px;
                }

                .bill-summary {
                    gap: 8px;
                }

                .bill-row {
                    padding-bottom: 12px;
                }

                .bill-label {
                    font-size: 10px;
                }

                .bill-value {
                    font-size: 12px;
                }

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

                .toast-container {
                    top: 12px;
                    right: 12px;
                    left: 12px;
                }

                .toast {
                    min-width: auto;
                    max-width: none;
                }

                .detail-btn {
                    width: 100%;
                    justify-content: center;
                    padding: 10px 16px;
                    font-size: 13px;
                }

                .empty-state {
                    padding: 60px 20px;
                }

                .status-badge {
                    font-size: 11px;
                }

                .payment-badge {
                    font-size: 15px;
                    padding: 5px 10px;
                }
            }
        </style>
    </head>
    <fmt:setLocale value="vi_VN" />
    <body>
        <div class="toast-container" id="toastContainer"></div>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="history" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>
            <c:set var="pageTitle" value="Transaction History" scope="request"/>
            <%@ include file="profile-manage-header.jsp" %>

            <div class="main-content">
                <div class="content-wrapper">
                    <!-- Filters -->
                    <div class="filter-section">
                        <div class="filter-row">
                            <div class="filter-group">
                                <label class="filter-label">Transaction Type:</label>
                                <div class="filter-tabs">
                                    <button class="filter-tab transaction-type ${empty transactionType || transactionType eq 'all' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('all')">All</button>
                                    <button class="filter-tab transaction-type ${transactionType eq 'Charge Payment' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('Charge Payment')">Charge Payment</button>
                                    <button class="filter-tab transaction-type ${transactionType eq 'Subscription Payment' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('Subscription Payment')">Subscription Payment</button>
                                    <button class="filter-tab transaction-type ${transactionType eq 'WALLET_TOPUP' || transactionType eq 'Wallet Topup' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('Wallet Topup')">Wallet Topup</button>
                                    <button class="filter-tab transaction-type ${transactionType eq 'Cash Topup' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('Cash Topup')">Cash Topup</button>
                                    <button class="filter-tab transaction-type ${transactionType eq 'Booking' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('Booking')">Booking</button>
                                    <button class="filter-tab transaction-type ${transactionType eq 'Booking Refund' ? 'active' : ''}" 
                                            onclick="filterTransactionsByType('Booking Refund')">Booking Refund</button>
                                </div>
                            </div>

                            <div class="filter-group">
                                <label class="filter-label">Status:</label>
                                <select class="filter-dropdown" onchange="filterTransactions(this.value)">
                                    <option value="all">All</option>
                                    <option value="completed">Completed</option>
                                    <option value="pending">Pending</option>
                                    <option value="failed">Failed</option>
                                    <option value="cancelled">Cancelled</option>
                                </select>
                            </div>
                        </div>

                        <form id="dateFilterForm" action="TransactionController" method="get">
                            <input type="hidden" name="action" value="filterByDate">
                            <div class="date-filters">
                                <span class="date-range">
                                    <svg width="16" height="16" fill="currentColor" viewBox="0 0 24 24">
                                    <path d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/>
                                    </svg>
                                    From the date:
                                </span>
                                <input type="date" class="date-input" name="fromDate" id="startDate" value="${param.fromDate}">
                                <span>to</span>
                                <input type="date" class="date-input" name="toDate" id="endDate" value="${param.toDate}">
                            </div>
                        </form>
                    </div>

                    <!-- Transaction Table & Cards -->
                    <div class="transaction-section">
                        <!-- Desktop Table -->
                        <div class="table-container">
                            <table class="transaction-table">
                                <thead>
                                    <tr>
                                        <th>Transaction Date</th>
                                        <th>Total Amount</th>
                                        <th>Wallet Balance After</th>
                                        <th>Status</th>
                                        <th>Transaction Type</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty requestScope.transactions}">
                                            <c:forEach var="t" items="${requestScope.transactions}">
                                                <tr class="transaction-row" data-status="${fn:toLowerCase(t.status)}">
                                                    <td><fmt:formatDate value="${t.createdAt}" pattern="dd/MM/yyyy - HH:mm" /></td>
                                                    <td>
                                                        <%-- Thêm dấu + hoặc - dựa vào loại giao dịch --%>
                                                        <c:choose>
                                                            <c:when test="${t.transactionType == 'Wallet Topup' || t.transactionType == 'WALLET_TOPUP' || 
                                                                            t.transactionType == 'Cash Topup' || t.transactionType == 'CASH_TOPUP' || 
                                                                            t.transactionType == 'Booking Refund' || t.transactionType == 'BOOKING_REFUND'}">
                                                                    <span style="color: #10b981; font-weight: 700;">+</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span style="color: #ef4444; font-weight: 700;">-</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <fmt:formatNumber value="${t.amount}" pattern="#,### VND"/>
                                                    </td>                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${not empty t.walletBalanceAfter}">
                                                                <fmt:formatNumber value="${t.walletBalanceAfter}" pattern="#,### VND"/>
                                                            </c:when>
                                                            <c:otherwise>--</c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <span class="status-badge ${fn:toLowerCase(t.status)}">
                                                            <c:choose>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'completed'}">Completed</c:when>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'pending'}">Pending</c:when>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'failed'}">Failed</c:when>
                                                                <c:when test="${fn:toLowerCase(t.status) == 'cancelled'}">Cancelled</c:when>
                                                                <c:otherwise>${t.status}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <span class="payment-badge
                                                              <c:if test='${t.transactionType == "Charge Payment"}'>charge-payment</c:if>
                                                              <c:if test='${t.transactionType == "Subscription Payment"}'>subscription-payment</c:if>
                                                              <c:if test='${t.transactionType == "WALLET_TOPUP" || t.transactionType == "Wallet Topup"}'>wallet-topup</c:if>
                                                              <c:if test='${t.transactionType == "Booking"}'>booking</c:if>
                                                              <c:if test='${t.transactionType == "Cash Topup"}'>cash-topup</c:if>
                                                              <c:if test='${t.transactionType == "Booking Refund"}'>booking-refund</c:if>">

                                                              <c:choose>
                                                                  <c:when test='${t.transactionType == "Charge Payment"}'>Charge Payment</c:when>
                                                                  <c:when test='${t.transactionType == "Subscription Payment"}'>Subscription Payment</c:when>
                                                                  <c:when test='${t.transactionType == "WALLET_TOPUP" || t.transactionType == "Wallet Topup"}'>Wallet Topup</c:when>
                                                                  <c:when test='${t.transactionType == "Booking"}'>Booking</c:when>
                                                                  <c:when test='${t.transactionType == "Cash Topup"}'>Cash Topup</c:when>
                                                                  <c:when test='${t.transactionType == "Booking Refund"}'>Booking Refund</c:when>

                                                                  <c:otherwise>${t.transactionType}</c:otherwise>
                                                              </c:choose>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <button type="button" class="detail-btn"
                                                                data-id="${t.transactionId}"
                                                                data-invoicenumber="${not empty t.invoiceNumber ? t.invoiceNumber : '-'}"
                                                                data-createdat="<fmt:formatDate value='${t.createdAt}' pattern='dd/MM/yyyy HH:mm'/>"
                                                                data-amount="<fmt:formatNumber value='${t.amount}' pattern="#,### VND"/>"
                                                                data-walletbalancebefore="<c:choose><c:when test='${not empty t.walletBalanceBefore}'><fmt:formatNumber value='${t.walletBalanceBefore}' pattern="#,### VND"/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                                data-walletbalanceafter="<c:choose><c:when test='${not empty t.walletBalanceAfter}'><fmt:formatNumber value='${t.walletBalanceAfter}' pattern="#,### VND"/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                                data-transactiontype="<c:choose>
                                                                    <c:when test='${t.transactionType == "CHARGE_PAYMENT" || t.transactionType == "Charge Payment"}'>Charge Payment</c:when>
                                                                    <c:when test='${t.transactionType == "SUBSCRIPTION_PAYMENT" || t.transactionType == "Subscription Payment"}'>Subscription Payment</c:when>
                                                                    <c:when test='${t.transactionType == "WALLET_TOPUP" || t.transactionType == "Wallet Topup"}'>Wallet Topup</c:when>
                                                                    <c:when test='${t.transactionType == "Booking"}'>Booking</c:when>
                                                                    <c:when test='${t.transactionType == "CASH_TOPUP" || t.transactionType == "Cash Topup"}'>Cash Topup</c:when>
                                                                    <c:when test='${t.transactionType == "BOOKING_REFUND" || t.transactionType == "Booking Refund"}'>Booking Refund</c:when>
                                                                    <c:otherwise>${t.transactionType}</c:otherwise>
                                                                </c:choose>"
                                                                data-status="<c:choose>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "completed"}'>Completed</c:when>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "pending"}'>Pending</c:when>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "failed"}'>Failed</c:when>
                                                                    <c:when test='${fn:toLowerCase(t.status) == "cancelled"}'>Cancelled</c:when>
                                                                    <c:otherwise>${t.status}</c:otherwise>
                                                                </c:choose>"
                                                                data-stationname="${not empty t.stationName ? t.stationName : '-'}"
                                                                data-stationaddress="${not empty t.stationAddress ? t.stationAddress : '-'}"
                                                                data-polechargingtype="<c:if test='${not empty t.poleName and not empty t.chargingType}'>${t.poleName} / ${t.chargingType}</c:if>"
                                                                data-licenseplate="${not empty t.licensePlate ? t.licensePlate : '-'}"
                                                                data-vehicleinfo="<c:if test='${not empty t.vehicleBrand and not empty t.vehicleModel}'>${t.vehicleBrand} ${t.vehicleModel}</c:if>"
                                                                data-energydeliveredkwh="<c:if test='${not empty t.energyDeliveredKWH}'><fmt:formatNumber value='${t.energyDeliveredKWH}' type='number' minFractionDigits='2' maxFractionDigits='2'/> kWh</c:if>"
                                                                data-userfullname="${not empty t.userFullName ? t.userFullName : '-'}"
                                                                data-freeKWhUsed="<c:if test='${not empty t.freeKWhUsed}'><fmt:formatNumber value='${t.freeKWhUsed}' type='number' minFractionDigits='2' maxFractionDigits='2'/></c:if>"
                                                                data-subscriptionName="${not empty t.subscriptionPlanName ? t.subscriptionPlanName : ''}"
                                                                onclick="openModal(this)">
                                                            <i class='bx bx-receipt'></i> Details & Bill
                                                        </button>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="6" class="empty-state">
                                                    <i class='bx bx-wallet'></i>
                                                    <p>No Transaction Data</p>
                                                    <small>Make your first electric charging transaction!</small>
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>

                        <!-- Mobile Cards -->
                        <div class="transaction-cards">
                            <c:choose>
                                <c:when test="${not empty requestScope.transactions}">
                                    <c:forEach var="t" items="${requestScope.transactions}">
                                        <div class="transaction-card" data-status="${fn:toLowerCase(t.status)}">
                                            <div class="card-header">
                                                <span class="card-date">
                                                    <fmt:formatDate value="${t.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                                </span>
                                                <span class="status-badge ${fn:toLowerCase(t.status)}">
                                                    <c:choose>
                                                        <c:when test="${fn:toLowerCase(t.status) == 'completed'}">✓ DONE</c:when>
                                                        <c:when test="${fn:toLowerCase(t.status) == 'pending'}">⏳ WAIT</c:when>
                                                        <c:when test="${fn:toLowerCase(t.status) == 'failed'}">✗ FAIL</c:when>
                                                        <c:when test="${fn:toLowerCase(t.status) == 'cancelled'}">⊘ CANCEL</c:when>
                                                    </c:choose>
                                                </span>
                                            </div>

                                            <div class="card-body">
                                                <div class="card-row">
                                                    <span class="card-label">Type:</span>
                                                    <span class="payment-badge
                                                          <c:if test='${t.transactionType == "CHARGE_PAYMENT" || t.transactionType == "Charge Payment"}'>charge-payment</c:if>
                                                          <c:if test='${t.transactionType == "SUBSCRIPTION_PAYMENT" || t.transactionType == "Subscription Payment"}'>subscription-payment</c:if>
                                                          <c:if test='${t.transactionType == "WALLET_TOPUP" || t.transactionType == "Wallet Topup"}'>wallet-topup</c:if>
                                                          <c:if test='${t.transactionType == "Booking"}'>booking</c:if>
                                                          <c:if test='${t.transactionType == "CASH_TOPUP" || t.transactionType == "Cash Topup"}'>cash-topup</c:if>>
                                                          <c:if test='${t.transactionType == "BOOKING_REFUND" || t.transactionType == "Booking Refund"}'>booking-refund</c:if>">

                                                          <c:choose>
                                                              <c:when test='${t.transactionType == "CHARGE_PAYMENT" || t.transactionType == "Charge Payment"}'>Charge</c:when>
                                                              <c:when test='${t.transactionType == "SUBSCRIPTION_PAYMENT" || t.transactionType == "Subscription Payment"}'>Sub</c:when>
                                                              <c:when test='${t.transactionType == "WALLET_TOPUP" || t.transactionType == "Wallet Topup"}'>Wallet</c:when>
                                                              <c:when test='${t.transactionType == "Booking"}'>Book</c:when>
                                                              <c:when test='${t.transactionType == "CASH_TOPUP" || t.transactionType == "Cash Topup"}'>Cash</c:when>
                                                              <c:when test='${t.transactionType == "BOOKING_REFUND" || t.transactionType == "Booking Refund"}'>Refund</c:when>

                                                          </c:choose>
                                                    </span>
                                                </div>

                                                <div class="card-row">
                                                    <span class="card-label">Amount:</span>
                                                    <span class="card-amount">
                                                        <%-- Thêm dấu + hoặc - dựa vào loại giao dịch --%>
                                                        <c:choose>
                                                            <c:when test="${t.transactionType == 'Wallet Topup' || t.transactionType == 'WALLET_TOPUP' || 
                                                                            t.transactionType == 'Cash Topup' || t.transactionType == 'CASH_TOPUP' || 
                                                                            t.transactionType == 'Booking Refund' || t.transactionType == 'BOOKING_REFUND'}">
                                                                    <span style="color: #10b981;">+</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span style="color: #ef4444;">-</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <fmt:formatNumber value="${t.amount}" pattern="#,### VND"/>
                                                    </span>
                                                </div>

                                                <c:if test="${not empty t.walletBalanceAfter}">
                                                    <div class="card-row">
                                                        <span class="card-label">Balance After:</span>
                                                        <span class="card-value">
                                                            <fmt:formatNumber value="${t.walletBalanceAfter}" pattern="#,### VND"/>
                                                        </span>
                                                    </div>
                                                </c:if>
                                            </div>

                                            <div class="card-footer">
                                                <button type="button" class="detail-btn"
                                                        data-id="${t.transactionId}"
                                                        data-invoicenumber="${not empty t.invoiceNumber ? t.invoiceNumber : '-'}"
                                                        data-createdat="<fmt:formatDate value='${t.createdAt}' pattern='dd/MM/yyyy HH:mm'/>"
                                                        data-amount="<fmt:formatNumber value='${t.amount}' pattern="#,### VND"/>"
                                                        data-walletbalancebefore="<c:choose><c:when test='${not empty t.walletBalanceBefore}'><fmt:formatNumber value='${t.walletBalanceBefore}' pattern="#,### VND"/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                        data-walletbalanceafter="<c:choose><c:when test='${not empty t.walletBalanceAfter}'><fmt:formatNumber value='${t.walletBalanceAfter}' pattern="#,### VND"/></c:when><c:otherwise>-</c:otherwise></c:choose>"
                                                        data-transactiontype="<c:choose>
                                                            <c:when test='${t.transactionType == "CHARGE_PAYMENT" || t.transactionType == "Charge Payment"}'>Charge Payment</c:when>
                                                            <c:when test='${t.transactionType == "SUBSCRIPTION_PAYMENT" || t.transactionType == "Subscription Payment"}'>Subscription Payment</c:when>
                                                            <c:when test='${t.transactionType == "WALLET_TOPUP" || t.transactionType == "Wallet Topup"}'>Wallet Topup</c:when>
                                                            <c:otherwise>${t.transactionType}</c:otherwise>
                                                        </c:choose>"
                                                        data-status="<c:choose>
                                                            <c:when test='${fn:toLowerCase(t.status) == "completed"}'>Completed</c:when>
                                                            <c:when test='${fn:toLowerCase(t.status) == "pending"}'>Pending</c:when>
                                                            <c:when test='${fn:toLowerCase(t.status) == "failed"}'>Failed</c:when>
                                                            <c:when test='${fn:toLowerCase(t.status) == "cancelled"}'>Cancelled</c:when>
                                                            <c:otherwise>${t.status}</c:otherwise>
                                                        </c:choose>"
                                                        data-stationname="${not empty t.stationName ? t.stationName : '-'}"
                                                        data-stationaddress="${not empty t.stationAddress ? t.stationAddress : '-'}"
                                                        data-polechargingtype="<c:if test='${not empty t.poleName and not empty t.chargingType}'>${t.poleName} / ${t.chargingType}</c:if>"
                                                        data-licenseplate="${not empty t.licensePlate ? t.licensePlate : '-'}"
                                                        data-vehicleinfo="<c:if test='${not empty t.vehicleBrand and not empty t.vehicleModel}'>${t.vehicleBrand} ${t.vehicleModel}</c:if>"
                                                        data-energydeliveredkwh="<c:if test='${not empty t.energyDeliveredKWH}'><fmt:formatNumber value='${t.energyDeliveredKWH}' type='number' minFractionDigits='2' maxFractionDigits='2'/> kWh</c:if>"
                                                        data-userfullname="${not empty t.userFullName ? t.userFullName : '-'}"
                                                        data-freeKWhUsed="<c:if test='${not empty t.freeKWhUsed}'><fmt:formatNumber value='${t.freeKWhUsed}' type='number' minFractionDigits='2' maxFractionDigits='2'/></c:if>"
                                                        data-subscriptionName="${not empty t.subscriptionPlanName ? t.subscriptionPlanName : ''}"
                                                        onclick="openModal(this)">
                                                    <i class='bx bx-receipt'></i> View Details & Bill
                                                </button>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <div class="empty-state">
                                        <i class='bx bx-wallet'></i>
                                        <p>No Transaction Data</p>
                                        <small>Make your first electric charging transaction!</small>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- Pagination -->
                        <c:if test="${totalPages > 1}">
                            <div class="pagination-container">
                                <div class="pagination-info">
                                    Showing page ${currentPage} of ${totalPages} 
                                    (${totalTransactions} transactions)
                                </div>

                                <div class="pagination-controls">
                                    <c:choose>
                                        <c:when test="${isFilteredByType eq true and not empty transactionType}">
                                            <c:set var="baseUrl" value="TransactionController?action=filterByType&transactionType=${transactionType}" />
                                        </c:when>
                                        <c:when test="${isFiltered eq true and not empty fromDate and not empty toDate}">
                                            <c:set var="baseUrl" value="TransactionController?action=filterByDate&fromDate=${fromDate}&toDate=${toDate}" />
                                        </c:when>
                                        <c:otherwise>
                                            <c:set var="baseUrl" value="TransactionController?action=view" />
                                        </c:otherwise>
                                    </c:choose>

                                    <c:if test="${currentPage > 1}">
                                        <a href="${baseUrl}&page=1" class="page-btn">
                                            <i class='bx bx-chevrons-left'></i>
                                        </a>
                                        <a href="${baseUrl}&page=${currentPage - 1}" class="page-btn">
                                            <i class='bx bx-chevron-left'></i>
                                        </a>
                                    </c:if>

                                    <c:forEach begin="${currentPage - 2 < 1 ? 1 : currentPage - 2}" 
                                               end="${currentPage + 2 > totalPages ? totalPages : currentPage + 2}" 
                                               var="i">
                                        <a href="${baseUrl}&page=${i}" 
                                           class="page-btn ${i == currentPage ? 'active' : ''}">
                                            ${i}
                                        </a>
                                    </c:forEach>

                                    <c:if test="${currentPage < totalPages}">
                                        <a href="${baseUrl}&page=${currentPage + 1}" class="page-btn">
                                            <i class='bx bx-chevron-right'></i>
                                        </a>
                                        <a href="${baseUrl}&page=${totalPages}" class="page-btn">
                                            <i class='bx bx-chevrons-right'></i>
                                        </a>
                                    </c:if>
                                </div>

                                <div class="jump-to-page">
                                    <span>Go to page:</span>
                                    <input type="number" 
                                           id="jumpPageInput" 
                                           min="1" 
                                           max="${totalPages}" 
                                           value="${currentPage}"
                                           onkeypress="if (event.key === 'Enter')
                                                       jumpToPage()">
                                    <button onclick="jumpToPage()" class="jump-btn">Go</button>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>

            <!-- Modal popup -->
            <div id="transactionModal" class="modal">
                <div class="modal-content">
                    <button class="close-btn" onclick="closeModal()"></button>

                    <div class="modal-header">
                        <h3 class="modal-title"><i class='bx bx-receipt'></i> Transaction Details</h3>

                        <div class="switch-container">
                            <div class="switch-toggle">
                                <div class="switch-slider" id="switchSlider"></div>
                                <button class="switch-option active" id="detailBtn" onclick="switchToDetail()">Detail</button>
                                <button class="switch-option" id="billBtn" onclick="switchToBill()">Bill</button>
                            </div>
                        </div>
                    </div>

                    <!-- Detail Content -->
                    <div id="detailContent" class="detail-content active">
                        <div class="info-grid">
                            <div class="info-item">
                                <span class="info-label">Transaction ID</span>
                                <span class="info-value transaction-id" id="modalTransactionId">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Transaction Time</span>
                                <span class="info-value" id="modalCreatedAt">-</span>
                            </div>

                            <div class="info-item">
                                <span class="info-label">Transaction Type</span>
                                <span class="info-value" id="modalTransactionType">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Status</span>
                                <span class="info-value" id="modalStatus">-</span>
                            </div>

                            <div class="info-item" id="modalWalletBeforeP">
                                <span class="info-label">Wallet Before</span>
                                <span class="info-value" id="modalWalletBefore">-</span>
                            </div>
                            <div class="info-item" id="modalWalletAfterP">
                                <span class="info-label">Wallet After</span>
                                <span class="info-value" id="modalWalletAfter">-</span>
                            </div>

                            <div class="info-item" id="modalUserP">
                                <span class="info-label">Customer</span>
                                <span class="info-value" id="modalUserFullName">-</span>
                            </div>
                            <div class="info-item">
                                <span class="info-label">Total Amount</span>
                                <span class="info-value amount-highlight" id="modalAmount">-</span>
                            </div>

                            <div class="info-item" id="modalInvoiceP">
                                <span class="info-label">Invoice Number</span>
                                <span class="info-value transaction-id" id="modalInvoiceNumber">-</span>
                            </div>
                            <div class="info-item" id="modalStationP">
                                <span class="info-label">Charging Station</span>
                                <span class="info-value" id="modalStationName">-</span>
                            </div>
                            <div class="info-item" id="modalStationAddressP">
                                <span class="info-label">Station Address</span>
                                <span class="info-value" id="modalStationAddress">-</span>
                            </div>
                            <div class="info-item" id="modalPoleP">
                                <span class="info-label">Pole / Type</span>
                                <span class="info-value" id="modalPoleChargingType">-</span>
                            </div>
                            <div class="info-item" id="modalLicenseP">
                                <span class="info-label">License Plate</span>
                                <span class="info-value" id="modalLicensePlate">-</span>
                            </div>
                            <div class="info-item" id="modalVehicleP">
                                <span class="info-label">Vehicle</span>
                                <span class="info-value" id="modalVehicleInfo">-</span>
                            </div>
                            <div class="info-item" id="modalKwhP">
                                <span class="info-label">Energy (kWh)</span>
                                <span class="info-value" id="modalEnergyDeliveredKWH">-</span>
                            </div>
                            <div class="info-item" id="modalFreeKWhUsedP" style="display: none;">
                                <span class="info-label" style="color: #10b981; font-weight: 600;">
                                    <i class='bx bx-bolt'></i> Sub kWh Used
                                </span>
                                <span class="info-value" id="modalFreeKWhUsed" style="color: #10b981; font-weight: 600;">-</span>
                            </div>
                        </div>
                    </div>

                    <!-- Bill Content -->
                    <div id="billContent" class="bill-content">
                        <div class="bill-summary">
                            <div class="bill-row">
                                <span class="bill-label">Transaction ID</span>
                                <span class="bill-value transaction-id" id="billTransactionId">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Invoice Number</span>
                                <span class="bill-value transaction-id" id="billInvoiceNumber">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Time</span>
                                <span class="bill-value" id="billCreatedAt">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Payment Method</span>
                                <span class="bill-value" id="billTransactionType">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Status</span>
                                <span class="bill-value" id="billStatus">-</span>
                            </div>
                            <div class="bill-row">
                                <span class="bill-label">Total Amount</span>
                                <span class="bill-value amount-highlight" id="billAmount">-</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            let timer;
            document.querySelectorAll('#startDate, #endDate').forEach(input => {
                input.addEventListener('change', function () {
                    clearTimeout(timer);
                    timer = setTimeout(() => {
                        document.getElementById('dateFilterForm').submit();
                    }, 800);
                });
            });

            let currentStatusFilter = 'all';

            function filterTransactions(status) {
                currentStatusFilter = status;
                const tableRows = document.querySelectorAll('.transaction-row');
                const cardRows = document.querySelectorAll('.transaction-card');

                [tableRows, cardRows].forEach(rows => {
                    rows.forEach(row => {
                        const rowStatus = row.dataset.status.toLowerCase();
                        const matchesStatus = currentStatusFilter === 'all' || rowStatus === currentStatusFilter;
                        row.style.display = matchesStatus ? '' : 'none';
                    });
                });
            }

            function filterTransactionsByType(type) {
                // Map display name to database value
                // Database có thể lưu nhiều format khác nhau, cần map chính xác
                const typeMapping = {
                    'all': 'all',
                    'Charge Payment': 'Charge Payment', // Có thể là 'Charge Payment' hoặc 'CHARGE_PAYMENT'
                    'Subscription Payment': 'Subscription Payment',
                    'Wallet Topup': 'WALLET_TOPUP', // Database lưu là WALLET_TOPUP (viết hoa, có underscore)
                    'Cash Topup': 'Cash Topup', // Database lưu là 'Cash Topup' (có khoảng trắng)
                    'Booking': 'Booking',
                    'Booking Refund': 'Booking Refund'
                };

                const dbType = typeMapping[type] || type;

                // Gọi server-side filter
                const urlParams = new URLSearchParams(window.location.search);

                // Build URL with transaction type filter
                let url = 'TransactionController?action=filterByType&transactionType=' + encodeURIComponent(dbType);

                // Preserve date filter if exists
                const fromDate = urlParams.get('fromDate');
                const toDate = urlParams.get('toDate');
                if (fromDate && toDate) {
                    url += '&fromDate=' + encodeURIComponent(fromDate) + '&toDate=' + encodeURIComponent(toDate);
                }

                window.location.href = url;
            }

//            function openModal(button) {
//                document.getElementById("transactionModal").style.display = "block";
//                switchToDetail();
//
//                setInnerText("modalTransactionId", button.dataset.id.substring(0, 8));
//                setInnerText("modalCreatedAt", button.dataset.createdat);
//                setInnerText("modalAmount", button.dataset.amount);
//                setInnerText("modalTransactionType", button.dataset.transactiontype);
//                setInnerText("modalStatus", button.dataset.status);
//
//                toggleField("modalInvoiceP", "modalInvoiceNumber", button.dataset.invoicenumber);
//                toggleField("modalUserP", "modalUserFullName", button.dataset.userfullname);
//                toggleField("modalWalletBeforeP", "modalWalletBefore", button.dataset.walletbalancebefore);
//                toggleField("modalWalletAfterP", "modalWalletAfter", button.dataset.walletbalanceafter);
//                toggleField("modalStationP", "modalStationName", button.dataset.stationname);
//                toggleField("modalStationAddressP", "modalStationAddress", button.dataset.stationaddress);
//                toggleField("modalPoleP", "modalPoleChargingType", button.dataset.polechargingtype);
//                toggleField("modalLicenseP", "modalLicensePlate", button.dataset.licenseplate);
//                toggleField("modalVehicleP", "modalVehicleInfo", button.dataset.vehicleinfo);
//                toggleField("modalKwhP", "modalEnergyDeliveredKWH", button.dataset.energydeliveredkwh);
//
//                const freeKWhUsed = button.dataset.freekwhused;
//                const subscriptionName = button.dataset.subscriptionname;
//                if (freeKWhUsed && freeKWhUsed.trim() !== '' && parseFloat(freeKWhUsed) > 0) {
//                    const displayText = freeKWhUsed + ' kWh' + (subscriptionName ? ' (' + subscriptionName + ')' : '');
//                    document.getElementById("modalFreeKWhUsed").innerText = displayText;
//                    document.getElementById("modalFreeKWhUsedP").style.display = "flex";
//                } else {
//                    document.getElementById("modalFreeKWhUsedP").style.display = "none";
//                }
//
//                setInnerText("billTransactionId", button.dataset.id.substring(0, 8));
//                setInnerText("billInvoiceNumber", button.dataset.invoicenumber);
//                setInnerText("billCreatedAt", button.dataset.createdat);
//                setInnerText("billAmount", button.dataset.amount);
//                setInnerText("billStatus", button.dataset.status);
//                setInnerText("billTransactionType", button.dataset.transactiontype);
//
//                const transactionType = button.dataset.transactiontype.toUpperCase().trim();
//                const billInvoiceRow = document.getElementById("billInvoiceNumber").closest(".bill-row");
//                billInvoiceRow.style.display = (transactionType === "WALLET TOPUP" || transactionType === "CASH TOPUP" || transactionType === "BOOKING REFUND" || transactionType === "BOOKING") ? "none" : "flex";
//            }
            function openModal(button) {
                document.getElementById("transactionModal").style.display = "block";
                switchToDetail();

                setInnerText("modalTransactionId", button.dataset.id.substring(0, 8));
                setInnerText("modalCreatedAt", button.dataset.createdat);

                // ✅ THÊM DẤU +/- CHO MODAL AMOUNT
                const transactionType = button.dataset.transactiontype.toUpperCase().trim();
                const amount = button.dataset.amount;

                // Kiểm tra xem có phải loại giao dịch NHẬN TIỀN không
                const isIncome = transactionType.includes('WALLET TOPUP') ||
                        transactionType.includes('CASH TOPUP') ||
                        transactionType.includes('BOOKING REFUND');

                const sign = isIncome ? '+' : '-';
                const signColor = isIncome ? '#10b981' : '#ef4444';

                // Set HTML với dấu +/- có màu
                document.getElementById("modalAmount").innerHTML =
                        '<span style="color: ' + signColor + '; font-weight: 700;">' + sign + '</span> ' + amount;

                setInnerText("modalTransactionType", button.dataset.transactiontype);
                setInnerText("modalStatus", button.dataset.status);

                toggleField("modalInvoiceP", "modalInvoiceNumber", button.dataset.invoicenumber);
                toggleField("modalUserP", "modalUserFullName", button.dataset.userfullname);
                toggleField("modalWalletBeforeP", "modalWalletBefore", button.dataset.walletbalancebefore);
                toggleField("modalWalletAfterP", "modalWalletAfter", button.dataset.walletbalanceafter);
                toggleField("modalStationP", "modalStationName", button.dataset.stationname);
                toggleField("modalStationAddressP", "modalStationAddress", button.dataset.stationaddress);
                toggleField("modalPoleP", "modalPoleChargingType", button.dataset.polechargingtype);
                toggleField("modalLicenseP", "modalLicensePlate", button.dataset.licenseplate);
                toggleField("modalVehicleP", "modalVehicleInfo", button.dataset.vehicleinfo);
                toggleField("modalKwhP", "modalEnergyDeliveredKWH", button.dataset.energydeliveredkwh);

                const freeKWhUsed = button.dataset.freekwhused;
                const subscriptionName = button.dataset.subscriptionname;
                if (freeKWhUsed && freeKWhUsed.trim() !== '' && parseFloat(freeKWhUsed) > 0) {
                    const displayText = freeKWhUsed + ' kWh' + (subscriptionName ? ' (' + subscriptionName + ')' : '');
                    document.getElementById("modalFreeKWhUsed").innerText = displayText;
                    document.getElementById("modalFreeKWhUsedP").style.display = "flex";
                } else {
                    document.getElementById("modalFreeKWhUsedP").style.display = "none";
                }

                setInnerText("billTransactionId", button.dataset.id.substring(0, 8));
                setInnerText("billInvoiceNumber", button.dataset.invoicenumber);
                setInnerText("billCreatedAt", button.dataset.createdat);

                // ✅ THÊM DẤU +/- CHO BILL AMOUNT
                document.getElementById("billAmount").innerHTML =
                        '<span style="color: ' + signColor + '; font-weight: 700;">' + sign + '</span> ' + amount;
                setInnerText("billStatus", button.dataset.status);
                setInnerText("billTransactionType", button.dataset.transactiontype);

                const billInvoiceRow = document.getElementById("billInvoiceNumber").closest(".bill-row");
                billInvoiceRow.style.display = (transactionType === "WALLET TOPUP" || transactionType === "CASH TOPUP" || transactionType === "BOOKING REFUND" || transactionType === "BOOKING") ? "none" : "flex";
            }
            
            function toggleField(parentId, valueId, data) {
                const parent = document.getElementById(parentId);
                const valueElement = document.getElementById(valueId);
                if (data && data.trim() !== '' && data !== '-' && data !== 'null' && data !== 'undefined') {
                    valueElement.innerText = data.replace(/\s+/g, ' ').trim();
                    parent.style.display = "flex";
                } else {
                    parent.style.display = "none";
                }
            }

            function setInnerText(id, value) {
                document.getElementById(id).innerText = (value || '-').trim();
            }

            function closeModal() {
                document.getElementById("transactionModal").style.display = "none";
            }

            function switchToDetail() {
                document.getElementById('detailBtn').classList.add('active');
                document.getElementById('billBtn').classList.remove('active');
                document.getElementById('switchSlider').classList.remove('bill');
                document.getElementById('detailContent').classList.add('active');
                document.getElementById('billContent').classList.remove('active');
            }

            function switchToBill() {
                document.getElementById('detailBtn').classList.remove('active');
                document.getElementById('billBtn').classList.add('active');
                document.getElementById('switchSlider').classList.add('bill');
                document.getElementById('detailContent').classList.remove('active');
                document.getElementById('billContent').classList.add('active');
            }

            window.onclick = function (event) {
                const modal = document.getElementById('transactionModal');
                if (event.target == modal)
                    closeModal();
            }

            document.addEventListener('DOMContentLoaded', function () {
            <c:if test="${not empty SUCCESS}">
                showToast('Success', '${SUCCESS}', 'success');
            </c:if>
            <c:if test="${not empty ERROR}">
                showToast('Error', '${ERROR}', 'error');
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
                        '<div class="toast-icon ' + (type === 'error' ? 'error' : '') + '">' + iconSvg + '</div>' +
                        '<div class="toast-content">' +
                        '<p class="toast-title">' + title + '</p>' +
                        (message ? '<p class="toast-message">' + message + '</p>' : '') +
                        '</div>' +
                        '<button type="button" class="toast-close" onclick="hideToast(\'' + toastId + '\')">' +
                        '<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/></svg>' +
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
                    setTimeout(() => toast.remove(), 300);
                }
            }

            function jumpToPage() {
                const input = document.getElementById('jumpPageInput');
                const page = parseInt(input.value);
                const maxPage = ${totalPages};

                if (page >= 1 && page <= maxPage) {
                    const isFilteredByType = ${not empty isFilteredByType and isFilteredByType};
                    const isFiltered = ${not empty isFiltered and isFiltered};
                    const transactionType = '${not empty transactionType ? transactionType : ""}';
                    const fromDate = '${not empty fromDate ? fromDate : ""}';
                    const toDate = '${not empty toDate ? toDate : ""}';

                    let url = 'TransactionController?';
                    if (isFilteredByType && transactionType) {
                        url += 'action=filterByType&transactionType=' + encodeURIComponent(transactionType) + '&page=' + page;
                    } else if (isFiltered && fromDate && toDate) {
                        url += 'action=filterByDate&fromDate=' + fromDate + '&toDate=' + toDate + '&page=' + page;
                    } else {
                        url += 'action=view&page=' + page;
                    }
                    window.location.href = url;
                } else {
                    showToast('Invalid Page', 'Please enter a page number between 1 and ' + maxPage, 'error');
                }
            }
        </script>
    </body>
</html>
