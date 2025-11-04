<!-- filepath: d:\Ki5\SWP301-EVChargingStation\MapEV\web\evgrid-demo-admin\assets\manageSubscription.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="admin-header.jsp" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<style>
    /* Header with actions */
    .subscription-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 24px;
    }

    .subscription-header h2 {
        margin: 0;
        color: #1f2937;
        font-size: 24px;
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

    /* Plans grid */
    .plans-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
        gap: 24px;
        margin: 60px 0 32px 0;
    }

    /* Plan card */
    .plan-card {
        background: white;
        border-radius: 16px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        overflow: hidden;
        transition: all 0.3s;
        position: relative;
    }

    .plan-card:hover {
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
        transform: translateY(-4px);
    }

    .plan-card.inactive {
        opacity: 0.6;
        background: #f9fafb;
    }

    .plan-card-header {
        padding: 24px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        position: relative;
    }

    .plan-card.inactive .plan-card-header {
        background: linear-gradient(135deg, #6b7280, #4b5563);
    }

    .plan-status-badge {
        position: absolute;
        top: 12px;
        right: 12px;
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 600;
        background: rgba(255, 255, 255, 0.2);
    }

    .plan-name {
        font-size: 24px;
        font-weight: 700;
        margin: 0 0 8px 0;
    }

    .plan-price {
        font-size: 32px;
        font-weight: 800;
        margin: 0;
    }

    .plan-price-label {
        font-size: 14px;
        opacity: 0.9;
        margin-top: 4px;
    }

    .plan-card-body {
        padding: 24px;
    }

    .plan-feature {
        display: flex;
        align-items: flex-start;
        gap: 12px;
        margin-bottom: 16px;
        padding-bottom: 16px;
        border-bottom: 1px solid #e5e7eb;
    }

    .plan-feature:last-child {
        border-bottom: none;
        margin-bottom: 0;
        padding-bottom: 0;
    }

    .plan-feature-icon {
        width: 40px;
        height: 40px;
        background: #f0fdf4;
        border-radius: 8px;
        display: flex;
        align-items: center;
        justify-content: center;
        color: #10b981;
        font-size: 18px;
        flex-shrink: 0;
    }

    .plan-card.inactive .plan-feature-icon {
        background: #f3f4f6;
        color: #6b7280;
    }

    .plan-feature-content {
        flex: 1;
    }

    .plan-feature-label {
        font-size: 12px;
        color: #6b7280;
        margin-bottom: 4px;
    }

    .plan-feature-value {
        font-size: 16px;
        font-weight: 600;
        color: #1f2937;
    }

    .plan-description {
        font-size: 14px;
        color: #6b7280;
        line-height: 1.6;
        margin-bottom: 16px;
        padding: 16px;
        background: #f9fafb;
        border-radius: 8px;
    }

    .plan-card-actions {
        padding: 16px 24px;
        background: #f9fafb;
        display: flex;
        gap: 8px;
        border-top: 1px solid #e5e7eb;
    }

    .btn-action {
        flex: 1;
        padding: 10px 16px;
        border-radius: 8px;
        font-weight: 600;
        font-size: 14px;
        cursor: pointer;
        transition: all 0.3s;
        border: none;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 6px;
    }

    .btn-toggle {
        background: #f59e0b;
        color: white;
    }

    .btn-toggle:hover {
        background: #d97706;
    }

    .btn-toggle.activate {
        background: #10b981;
    }

    .btn-toggle.activate:hover {
        background: #059669;
    }

    /* Modal styles */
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
        max-width: 600px;
        width: 100%;
        max-height: 90vh;
        overflow-y: auto;
        box-shadow: 0 24px 48px rgba(0, 0, 0, 0.3);
        animation: slideDown 0.3s ease-out;
    }

    .modal-header {
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        padding: 24px;
        display: flex;
        justify-content: space-between;
        align-items: center;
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
        padding: 24px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        font-weight: 600;
        color: #374151;
        margin-bottom: 8px;
        font-size: 14px;
    }

    .form-group label .required {
        color: #ef4444;
    }

    .form-group input,
    .form-group textarea {
        width: 100%;
        padding: 12px;
        border: 2px solid #e5e7eb;
        border-radius: 8px;
        font-size: 14px;
        transition: all 0.3s;
        box-sizing: border-box;
    }

    .form-group input:focus,
    .form-group textarea:focus {
        outline: none;
        border-color: #10b981;
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    .form-group textarea {
        resize: vertical;
        min-height: 100px;
    }

    .form-group small {
        display: block;
        margin-top: 6px;
        color: #6b7280;
        font-size: 13px;
    }

    .modal-footer {
        padding: 16px 24px;
        background: #f9fafb;
        display: flex;
        gap: 12px;
        justify-content: flex-end;
        border-top: 1px solid #e5e7eb;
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

    /* Alert messages */
    .alert {
        padding: 16px;
        border-radius: 8px;
        margin-bottom: 24px;
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .alert-success {
        background: #d1fae5;
        color: #065f46;
        border-left: 4px solid #10b981;
    }

    .alert-error {
        background: #fee2e2;
        color: #991b1b;
        border-left: 4px solid #ef4444;
    }

    .alert i {
        font-size: 20px;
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
    body.dark-mode .plan-card {
        background-color: rgba(31, 41, 55, 0.3) !important;
        border: 1px solid rgba(255, 255, 255, 0.1) !important;
        box-shadow: none !important;
        backdrop-filter: blur(8px) !important;
        -webkit-backdrop-filter: blur(8px) !important;
    }

    body.dark-mode .plan-card:hover {
        background-color: rgba(31, 41, 55, 0.5) !important;
        transform: translateY(-4px); /* Giữ nguyên hiệu ứng hover */
    }

    /* 2. Style cho các thành phần bên trong card */

    /* Header của Card: Đổi từ xanh lá sang xanh dương (màu nhấn) */
    body.dark-mode .plan-card-header {
        background: linear-gradient(135deg, var(--dark-accent-color), #1e40af);
    }

    /* Header của card INACTIVE: Dùng màu xám tối */
    body.dark-mode .plan-card.inactive .plan-card-header {
        background: linear-gradient(135deg, #4b5563, #374151);
    }

    /* Icon tính năng (bên trong card) */
    body.dark-mode .plan-feature-icon {
        background: rgba(59, 130, 246, 0.15); /* Nền xanh dương mờ */
        color: #93c5fd; /* Màu icon xanh nhạt */
    }

    /* Icon tính năng của card INACTIVE */
    body.dark-mode .plan-card.inactive .plan-feature-icon {
        background: rgba(107, 114, 128, 0.2);
        color: #9ca3af;
    }

    /* Nhãn (Label) của tính năng */
    body.dark-mode .plan-feature-label {
        color: #8b949e; /* Màu chữ phụ */
    }

    /* Giá trị (Value) của tính năng */
    body.dark-mode .plan-feature-value {
        color: #f0f6fc; /* Màu chữ sáng */
    }

    /* Khung mô tả (Description) */
    body.dark-mode .plan-description {
        background: rgba(13, 17, 23, 0.5); /* Nền tối hơn, lõm vào */
        color: #9ca3af;
        border: 1px solid rgba(255, 255, 255, 0.05);
    }

    /* Footer của card (chứa nút) */
    body.dark-mode .plan-card-actions {
        background: transparent; /* Đã nằm trong card kính mờ */
        border-top: 1px solid rgba(255, 255, 255, 0.1); /* Viền mờ */
    }

    /* 3. Style cho các nút (Buttons) */

    /* Nút "Inactive" (màu vàng) */
    body.dark-mode .btn-toggle {
        background-color: rgba(251, 191, 36, 0.2);
        color: #fcd34d;
        border: 1px solid rgba(251, 191, 36, 0.4);
    }
    body.dark-mode .btn-toggle:hover {
        background-color: rgba(251, 191, 36, 0.3);
    }

    /* Nút "Active" (màu xanh lá) */
    body.dark-mode .btn-toggle.activate {
        background-color: rgba(16, 185, 129, 0.2);
        color: #34d399;
        border: 1px solid rgba(16, 185, 129, 0.4);
    }
    body.dark-mode .btn-toggle.activate:hover {
        background-color: rgba(16, 185, 129, 0.3);
    }

    /* 4. Style cho Modal (Form tạo mới) */

    /* Nội dung Modal: Dùng nền tối, không mờ (để dễ đọc form) */
    body.dark-mode .modal-content {
        background: #1f2937; /* Nền solid tối */
        border: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
    }

    /* Header Modal: Dùng màu nhấn */
    body.dark-mode .modal-header {
        background: linear-gradient(135deg, var(--dark-accent-color), #1e40af);
    }

    /* Footer Modal */
    body.dark-mode .modal-footer {
        background: #1f2937;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
    }

    /* Nhãn (Label) trong Form */
    body.dark-mode .form-group label {
        color: #d1d5db;
    }

    /* Input và Textarea trong Form */
    body.dark-mode .form-group input,
    body.dark-mode .form-group textarea {
        background-color: rgba(13, 17, 23, 0.5); /* Nền input tối */
        border-color: rgba(255, 255, 255, 0.2);
        color: #c9d1d9;
    }

    body.dark-mode .form-group input::placeholder,
    body.dark-mode .form-group textarea::placeholder {
        color: #6b7280;
    }

    /* Focus Input/Textarea (dùng màu nhấn) */
    body.dark-mode .form-group input:focus,
    body.dark-mode .form-group textarea:focus {
        border-color: var(--dark-accent-color);
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
    }

    /* Chữ nhỏ (small) dưới input */
    body.dark-mode .form-group small {
        color: #8b949e;
    }

    /* Nút "Cancel" trong Modal (màu xám) */
    body.dark-mode .btn-cancel {
        background-color: rgba(107, 114, 128, 0.2);
        color: #9ca3af;
        border: 1px solid rgba(107, 114, 128, 0.4);
    }
    body.dark-mode .btn-cancel:hover {
        background-color: rgba(107, 114, 128, 0.3);
    }

    /* Nút "Submit" trong Modal (dùng màu nhấn) */
    body.dark-mode .btn-submit {
        background: var(--dark-accent-color);
        box-shadow: 0 4px 12px rgba(59, 130, 246, 0.4);
    }
    body.dark-mode .btn-submit:hover {
        filter: brightness(1.15);
    }
</style>

<!-- Success/Error Messages -->
<c:if test="${not empty param.success}">
    <div class="alert alert-success">
        <i class="fas fa-check-circle"></i>
        <span>
            <c:choose>
                <c:when test="${param.success == 'created'}">Plan created successfully!</c:when>
                <c:when test="${param.success == 'activated'}">Plan activated successfully!</c:when>
                <c:when test="${param.success == 'deactivated'}">Plan deactivated successfully!</c:when>
                <c:otherwise>Action completed successfully!</c:otherwise>
            </c:choose>
        </span>
    </div>
</c:if>

<c:if test="${not empty param.error}">
    <div class="alert alert-error">
        <i class="fas fa-exclamation-circle"></i>
        <span>
            <c:choose>
                <c:when test="${param.error == 'missing_fields'}">Please fill in all required fields!</c:when>
                <c:when test="${param.error == 'invalid_number'}">Invalid number format!</c:when>
                <c:when test="${param.error == 'create_failed'}">Failed to create plan. Please try again.</c:when>
                <c:when test="${param.error == 'toggle_failed'}">Failed to toggle plan status.</c:when>
                <c:otherwise>An error occurred. Please try again.</c:otherwise>
            </c:choose>
        </span>
    </div>
</c:if>

<!-- Header -->
<div class="subscription-header">
    <h2>Manage Subscription Plans</h2>
    <button class="btn-create" onclick="openCreateModal()">
        <i class="fas fa-plus"></i>
        Create New Plan
    </button>
</div>

<!-- Plans Grid -->
<div class="plans-grid">
    <c:forEach var="plan" items="${plans}">
        <div class="plan-card ${!plan.isActive ? 'inactive' : ''}">
            <!-- Header -->
            <div class="plan-card-header">
                <span class="plan-status-badge">
                    ${plan.isActive ? 'ACTIVE' : 'INACTIVE'}
                </span>
                <h3 class="plan-name">${plan.planName}</h3>
                <div class="plan-price">
                    <fmt:formatNumber value="${plan.monthlyFee}" pattern="#,###"/> ₫
                </div>
                <div class="plan-price-label">per month</div>
            </div>

            <!-- Body -->
            <div class="plan-card-body">
                <!-- Free kWh -->
                <div class="plan-feature">
                    <div class="plan-feature-icon">
                        <i class="fas fa-bolt"></i>
                    </div>
                    <div class="plan-feature-content">
                        <div class="plan-feature-label">Monthly Free kWh</div>
                        <div class="plan-feature-value">
                            <fmt:formatNumber value="${plan.monthlyFreeKWH}" pattern="#,##0.#"/> kWh
                        </div>
                    </div>
                </div>

                <!-- Discount -->
                <div class="plan-feature">
                    <div class="plan-feature-icon">
                        <i class="fas fa-percent"></i>
                    </div>
                    <div class="plan-feature-content">
                        <div class="plan-feature-label">Price Discount</div>
                        <div class="plan-feature-value">
                            <fmt:formatNumber value="${plan.priceDiscountPercent}" pattern="#,##0.#"/>%
                        </div>
                    </div>
                </div>

                <!-- Description -->
                <c:if test="${not empty plan.description}">
                    <div class="plan-description">
                        ${plan.description}
                    </div>
                </c:if>

                <!-- Features -->
                <c:if test="${not empty plan.features}">
                    <div class="plan-feature">
                        <div class="plan-feature-icon">
                            <i class="fas fa-list-check"></i>
                        </div>
                        <div class="plan-feature-content">
                            <div class="plan-feature-label">Features</div>
                            <div class="plan-feature-value" style="white-space: pre-line; font-size: 14px;">
                                ${plan.features}
                            </div>
                        </div>
                    </div>
                </c:if>
            </div>

            <!-- Actions -->
            <div class="plan-card-actions">
                <form method="POST" action="${pageContext.request.contextPath}/SubscriptionAdminController" style="flex: 1; margin: 0;">
                    <input type="hidden" name="action" value="toggleActive">
                    <input type="hidden" name="planId" value="${plan.planId}">
                    <input type="hidden" name="isActive" value="${!plan.isActive}">
                    <button type="submit" class="btn-action btn-toggle ${!plan.isActive ? 'activate' : ''}" 
                            onclick="return confirm('${plan.isActive ? "This plan will be inactive. (Existing subscriptions will not be affected)" : "This plan will be active for users"}')">
                        <i class="fas fa-${plan.isActive ? 'eye-slash' : 'eye'}"></i>
                        ${plan.isActive ? 'Inactive' : 'Active'}
                    </button>
                </form>
            </div>
        </div>
    </c:forEach>
</div>

<!-- Create Modal -->
<div id="planModal" class="modal">
    <div class="modal-content">
        <form method="POST" action="${pageContext.request.contextPath}/SubscriptionAdminController" id="planForm">
            <input type="hidden" name="action" value="create">

            <div class="modal-header">
                <h3><i class="fas fa-plus-circle"></i> Create New Plan</h3>
                <button type="button" class="modal-close" onclick="closeModal()">&times;</button>
            </div>

            <div class="modal-body">
                <div class="form-group">
                    <label for="planName">Plan Name <span class="required">*</span></label>
                    <input type="text" id="planName" name="planName" required placeholder="e.g., Premium Plan">
                </div>

                <div class="form-group">
                    <label for="monthlyFee">Monthly Fee (VND) <span class="required">*</span></label>
                    <input type="number" id="monthlyFee" name="monthlyFee" required min="0" step="1000" placeholder="e.g., 299000">
                    <small>Enter amount in Vietnamese Dong</small>
                </div>

                <div class="form-group">
                    <label for="monthlyFreeKWH">Monthly Free kWh <span class="required">*</span></label>
                    <input type="number" id="monthlyFreeKWH" name="monthlyFreeKWH" required min="0" step="0.1" placeholder="e.g., 100">
                    <small>Amount of free charging per month</small>
                </div>

                <div class="form-group">
                    <label for="priceDiscountPercent">Price Discount (%)</label>
                    <input type="number" id="priceDiscountPercent" name="priceDiscountPercent" min="0" max="100" step="0.1" placeholder="e.g., 10">
                    <small>Discount on charging rates (0-100%)</small>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" placeholder="Enter plan description..."></textarea>
                </div>

                <div class="form-group">
                    <label for="features">Features</label>
                    <textarea id="features" name="features" placeholder="Enter features (one per | )&#10;e.g.,&#10;Priority charging access&#10;24/7 customer support&#10"></textarea>
                    <small>Enter each feature on a new line</small>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-modal btn-cancel" onclick="closeModal()">Cancel</button>
                <button type="submit" class="btn-modal btn-submit">
                    <i class="fas fa-save"></i>
                    Save Plan
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    function openCreateModal() {
        document.getElementById('planForm').reset();
        document.getElementById('planModal').classList.add('show');
        document.body.style.overflow = 'hidden';
    }

    function closeModal() {
        document.getElementById('planModal').classList.remove('show');
        document.body.style.overflow = 'auto';
    }

    document.getElementById('planModal').addEventListener('click', function(e) {
        if (e.target === this) {
            closeModal();
        }
    });

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && document.getElementById('planModal').classList.contains('show')) {
            closeModal();
        }
    });
</script>