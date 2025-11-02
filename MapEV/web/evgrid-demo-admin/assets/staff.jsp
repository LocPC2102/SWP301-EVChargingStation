<%-- File: /evgrid-demo-admin/assets/staff-report-incidents.jsp (Đã cập nhật Filter Bar) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ include file="admin-header.jsp" %>
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" /> 
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/responsive.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<%-- Thêm Font Awesome nếu bạn chưa có trong layout chính --%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
    .filter-bar {
        border:none;
        box-shadow: 0 6px 16px rgba(0, 0, 0, 0.09);
    }
    .btn-detail-staff {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
        margin-left: 5px;
    }
    /* Pagination Styles */
    .pagination-container {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-top: 24px;
        padding: 20px 0;
        /* Giữ lại border-top nếu tệp gốc của bạn có */
        /* border-top: 1px solid #e5e7eb; */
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
        min-width: 36px;
        height: 36px;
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
        border-color: #10b981; /* Màu xanh chủ đạo của bạn */
        color: #10b981;
    }

    .page-btn.active {
        /* Bạn có thể dùng màu xanh dương của admin hoặc xanh lá của transaction */
        /* Dùng màu xanh dương của admin: */
        background: #007bff;
        color: white;
        border-color: #007bff;
        /* Dùng màu xanh lá của transaction: 
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border-color: #10b981;
        box-shadow: 0 2px 8px rgba(16, 185, 129, 0.25);
        */
    }

    .page-btn i {
        font-size: 18px;
        /* Cần Boxicons hoặc FontAwesome. Nếu dùng FontAwesome: */
        font-family: "Font Awesome 6 Free";
        font-weight: 900;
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
        border-color: #007bff; /* Màu xanh admin */
        box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
    }

    .jump-btn {
        padding: 8px 16px;
        background: #007bff; /* Màu xanh admin */
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .jump-btn:hover {
        background: #0056b3; /* Màu xanh admin đậm hơn */
    }
    body.dark-mode .pagination-info,
    body.dark-mode .jump-to-page span {
        color: #9ca3af; /* Chữ xám sáng */
    }

    body.dark-mode .page-btn {
        background-color: #374151; /* Nền tối (gray-700) */
        color: #e5e7eb;           /* Chữ sáng (gray-200) */
        border-color: #4b5563;   /* Viền tối (gray-600) */
    }

    body.dark-mode .page-btn:hover {
        background-color: #4b5563; /* Nền tối hơn khi hover (gray-600) */
        color: white;
        border-color: #007bff;     /* Giữ màu nhấn xanh dương khi hover */
    }

    /* Nút .active (màu xanh dương) đã tương phản tốt, không cần đổi */

    body.dark-mode .jump-to-page input {
        background-color: #374151; /* Nền tối */
        color: #e5e7eb;           /* Chữ sáng */
        border-color: #4b5563;   /* Viền tối */
    }

    body.dark-mode .jump-to-page input:focus {
        background-color: #4b5563; /* Nền tối hơn khi focus */
        border-color: #007bff;
        box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.3); /* Tăng độ sáng shadow */
    }
    .action-cell {
        white-space: nowrap; /* Giữ các nút trên một hàng */
    }

    .btn-icon {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 32px;
        height: 32px;
        padding: 0;
        border: none;
        border-radius: 50%; /* Bo tròn */
        cursor: pointer;
        transition: all 0.2s;
        margin-left: 4px;
        font-size: 14px;
        vertical-align: middle;
    }

    /* Màu xanh dương cho nút Detail/View */
    .btn-icon-secondary {
        background-color: #eef2ff; /* Nền xanh nhạt */
        color: #4f46e5; /* Icon màu xanh đậm */
    }

    .btn-icon-secondary:hover {
        background-color: #e0e7ff;
        color: #4338ca;
        box-shadow: 0 2px 4px rgba(79, 70, 229, 0.2);
    }
    .page-header-container {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        margin-bottom: 24px; /* Khoảng cách với khối stat bên dưới */
        flex-wrap: wrap; /* Cho phép xuống hàng trên màn hình nhỏ */
        gap: 16px;
    }

    .btn-add-staff {
        display: inline-flex;
        align-items: center;
        gap: 8px; 
        padding: 10px 16px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 6px;
        text-decoration: none; 
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s;
    }

    .btn-add-staff:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);background-color: #0056b3; 
    }

    .btn-add-staff i {
        font-size: 13px;
    }
    /* Responsive Pagination */
    @media (max-width: 768px) {
        .pagination-container {
            flex-direction: column;
            align-items: stretch;
        }

        .pagination-info,
        .jump-to-page {
            justify-content: center;
            text-align: center;
        }

        .pagination-controls {
            justify-content: center;
            flex-wrap: wrap;
        }

        .page-btn {
            min-width: 36px;
            height: 36px;
            font-size: 13px;
        }
    }
