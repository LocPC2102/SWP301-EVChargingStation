<%-- File: /evgrid-demo-admin/assets/staff-report-incidents.jsp (Đã cập nhật Filter Bar) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ include file="admin-header.jsp" %>
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" /> 
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<%-- Thêm Font Awesome nếu bạn chưa có trong layout chính --%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
    .filter-bar {
        border:none;
        box-shadow: 0 6px 16px rgba(0, 0, 0, 0.09);
    }
    .btn-delete {
        background-color: #dc3545;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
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
</style>

<h2><fmt:message key="staffList.title" /></h2>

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
                <td>
                    <fmt:message key="staffList.confirm.delete" var="confirmDeleteMsg"/>
                    <form method="post" action="${pageContext.request.contextPath}/StaffController" style="display:inline"
                          onsubmit="return confirm('${confirmDeleteMsg}');">
                        <input type="hidden" name="action" value="deleteStaff" />
                        <input type="hidden" name="staffId" value="${s.staffId}" />
                        <%-- Không cần userIdToDelete ở đây nữa vì Controller sẽ tự lấy --%>
                        <button type="submit" class="btn-delete"><fmt:message key="button.delete" /></button>
                    </form>
                    <%-- Nút Detail sẽ mở Modal (cần thêm JS nếu chưa có) --%>
                    <button type="button" class="btn-detail-staff"><fmt:message key="button.detail" /></button> 
                </td>
            </tr>
        </c:forEach>
         <c:if test="${count == 0}">
             <tr>
                 <td colspan="6" style="text-align: center;"><fmt:message key="staffList.noStaffFound" /></td> <%-- Cập nhật colspan --%>
             </tr>
         </c:if>
    </tbody>
</table>

       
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
</script>