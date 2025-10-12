<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User information</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/fe/style.css?v=2.0">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="app-container">
            <!-- Sidebar -->
            <c:set var="activePage" value="profile" scope="request"/>
            <%@ include file="profile-manage-sidebar.jsp" %>
            
            <div class="main-content">
                <div class="content-wrapper">

                    <!-- Success/Error Messages -->
                    <c:if test="${not empty error}">
                        <div class="error-msg">${error}</div>
                    </c:if>
                    <c:if test="${not empty SUCCESS}">
                        <div class="success-msg">${SUCCESS}</div>
                    </c:if>

                    <!-- Profile Header -->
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

                    <!-- Stats Cards -->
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

                    <!-- Vehicle Section -->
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
                                                <span class="status-badge ${vehicle.isDefault ? 'active' : 'maintenance'}">
                                                    ${vehicle.isDefault ? 'Active' : 'Maintenance'}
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

                                        <!-- Edit Form (Hidden) -->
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
                </div>
            </div>
        </div>

        <!-- Edit Profile Modal -->
        <div id="editProfileModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('editProfileModal')">&times;</span>
                <h3>Edit Personal Information</h3>
                <form action="${pageContext.request.contextPath}/UpdateController" method="post" class="modal-form" onsubmit="return validateProfileForm(event)">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <div class="form-group">
                        <label>Full Name:</label>
                        <input type="text" name="fullName" id="profileFullName" value="${sessionScope.user.fullName}" required maxlength="255">
                        <div class="error-text" id="fullNameError" style="color: #ef4444; font-size: 12px; display: none; margin-top: 4px;"></div>
                    </div>

                    <div class="form-group">
                        <label>Email:</label>
                        <input type="email" name="email" id="profileEmail" value="${sessionScope.user.email}" readonly required maxlength="255">
                        <div class="error-text" id="emailError" style="color: #ef4444; font-size: 12px; display: none; margin-top: 4px;"></div>
                    </div>

                    <div class="form-group">
                        <label>Phone Number:</label>
                        <input type="text" name="phoneNumber" id="profilePhone" value="${sessionScope.user.phoneNumber}" 
                               placeholder="e.g: 0123456789" required maxlength="10">
                        <div class="error-text" id="phoneError" style="color: #ef4444; font-size: 12px; display: none; margin-top: 4px;"></div>
                    </div>

                    <button type="submit" class="modal-submit-btn">Update Information</button>
                </form>
            </div>
        </div>

        <!-- Add Vehicle Modal -->
        <div id="addVehicleModal" class="modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeModal('addVehicleModal')">&times;</span>
                <h3>Add New Vehicle</h3>
                <form action="${pageContext.request.contextPath}/MainController" method="post" class="modal-form">
                    <input type="hidden" name="action" value="addVehicle">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">

                    <div class="modal-form-grid">
                        <div class="form-group">
                            <label>License Plate:</label>
                            <input type="text" name="licensePlate" required
                                   pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                                   title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
                        </div>

                        <div class="form-group">
                            <label>Brand:</label>
                            <input type="text" name="brandName" required>
                        </div>

                        <div class="form-group">
                            <label>Model:</label>
                            <input type="text" name="modelName" required>
                        </div>

                        <div class="form-group">
                            <label>Battery Capacity (kWh):</label>
                            <input type="number" step="0.01" name="batteryCapacityKWH" required>
                        </div>

                        <div class="form-group">
                            <label>AC Power (kW):</label>
                            <input type="number" step="0.01" name="maxChargingPowerKW_AC">
                        </div>

                        <div class="form-group">
                            <label>DC Power (kW):</label>
                            <input type="number" step="0.01" name="maxChargingPowerKW_DC">
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Supported Connectors:</label>
                        <textarea name="supportedConnectors" rows="2" placeholder="e.g: Type 2, CCS2"></textarea>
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
                <form id="uploadAvatarForm" enctype="multipart/form-data" class="modal-form">
                    <input type="hidden" name="userId" value="${sessionScope.user.userId}">
                    
                    <!-- Avatar Preview -->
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

        <script>
            // Validation functions
            function validateProfileForm(event) {
                event.preventDefault();
                clearErrors();

                const fullName = document.getElementById('profileFullName').value.trim();
                const email = document.getElementById('profileEmail').value.trim();
                const phone = document.getElementById('profilePhone').value.trim();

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
                    showError('phoneError', 'The phone number must have 10 digits and start with 0.');
                    isValid = false;
                }

                if (isValid) {
                    event.target.submit();
                }

                return false;
            }

            function showError(elementId, message) {
                const errorElement = document.getElementById(elementId);
                errorElement.textContent = message;
                errorElement.style.display = 'block';
            }

            function clearErrors() {
                const errorElements = document.querySelectorAll('.error-text');
                errorElements.forEach(element => {
                    element.style.display = 'none';
                    element.textContent = '';
                });
            }

            // Real-time phone validation
            document.addEventListener('DOMContentLoaded', function () {
                const phoneInput = document.getElementById('profilePhone');
                if (phoneInput) {
                    phoneInput.addEventListener('input', function (e) {
                        let value = e.target.value.replace(/\D/g, '');
                        if (value.length > 10) {
                            value = value.substring(0, 10);
                        }
                        e.target.value = value;
                        if (value.length === 10 && value.startsWith('0')) {
                            clearErrors();
                        }
                    });

                    phoneInput.addEventListener('keypress', function (e) {
                        if (!/[0-9]/.test(e.key) && !['Backspace', 'Delete', 'Tab', 'Enter'].includes(e.key)) {
                            e.preventDefault();
                        }
                    });
                }
            });

            // Modal functions
            function openModal(modalId) {
                document.getElementById(modalId).style.display = 'block';
            }

            function closeModal(modalId) {
                document.getElementById(modalId).style.display = 'none';
                clearErrors();
            }

            // Event listeners
            document.getElementById('editProfileBtn').onclick = () => openModal('editProfileModal');
            document.getElementById('addVehicleBtn').onclick = () => openModal('addVehicleModal');

            // Close modal when clicking outside
            window.onclick = function (event) {
                const modals = ['editProfileModal', 'addVehicleModal', 'uploadAvatarModal'];
                modals.forEach(modalId => {
                    const modal = document.getElementById(modalId);
                    if (event.target == modal) {
                        closeModal(modalId);
                    }
                });
            }

            // Avatar Upload Functions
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
                    reader.onload = function(e) {
                        const preview = document.getElementById('avatarPreview');
                        preview.innerHTML = '<img id="previewImage" src="' + e.target.result + '" alt="Avatar Preview">';
                    };
                    reader.readAsDataURL(file);
                }
            }

            function uploadAvatar() {
                const fileInput = document.getElementById('avatarInput');
                const file = fileInput.files[0];
                
                if (!file) {
                    document.getElementById('uploadError').textContent = 'Please select an image';
                    document.getElementById('uploadError').style.display = 'block';
                    return;
                }
                
                // Show loading state
                document.getElementById('uploadBtnText').style.display = 'none';
                document.getElementById('uploadSpinner').style.display = 'inline-block';
                document.getElementById('uploadBtn').disabled = true;
                
                // Read file and update avatar
                const reader = new FileReader();
                reader.onload = function(e) {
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
                        headerAvatar.parentNode.replaceChild(img, headerAvatar);
                    }
                    
                    // Save to localStorage
                    localStorage.setItem('userAvatar', e.target.result);
                    
                    // Show success message
                    setTimeout(() => {
                        document.getElementById('uploadBtnText').style.display = 'inline-block';
                        document.getElementById('uploadSpinner').style.display = 'none';
                        document.getElementById('uploadBtn').disabled = false;
                        
                        document.getElementById('uploadSuccess').textContent = 'Avatar updated successfully!';
                        document.getElementById('uploadSuccess').style.display = 'block';
                        
                        // Close modal after 1 second
                        setTimeout(() => {
                            closeModal('uploadAvatarModal');
                            document.getElementById('uploadSuccess').style.display = 'none';
                        }, 1000);
                    }, 500);
                };
                reader.readAsDataURL(file);
            }

            // Vehicle edit functions
            function showEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'block';
            }

            function hideEditForm(vehicleId) {
                document.getElementById('editForm_' + vehicleId).style.display = 'none';
            }
        </script>
    </body>
</html>