</style>

<h2><fmt:message key="staffList.title" /></h2>
<div class="page-header-container">
    <%-- NÚT THÊM MỚI --%>
    <a href="${pageContext.request.contextPath}/MainController?action=showAddStaff" class="btn-add-staff">
        <i class="fas fa-plus"></i>
        <fmt:message key="staffList.button.addStaff" />
    </a>
</div>
    
<div class="stat-container">
    <%-- Card 1: Total Staff (Mô phỏng Tăng) --%>
    <div class="stat-card">
        <h4><fmt:message key="staff.stats.total" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${totalStaff}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change increase">
                <i class="fas fa-arrow-up"></i>
                7.1%
            </span>
        </div>
    </div>

    <%-- Card 2: Active Staff (Mô phỏng không đổi) --%>
    <div class="stat-card">
        <h4><fmt:message key="staff.stats.active" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${activeStaff}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change no-change">
                0.0%
            </span>
        </div>
    </div>

    <%-- Card 3: Total Cash Handled (Mô phỏng Tăng) --%>
    <div class="stat-card">
        <h4><fmt:message key="staff.stats.totalCash" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <%-- Thay thế thẻ formatNumber bằng text cứng --%>
                <p><fmt:formatNumber value="${totalCashHandledToday}" type="currency" currencyCode="VND" maxFractionDigits="0"/></p>
            </div>
            

        </div>
    </div>

    <%-- Card 4: Today Staff Added (Mô phỏng Giảm) --%>
    <div class="stat-card">
        <h4><fmt:message key="staff.stats.todayAdded" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${todayStaffAdded}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change decrease">
                <i class="fas fa-arrow-down"></i>
                66.7%
            </span>
        </div>
    </div>
</div>
<%-- ============================================= --%>
<%-- THANH FILTER MỚI --%>
<%-- ============================================= --%>

<%-- B1: Xác định xem người dùng đã tìm kiếm gì trước đó --%>
<c:set var="currentSearchType" value="staff" /> <%-- Mặc định tìm theo tên Staff --%>
<c:set var="currentSearchQuery" value="${currentSearchStaffName}" />

<c:if test="${not empty currentSearchStationName}">
    <c:set var="currentSearchType" value="station" />
    <c:set var="currentSearchQuery" value="${currentSearchStationName}" />
</c:if>

