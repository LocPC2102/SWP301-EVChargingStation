<%-- File: /evgrid-demo-admin/assets/users.jsp (Đã cập nhật) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="admin-header.jsp" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<h2>User List</h2>

<%-- Khối Thống kê (Giữ nguyên) --%>
<div class="stat-container">

    <%-- Card 1: Total Drivers --%>
    <div class="stat-card">
        <h4>Total Users</h4>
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
        <h4>Pending Users</h4>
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
        <h4>Active Users</h4>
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
        <h4>New Users Today</h4>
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
                    Username
                </option>
                <option value="email" ${currentSearchType == 'email' ? 'selected' : ''}>
                    Email
                </option>
                <option value="phone" ${currentSearchType == 'phone' ? 'selected' : ''}>
                    Phone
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
                <c:set var="namePlaceholder" value="Search by name..."/>
                <c:set var="emailPlaceholder" value="Search by email..."/>
                <c:set var="phonePlaceholder" value="Search by phone number..."/>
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
                                <option value="" ${empty currentStatusFilter ? 'selected' : ''}>Status</option>
                                <option value="Pending" ${currentStatusFilter == 'Pending' ? 'selected' : ''}>Pending</option>
                                <option value="Active" ${currentStatusFilter == 'Active' ? 'selected' : ''}>Active</option>
                                <option value="Rejected" ${currentStatusFilter == 'Rejected' ? 'selected' : ''}>Rejected</option>
                                <option value="Inactive" ${currentStatusFilter == 'Inactive' ? 'selected' : ''}>Inactive</option>
                                <option value="Banned" ${currentStatusFilter == 'Banned' ? 'selected' : ''}>Banned</option>
                            </select>

            <%-- B2. Nút Filter (giống hình) --%>
            <button type="submit" class="btn btn-filter">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                <path fill-rule="evenodd" d="M2.628 1.601C5.028 1.206 7.49 1 10 1s4.973.206 7.372.601a.75.75 0 01.628.74v2.288a2.25 2.25 0 01-.659 1.59l-4.682 4.683a2.25 2.25 0 00-.659 1.59v3.037c0 .684-.31 1.33-.844 1.757l-1.937 1.55A.75.75 0 018 18.25v-5.757a2.25 2.25 0 00-.659-1.59L2.659 6.22A2.25 2.25 0 012 4.629V2.34a.75.75 0 01.628-.74z" clip-rule="evenodd" />
                </svg>
                Filter
            </button>

            <%-- B3. Nút Xóa Lọc --%>
            <a href="${pageContext.request.contextPath}/UserAdminController?action=manageUsers" class="btn-clear-filter">Clear</a>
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
                <th>No</th>
                <th>Fullname</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Role</th>
                <th>Wallet Balance</th>
                <th>Status</th>
                <th>Action</th>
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
                            <c:set var="toggleTitle" value="Show/Hide balance"/>
                            <i class="fas fa-eye toggle-balance-visibility" style="cursor: pointer; float:right;" title="${toggleTitle}"></i>
                        </td>
                        <td>
                            <span class="status-badge ${u.status == 'Active' ? 'status-active' : u.status == 'Pending' ? 'status-pending' : u.status == 'Rejected' ? 'status-rejected' : u.status == 'Banned' ? 'status-banned' : 'status-inactive'}">
                                ${u.status}
                            </span>
                        </td>
                        <td class="action-cell"> 
                            <button type="button" class="btn-detail btn-icon btn-icon-secondary"
                                    title="${detailTitle}"
                                    onclick="window.location.href = '${pageContext.request.contextPath}/UserAdminController?action=viewUserDetail&userId=${u.userId}'">
                                <i class="fas fa-edit"></i>
                            </button>
                        </td>
                    </tr>
                </c:if>
            </c:forEach>
            <c:if test="${count == 0}">
                <tr>
                    <td colspan="8" style="text-align: center;">No matching users found.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
            <c:if test="${totalPages > 1}">
                <div class="pagination-container">
                    <div class="pagination-info">
                        Showing page ${currentPage} of ${totalPages}
                        (${totalFilteredDrivers} users) <%-- Sử dụng biến mới --%>
                    </div>

                    <div class="pagination-controls">
                        <c:set var="baseUrl" value="UserAdminController?action=manageUsers" />
                        <c:if test="${not empty currentSearchName}">
                            <c:set var="baseUrl" value="${baseUrl}&searchName=${currentSearchName}" />
                        </c:if>
                        <c:if test="${not empty currentSearchEmail}">
                            <c:set var="baseUrl" value="${baseUrl}&searchEmail=${currentSearchEmail}" />
                        </c:if>
                        <c:if test="${not empty currentSearchPhone}">
                            <c:set var="baseUrl" value="${baseUrl}&searchPhone=${currentSearchPhone}" />
                        </c:if>
                        <c:if test="${not empty currentStatusFilter}">
                            <c:set var="baseUrl" value="${baseUrl}&statusFilter=${currentStatusFilter}" />
                        </c:if>

                        <c:if test="${currentPage > 1}">
                            <a href="${baseUrl}&page=1" class="page-btn">
                                <i class="fas fa-angle-double-left"></i>
                            </a>
                        </c:if>

                        <c:if test="${currentPage > 1}">
                            <a href="${baseUrl}&page=${currentPage - 1}" class="page-btn">
                                <i class="fas fa-angle-left"></i>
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
                                <i class="fas fa-angle-right"></i>
                            </a>
                        </c:if>

                        <c:if test="${currentPage < totalPages}">
                            <a href="${baseUrl}&page=${totalPages}" class="page-btn">
                                <i class="fas fa-angle-double-right"></i>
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
                               onkeypress="if (event.key === 'Enter') jumpToPage()">
                        <button onclick="jumpToPage()" class="jump-btn">Go</button>
                    </div>
                </div>
            </c:if>
