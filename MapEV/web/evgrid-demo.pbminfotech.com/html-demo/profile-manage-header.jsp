<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
<style>
    /* Header */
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
        font-family: "Segoe UI", sans-serif;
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

    /* Wallet pill */
    .wallet-balance {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 6px 12px;
        background-color: #fff;
        color: #111;
        font-weight: 600;
        border-radius: 12px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
        cursor: default;
    }

    .wallet-balance i {
        font-size: 20px;
        color: #28a745;
        transition: transform 0.3s ease;
    }

    .wallet-balance:hover {
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }

    .wallet-balance:hover i {
        transform: scale(1.2);
    }

    .wallet-balance span {
        font-size: 16px;
        color: #111;
    }

    .wallet-balance.disabled {
        background-color: #e5e7eb; /* Màu xám nhạt */
        color: #9ca3af; /* Màu chữ xám */
        box-shadow: none; /* Loại bỏ hiệu ứng shadow */
        cursor: not-allowed; /* Con trỏ hiển thị không khả dụng */
    }

    .wallet-balance.disabled i {
        color: #9ca3af; /* Màu icon xám */
    }

    .wallet-balance.disabled:hover {
        box-shadow: none; /* Không có hiệu ứng hover */
    }
    /* User menu */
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

    /* Modal base (used by topup and can be reused by other pages) */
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
    .topup-modal-content {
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
    .topup-modal-header {
        padding: 24px 32px;
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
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

    /* Topup controls */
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
    .pending-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        background: #fef3c7; /* Màu nền cam nhạt */
        color: #b45309; /* Màu chữ cam đậm */
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .pending-badge i {
        color: #f59e0b; /* Màu cam cho icon */
        font-size: 14px;
    }

    .rejected-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        background: #ffebee; /* Màu nền đỏ nhạt */
        color: #b71c1c; /* Màu chữ đỏ đậm */
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .rejected-badge i {
        color: #b71c1c; /* Màu icon đỏ đậm */
        font-size: 14px;
    }
    .sidebar-toggle-btn {
        display: none; /* Ẩn trên desktop */
        background: #f3f4f6;
        border: 1px solid #e5e7eb;
        border-radius: 8px;
        width: 40px;
        height: 40px;
        display: flex; /* Dùng flex để căn giữa icon */
        justify-content: center;
        align-items: center;
        cursor: pointer;
        font-size: 24px;
        color: #374151;
        transition: background 0.2s;
    }

    .sidebar-toggle-btn:hover {
        background: #e5e7eb;
    }
    /* Responsive */
    @media (max-width: 1024px) {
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
        .sidebar-toggle-btn {
            display: flex; /* Hiện nút burger trên mobile */
            display: none; /* Hiện nút burger trên mobile */
        }
    }
</style>
<fmt:setLocale value="vi_VN" />
<!-- Header -->
<div class="page-header-top">
    <div class="page-header-left">
        <p class="page-breadcrumb">Pages / ${pageTitle}</p>
        <div class="page-title-wrapper">
            <button type="button" class="sidebar-toggle-btn" onclick="toggleMobileSidebar()">
                <i class='bx bx-menu'></i>
            </button>
            <h1 class="page-title-main">${pageTitle}</h1>
            <c:if test="${sessionScope.user.status == 'Active'}">
                <span class="verified-badge">
                    <i class='bx bx-badge-check'></i>
                    Verified Account
                </span>
            </c:if>
            <c:if test="${sessionScope.user.status == 'Pending'}">
                <span class="pending-badge">
                    <i class='bx bx-time-five'></i>
                    Please update your ID information in your profile to verify your account.
                </span>
            </c:if>
            <c:if test="${sessionScope.user.status == 'Rejected'}">
                <span class="rejected-badge">
                    <i class='bx bx-badge-check'></i>
                    Your CCCD is rejected. Please upload CCCD again. Check your mail to see the reason.
                </span>
            </c:if>
        </div>
    </div>

    <div class="page-header-right">
        <button type="button" class="find-station-btn" onclick="window.location.href = 'map.jsp'">
            <i class='bx bx-map'></i>
            <span>Find Station</span>
        </button>
        <!-- Wallet Balance -->
        <c:choose>
            <c:when test="${sessionScope.user.status == 'Active'}">
                <div class="wallet-balance" onclick="openTopupModal()" style="cursor: pointer;" title="Click to top up">
                    <i class='bx bx-wallet'></i>
                    <span>
                        <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                    </span>
                </div>
            </c:when>
            <c:otherwise>
                <div class="wallet-balance disabled" onclick="showStatusError('${sessionScope.user.status}')" style="cursor: not-allowed;" title="Your account is not active">
                    <i class='bx bx-wallet'></i>
                    <span>
                        <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                    </span>
                </div>
            </c:otherwise>
        </c:choose>
        <div class="user-menu">
            <button type="button" class="user-menu-trigger" onclick="toggleUserMenu()">
                <c:choose>
                    <c:when test="${not empty sessionScope.user.avatarUrl and sessionScope.user.avatarUrl ne '[]'}">
                        <c:choose>
                            <c:when test="${sessionScope.user.avatarUrl.startsWith('http')}">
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
                        <c:when test="${not empty sessionScope.user.fullName}">${sessionScope.user.fullName}</c:when>
                        <c:otherwise>User</c:otherwise>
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

<!-- Wallet Topup Modal -->
<div id="topupModal" class="modal">
    <div class="topup-modal-content" style="max-width: 500px;">
        <div class="topup-modal-header">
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
                        <fmt:formatNumber value="${sessionScope.user.walletBalance}" pattern="#,###" /> VND
                    </div>
                </div>

                <div style="margin-bottom: 24px;">
                    <label for="topupAmount" style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                        Top-up Amount <span style="color: #ef4444;">*</span>
                    </label>
                    <input type="text"
                           id="topupAmount"
                           name="amount"
                           min="10000"
                           step="1000"
                           placeholder="Enter amount (minimum 10.000 VND)"
                           required
                           style="width: 100%; padding: 12px 16px; border: 2px solid #e5e7eb; border-radius: 8px; font-size: 14px; outline: none; transition: border-color 0.3s;">
                    <small style="display: block; margin-top: 4px; color: #6b7280; font-size: 12px;">
                        Minimum amount: 10,000 VND
                    </small>
                </div>

                <div style="margin-bottom: 24px;">
                    <label style="display: block; font-size: 14px; font-weight: 600; color: #374151; margin-bottom: 8px;">
                        Quick Select
                    </label>
                    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px;">
                        <button type="button" class="quick-amount-btn" onclick="setAmount(50000)">50.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(100000)">100.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(200000)">200.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(500000)">500.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(1000000)">1.000.000 VND</button>
                        <button type="button" class="quick-amount-btn" onclick="setAmount(2000000)">2.000.000 VND</button>
                    </div>
                </div>

                <div style="border-top: 1px solid #e5e7eb; padding-top: 20px; margin-top: 20px;">
                    <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 16px;">
                        <img src="https://sandbox.vnpayment.vn/paymentv2/Images/brands/logo.svg" alt="VNPay" style="height: 24px;">
                        <span style="font-size: 12px; color: #6b7280;">Payment via VNPay</span>
                    </div>

                    <div style="display: flex; gap: 12px; justify-content: flex-end;">
                        <button type="button" class="summary-btn secondary" onclick="closeTopupModal()">Cancel</button>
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
    function toggleMobileSidebar() {
<<<<<<< HEAD
    const sidebar = document.querySelector('.sidebar');
    if (sidebar) {
        // Thêm/xóa class 'active' để kích hoạt CSS [cite: 1825]
        sidebar.classList.toggle('active'); 
    }
}
=======
        const sidebar = document.querySelector('.sidebar');
        if (sidebar) {
            // Thêm/xóa class 'active' để kích hoạt CSS [cite: 1825]
            sidebar.classList.toggle('active');
        }
    }
>>>>>>> ad76b10b090dff1a05edd156407059914d4df6b2
    function toggleUserMenu() {
        const dropdown = document.getElementById('userMenuDropdown');
        dropdown.classList.toggle('show');
    }

    // Close dropdown when clicking outside
    window.addEventListener('click', function (e) {
        const trigger = document.querySelector('.user-menu-trigger');
        if (trigger && !trigger.contains(e.target)) {
            const dropdown = document.getElementById('userMenuDropdown');
            if (dropdown && dropdown.classList.contains('show')) {
                dropdown.classList.remove('show');
            }
        }
    });

    function openTopupModal() {
        const modal = document.getElementById('topupModal');
        if (!modal)
            return;
        modal.style.display = 'flex';
        const amount = document.getElementById('topupAmount');
        if (amount)
            amount.value = '';
    }

    function closeTopupModal() {
        const modal = document.getElementById('topupModal');
        if (!modal)
            return;
        modal.style.display = 'none';
    }

    // Hàm định dạng số tiền theo format "50.000"
    function formatCurrency(value) {
        return value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, '.');
    }

    // Hàm xóa định dạng (trả về số nguyên)
    function unformatCurrency(value) {
        return value.replace(/\./g, '');
    }

    // Cập nhật giá trị khi người dùng nhập vào ô Top-up Amount
    document.getElementById('topupAmount').addEventListener('input', function (e) {
        const input = e.target;
        const unformattedValue = unformatCurrency(input.value); // Xóa định dạng
        if (!isNaN(unformattedValue) && unformattedValue !== '') {
            if (unformattedValue.length <= 8) { // Giới hạn số tiền tối đa 8 chữ số (99.999.999)
                input.value = formatCurrency(unformattedValue); // Định dạng lại
            } else {
                input.value = formatCurrency(unformattedValue.slice(0, 8)); // Cắt bớt nếu vượt quá
            }
        } else {
            input.value = ''; // Xóa giá trị nếu không hợp lệ
        }
    });

    // Cập nhật giá trị khi chọn số tiền từ các nút "Quick Select"
    function setAmount(amount) {
        const input = document.getElementById('topupAmount');
        if (!input)
            return;
        input.value = formatCurrency(amount); // Định dạng số tiền

        // Cập nhật trạng thái nút
        document.querySelectorAll('.quick-amount-btn').forEach(btn => btn.classList.remove('active'));
        if (event && event.target)
            event.target.classList.add('active');
    }

    // Validate form before submit
    // Validate form before submit
    (function () {
        const form = document.getElementById('topupForm');
        if (!form)
            return;

        form.addEventListener('submit', function (e) {
            const input = document.getElementById('topupAmount');
            const amount = parseInt(unformatCurrency(input.value)); // Xóa định dạng trước khi gửi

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

            // Cập nhật giá trị input thành số nguyên trước khi gửi
            input.value = amount;
            return true;
        });
    })();

    // Close topup modal when clicking outside
    window.addEventListener('click', function (e) {
        const modal = document.getElementById('topupModal');
        if (modal && e.target === modal) {
            closeTopupModal();
        }
    });
</script>