<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User information</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/css/fe.css">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        
        <!-- Select2 for enhanced dropdowns -->
        <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
        
        <!-- Profile-specific styles not in fe.css -->
        <style>
            /* Profile-specific enhancements */
            .user-role {
                color: #6b7280;
                font-size: 11px;
                margin: 4px 0 8px 0;
            }

            .vip-badge {
                background: linear-gradient(135deg, #f97316, #ea580c);
                color: white;
                padding: 4px 12px;
                border-radius: 16px;
                font-size: 12px;
                font-weight: 500;
                display: inline-block;
                margin-bottom: 8px;
            }
            
            /* Enhanced stat icon colors */
            .stat-icon.energy {
                background: #fef3c7;
                color: #d97706;
            }

            .stat-icon.sessions {
                background: #dbeafe;
                color: #2563eb;
            }

            .stat-icon.time {
                background: #e0e7ff;
                color: #6366f1;
            }
            
            /* Clickable status badge */
            .status-badge.clickable-badge {
                cursor: pointer;
                transition: all 0.2s ease;
                user-select: none;
            }

            .status-badge.clickable-badge:hover {
                transform: scale(1.05);
                box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            }

            .status-badge.default:hover {
                background: #a7f3d0;
            }

            .status-badge.non-default:hover {
                background: #fca5a5;
            }
            
            /* Radio group styling */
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
            
            /* Form sections for profile edit */
            .form-section {
                margin-bottom: 24px;
            }
            
            .form-section h4 {
                margin: 0 0 12px 0;
                color: #374151;
                border-bottom: 1px solid #e5e7eb;
                padding-bottom: 8px;
            }
            
            /* CCCD preview styles */
            #cccdEditPreview {
                display: none;
                margin-top: 16px;
            }
            
            #frontPreviewContainer,
            #backPreviewContainer {
                display: none;
                text-align: center;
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
                                <button class="avatar-edit-btn" id="avatarEditBtn" onclick="openModal('uploadAvatarModal')">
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

                        <button id="editProfileBtn" class="edit-profile-btn">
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
                            <button id="addVehicleBtn" class="add-vehicle-btn">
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
                                                <button class="action-btn" onclick="showEditForm('${vehicle.vehicleId}')">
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

                                        <div id="editForm_${vehicle.vehicleId}"
                                             class="edit-vehicle-form">
                                            <form
                                                action="${pageContext.request.contextPath}/MainController"
                                                method="post">
                                                <input type="hidden" name="action"
                                                       value="updateVehicle">
                                                <input type="hidden" name="vehicleId"
                                                       value="${vehicle.vehicleId}">
                                                <input type="hidden" name="userId"
                                                       value="${sessionScope.user.userId}">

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
                                            <p style="margin: 0; color: #6b7280; font-size: 14px;">Your identity has not been verified.</p>
                                        </div>
                                        <div style="display: flex; gap: 12px;">
                                            <c:if test="${sessionScope.user.cccdFront != null}">
                                                <img src="${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=front" 
                                                     alt="CCCD Front" 
                                                     style="width: 80px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;"
                                                     onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=front', 'CCCD Front')"
                                                     title="Click to view full size">
                                            </c:if>
                                            <c:if test="${sessionScope.user.cccdBack != null}">
                                                <img src="${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=back" 
                                                     alt="CCCD Back" 
                                                     style="width: 80px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;"
                                                     onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=back', 'CCCD Back')"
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

                </div>
            </div>
        </div>

        <div id="editProfileModal" class="modal">
            <div class="modal-content" style="width: 600px; max-height: 90vh; overflow-y: auto;">
                <span class="close-btn" onclick="closeModal('editProfileModal')">&times;</span>
                <h3>Edit Personal Information</h3>
                <form action="${pageContext.request.contextPath}/UpdateController" method="post" 
                      class="modal-form" enctype="multipart/form-data" onsubmit="return validateProfileForm()">

                    <div class="form-section">
                        <h4 style="margin: 0 0 12px 0; color: #374151; border-bottom: 1px solid #e5e7eb; padding-bottom: 8px;">Basic Information</h4>
                        <div>
                            <label>Full Name:</label>
                            <input type="text" name="fullName" id="editFullName" value="${sessionScope.user.fullName}" required>
                            <div id="fullNameError" class="error-text" style="display: none;"></div>
                        </div>
                        <div>
                            <label>Phone Number:</label>
                            <input type="tel" name="phoneNumber" id="editPhoneNumber" value="${sessionScope.user.phoneNumber}" required>
                            <div id="phoneError" class="error-text" style="display: none;"></div>
                        </div>
                        <div>
                            <label>Email:</label>
                            <input type="email" name="email" id="editEmail" value="${sessionScope.user.email}" readonly style="background-color: #f3f4f6; cursor: not-allowed;">
                            <div id="emailError" class="error-text" style="display: none;"></div>
                            <small style="color: #6b7280;">Email cannot be changed</small>
                        </div>
                    </div>

                    <div class="form-section" style="margin-top: 24px;">
                        <h4 style="margin: 0 0 12px 0; color: #374151; border-bottom: 1px solid #e5e7eb; padding-bottom: 8px;">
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
                                            <img src="${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=front" alt="Current CCCD Front" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;" onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=front', 'Current CCCD Front')">
                                            <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">Front</p>
                                        </div>
                                    </c:if>
                                    <c:if test="${sessionScope.user.cccdBack != null}">
                                        <div style="text-align: center;">
                                            <img src="${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=back" alt="Current CCCD Back" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb; cursor: pointer;" onclick="showImageModal('${pageContext.request.contextPath}/ViewCCCD?userId=${sessionScope.user.userId}&type=back', 'Current CCCD Back')">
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
                        <div id="cccdEditPreview" style="display: none; margin-top: 16px;">
                            <p style="margin: 0 0 8px 0; font-weight: 500; color: #374151;">New Images Preview:</p>
                            <div style="display: flex; gap: 12px;">
                                <div id="frontPreviewContainer" style="display: none; text-align: center;">
                                    <img id="editFrontPreview" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb;">
                                    <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">New Front</p>
                                </div>
                                <div id="backPreviewContainer" style="display: none; text-align: center;">
                                    <img id="editBackPreview" style="width: 120px; height: 75px; object-fit: cover; border-radius: 8px; border: 1px solid #e5e7eb;">
                                    <p style="margin: 4px 0 0 0; font-size: 12px; color: #6b7280;">New Back</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <button type="submit" class="modal-submit-btn" style="margin-top: 24px;">
                        Save Changes
                    </button>
                </form>
            </div>
        </div>

        <div id="addVehicleModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('addVehicleModal')">&times;</span>
                <h3>Add New Vehicle</h3>
                <form action="${pageContext.request.contextPath}/MainController" method="post" class="modal-form">
                    <input type="hidden" name="action" value="addVehicle">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">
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
                    <div>
                        <label>Model:</label>
                        <input type="text" name="modelName" required>
                    </div>
                    <div>
                        <label>Battery Capacity (kWh):</label>
                        <input type="number" step="0.01" name="batteryCapacityKWH" required>
                    </div>
                    <div>
                        <label>Maximum AC Charging Power (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_AC" placeholder="maximum the vehicle can charge on AC">
                    </div>
                    <div>
                        <label>Maximum DC Charging Power (kW):</label>
                        <input type="number" step="0.01" name="maxChargingPowerKW_DC" placeholder="maximum the vehicle can charge on DC">
                    </div>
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

        <div id="imageViewModal" class="modal">
            <div class="modal-content" style="text-align: center; width: auto; max-width: 800px;">
                <span class="close-btn" onclick="closeModal('imageViewModal')">&times;</span>
                <h3 id="imageTitle" style="margin-bottom: 20px;">Image</h3>
                <img id="fullImage" src="" alt="Full size image" style="max-width: 100%; max-height: 70vh; border-radius: 8px;">
            </div>
        </div>

        <script>
            // Show/hide vehicle edit forms
            function showEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'block';
            }

            function hideEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'none';
            }

            // --- VALIDATION FUNCTIONS (FIXED) ---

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

            // 🛠️ FIXED: This function now works correctly with the onsubmit event.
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

                return isValid; // Return true to submit, false to stop.
            }

            // --- EVENT LISTENERS ---

            document.addEventListener('DOMContentLoaded', function () {
                // Main buttons
                document.getElementById('addVehicleBtn').onclick = () => openModal('addVehicleModal');
                document.getElementById('editProfileBtn').onclick = () => openModal('editProfileModal');

                // Real-time phone number formatting
                const phoneInput = document.getElementById('editPhoneNumber');
                if (phoneInput) {
                    phoneInput.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\D/g, ''); // Allow only digits
                        if (value.length > 10) {
                            value = value.substring(0, 10);
                        }
                        e.target.value = value;
                    });
                }

                // --- SELECT2 INITIALIZATION FOR CONNECTORS ---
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

            // --- DYNAMIC FORM SUBMISSIONS ---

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

            // Function to show the image modal
            function showImageModal(imageSrc, title) {
                document.getElementById('fullImage').src = imageSrc;
                document.getElementById('imageTitle').textContent = title;
                openModal('imageViewModal');
            }
        </script>
    </body>
</html>