</div>
<script>
    document.addEventListener('DOMContentLoaded', function () {

        // --- Script Ẩn/Hiện Số Dư (Giữ nguyên) ---
        const toggleIcons = document.querySelectorAll('.toggle-balance-visibility');
        toggleIcons.forEach(icon => {
            icon.addEventListener('click', function () {
                const balanceSpan = this.parentElement.querySelector('.wallet-balance-value');
                if (!balanceSpan)
                    return;
                const actualBalance = balanceSpan.getAttribute('data-balance');
                const isMasked = balanceSpan.textContent === '******';

                const showTitle = 'Show balance';
                const hideTitle = 'Hide balance';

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
        if (searchQueryInput) {
            // 1. Khi gõ vào ô search
            searchQueryInput.addEventListener('input', updateHiddenFields);
        }

        if (searchTypeSelect) {
            // 2. Khi thay đổi loại search (Name/Email/Phone)
            searchTypeSelect.addEventListener('change', function () {
                updatePlaceholder();
                updateHiddenFields();
            });
        }

        if (form) {
            // 3. Khi submit form, đảm bảo dữ liệu là mới nhất
            form.addEventListener('submit', updateHiddenFields);
        }

    });
    function jumpToPage() {
        const input = document.getElementById('jumpPageInput');
        const page = parseInt(input.value);

        // Lấy các giá trị từ biến JSTL mà servlet đã truyền qua
        const maxPage = ${not empty totalPages ? totalPages : 1};
        const searchName = '${currentSearchName}';
        const searchEmail = '${currentSearchEmail}';
        const searchPhone = '${currentSearchPhone}';
        const statusFilter = '${currentStatusFilter}';

        if (page >= 1 && page <= maxPage) {
            // Xây dựng URL động với các filter
            let url = 'UserAdminController?action=manageUsers';

            if (searchName) url += '&searchName=' + encodeURIComponent(searchName);
            if (searchEmail) url += '&searchEmail=' + encodeURIComponent(searchEmail);
            if (searchPhone) url += '&searchPhone=' + encodeURIComponent(searchPhone);
            if (statusFilter) url += '&statusFilter=' + encodeURIComponent(statusFilter);

            url += '&page=' + page; // Thêm trang muốn nhảy đến

            window.location.href = url;
        } else {
            // Cảnh báo nếu số trang không hợp lệ
            alert('Please enter a page number between 1 and ' + maxPage);
        }
    }
</script>