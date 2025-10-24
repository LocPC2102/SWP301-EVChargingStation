<%-- File: /evgrid-demo-admin/assets/users.jsp (Đã cập nhật) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" /> 

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<h2><fmt:message key="userList.title" /></h2>

<%-- Khối Thống kê (Giữ nguyên) --%>
<div class="stat-container">

    <%-- Card 1: Total Drivers --%>
    <div class="stat-card">
        <h4><fmt:message key="user.stats.total" /></h4>
        <%-- Wrapper mới cho nội dung --%>
        <div class="stat-content">
            <%-- Wrapper cho số liệu bên trái --%>
            <div class="stat-main">
                <p>${totalDrivers}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change increase">
                <i class="fas fa-arrow-up"></i>
                5.0%
            </span>
        </div>
    </div>

    <%-- Card 2: Pending Drivers --%>
    <div class="stat-card">
        <h4><fmt:message key="user.stats.pending" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${pendingDrivers}</p>
                <span class="stat-from">from 2024</span>
            </div>
            <span class="stat-change increase">
                <i class="fas fa-arrow-up"></i>
                1.2%
            </span>
        </div>
    </div>

    <%-- Card 3: Active Drivers --%>
    <div class="stat-card">
        <h4><fmt:message key="user.stats.active" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${activeDrivers}</p>
                <span class="stat-from">from 2024</span>
            </div>
            <span class="stat-change decrease">
                <i class="fas fa-arrow-down"></i>
                2.8%
            </span>
        </div>
    </div>

    <%-- Card 4: Today's Signups --%>
    <div class="stat-card">
        <h4><fmt:message key="user.stats.today" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${todaySignups}</p>
                <span class="stat-from">from 2024</span>
            </div>
            <span class="stat-change no-change">
                0.0%
            </span>
        </div>
    </div>
</div>

<%-- ============================================= --%>
<%-- THANH FILTER MỚI --%>
<%-- ============================================= --%>

<%-- B1: Xác định xem người dùng đã tìm kiếm gì trước đó --%>
<c:set var="currentSearchType" value="name" /> <%-- Mặc định --%>
<c:set var="currentSearchQuery" value="${currentSearchName}" />

<c:if test="${not empty currentSearchEmail}">
    <c:set var="currentSearchType" value="email" />
    <c:set var="currentSearchQuery" value="${currentSearchEmail}" />
</c:if>
<c:if test="${not empty currentSearchPhone}">
    <c:set var="currentSearchType" value="phone" />
    <c:set var="currentSearchQuery" value="${currentSearchPhone}" />
</c:if>

