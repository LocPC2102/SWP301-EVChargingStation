<%-- File: /evgrid-demo-admin/assets/incident.jsp (Đã sửa) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<fmt:setLocale value="${sessionScope.currentLocale}" /> 
<fmt:setBundle basename="i18n.messages" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>

<%-- MỚI: Dịch tiêu đề --%>
<h2><fmt:message key="incident.list.title" /></h2>
    
<div class="stat-container">

    <%-- Card 1: Tổng Sự Cố (Mô phỏng Tăng) --%>
    <div class="stat-card">
        <h4><fmt:message key="incident.stats.total" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${totalIncident}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change increase">
                <i class="fas fa-arrow-up"></i>
                6.7%
            </span>
        </div>
    </div>

    <%-- Card 2: Sự Cố Mới (Mô phỏng Tăng) --%>
    <div class="stat-card">
        <h4><fmt:message key="incident.stats.new" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${newIncident}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change increase">
                <i class="fas fa-arrow-up"></i>
                50.0%
            </span>
        </div>
    </div>

    <%-- Card 3: Đã Xử Lý (Mô phỏng Giảm) --%>
    <div class="stat-card">
        <h4><fmt:message key="incident.stats.resolved" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${resolvedIncident}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change decrease">
                <i class="fas fa-arrow-down"></i>
                4.3%
            </span>
        </div>
    </div>

    <%-- Card 4: Sự Cố Hôm Nay (Mô phỏng không đổi) --%>
    <div class="stat-card">
        <h4><fmt:message key="incident.stats.today" /></h4>
        <div class="stat-content">
            <div class="stat-main">
                <p>${todayIncident}</p>
                <span class="stat-from">from 2024</span>
            </div>
            
            <span class="stat-change no-change">
                0.0%
            </span>
        </div>
    </div>
</div>

<%-- ============================================= --%>
<%-- THANH FILTER MỚI (ĐÃ THAY THẾ FORM CŨ) --%>
<%-- ============================================= --%>
<%-- B1: Lấy lại các giá trị filter đã search (nếu có) --%>
<c:set var="currentSearchType" value="${not empty currentSearchStaff ? 'staff' : 'station'}" />
<c:set var="currentSearchQuery" value="${not empty currentSearchStaff ? currentSearchStaff : currentSearchStation}" />

<div class="filter-bar">
    <form method="get" action="${pageContext.request.contextPath}/MainController" class="new-filter-form">
        <input type="hidden" name="action" value="listIncidents">
        
        <%-- Các trường ẩn này sẽ gửi dữ liệu thật sự đến Controller --%>
        <input type="hidden" name="searchStation" id="hiddenSearchStation" value="${currentSearchStation}">
        <input type="hidden" name="searchStaff" id="hiddenSearchStaff" value="${currentSearchStaff}">

        <%-- A. NHÓM SEARCH (Gộp Select + Input) --%>
        <div class="search-group-wrapper">
            <%-- A1. Select chọn loại search --%>
            <select name="searchType" id="searchTypeSelect" class="search-type-select">
                <option value="station" ${currentSearchType == 'station' ? 'selected' : ''}>
                    <fmt:message key="incident.filter.station"/>
                </option>
                <option value="staff" ${currentSearchType == 'staff' ? 'selected' : ''}>
                    <fmt:message key="incident.filter.staff"/>
                </option>
            </select>
            
            <%-- A2. Ô input search chính --%>
            <div class="search-input-wrapper">
                <i class="search-icon">
                    <%-- SVG Icon (thay cho emoji) --%>
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M9 3.5a5.5 5.5 0 100 11 5.5 5.5 0 000-11zM2 9a7 7 0 1112.452 4.391l3.328 3.329a.75.75 0 11-1.06 1.06l-3.329-3.328A7 7 0 012 9z" clip-rule="evenodd" />
                    </svg>
                </i>
                <fmt:message key="incident.filter.station.placeholder" var="stationPlaceholder"/>
                <fmt:message key="incident.filter.staff.placeholder" var="staffPlaceholder"/>
                <input 
                    type="text" 
                    id="searchQueryInput" 
                    value="${currentSearchQuery}"
                    placeholder="${currentSearchType == 'staff' ? staffPlaceholder : stationPlaceholder}"
                    class="search-input-main">
            </div>
        </div>

        <%-- B. NHÓM ACTIONS (Các Filter và Nút) --%>
        <div class="filter-actions-wrapper">
            <%-- B1. Filter theo Status (như bạn yêu cầu) --%>
            <select name="statusFilter" id="statusFilter" class="filter-select-dropdown">
                <option value="" ${empty currentStatusFilter ? 'selected' : ''}><fmt:message key="incident.filter.status"/>...</option>
                <option value="New" ${currentStatusFilter == 'New' ? 'selected' : ''}><fmt:message key="status.incident.New"/></option>
                <option value="Pending" ${currentStatusFilter == 'Pending' ? 'selected' : ''}><fmt:message key="status.incident.Pending"/></option>
                <option value="In Progress" ${currentStatusFilter == 'In Progress' ? 'selected' : ''}><fmt:message key="status.incident.InProgress"/></option>
                <option value="Resolved" ${currentStatusFilter == 'Resolved' ? 'selected' : ''}><fmt:message key="status.incident.Resolved"/></option>
                <option value="Closed" ${currentStatusFilter == 'Closed' ? 'selected' : ''}><fmt:message key="status.incident.Closed"/></option>
                <option value="Rejected" ${currentStatusFilter == 'Rejected' ? 'selected' : ''}><fmt:message key="status.incident.Rejected"/></option>
            </select>
            
            <%-- B2. Filter theo Severity (giữ lại từ code cũ) --%>
            <select name="severityFilter" id="severityFilter" class="filter-select-dropdown">
                <option value="" ${empty currentSeverityFilter ? 'selected' : ''}><fmt:message key="incident.filter.severity"/>...</option>
                <option value="Low" ${currentSeverityFilter == 'Low' ? 'selected' : ''}><fmt:message key="severity.Low"/></option>
                <option value="Medium" ${currentSeverityFilter == 'Medium' ? 'selected' : ''}><fmt:message key="severity.Medium"/></option>
                <option value="High" ${currentSeverityFilter == 'High' ? 'selected' : ''}><fmt:message key="severity.High"/></option>
                <option value="Urgent" ${currentSeverityFilter == 'Urgent' ? 'selected' : ''}><fmt:message key="severity.Urgent"/></option>
            </select>

            <%-- B3. Nút Filter (giống hình) --%>
            <button type="submit" class="btn btn-filter">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                  <path fill-rule="evenodd" d="M2.628 1.601C5.028 1.206 7.49 1 10 1s4.973.206 7.372.601a.75.75 0 01.628.74v2.288a2.25 2.25 0 01-.659 1.59l-4.682 4.683a2.25 2.25 0 00-.659 1.59v3.037c0 .684-.31 1.33-.844 1.757l-1.937 1.55A.75.75 0 018 18.25v-5.757a2.25 2.25 0 00-.659-1.59L2.659 6.22A2.25 2.25 0 012 4.629V2.34a.75.75 0 01.628-.74z" clip-rule="evenodd" />
                </svg>
                <fmt:message key="button.filter" />
            </button>
            
            <%-- B4. Nút Xóa Lọc --%>
            <a href="${pageContext.request.contextPath}/MainController?action=listIncidents" class="btn-clear-filter"><fmt:message key="button.clearFilter" /></a>
        </div>
    </form>