<div class="filter-bar">
    <%-- Form mới trỏ đến StaffController (thông qua MainController) --%>
    <form method="get" action="${pageContext.request.contextPath}/MainController" class="new-filter-form">
        <input type="hidden" name="action" value="manageStaff">
        
        <%-- Các trường ẩn này sẽ được JS cập nhật và gửi đi --%>
        <input type="hidden" name="searchStaffName" id="hiddenSearchStaffName" value="${currentSearchStaffName}">
        <input type="hidden" name="searchStationName" id="hiddenSearchStationName" value="${currentSearchStationName}">

        <%-- A. NHÓM SEARCH (Gộp Select + Input) --%>
        <div class="search-group-wrapper">
            <%-- A1. Select chọn loại search --%>
            <select id="searchTypeSelect" class="search-type-select">
                <option value="staff" ${currentSearchType == 'staff' ? 'selected' : ''}>
                    <fmt:message key="staffList.search.staffName"/>
                </option>
                <option value="station" ${currentSearchType == 'station' ? 'selected' : ''}>
                   <fmt:message key="staffList.search.stationName"/>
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
                <fmt:message key="staffList.search.staffName.placeholder" var="staffPlaceholder"/>
                <fmt:message key="staffList.search.stationName.placeholder" var="stationPlaceholder"/>
                <c:set var="currentPlaceholder" value="${staffPlaceholder}" />
                <c:if test="${currentSearchType == 'station'}"><c:set var="currentPlaceholder" value="${stationPlaceholder}" /></c:if>
                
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
                 <option value="" ${empty currentStatusFilter ? 'selected' : ''}><fmt:message key="staffList.filter.status"/>...</option>
                 <option value="Active" ${currentStatusFilter == 'Active' ? 'selected' : ''}><fmt:message key="status.active" /></option>
                 <option value="OnLeave" ${currentStatusFilter == 'OnLeave' ? 'selected' : ''}><fmt:message key="status.onLeave" /></option>
                 <option value="Resigned" ${currentStatusFilter == 'Resigned' ? 'selected' : ''}><fmt:message key="status.resigned" /></option>
                 <option value="Suspended" ${currentStatusFilter == 'Suspended' ? 'selected' : ''}><fmt:message key="status.suspended" /></option>
            </select>
            
            <%-- B2. Filter theo Cash Handled (như yêu cầu) --%>
            <select name="cashFilter" id="cashFilter" class="filter-select-dropdown">
                 <option value="" ${empty currentCashFilter ? 'selected' : ''}><fmt:message key="staffList.filter.cash"/>...</option>
                 <option value="hasCash" ${currentCashFilter == 'hasCash' ? 'selected' : ''}><fmt:message key="staffList.filter.cash.processed" /></option>
                 <option value="noCash" ${currentCashFilter == 'noCash' ? 'selected' : ''}><fmt:message key="staffList.filter.cash.notProcessed" /></option>
            </select>

            <%-- B3. Nút Filter (giống hình) --%>
            <button type="submit" class="btn btn-filter">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                  <path fill-rule="evenodd" d="M2.628 1.601C5.028 1.206 7.49 1 10 1s4.973.206 7.372.601a.75.75 0 01.628.74v2.288a2.25 2.25 0 01-.659 1.59l-4.682 4.683a2.25 2.25 0 00-.659 1.59v3.037c0 .684-.31 1.33-.844 1.757l-1.937 1.55A.75.75 0 018 18.25v-5.757a2.25 2.25 0 00-.659-1.59L2.659 6.22A2.25 2.25 0 012 4.629V2.34a.75.75 0 01.628-.74z" clip-rule="evenodd" />
                </svg>
                <fmt:message key="button.filter" />
            </button>
            
            <%-- B4. Nút Xóa Lọc --%>
            <a href="${pageContext.request.contextPath}/MainController?action=manageStaff" class="btn-clear-filter"><fmt:message key="button.clearFilter" /></a>
        </div>
    </form>
</div>