<div class="filter-bar">
    <%-- Form mới trỏ đến UserAdminController --%>
    <form method="get" action="${pageContext.request.contextPath}/UserAdminController" class="new-filter-form">
        <%-- Gửi action 'manageUsers' để controller biết phải làm gì --%>
        <input type="hidden" name="action" value="manageUsers">
        
        <%-- Các trường ẩn này sẽ được JS cập nhật và gửi đi --%>
        <input type="hidden" name="searchName" id="hiddenSearchName" value="${currentSearchName}">
        <input type="hidden" name="searchEmail" id="hiddenSearchEmail" value="${currentSearchEmail}">
        <input type="hidden" name="searchPhone" id="hiddenSearchPhone" value="${currentSearchPhone}">

        <%-- A. NHÓM SEARCH (Gộp Select + Input) --%>
        <div class="search-group-wrapper">
            <%-- A1. Select chọn loại search --%>
            <select id="searchTypeSelect" class="search-type-select">
                <option value="name" ${currentSearchType == 'name' ? 'selected' : ''}>
                    <fmt:message key="userList.search.name"/>
                </option>
                <option value="email" ${currentSearchType == 'email' ? 'selected' : ''}>
                    <fmt:message key="userList.search.email"/>
                </option>
                <option value="phone" ${currentSearchType == 'phone' ? 'selected' : ''}>
                    <fmt:message key="userList.search.phone"/>
                </option>
            </select>
            
            <%-- A2. Ô input search chính --%>
            <div class="search-input-wrapper">
                <i class="search-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M9 3.5a5.5 5.5 0 100 11 5.5 5.5 0 000-11zM2 9a7 7 0 1112.452 4.391l3.328 3.329a.75.75 0 11-1.06 1.06l-3.329-3.328A7 7 0 012 9z" clip-rule="evenodd" />
                    </svg>
                </i>
                <%-- Đặt placeholder động --%>
                <fmt:message key="userList.search.name.placeholder" var="namePlaceholder"/>
                <fmt:message key="userList.search.email.placeholder" var="emailPlaceholder"/>
                <fmt:message key="userList.search.phone.placeholder" var="phonePlaceholder"/>
                <c:set var="currentPlaceholder" value="${namePlaceholder}" />
                <c:if test="${currentSearchType == 'email'}"><c:set var="currentPlaceholder" value="${emailPlaceholder}" /></c:if>
                <c:if test="${currentSearchType == 'phone'}"><c:set var="currentPlaceholder" value="${phonePlaceholder}" /></c:if>
                
                <input 
                    type="text" 
                    id="searchQueryInput" 
                    value="${currentSearchQuery}"
                    placeholder="${currentPlaceholder}"
                    class="search-input-main">
            </div>
        </div>

        <%-- B. NHÓM ACTIONS (Các Filter và Nút) --%>
        <div class="filter-actions-wrapper">
            <%-- B1. Filter theo Status (như yêu cầu) --%>
            <select name="statusFilter" id="statusFilter" class="filter-select-dropdown">
                <option value="" ${empty currentStatusFilter ? 'selected' : ''}><fmt:message key="userList.filter.status"/>...</option>
                <option value="PENDING" ${currentStatusFilter == 'PENDING' ? 'selected' : ''}><fmt:message key="status.user.PENDING" /></option>
                <option value="ACTIVE" ${currentStatusFilter == 'ACTIVE' ? 'selected' : ''}><fmt:message key="status.user.ACTIVE" /></option>
                <option value="REJECTED" ${currentStatusFilter == 'REJECTED' ? 'selected' : ''}><fmt:message key="status.user.REJECTED" /></option>
                <option value="INACTIVE" ${currentStatusFilter == 'INACTIVE' ? 'selected' : ''}><fmt:message key="status.user.INACTIVE" /></option>
                <option value="BANNED" ${currentStatusFilter == 'BANNED' ? 'selected' : ''}><fmt:message key="status.user.BANNED" /></option>
            </select>
            
            <%-- B2. Nút Filter (giống hình) --%>
            <button type="submit" class="btn btn-filter">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                  <path fill-rule="evenodd" d="M2.628 1.601C5.028 1.206 7.49 1 10 1s4.973.206 7.372.601a.75.75 0 01.628.74v2.288a2.25 2.25 0 01-.659 1.59l-4.682 4.683a2.25 2.25 0 00-.659 1.59v3.037c0 .684-.31 1.33-.844 1.757l-1.937 1.55A.75.75 0 018 18.25v-5.757a2.25 2.25 0 00-.659-1.59L2.659 6.22A2.25 2.25 0 012 4.629V2.34a.75.75 0 01.628-.74z" clip-rule="evenodd" />
                </svg>
                <fmt:message key="button.filter" />
            </button>
            
            <%-- B3. Nút Xóa Lọc --%>
            <a href="${pageContext.request.contextPath}/UserAdminController?action=manageUsers" class="btn-clear-filter"><fmt:message key="button.clearFilter" /></a>
        </div>
    </form>
</div>
<%-- ============================================= --%>
<%-- KẾT THÚC THANH FILTER MỚI --%>
<%-- ============================================= --%>