</div>
<%-- ============================================= --%>
<%-- KẾT THÚC THANH FILTER MỚI --%>
<%-- ============================================= --%>


<c:set var="stt" value="0" />

<table>
    <thead> <%-- Nên dùng thead --%>
        <tr>
            <th><fmt:message key="incident.list.header.stt" /></th>
            <th><fmt:message key="incident.list.header.station" /></th>
            <th><fmt:message key="incident.list.header.staff" /></th>
            <th><fmt:message key="incident.list.header.type" /></th>
            <th><fmt:message key="incident.list.header.severity" /></th>
            <th><fmt:message key="incident.list.header.description" /></th>
            <th><fmt:message key="incident.list.header.status" /></th>
            <th><fmt:message key="incident.list.header.action" /></th>
        </tr>
    </thead>
    <tbody> <%-- Nên dùng tbody --%>
        <c:forEach var="i" items="${incidents}">
            <c:set var="stt" value="${stt + 1}" />
           
            <tr data-incidentid="${i.incidentId}" data-connectorid="${i.connectorId}" data-poleid="${i.poleId}" 
                data-type="${i.incidentType}" data-severity="${i.severity}" data-description="${i.description}" 
                data-reportedby="${i.reportedByStaffId}" data-status="${i.status}" data-createdat="${i.createdAt}">
               
                <td>${stt}</td>
                <td>${i.stationName}</td>
                <td>${i.staffName}</td>
                <td>${i.incidentType}</td>
                <td>${i.severity}</td>
                <td>${i.description}</td>
                <td>
                    <c:set var="currentStatus" value="${i.status}" />
                    <span class="status-badge ${
                                currentStatus == 'New' ? 'status-new' :
                                currentStatus == 'Pending' ? 'status-pending' :
                                currentStatus == 'In Progress' ? 'status-pending' :
                                currentStatus == 'Resolved' ? 'status-resolved' :
                                currentStatus == 'Closed' ? 'status-resolved' :
                                currentStatus == 'Rejected' ? 'status-rejected' :
                                'status-inactive'}"> 
                        ${currentStatus}
                    </span>
                </td>
               
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/MainController" style="display:inline">
                        <input type="hidden" name="action" value="deleteIncident" />
                        <input type="hidden" name="incidentId" value="${i.incidentId}" />
                        <button type="submit" class="btn-delete"><fmt:message key="button.delete" /></button>
                    </form>
                    <button type="button" class="btn-detail-incident"><fmt:message key="button.detail" /></button>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
       