<%-- Bảng Danh sách Staff (Giữ nguyên cấu trúc) --%>
<table>
    <thead>
        <tr>
            <th><fmt:message key="staffList.header.stt" /></th>
            <th><fmt:message key="staffList.header.station" /></th>
            <th><fmt:message key="staffList.header.name" /></th>
            <th><fmt:message key="staffList.header.cash" /></th>
            <th><fmt:message key="staffList.header.status" /></th>
            <th><fmt:message key="staffList.header.action" /></th>
        </tr>
    </thead>
    <tbody>
        <c:set var="count" value="0" scope="page"/>
        <c:forEach var="s" items="${staffs}">
            <c:set var="count" value="${count + 1}" scope="page"/>
            <tr data-staffid="${s.staffId}" data-stationid="${s.stationId}" data-userid="${s.userId}"
                data-fullname="${s.fullName}" data-cashhandledtoday="${s.cashHandledToday}"
                data-status="${s.status}" data-stationname="${s.stationName}" data-notes="${s.notes}" data-email="${s.email}">

                <td>${count}</td>
                <td>
                    <c:choose>
                        <c:when test="${not empty s.stationName}">
                            ${s.stationName}
                        </c:when>
                        <c:otherwise>
                            <span style="color: grey;"><fmt:message key="staffList.station.notAssigned" /></span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${s.fullName}</td>
                <%-- Format tiền tệ cho Cash Handled --%>
                <td><fmt:formatNumber value="${s.cashHandledToday}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                <td>
                    <c:set var="currentStatus" value="${not empty s.status ? s.status : 'UNKNOWN'}"/>
                    <span class="status-badge ${currentStatus == 'Active' ? 'status-active' : 
                                               currentStatus == 'OnLeave' ? 'status-onleave' : 
                                               currentStatus == 'Resigned' ? 'status-resigned' : 
                                               currentStatus == 'Suspended' ? 'status-suspended' : 
                                               'status-inactive'}"> 
                        <c:choose>
                            <c:when test="${currentStatus == 'UNKNOWN'}">(Chưa rõ)</c:when>
                            <c:otherwise>${currentStatus}</c:otherwise>
                        </c:choose>
                    </span>
                </td>
                <td class="action-cell">
                    <form method="post" action="${pageContext.request.contextPath}/StaffController" style="display:inline"
                          onsubmit="return confirm('${confirmDeleteMsg}');">
                        <input type="hidden" name="staffId" value="${s.staffId}" />
                    </form>
                    <fmt:message key="button.detail" var="detailTitle"/>

                    <%-- Nút bấm mới --%>
                    <button type="button" 
                            class="btn-detail-staff btn-icon btn-icon-secondary" 
                            title="${detailTitle}">
                        <i class="fas fa-edit"></i>
                    </button>
                </td>
            </tr>
        </c:forEach>
         <c:if test="${count == 0}">
             <tr>
                 <td colspan="6" style="text-align: center;"><fmt:message key="staffList.noStaffFound" /></td> 
             </tr>
         </c:if>
    </tbody>
</table>
<c:if test="${totalPages > 1}">
    <div class="pagination-container">
        <div class="pagination-info">
            <%-- Giả sử servlet trả về totalStaffs (tổng số nhân viên) --%>
            Showing page ${currentPage} of ${totalPages}
            (${totalStaffs} staffs)
        </div>

        <div class="pagination-controls">
            <c:set var="baseUrl" value="MainController?action=manageStaff" />
            <c:if test="${not empty currentSearchStaffName}">
                <c:set var="baseUrl" value="${baseUrl}&searchStaffName=${currentSearchStaffName}" />
            </c:if>
            <c:if test="${not empty currentSearchStationName}">
                <c:set var="baseUrl" value="${baseUrl}&searchStationName=${currentSearchStationName}" />
            </c:if>
            <c:if test="${not empty currentStatusFilter}">
                <c:set var="baseUrl" value="${baseUrl}&statusFilter=${currentStatusFilter}" />
            </c:if>
            <c:if test="${not empty currentCashFilter}">
                <c:set var="baseUrl" value="${baseUrl}&cashFilter=${currentCashFilter}" />
            </c:if>

            <c:if test="${currentPage > 1}">
                <a href="${baseUrl}&page=1" class="page-btn">
                    <i class="fas fa-angle-double-left"></i> <%-- Dùng icon FontAwesome --%>
                </a>
            </c:if>

            <c:if test="${currentPage > 1}">
                <a href="${baseUrl}&page=${currentPage - 1}" class="page-btn">
                    <i class="fas fa-angle-left"></i> <%-- Dùng icon FontAwesome --%>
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
                    <i class="fas fa-angle-right"></i> <%-- Dùng icon FontAwesome --%>
                </a>
            </c:if>

            <c:if test="${currentPage < totalPages}">
                <a href="${baseUrl}&page=${totalPages}" class="page-btn">
                    <i class="fas fa-angle-double-right"></i> <%-- Dùng icon FontAwesome --%>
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
       