<%-- Thông báo (Giữ nguyên) --%>
<c:if test="${not empty SUCCESS}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        ${SUCCESS}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    <c:remove var="SUCCESS" scope="session"/>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        ${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    <c:remove var="error" scope="session"/>
</c:if>

<%-- Bảng (Giữ nguyên) --%>
<div class="table-responsive">
    <table>
        <thead>
            <tr>
                <th><fmt:message key="userList.header.stt" /></th>
                <th><fmt:message key="userList.header.name" /></th>
                <th><fmt:message key="userList.header.email" /></th>
                <th><fmt:message key="userList.header.phone" /></th>
                <th><fmt:message key="userList.header.role" /></th>
                <th><fmt:message key="userList.header.wallet" /></th>
                <th><fmt:message key="userList.header.status" /></th>
                <th><fmt:message key="userList.header.action" /></th>
            </tr>
        </thead>
        <tbody>
            <c:set var="count" value="0" scope="page" />
            <c:forEach var="u" items="${users}">
                <c:if test="${u.role == 'DRIVER'}"> <%-- Chỉ hiển thị DRIVER --%>
                    <c:set var="count" value="${count + 1}" scope="page" />
                    <tr data-userid="${u.userId}" data-fullname="${u.fullName}" data-email="${u.email}" data-phone="${u.phoneNumber}" data-role="${u.role}" data-status="${u.status}">
                        <td>${count}</td>
                        <td>${u.fullName}</td>
                        <td>${u.email}</td>
                        <td>${u.phoneNumber}</td>
                        <td>${u.role}</td>
                        <td style="min-width: 100px">
                            <span class="wallet-balance-value" data-balance="${u.walletBalance}">******</span>
                            <fmt:message key="userList.tooltip.toggleBalance" var="toggleTitle"/>
                            <i class="fas fa-eye toggle-balance-visibility" style="cursor: pointer; float:right;" title="${toggleTitle}"></i>
                        </td>
                        <td>
                            <span class="status-badge ${u.status == 'ACTIVE' ? 'status-active' : u.status == 'PENDING' ? 'status-pending' : u.status == 'REJECTED' ? 'status-rejected' : u.status == 'BANNED' ? 'status-banned' : 'status-inactive'}">
                                ${u.status}
                            </span>
                        </td>
                        <td>
                            <fmt:message key="userList.confirm.delete" var="confirmUserDeleteMsg"/>
                            <form method="post" action="${pageContext.request.contextPath}/UserAdminController" style="display:inline" onsubmit="return confirm('${confirmUserDeleteMsg}');">
                                <input type="hidden" name="action" value="deleteUser" />
                                <input type="hidden" name="userId" value="${u.userId}" />
                                <button type="submit" class="btn btn-danger btn-sm btn-delete"><fmt:message key="button.delete" /></button>
                            </form>
                            <button type="button" class="btn btn-secondary btn-sm btn-detail-user"
                                    onclick="window.location.href = '${pageContext.request.contextPath}/UserAdminController?action=viewUserDetail&userId=${u.userId}'">
                                <fmt:message key="button.detail" />
                            </button>
                        </td>
                    </tr>
                </c:if>
            </c:forEach>
            <c:if test="${count == 0}">
                <tr>
                    <td colspan="8" style="text-align: center;"><fmt:message key="userList.noUsersFound" /></td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<%-- ============================================= --%>