<style>  
    .btn-delete {
        background-color: #dc3545;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
    }
    .btn-detail-incident {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 5px 10px;
        cursor: pointer;
        border-radius: 4px;
        margin-left: 5px;
    }
    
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
    flex-wrap: wrap; /* Cho phép xuống hàng trên responsive */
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
    overflow: hidden; /* Gộp các thành phần */
    transition: all 0.3s;
    flex-grow: 1; /* Cho phép co giãn */
    min-width: 300px; /* Chiều rộng tối thiểu */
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
.search-type-select:focus {
    outline: none;
   
}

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
.search-input-wrapper .search-icon svg {
    width: 100%;
    height: 100%;
}

.search-input-main {
    width: 100%;
    padding: 10px 12px 10px 38px; /* 10px trái + 20px icon + 8px đệm */
    border: none;
    font-size: 14px;
    transition: all 0.3s;
}
.search-input-main:focus {
    outline: none;
}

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
    background-color: #111827; /* Giống nút 'Filter' cũ */
    color: white;
    border: 1px solid #111827;
    transition: all 0.2s;
}
.btn-filter:hover {
    background-color: #374151;
}
.btn-filter svg {
    width: 16px;
    height: 16px;
}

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


/* ============================================= */
/* ### DARK MODE CHO FILTER MỚI ### */
/* ============================================= */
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
    background-color: rgba(31, 41, 55, 0.5); /* Nền tối hơn 1 chút */
    border-right-color: rgba(255, 255, 255, 0.1);
    color: #c9d1d9;
}

body.dark-mode .search-input-wrapper .search-icon {
    color: #8b949e;
}

body.dark-mode .search-input-main {
    background-color: transparent;
    color: #c9d1d9;
}
body.dark-mode .search-input-main::placeholder {
    color: #8b949e;
}

body.dark-mode .filter-select-dropdown {
    background-color: transparent;
    border-color: rgba(255, 255, 255, 0.2);
    color: #c9d1d9;
}
/* Style các option trong select dark mode */
body.dark-mode .filter-select-dropdown option {
    background-color: #0D1117; 
    color: #c9d1d9;
}


body.dark-mode .btn-filter {
    background-color: var(--dark-accent-color);
    border-color: var(--dark-accent-color);
    color: white;
}
body.dark-mode .btn-filter:hover {
    filter: brightness(1.15);
}

body.dark-mode .btn-clear-filter {
    color: #8b949e;
}
body.dark-mode .btn-clear-filter:hover {
    background-color: rgba(255, 255, 255, 0.1);
    color: #f0f6fc;
}
</style>
<script>
    // Đợi DOM load xong
    document.addEventListener("DOMContentLoaded", function() {
       
        // Lấy các element
        const searchTypeSelect = document.getElementById('searchTypeSelect');
        const searchQueryInput = document.getElementById('searchQueryInput');
        const hiddenSearchStation = document.getElementById('hiddenSearchStation');
        const hiddenSearchStaff = document.getElementById('hiddenSearchStaff');

        // Lấy placeholder đã được render bởi JSTL/FMT
        const stationPlaceholder = "${stationPlaceholder}";
        const staffPlaceholder = "${staffPlaceholder}";

        // Hàm cập nhật các trường ẩn dựa trên input
        function updateHiddenFields() {
            const query = searchQueryInput.value;
            const type = searchTypeSelect.value;

            if (type === 'station') {
                hiddenSearchStation.value = query;
                hiddenSearchStaff.value = ''; // Xóa trường còn lại
            } else if (type === 'staff') {
                hiddenSearchStation.value = ''; // Xóa trường còn lại
                hiddenSearchStaff.value = query;
            }
        }

        // Hàm cập nhật placeholder khi đổi Select
        function updatePlaceholder() {
            const type = searchTypeSelect.value;
            if (type === 'station') {
                searchQueryInput.placeholder = stationPlaceholder;
            } else if (type === 'staff') {
                searchQueryInput.placeholder = staffPlaceholder;
            }
        }

        // --- Gắn sự kiện ---

        // 1. Khi gõ vào ô search
        searchQueryInput.addEventListener('input', updateHiddenFields);

        // 2. Khi thay đổi loại search (Station/Staff)
        searchTypeSelect.addEventListener('change', function() {
            // Cập nhật placeholder
            updatePlaceholder(); 
           
            // Cập nhật lại các trường ẩn (vì loại đã thay đổi)
            updateHiddenFields(); 
        });

        // 3. (Optional) Khi form được submit, đảm bảo dữ liệu là mới nhất
        // Thực tế không cần vì 'input' đã xử lý, nhưng đây là để chắc chắn
        const form = document.querySelector('.new-filter-form');
        if(form) {
            form.addEventListener('submit', updateHiddenFields);
        }

    });
</script>