<script>
    document.addEventListener('DOMContentLoaded', function () {
        
        // --- MỚI: JAVASCRIPT CHO THANH SEARCH STAFF/STATION ---
        
        // Lấy các element
        const searchTypeSelect = document.getElementById('searchTypeSelect');
        const searchQueryInput = document.getElementById('searchQueryInput');
        const hiddenSearchStaffName = document.getElementById('hiddenSearchStaffName');
        const hiddenSearchStationName = document.getElementById('hiddenSearchStationName');
        const form = document.querySelector('.new-filter-form');

        // Lấy placeholder đã được render
        const placeholders = {
            staff: "${staffPlaceholder}",
            station: "${stationPlaceholder}"
        };

        // Hàm cập nhật các trường ẩn dựa trên input
        function updateHiddenFields() {
            const query = searchQueryInput.value;
            const type = searchTypeSelect.value;
            
            // Xóa hết giá trị cũ
            hiddenSearchStaffName.value = '';
            hiddenSearchStationName.value = '';

            // Đặt giá trị mới vào đúng trường
            if (type === 'staff') {
                hiddenSearchStaffName.value = query;
            } else if (type === 'station') {
                hiddenSearchStationName.value = query;
            }
        }

        // Hàm cập nhật placeholder khi đổi Select
        function updatePlaceholder() {
            const type = searchTypeSelect.value;
            searchQueryInput.placeholder = placeholders[type] || placeholders.staff; // Mặc định là staff
        }

        // --- Gắn sự kiện ---
        if(searchQueryInput) {
            // 1. Khi gõ vào ô search
            searchQueryInput.addEventListener('input', updateHiddenFields);
        }

        if(searchTypeSelect) {
            // 2. Khi thay đổi loại search (Staff/Station)
            searchTypeSelect.addEventListener('change', function() {
                updatePlaceholder(); 
                updateHiddenFields(); // Cập nhật lại trường ẩn theo type mới
            });
        }
        
        if(form) {
            // 3. Khi submit form, đảm bảo dữ liệu là mới nhất
            form.addEventListener('submit', updateHiddenFields);
        }



    });
    function jumpToPage() {
        const input = document.getElementById('jumpPageInput');
        const page = parseInt(input.value);

        // Lấy các giá trị từ biến JSTL mà servlet đã truyền qua
        const maxPage = ${not empty totalPages ? totalPages : 1};
        const searchStaffName = '${currentSearchStaffName}';
        const searchStationName = '${currentSearchStationName}';
        const statusFilter = '${currentStatusFilter}';
        const cashFilter = '${currentCashFilter}';

        if (page >= 1 && page <= maxPage) {
            // Xây dựng URL động với các filter
            let url = 'MainController?action=manageStaff';

            if (searchStaffName) url += '&searchStaffName=' + encodeURIComponent(searchStaffName);
            if (searchStationName) url += '&searchStationName=' + encodeURIComponent(searchStationName);
            if (statusFilter) url += '&statusFilter=' + encodeURIComponent(statusFilter);
            if (cashFilter) url += '&cashFilter=' + encodeURIComponent(cashFilter);

            url += '&page=' + page; // Thêm trang muốn nhảy đến

            window.location.href = url;
        } else {
            // Cảnh báo nếu số trang không hợp lệ
            alert('Please enter a page number between 1 and ' + maxPage);
        }
    }
</script>