<%-- CSS VÀ SCRIPT MỚI --%>
<%-- ============================================= --%>
<style>  
    /* --- CSS Nút Bấm Cũ --- */
    .btn-delete {
        background-color: #dc3545;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
    }
    .btn-detail-user {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
        margin-left: 5px;
    }

   
    /* ============================================= */
    /* ### CSS CHO THANH FILTER/SEARCH MỚI ### */
    /* ============================================= */
    .filter-bar {
        background-color: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 8px;
        padding: 12px 16px;
        margin-bottom: 25px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03);
        transition: all 0.3s;
    }
    .new-filter-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        justify-content: space-between;
        gap: 16px;
    }
    /* --- A. Nhóm Search (Trái) --- */
    .search-group-wrapper {
        display: flex;
        align-items: center;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        overflow: hidden; 
        transition: all 0.3s;
        flex-grow: 1; 
        min-width: 300px; 
    }
    .search-group-wrapper:focus-within {
        border-color: var(--dark-accent-color);
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
    }
    .search-type-select {
        padding: 9px 12px;
        border: none;
        border-right: 1px solid #e5e7eb;
        background-color: #f9fafb;
        color: #4b5563;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s;
    }
    .search-type-select:focus { outline: none; }
    .search-input-wrapper {
        position: relative;
        display: flex;
        align-items: center;
        flex-grow: 1;
    }
    .search-input-wrapper .search-icon {
        position: absolute;
        left: 10px;
        width: 20px;
        height: 20px;
        color: #9ca3af;
    }
    .search-input-wrapper .search-icon svg { width: 100%; height: 100%; }
    .search-input-main {
        width: 100%;
        padding: 10px 12px 10px 38px; 
        border: none;
        font-size: 14px;
        transition: all 0.3s;
    }
    .search-input-main:focus { outline: none; }
    /* --- B. Nhóm Actions (Phải) --- */
    .filter-actions-wrapper {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 12px;
    }
    .filter-select-dropdown {
        padding: 8px 12px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 14px;
        background-color: #ffffff;
        transition: all 0.3s;
        min-width: 140px;
    }
    .filter-select-dropdown:focus {
        border-color: var(--dark-accent-color);
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
        outline: none;
    }
    .btn-filter {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 8px 16px;
        border-radius: 6px;
        cursor: pointer;
        text-decoration: none;
        font-weight: 500;
        background-color: #111827;
        color: white;
        border: 1px solid #111827;
        transition: all 0.2s;
    }
    .btn-filter:hover { background-color: #374151; }
    .btn-filter svg { width: 16px; height: 16px; }
    .btn-clear-filter {
        padding: 8px 12px;
        color: #4b5563;
        font-weight: 500;
        text-decoration: none;
        border-radius: 6px;
        transition: all 0.2s;
    }
    .btn-clear-filter:hover {
        background-color: #f3f4f6;
        color: #111827;
    }
    /* --- Dark Mode cho Filter Mới --- */
    body.dark-mode .filter-bar {
        background-color: rgba(31, 41, 55, 0.3);
        border-color: rgba(255, 255, 255, 0.1);
        box-shadow: none;
        backdrop-filter: blur(8px);
    }
    body.dark-mode .search-group-wrapper {
        background-color: transparent;
        border-color: rgba(255, 255, 255, 0.2);
    }
    body.dark-mode .search-group-wrapper:focus-within {
        border-color: var(--dark-accent-color);
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
    }
    body.dark-mode .search-type-select {
        background-color: rgba(31, 41, 55, 0.5);
        border-right-color: rgba(255, 255, 255, 0.1);
        color: #c9d1d9;
    }
    body.dark-mode .search-input-wrapper .search-icon { color: #8b949e; }
    body.dark-mode .search-input-main {
        background-color: transparent;
        color: #c9d1d9;
    }
    body.dark-mode .search-input-main::placeholder { color: #8b949e; }
    body.dark-mode .filter-select-dropdown {
        background-color: transparent;
        border-color: rgba(255, 255, 255, 0.2);
        color: #c9d1d9;
    }
    body.dark-mode .filter-select-dropdown option {
        background-color: #0D1117; 
        color: #c9d1d9;
    }
    body.dark-mode .btn-filter {
        background-color: var(--dark-accent-color);
        border-color: var(--dark-accent-color);
        color: white;
    }
    body.dark-mode .btn-filter:hover { filter: brightness(1.15); }
    body.dark-mode .btn-clear-filter { color: #8b949e; }
    body.dark-mode .btn-clear-filter:hover {
        background-color: rgba(255, 255, 255, 0.1);
        color: #f0f6fc;
    }
</style>
       
<script>
    document.addEventListener('DOMContentLoaded', function () {
        
        // --- Script Ẩn/Hiện Số Dư (Giữ nguyên) ---
        const toggleIcons = document.querySelectorAll('.toggle-balance-visibility');
        toggleIcons.forEach(icon => {
            icon.addEventListener('click', function () {
                const balanceSpan = this.parentElement.querySelector('.wallet-balance-value');
                if (!balanceSpan) return;
                const actualBalance = balanceSpan.getAttribute('data-balance');
                const isMasked = balanceSpan.textContent === '******';
                
                const showTitle = '<fmt:message key="userList.tooltip.showBalance"/>';
                const hideTitle = '<fmt:message key="userList.tooltip.hideBalance"/>';

                if (isMasked) {
                    try {
                        const formattedBalance = parseFloat(actualBalance).toLocaleString('vi-VN', {
                            style: 'currency',
                            currency: 'VND'
                        });
                        balanceSpan.textContent = formattedBalance;
                    } catch (e) {
                        balanceSpan.textContent = "Lỗi";
                    }
                    this.classList.remove('fa-eye');
                    this.classList.add('fa-eye-slash');
                    this.setAttribute('title', hideTitle);
                } else {
                    balanceSpan.textContent = '******';
                    this.classList.remove('fa-eye-slash');
                    this.classList.add('fa-eye');
                    this.setAttribute('title', showTitle);
                }
            });
        });

        // --- MỚI: JAVASCRIPT CHO THANH SEARCH ---
        
        // Lấy các element
        const searchTypeSelect = document.getElementById('searchTypeSelect');
        const searchQueryInput = document.getElementById('searchQueryInput');
        const hiddenSearchName = document.getElementById('hiddenSearchName');
        const hiddenSearchEmail = document.getElementById('hiddenSearchEmail');
        const hiddenSearchPhone = document.getElementById('hiddenSearchPhone');
        const form = document.querySelector('.new-filter-form');

        // Lấy placeholder đã được render
        const placeholders = {
            name: "${namePlaceholder}",
            email: "${emailPlaceholder}",
            phone: "${phonePlaceholder}"
        };

        // Hàm cập nhật các trường ẩn dựa trên input
        function updateHiddenFields() {
            const query = searchQueryInput.value;
            const type = searchTypeSelect.value;
            
            // Xóa hết giá trị cũ
            hiddenSearchName.value = '';
            hiddenSearchEmail.value = '';
            hiddenSearchPhone.value = '';

            // Đặt giá trị mới vào đúng trường
            if (type === 'name') {
                hiddenSearchName.value = query;
            } else if (type === 'email') {
                hiddenSearchEmail.value = query;
            } else if (type === 'phone') {
                hiddenSearchPhone.value = query;
            }
        }

        // Hàm cập nhật placeholder khi đổi Select
        function updatePlaceholder() {
            const type = searchTypeSelect.value;
            searchQueryInput.placeholder = placeholders[type] || placeholders.name;
        }

        // --- Gắn sự kiện ---
        if(searchQueryInput) {
            // 1. Khi gõ vào ô search
            searchQueryInput.addEventListener('input', updateHiddenFields);
        }

        if(searchTypeSelect) {
            // 2. Khi thay đổi loại search (Name/Email/Phone)
            searchTypeSelect.addEventListener('change', function() {
                updatePlaceholder(); 
                updateHiddenFields(); 
            });
        }
        
        if(form) {
            // 3. Khi submit form, đảm bảo dữ liệu là mới nhất
            form.addEventListener('submit', updateHiddenFields);
        }

    });
</script>