<%-- File: /evgrid-demo-admin/assets/admin.jsp (Đã dịch) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="admin-header.jsp" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<!-- Select2 CSS & JS -->
<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<style>
    .form-container form {
        display: grid;
        grid-template-columns: 1fr 1fr; 
        gap: 20px 24px; 
    }

    /* Style the station select to match text inputs */
    .form-container select {
        width: 100%;
        padding: 10px 14px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 14px;
        background-color: #fff;
        box-sizing: border-box;
    }

    .form-container select:focus {
        border-color: var(--dark-accent-color);
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.12);
        outline: none;
    }

    /* Select2 Custom Styles */
    .select2-container--default .select2-selection--single {
        height: 42px !important;
        padding: 10px 14px !important;
        border: 1px solid #d1d5db !important;
        border-radius: 6px !important;
        font-size: 14px !important;
    }

    .select2-container--default .select2-selection--single .select2-selection__rendered {
        line-height: 22px !important;
        padding-left: 0 !important;
        color: #1f2937 !important;
    }

    .select2-container--default .select2-selection--single .select2-selection__placeholder {
        color: #9ca3af !important;
    }

    .select2-container--default .select2-selection--single .select2-selection__arrow {
        height: 40px !important;
        right: 8px !important;
    }

    .select2-container--default.select2-container--focus .select2-selection--single {
        border-color: var(--dark-accent-color) !important;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.12) !important;
        outline: none !important;
    }

    .select2-dropdown {
        border: 1px solid #d1d5db !important;
        border-radius: 6px !important;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1) !important;
    }

    .select2-container--default .select2-results__option--highlighted[aria-selected] {
        background-color: #3b82f6 !important;
    }

    .select2-container--default .select2-search--dropdown .select2-search__field {
        border: 1px solid #d1d5db !important;
        border-radius: 6px !important;
        padding: 8px 12px !important;
    }

    .select2-container--default .select2-search--dropdown .select2-search__field:focus {
        border-color: var(--dark-accent-color) !important;
        outline: none !important;
    }

    .form-container .form-row {
        display: flex;
        flex-direction: column;
        gap: 8px; 
    }

    .form-container label {
        font-weight: 500;
        color: #4b5563;
        transition: color 0.3s;
    }

    .form-container input[type="text"],
    .form-container input[type="email"],
    .form-container input[type="password"],
    .form-container textarea {
        width: 100%; 
        padding: 10px 14px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 14px;
        box-sizing: border-box; 
        transition: background-color 0.3s, border-color 0.3s, color 0.3s, box-shadow 0.2s;
    }
    
    .form-container textarea {
        min-height: 100px;
    }

    .form-container input[type="text"]:focus,
    .form-container input[type="email"]:focus,
    .form-container input[type="password"]:focus,
    .form-container textarea:focus {
        border-color: var(--dark-accent-color); /* Dùng màu nhấn từ :root */
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
        outline: none;
    }

    .form-container .form-row button.btn-primary {
        background-color: #111827; /* Giống nút filter */
        color: white;
        border: 1px solid #111827;
        padding: 10px 20px;
        border-radius: 6px;
        cursor: pointer;
        font-weight: 500;
        font-size: 14px;
        width: 120px; /* Không để nút rộng hết cỡ */
        transition: background-color 0.2s, border-color 0.2s, filter 0.2s;
    }

    .form-container .form-row button.btn-primary:hover {
        background-color: #374151;
        border-color: #374151;
    }
    
    .message {
        padding: 15px;
        margin-bottom: 20px;
        border-radius: 6px;
        font-weight: 500;
    }
    .message.success {
        background-color: #d1fae5;
        color: #065f46;
        border: 1px solid #a7f3d0;
    }
    .message.error {
        background-color: #fee2e2;
        color: #991b1b;
        border: 1px solid #fecaca;
    }
    
    @media (max-width: 768px) {
        .form-container form {
            grid-template-columns: 1fr;
        }
    }
