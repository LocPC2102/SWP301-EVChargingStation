<%-- File: /evgrid-demo-admin/assets/admin-dashboard.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<!DOCTYPE html>
<html lang="${sessionScope.currentLocale.language}">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard</title>
        <style>
            /* General Layout Styles */
            body {
                font-family: "Segoe UI", sans-serif;
                background: #f9fafb; /* Light gray background */
                margin: 0;
                color: #374151;
            }
            .app-container {
                display: flex;
                min-height: 100vh;
            }
            .main-content {
                flex: 1; /* Take up remaining space */
                padding: 32px;
                overflow-y: auto;
            }
            .content-wrapper {
                max-width: 1200px;
                margin: 0 auto;
            }
            /* Card style for content */
            .content-card {
                background: white;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            }
            .content-card h2 {
                margin-top: 0;
                font-size: 20px;
                font-weight: 600;
                color: #111827;
            }

            /* Table styles to match the modern look */
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            th, td {
                border: 1px solid #e5e7eb;
                padding: 12px 16px;
                text-align: left;
                font-size: 14px;
            }
            th {
                background: #f9fafb;
                font-weight: 600;
                color: #4b5563;
            }
            tr:nth-child(even) {
                background-color: #f9fafb;
            }
            /* sliding detail panel styles */
            #userDetailModal, #staffDetailModal, #incidentDetailModal {
                display:none;
                position:fixed;
                left:0;
                top:0;
                right:0;
                bottom:0;
                background:rgba(0,0,0,0.35);
                z-index:9999;
            }
            #userDetailPanel, #staffDetailPanel, #incidentDetailPanel {
                position:absolute;
                top:0;
                right:0;
                height:100%;
                width:500px;
                max-width:95%;
                background:#fff;
                box-shadow: -6px 0 24px rgba(0,0,0,0.25);
                transform:translateX(100%);
                transition:transform 300ms cubic-bezier(.2,.8,.2,1);
                overflow:auto;
                padding:18px;
                box-sizing: border-box;
            }
            #userDetailPanel.open, #staffDetailPanel.open, #incidentDetailPanel.open {
                transform:translateX(0);
            }
            #userDetailPanel h3, #staffDetailPanel h3, #incidentDetailPanel h3 {
                margin-top:0;
            }
            #userDetailPanel .panel-actions, #staffDetailPanel .panel-actions, #incidentDetailPanel .panel-actions {
                display:flex;
                gap:8px;
                align-items:center;
            }
            @media (max-width:480px){
                #userDetailPanel, #staffDetailPanel, #incidentDetailPanel {
                    width:95%;
                }
            }
            .image-view-modal {
                display: none;
                position: fixed;
                z-index: 10000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                overflow: auto;
                background-color: rgba(0, 0, 0, 0.7);
                backdrop-filter: blur(4px);
            }
            .image-view-modal .modal-content {
                margin: 5% auto;
                padding: 24px;
                background-color: white;
                border-radius: 16px;

                width: fit-content;
                max-width: 90%;

                text-align: center;
                position: relative;
            }
            .image-view-modal .close-btn {
                position: absolute;
                top: 20px;
                right: 24px;
                color: #9ca3af;
                font-size: 28px;
                font-weight: bold;
                cursor: pointer;
                transition: color 0.3s ease;
            }
            .image-view-modal .close-btn:hover {
                color: #1f2937;
            }
            #fullImage {
                width: 600px;
                height: 380px;
                object-fit: contain;
                border-radius: 8px;
                margin-top: 16px;
                border: 1px solid #e0e0e0; /* Thêm border để dễ nhìn */
            }
            #userDetailPanel .detail-section {
                padding-bottom: 16px;
                margin-bottom: 16px;
                border-bottom: 1px solid #e5e7eb;
            }
            #userDetailPanel .detail-section:last-of-type {
                border-bottom: none;
            }
            #userDetailPanel .detail-grid,
            #staffDetailPanel .detail-grid,
            #incidentDetailPanel .detail-grid{
                display: grid;
                grid-template-columns: 120px 1fr;
                gap: 16px;
                align-items: center;
            }

            #userDetailPanel .detail-label,
            #staffDetailPanel .detail-label,
            #incidentDetailPanel .detail-label{
                font-weight: 500;
                color: #6b7280;
                font-size: 14px;
            }

            #userDetailPanel .detail-value input,
            #userDetailPanel .detail-value select,
            #staffDetailPanel .detail-value input,
            #staffDetailPanel .detail-value select,
            #incidentDetailPanel .detail-value input,
            #incidentDetailPanel .detail-value select{
                width: 90%;
                padding: 8px 12px;
                border: 1px solid #d1d5db;
                border-radius: 6px;
                font-size: 14px;
            }

            #userDetailPanel .detail-value input:read-only,
            #staffDetailPanel .detail-value input:read-only,
            #incidentDetailPanel .detail-value input:read-only {
                background-color: #f9fafb;
            }

            /* Styling cho "Dropdown" (thẻ <details>) */
            #userDetailPanel details {
                border: none;
            }
            #userDetailPanel summary {
                cursor: pointer;
                font-size: 18px;
                font-weight: 600;
                color: #111827;
                list-style: none; /* Bỏ dấu tam giác mặc định */
                display: flex;
                align-items: center;
            }
            #userDetailPanel summary::-webkit-details-marker {
                display: none; /* Bỏ dấu tam giác cho Chrome/Safari */
            }
            #userDetailPanel summary:before {
                content: '▶';
                font-size: 12px;
                margin-right: 10px;
                transition: transform 0.2s;
                color: #6b7280;
            }
            #userDetailPanel details[open] > summary:before {
                transform: rotate(90deg);
            }
            #userDetailPanel details > div {
                padding-top: 16px;
            }

            h3 {
                /*color: #000;*/
                font-weight: 500;
            }
            
            .reason-section {
                display: none;
                margin-top: 16px;
                padding: 16px;
                background: #fef3c7;
                border-left: 4px solid #f59e0b;
                border-radius: 8px;
                animation: slideDown 0.3s ease-out;
            }

            .reason-section.show {
                display: block;
            }

            .reason-section label {
                display: block;
                font-weight: 600;
                color: #92400e;
                margin-bottom: 8px;
                font-size: 14px;
            }

            .reason-section textarea {
                width: 100%;
                padding: 12px;
                border: 2px solid #fbbf24;
                border-radius: 8px;
                font-size: 14px;
                resize: vertical;
                min-height: 100px;
                box-sizing: border-box;
            }

            .reason-section textarea:focus {
                outline: none;
                border-color: #f59e0b;
                box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.1);
            }

            .reason-section small {
                display: block;
                margin-top: 6px;
                color: #92400e;
                font-size: 13px;
            }
            
            .panel-actions button,
            .panel-actions a {
                /* --- Kiểu dáng chung --- */
                padding: 8px 16px;
                font-size: 14px;
                font-weight: 500;
                border-radius: 6px;
                cursor: pointer;
                text-decoration: none;
                border: 1px solid #d1d5db; /* Viền xám nhạt */
                transition: background-color 0.2s;
                margin-right: 8px; /* Thêm khoảng cách */
            }

            /* --- Nút "Save changes" (Chính) --- */
            .panel-actions button[type="submit"] {
                background-color: #3b82f6; /* Màu xanh dương */
                color: white;
                border-color: #3b82f6;
            }

            .panel-actions button[type="submit"]:hover {
                background-color: #2563eb; /* Xanh đậm hơn khi hover */
            }

            /* --- Nút "Cancel" (Phụ) --- */
            .panel-actions a {
                background-color: #ffffff; /* Nền trắng */
                color: #374151; /* Chữ màu tối */
            }

            .panel-actions a:hover {
                background-color: #f9fafb; /* Xám rất nhạt khi hover */
            }

            @keyframes slideDown {
                from {
                    opacity: 0;
                    max-height: 0;
                }
                to {
                    opacity: 1;
                    max-height: 300px;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <%@ include file="admin-sidebar.jsp" %>
            
            <div id="sidebar-backdrop" class="sidebar-backdrop hide-on-pc"></div>
            

            <div class="main-content">
                <div class="content-wrapper">
                    <div class="content-card">

                        <%-- 2. This is where dynamic content will be loaded --%>
                        <c:choose>
                            <c:when test="${not empty view}">
                                <c:import url="${view}" />
                            </c:when>
                            <c:otherwise>
                                <h2>Welcome, Admin!</h2>
                                <p>Please select an option from the sidebar to manage the system.</p>
                            </c:otherwise>
                        </c:choose>

                    </div>
                </div>
            </div>
        </div>
        <%-- Chỉ hiển thị panel này khi controller đã gửi dữ liệu detailedUser --%>
        <c:if test="${not empty detailedUser}">
            <div id="userDetailModal" style="display: block;">
                <div id="userDetailPanel" class="open detail-panel" aria-hidden="false">

                    <a href="${pageContext.request.contextPath}/UserAdminController?action=manageUsers" id="detail_close_top" style="float:right; background:transparent; border:0; font-size:22px; line-height:1; text-decoration: none; color: #333; cursor: pointer;">&times;</a>

                    <h3>User Details</h3>
                    <form id="userDetailForm" method="post" action="${pageContext.request.contextPath}/UserAdminController">
                        <input type="hidden" name="action" value="updateUser">
                        <input type="hidden" name="userId" value="${detailedUser.userId}" />
                        <input type="hidden" name="oldStatus" value="${detailedUser.status}" />

                        <%-- SECTION 1: THÔNG TIN CƠ BẢN --%>
                        <div class="detail-section">
                            <div class="detail-grid">
                                <label class="detail-label">Full name</label>
                                <div class="detail-value"><input type="text" name="fullName" value="${detailedUser.fullName}" readonly /></div>

                                <label class="detail-label">Email</label>
                                <div class="detail-value"><input type="email" name="email" value="${detailedUser.email}" readonly /></div>

                                <label class="detail-label">Phone</label>
                                <div class="detail-value"><input type="text" name="phone" value="${detailedUser.phoneNumber}" readonly /></div>

                                <label class="detail-label">Status</label>
                                <div class="detail-value">
                                    <select name="status" id="userStatusSelect">
                                    <option value="Active" ${detailedUser.status == 'Active' ? 'selected' : ''}>Active</option>
                                    <c:if test="${detailedUser.status != 'Active'}">
                                        <option value="Pending" ${detailedUser.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                    </c:if>
                                    <option value="Rejected" ${detailedUser.status == 'Rejected' ? 'selected' : ''}>Rejected</option>
                                    <option value="Inactive" ${detailedUser.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                                    <option value="Banned" ${detailedUser.status == 'Banned' ? 'selected' : ''}>Banned</option>
                                    </select>
                                </div>
                            </div>
                                    
                            <div id="reasonSection" class="reason-section ${detailedUser.status == 'Rejected' || detailedUser.status == 'Banned' ? 'show' : ''}">
                                <label for="rejectionReason">
                                    <i class="fas fa-exclamation-triangle"></i>
                                    Reason for ${detailedUser.status == 'Banned' ? 'Banning' : 'Rejection'} <span style="color: #ef4444;">*</span>
                                </label>
                                <textarea 
                                    id="rejectionReason" 
                                    name="reason" 
                                    placeholder="Please provide a clear reason that will be sent to the user via email..."
                                    required>${not empty param.reason ? param.reason : ''}</textarea>
                                <small>
                                    <i class="fas fa-info-circle"></i>
                                    This reason will be included in the notification email sent to the user.
                                </small>
                            </div>
                        </div>

                        <%-- SECTION 2: CCCD (DROPDOWN) --%>
                        <div class="detail-section">
                            <details>
                                <summary>CCCD Information</summary>
                                <div style="display:flex; flex-direction:column; gap: 16px;">
                                    <div>
                                        <label class="detail-label">Số CCCD</label>
                                        <div class="detail-value"><input type="text" value="${detailedUser.cccd}" readonly /></div>
                                    </div>
                                    <div style="display: flex; gap: 16px;">
                                        <div>
                                            <label class="detail-label">Mặt trước</label>
                                            <br/>
                                            <c:url var="frontImgUrl" value="/ViewCCCDController">
                                                <c:param name="userId" value="${detailedUser.userId}" />
                                                <c:param name="type" value="front" />
                                            </c:url>

                                                 <%-- 2. Dùng biến boolean 'hasCccdFront' từ Controller --%>
                                            <c:if test="${hasCccdFront}">
                                                <%-- 3. Trỏ src và onclick vào URL của servlet --%>
                                                <img src="${frontImgUrl}" alt="CCCD Front" style="max-width: 90%; height: 150px; border-radius: 8px; cursor: pointer; object-fit: cover;" onclick="showImageModal('${frontImgUrl}', 'CCCD Mặt trước')">
                                            </c:if>
                                            <c:if test="${not hasCccdFront}"><em>Chưa có ảnh</em></c:if>
                                            </div>
                                            <div>
                                                <label class="detail-label">Mặt sau</label>
                                                <br/>
                                            <c:url var="backImgUrl" value="/ViewCCCDController">
                                                <c:param name="userId" value="${detailedUser.userId}" />
                                                <c:param name="type" value="back" />
                                            </c:url>
                                            <c:if test="${hasCccdBack}">
                                                <%-- 3. Trỏ src và onclick vào URL của servlet --%>
                                                <img src="${backImgUrl}" alt="CCCD Back" style="max-width: 90%; height: 150px; border-radius: 8px; cursor: pointer; object-fit: cover;" onclick="showImageModal('${backImgUrl}', 'CCCD Mặt sau')">
                                            </c:if>
                                            <c:if test="${not hasCccdBack}"><em>Chưa có ảnh</em></c:if>
                                            </div>
                                        </div>
                                    </div>
                                </details>
                            </div>

                        <%-- SECTION 3: VEHICLES (DROPDOWN) --%>
                        <div class="detail-section">
                            <details>
                                <summary>Vehicle Information</summary>
                                <div>
                                    <c:choose>
                                        <c:when test="${not empty userVehicles}">
                                            <ul style="list-style:none; padding:0; margin:0; display:flex; flex-direction:column; gap: 8px;">
                                                <c:forEach var="v" items="${userVehicles}">
                                                    <div class="vehicle-icon">
                                                        <i class="fas fa-car"></i>
                                                        <li style="padding: 8px; background: #f9fafb; border-radius: 6px;">${v.licensePlate} — ${v.brandName} ${v.modelName}</li>
                                                    </div>
                                                </c:forEach>
                                            </ul>
                                        </c:when>
                                        <c:otherwise>
                                            <em>No vehicles found for this user.</em>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </details>
                        </div>
                        <div class="panel-actions" style="margin-top:24px;">
                            <button type="submit" name="action" value="updateUser">Save changes</button>
                            <a href="${pageContext.request.contextPath}/UserAdminController?action=manageUsers">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </c:if>
        <div id="imageViewModal" class="modal image-view-modal">
            <div class="modal-content">
                <span class="close-btn" onclick="closeImageModal()">&times;</span>
                <h3 id="imageTitle" style="margin-bottom: 20px;">Image</h3>
                <img id="fullImage" src="" alt="Full size image">
            </div>
        </div>
        <div id="staffDetailModal">
            <div id="staffDetailPanel" class="detail-panel" aria-hidden="true">
                <button id="detail_close_top_staff" style="color:green;float:right; background:transparent; border:0; font-size:30px; line-height:1;">&times;</button>
                <h3>Staff Details</h3>
                <form id="staffDetailForm" method="post" action="${pageContext.request.contextPath}/StaffController">
                    <input type="hidden" name="staffId" id="detail_staffId" />
                    
                    <%-- THÊM: Input ẩn để gửi StationId --%>
                    <input type="hidden" name="stationId" id="detail_stationId" />
                    <input type="hidden" name="action" value="" />
                    <div class="detail-grid">

                        <label class="detail-label">Full name</label>
                        <div class="detail-value">
                            <input type="text" id="detail_fullName_staff" readonly />
                        </div>

                        <label class="detail-label">Email</label>
                        <div class="detail-value">
                            <input type="email" id="detail_email_staff" readonly />
                        </div>

                        <label class="detail-label">Station Name</label>
                        <div class="detail-value">
                            <input type="text" id="detail_stationName_staff" name="stationName" />
                        </div>

                        <label class="detail-label">Cash Today</label>
                        <div class="detail-value">
                            <input type="text" id="detail_cashHandledToday" readonly />
                        </div>

                        <label class="detail-label">Status</label>
                        <div class="detail-value">
                            <select name="status" id="detail_status_staff">
                                <option value="Active">Active</option>
                                <option value="OnLeave">OnLeave</option>
                                <option value="Resigned">Resigned</option>
                                <option value="Suspended">Suspended</option>
                            </select>
                        </div>

                        <label class="detail-label" style="align-self: start; padding-top: 8px;">Notes</label>
                        <div class="detail-value">
                            <textarea name="notes" id="detail_notes_staff" rows="4" style="width: 90%;"></textarea>
                        </div>

                    </div>
                    <div class="panel-actions" style="margin-top:14px;">
                        <button type="button" id="detail_save_staff">Save changes</button>
                        <button type="button" id="detail_cancel_staff">Cancel</button>
                    </div>
                </form>
            </div>
        </div>

        <div id="incidentDetailModal">
            <div id="incidentDetailPanel" class="detail-panel" aria-hidden="true">
                <button id="detail_close_top_incident" style="float:right; background:transparent; border:0; font-size:22px; line-height:1;">&times;</button>
                <h3>Incident Details</h3>
                <form id="incidentDetailForm" method="post" action="${pageContext.request.contextPath}/MainController">
                    <input type="hidden" name="incidentId" id="detail_incidentId" />
                    <div class="detail-grid">
                        <label class="detail-label">Connector ID</label>
                        <div class="detail-value">
                            <input type="text" id="detail_connectorId" style="width:100%" readonly />
                        </div>
                        <label>Pole ID</label>
                        <div class="detail-value">
                            <input type="text" id="detail_poleId" style="width:100%" readonly />
                        </div>
                        <label class="detail-label">Type</label>
                        <div class="detail-value">
                            <input type="text" id="detail_type" style="width:100%" readonly />
                        </div>
                        <label class="detail-label">Severity</label>
                        <div class="detail-value">
                            <input type="text" id="detail_severity" style="width:100%" readonly />
                        </div>
                        <label class="detail-label">Description</label>
                        <div class="detail-value">
                            <textarea id="detail_description" style="width:100%" rows="3" readonly></textarea>
                        </div>
                        <label class="detail-label">Reported By</label>
                        <div class="detail-value">
                            <input type="text" id="detail_reportedBy" style="width:100%" readonly />
                        </div>
                        <label class="detail-label">Created At</label>
                        <div class="detail-value">
                            <input type="text" id="detail_createdAt" style="width:100%" readonly />
                        </div>
                        <label class="detail-label">Status</label>
                        <div class="detail-value">
                            <select name="newStatus" id="detail_status_incident" style="width:100%">
                                <option value="In Progress">In Progress</option>
                                <option value="Resolved">Resolved</option>
                                <option value="Rejected">Rejected</option>
                            </select>
                        </div>
                    </div>
                    <div class="panel-actions" style="margin-top:14px;">
                        <button type="button" id="detail_save_incident">Save changes</button>
                        <button type="button" id="detail_cancel_incident">Cancel</button>
                        <button type="button" id="detail_delete_incident" style="margin-left:auto; background:#c33; color:#fff;">Delete Incident</button>
                    </div>
                    <input type="hidden" name="action" id="detail_action_incident" value="" />
                </form>
            </div>
        </div>

        <script>
            // --- HÀM MỞ/ĐÓNG PANEL CHUNG (DÙNG CHO STAFF & INCIDENT) ---
            function openSlidingPanel(modalId) {
                const overlay = document.getElementById(modalId);
                if (!overlay)
                    return;
                const panel = overlay.querySelector('[aria-hidden]');
                overlay.style.display = 'block';
                requestAnimationFrame(() => {
                    panel.classList.add('open');
                    panel.setAttribute('aria-hidden', 'false');
                });
            }

            function closeSlidingPanel(modalId) {
                const overlay = document.getElementById(modalId);
                if (!overlay)
                    return;
                const panel = overlay.querySelector('[aria-hidden]');
                panel.classList.remove('open');
                panel.setAttribute('aria-hidden', 'true');
                panel.addEventListener('transitionend', function handler() {
                    overlay.style.display = 'none';
                    panel.removeEventListener('transitionend', handler);
                });
            }

            // --- CÀI ĐẶT SỰ KIỆN CHO STAFF PANEL ---
            document.querySelectorAll('.btn-detail-staff').forEach(btn => {
                btn.addEventListener('click', function () {
                    const tr = btn.closest('tr');
                    const form = document.getElementById('staffDetailForm');
                    form.querySelector('#detail_staffId').value = tr.dataset.staffid || '';
                    form.querySelector('#detail_fullName_staff').value = tr.dataset.fullname || '';
                    form.querySelector('input[name="stationId"]').value = tr.dataset.stationid || '';
                    form.querySelector('#detail_email_staff').value = tr.dataset.email || '';
                    form.querySelector('#detail_stationName_staff').value = tr.dataset.stationname || '(Not Assigned)';
                    form.querySelector('#detail_cashHandledToday').value = tr.dataset.cashhandledtoday || '';
                    if (tr.dataset.status)
                        form.querySelector('#detail_status_staff').value = tr.dataset.status;
                    form.querySelector('#detail_notes_staff').value = tr.dataset.notes || '';
                    openSlidingPanel('staffDetailModal');
                });
            });
            // Các nút của Staff Panel
            document.querySelector('#staffDetailModal button#detail_close_top_staff').addEventListener('click', () => closeSlidingPanel('staffDetailModal'));
            document.querySelector('#staffDetailModal button#detail_cancel_staff').addEventListener('click', () => closeSlidingPanel('staffDetailModal'));
            document.getElementById('staffDetailModal').addEventListener('click', (e) => {
                if (e.target.id === 'staffDetailModal')
                    closeSlidingPanel('staffDetailModal');
            });
            document.querySelector('#staffDetailForm #detail_save_staff').addEventListener('click', () => {
                const form = document.getElementById('staffDetailForm');
                form.querySelector('input[name="action"]').value = 'updateStaff'; 
                form.submit();
            });

            // --- CÀI ĐẶT SỰ KIỆN CHO INCIDENT PANEL ---
            document.querySelectorAll('.btn-detail-incident').forEach(btn => {
                btn.addEventListener('click', function () {
                    const tr = btn.closest('tr');
                    const form = document.getElementById('incidentDetailForm');
                    form.querySelector('#detail_incidentId').value = tr.dataset.incidentid || '';
                    form.querySelector('#detail_connectorId').value = tr.dataset.connectorid || '';
                    form.querySelector('#detail_poleId').value = tr.dataset.poleid || '';
                    form.querySelector('#detail_type').value = tr.dataset.type || '';
                    form.querySelector('#detail_severity').value = tr.dataset.severity || '';
                    form.querySelector('#detail_description').value = tr.dataset.description || '';
                    form.querySelector('#detail_reportedBy').value = tr.dataset.reportedby || '';
                    form.querySelector('#detail_createdAt').value = tr.dataset.createdat || '';
                    if (tr.dataset.status)
                        form.querySelector('#detail_status_incident').value = tr.dataset.status;
                    openSlidingPanel('incidentDetailModal');
                });
            });
            // Các nút của Incident Panel
            document.querySelector('#incidentDetailModal button#detail_close_top_incident').addEventListener('click', () => closeSlidingPanel('incidentDetailModal'));
            document.querySelector('#incidentDetailModal button#detail_cancel_incident').addEventListener('click', () => closeSlidingPanel('incidentDetailModal'));
            document.getElementById('incidentDetailModal').addEventListener('click', (e) => {
                if (e.target.id === 'incidentDetailModal')
                    closeSlidingPanel('incidentDetailModal');
            });
            document.querySelector('#incidentDetailForm #detail_save_incident').addEventListener('click', () => {
                const form = document.getElementById('incidentDetailForm');
                form.querySelector('input[name="action"]').value = 'updateIncidentStatus';
                form.submit();
            });
            document.querySelector('#incidentDetailForm #detail_delete_incident').addEventListener('click', () => {
                if (confirm('Are you sure you want to delete this incident?')) {
                    const form = document.getElementById('incidentDetailForm');
                    form.querySelector('input[name="action"]').value = 'deleteIncident';
                    form.submit();
                }
            });
            function showImageModal(imageSrc, title) {
                document.getElementById('fullImage').src = imageSrc;
                document.getElementById('imageTitle').textContent = title;
                document.getElementById('imageViewModal').style.display = 'block';
            }

            function closeImageModal() {
                document.getElementById('imageViewModal').style.display = 'none';
            }

            // Thêm sự kiện để đóng modal khi click ra ngoài
            window.addEventListener('click', function (event) {
                const modal = document.getElementById('imageViewModal');
                if (event.target == modal) {
                    closeImageModal();
                }
            });
            (function () {
                const savedTheme = localStorage.getItem('theme');
                if (savedTheme === 'dark') {
                    document.body.classList.add('dark-mode');
                }
            })();

            // Gắn sự kiện sau khi toàn bộ trang đã tải xong
            document.addEventListener('DOMContentLoaded', () => {
                const body = document.body;
                const sidebarToggleBtn = document.getElementById('sidebar-toggle-btn');
                const sidebarCloseBtn = document.getElementById('sidebar-close-btn');
                const sidebarBackdrop = document.getElementById('sidebar-backdrop');

                const openSidebar = () => {
                    body.classList.add('sidebar-open');
                };

                const closeSidebar = () => {
                    body.classList.remove('sidebar-open');
                };

                if (sidebarToggleBtn) {
                    sidebarToggleBtn.addEventListener('click', openSidebar);
                }

                if (sidebarCloseBtn) {
                    sidebarCloseBtn.addEventListener('click', closeSidebar);
                }

                if (sidebarBackdrop) {
                    sidebarBackdrop.addEventListener('click', closeSidebar);
                }
                const toggle = document.getElementById('theme-toggle');

                // Chỉ chạy code này nếu đang ở trang Settings (có nút toggle)
                if (toggle) {
                    // Đặt trạng thái của nút bấm cho đúng với theme đã lưu
                    if (localStorage.getItem('theme') === 'dark') {
                        toggle.checked = true;
                    }

                    // Lắng nghe sự kiện người dùng bấm vào nút
                    toggle.addEventListener('change', () => {
                        if (toggle.checked) {
                            document.body.classList.add('dark-mode');
                            localStorage.setItem('theme', 'dark'); // Lưu lựa chọn
                        } else {
                            document.body.classList.remove('dark-mode');
                            localStorage.setItem('theme', 'light'); // Lưu lựa chọn
                        }
                    });
                }
            });
            
            document.addEventListener('DOMContentLoaded', function() {
                const statusSelect = document.getElementById('userStatusSelect');
                const reasonSection = document.getElementById('reasonSection');
                const reasonTextarea = document.getElementById('rejectionReason');
                const saveBtn = document.getElementById('saveUserBtn');
                const form = document.getElementById('userDetailForm');

                if (statusSelect && reasonSection && reasonTextarea) {
                    // Update reason section visibility when status changes
                    statusSelect.addEventListener('change', function() {
                        const selectedStatus = this.value;
                        const reasonLabel = reasonSection.querySelector('label');

                        if (selectedStatus === 'Rejected' || selectedStatus === 'Banned') {
                            reasonSection.classList.add('show');
                            reasonTextarea.required = true;

                            // Update label text
                            if (selectedStatus === 'Banned') {
                                reasonLabel.innerHTML = '<i class="fas fa-exclamation-triangle"></i> Reason for Banning <span style="color: #ef4444;">*</span>';
                                reasonTextarea.placeholder = 'Please provide a clear reason for banning this user (e.g., violation of terms, fraud, etc.)...';
                            } else {
                                reasonLabel.innerHTML = '<i class="fas fa-exclamation-triangle"></i> Reason for Rejection <span style="color: #ef4444;">*</span>';
                                reasonTextarea.placeholder = 'Please provide a clear reason for rejecting this account (e.g., invalid documents, incomplete information, etc.)...';
                            }
                        } else {
                            reasonSection.classList.remove('show');
                            reasonTextarea.required = false;
                            reasonTextarea.value = '';
                        }
                    });

                    // Validate form before submit
                    form.addEventListener('submit', function(e) {
                        const selectedStatus = statusSelect.value;

                        if ((selectedStatus === 'Rejected' || selectedStatus === 'Banned') && 
                            (!reasonTextarea.value || reasonTextarea.value.trim().length < 10)) {

                            e.preventDefault();
                            alert('⚠️ Please provide a detailed reason (at least 10 characters) for ' + 
                                  (selectedStatus === 'Banned' ? 'banning' : 'rejecting') + ' this user.');
                            reasonTextarea.focus();
                            return false;
                        }

                        // Confirm action
                        if (selectedStatus === 'Rejected' || selectedStatus === 'Banned') {
                            const action = selectedStatus === 'Banned' ? 'ban' : 'reject';
                            const confirmMsg = `Are you sure you want to ${action} this user?\n\n` +
                                             `An email notification will be sent to: ${form.querySelector('input[name="email"]').value}\n\n` +
                                             `Reason: ${reasonTextarea.value.substring(0, 100)}${reasonTextarea.value.length > 100 ? '...' : ''}`;

                            if (!confirm(confirmMsg)) {
                                e.preventDefault();
                                return false;
                            }
                        }
                    });
                }
            });
        </script>
    </body>
</html>