</style>
<div class="form-container" style="max-width: 800px; margin: 0">
    <h2>Add staff</h2>

    <c:if test="${not empty message}">
        <!-- Put server message into a hidden element and show via toast on DOM ready -->
        <div id="server-message" data-type="${messageType}" style="display:none">${message}</div>
        <script>
            (function () {
                function createFallbackToast(msg, type) {
                    // Use the global toast container if present, otherwise create one.
                    var container = document.getElementById('toastContainer');
                    if (!container) {
                        container = document.createElement('div');
                        container.id = 'toastContainer';
                        container.className = 'toast-container';
                        document.body.appendChild(container);
                    }

                    var toastEl = document.createElement('div');
                    toastEl.className = 'toast' + (type === 'error' ? ' toast-error' : '');
                    toastEl.setAttribute('role', 'status');

                    // Icon
                    var icon = document.createElement('div');
                    icon.className = 'toast-icon' + (type === 'error' ? ' error' : '');
                    icon.innerHTML = type === 'error'
                        ? '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 9v4"/><path d="M12 17h.01"/><path d="M10.29 3.86l-8.59 8.59M21.71 3.86l-8.59 8.59"/></svg>'
                        : '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 12l2 2 4-4"/></svg>';

                    // Content
                    var content = document.createElement('div');
                    content.className = 'toast-content';
                    var title = document.createElement('div');
                    title.className = 'toast-title';
                    title.textContent = type === 'error' ? 'Error' : 'Success';
                    var message = document.createElement('div');
                    message.className = 'toast-message';
                    message.textContent = msg;
                    content.appendChild(title);
                    content.appendChild(message);

                    // Close button
                    var closeBtn = document.createElement('button');
                    closeBtn.className = 'toast-close';
                    closeBtn.setAttribute('aria-label', 'Close');
                    closeBtn.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 18L18 6M6 6l12 12"/></svg>';

                    // Progress bar
                    var progress = document.createElement('div');
                    progress.className = 'toast-progress' + (type === 'error' ? ' error' : '');

                    // Assemble
                    toastEl.appendChild(icon);
                    toastEl.appendChild(content);
                    toastEl.appendChild(closeBtn);
                    toastEl.appendChild(progress);

                    container.appendChild(toastEl);

                    // Close handler
                    function removeToast() {
                        toastEl.classList.add('toast-hiding');
                        // wait for animation then remove
                        toastEl.addEventListener('animationend', function () {
                            try { toastEl.remove(); } catch (e) { /* ignore */ }
                        });
                    }

                    closeBtn.addEventListener('click', removeToast);
                    // Auto remove after 5s (same as progress)
                    setTimeout(removeToast, 5000);
                }

                function showServerMessage() {
                    var el = document.getElementById('server-message');
                    if (!el) return;
                    var msg = el.textContent ? el.textContent.trim() : '';
                    var type = el.dataset.type || 'error';

                    if (window.toast) {
                        try {
                            if (type === 'success' && typeof toast.success === 'function') {
                                toast.success(msg);
                            } else if (typeof toast.error === 'function') {
                                toast.error(msg);
                            } else if (typeof toast === 'function') {
                                toast(msg);
                            } else {
                                // No API functions found, fallback to DOM-based toast
                                createFallbackToast(msg, type);
                            }
                        } catch (e) {
                            console.error('Toast show failed', e);
                            createFallbackToast(msg, type);
                        }
                    } else {
                        createFallbackToast(msg, type);
                    }

                    // remove the hidden node after showing
                    el.parentNode && el.parentNode.removeChild(el);
                }

                if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', showServerMessage); else showServerMessage();
            })();
        </script>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/MainController">
        <input type="hidden" name="action" value="createStaff" />

        <div class="form-row">
            <label for="fullName">Fullname</label>
            <input id="fullName" name="fullName" type="text" required value="${param_fullName}" />
        </div>

        <div class="form-row">
            <label for="email">Email</label>
            <input id="email" name="email" type="email" required value="${param_email}" />
        </div>

        <div class="form-row">
            <label for="phone">Phone</label>
            <input id="phone" name="phone" type="text" required value="${param_phone}" />
        </div>

        <div class="form-row">
            <label for="password">Password</label>
            <input id="password" name="password" type="password" required />
        </div>
        
        <div class="form-row">
            <label for="stationId">Station</label>
            <select id="stationId" name="stationId">
                <option value="">-- Choose station --</option>
                <c:forEach var="st" items="${stations}">
                    <option value="${st.stationId}" <c:if test="${param_stationId == st.stationId}">selected</c:if>>${st.name}</option>
                </c:forEach>
            </select>
        </div>
        
        <div class="form-row">
            <label for="notes">Notes</label>
            <textarea id="notes" name="notes" rows="4"
                      placeholder="Add notes about this staff member...">${param_notes}</textarea>
        </div>

        <div class="form-row">
            <button class="btn btn-primary" type="submit"/>Create</button>
        </div>
    </form>
</div>

<script>
    // Khởi tạo Select2 cho Station dropdown
    $(document).ready(function() {
        $('#stationId').select2({
            placeholder: '-- Choose station --',
            allowClear: true,
            width: '100%',
            language: {
                noResults: function() {
                    return "No stations found";
                },
                searching: function() {
                    return "Searching...";
                }
            }
        });
    });
</script>