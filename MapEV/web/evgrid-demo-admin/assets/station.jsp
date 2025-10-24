<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<style>
    /* --- CSS specific to Station Cards --- */
    .station-card-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 24px; }
    .station-card { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 20px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); transition: all 0.3s; display: flex; flex-direction: column; justify-content: space-between; }
    body.dark-mode .station-card { background-color: rgba(31, 41, 55, 0.3); border: 1px solid rgba(255, 255, 255, 0.1); backdrop-filter: blur(8px); }
    .station-card:hover { transform: translateY(-5px); box-shadow: 0 8px 16px rgba(0, 0, 0, 0.08); }
    body.dark-mode .station-card:hover { background-color: rgba(255, 255, 255, 0.07); box-shadow: none; }
    .station-card-header { display: flex; align-items: center; gap: 12px; margin-bottom: 16px; }
    .station-icon { font-size: 28px; line-height: 1; text-align: center; width: 36px; flex-shrink: 0; color: #10b981; }
    body.dark-mode .station-icon { color: #34d399; }
    .station-card-header h3 { margin: 0; font-size: 1.1rem; font-weight: 600; flex-grow: 1; }
    .station-menu-btn { width: 24px; height: 24px; flex-shrink: 0; color: #9ca3af; cursor: pointer; }
    body.dark-mode .station-menu-btn { color: #8b949e; }
    .station-card-footer { display: flex; justify-content: space-between; align-items: center; padding-top: 16px; border-top: 1px solid #e5e7eb; }
    body.dark-mode .station-card-footer { border-top-color: rgba(255, 255, 255, 0.1); }
    .station-info-item { text-align: left; }
    .station-info-item span { display: block; font-size: 0.8rem; color: #6b7280; margin-bottom: 2px; text-transform: uppercase; }
    body.dark-mode .station-info-item span { color: #8b949e; }
    .station-info-item strong { font-size: 1rem; font-weight: 600; }
    body.dark-mode .station-info-item strong { color: #e0e0e0; }
    .station-info-item strong.status-badge { font-size: 0.85rem; padding: 3px 10px; border-radius: 20px; font-weight: 600; }
    .status-active { background-color: #d1fae5; color: #065f46; }
    .status-inactive, .status-maintenance { background-color: #e5e7eb; color: #4b5563; }
    body.dark-mode .status-active { background-color: rgba(16, 185, 129, 0.2); color: #34d399; }
    body.dark-mode .status-inactive, body.dark-mode .status-maintenance { background-color: rgba(107, 114, 128, 0.2); color: #9ca3af; }

    /* ============================================= */
    /* ### CSS CHO THANH FILTER/SEARCH MỚI ### */
    /* (Tái sử dụng từ các trang khác) */
    /* ============================================= */
    .filter-bar { background-color: #ffffff; border: 1px solid #e5e7eb; border-radius: 8px; padding: 12px 16px; margin-bottom: 25px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.03); transition: all 0.3s; }
    .new-filter-form { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 16px; }
    /* --- A. Nhóm Search (Trái) --- */
    .search-input-wrapper { /* Chỉ cần input wrapper, không cần select type */
        position: relative;
        display: flex;
        align-items: center;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        overflow: hidden;
        transition: all 0.3s;
        flex-grow: 1; /* Cho phép co giãn */
        min-width: 300px;
    }
    .search-input-wrapper:focus-within {
        border-color: var(--dark-accent-color);
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
    }
    .search-input-wrapper .search-icon { position: absolute; left: 10px; width: 20px; height: 20px; color: #9ca3af; }
    .search-input-wrapper .search-icon svg { width: 100%; height: 100%; }
    .search-input-main { width: 100%; padding: 10px 12px 10px 38px; border: none; font-size: 14px; transition: all 0.3s; background: transparent; /* Make input background transparent */ }
    .search-input-main:focus { outline: none; }
    /* --- B. Nhóm Actions (Phải) --- */
    .filter-actions-wrapper { display: flex; flex-wrap: wrap; align-items: center; gap: 12px; }
    .filter-select-dropdown { padding: 8px 12px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 14px; background-color: #ffffff; transition: all 0.3s; min-width: 140px; }
    .filter-select-dropdown:focus { border-color: var(--dark-accent-color); box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2); outline: none; }
    .btn-filter { display: inline-flex; align-items: center; gap: 6px; padding: 8px 16px; border-radius: 6px; cursor: pointer; text-decoration: none; font-weight: 500; background-color: #111827; color: white; border: 1px solid #111827; transition: all 0.2s; }
    .btn-filter:hover { background-color: #374151; }
    .btn-filter svg { width: 16px; height: 16px; }
    .btn-clear-filter { padding: 8px 12px; color: #4b5563; font-weight: 500; text-decoration: none; border-radius: 6px; transition: all 0.2s; }
    .btn-clear-filter:hover { background-color: #f3f4f6; color: #111827; }
    /* --- Dark Mode cho Filter Mới --- */
    body.dark-mode .filter-bar { background-color: rgba(31, 41, 55, 0.3); border-color: rgba(255, 255, 255, 0.1); box-shadow: none; backdrop-filter: blur(8px); }
    body.dark-mode .search-input-wrapper { background-color: transparent; border-color: rgba(255, 255, 255, 0.2); }
    body.dark-mode .search-input-wrapper:focus-within { border-color: var(--dark-accent-color); box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3); }
    body.dark-mode .search-input-wrapper .search-icon { color: #8b949e; }
    body.dark-mode .search-input-main { color: #c9d1d9; }
    body.dark-mode .search-input-main::placeholder { color: #8b949e; }
    body.dark-mode .filter-select-dropdown { background-color: transparent; border-color: rgba(255, 255, 255, 0.2); color: #c9d1d9; }
    body.dark-mode .filter-select-dropdown option { background-color: #0D1117; color: #c9d1d9; }
    body.dark-mode .btn-filter { background-color: var(--dark-accent-color); border-color: var(--dark-accent-color); color: white; }
    body.dark-mode .btn-filter:hover { filter: brightness(1.15); }
    body.dark-mode .btn-clear-filter { color: #8b949e; }
    body.dark-mode .btn-clear-filter:hover { background-color: rgba(255, 255, 255, 0.1); color: #f0f6fc; }

</style>
<div>
    <h2><fmt:message key="sidebar.station" /> (${stationList.size()})</h2>

    <div class="stat-container">

        <%-- Card 1: Total Stations (Mô phỏng Tăng) --%>
        <div class="stat-card">
            <h4><fmt:message key="station.stats.total" /></h4>
            <div class="stat-content">
                <div class="stat-main">
                    <p>${totalStations}</p>
                    <span class="stat-from">from 2024</span>
                </div>

                <span class="stat-change increase">
                    <i class="fas fa-arrow-up"></i>
                    5.0%
                </span>
            </div>
        </div>

        <%-- Card 2: Active Stations (Mô phỏng không đổi) --%>
        <div class="stat-card">
            <h4><fmt:message key="station.stats.active" /></h4>
            <div class="stat-content">
                <div class="stat-main">
                    <p>${activeStations}</p>
                    <span class="stat-from">from 2024</span>
                </div>

                <span class="stat-change no-change">
                    0.0%
                </span>
            </div>
        </div>

        <%-- Card 3: Inactive Stations (Mô phỏng Giảm) --%>
        <div class="stat-card">
            <h4><fmt:message key="station.stats.inactive" /></h4>
            <div class="stat-content">
                <div class="stat-main">
                    <p>${inactiveStations}</p>
                    <span class="stat-from">from 2024</span>
                </div>

                <span class="stat-change decrease">
                    <i class="fas fa-arrow-down"></i>
                    20.0%
                </span>
            </div>
        </div>

        <%-- Card 4: View Map Link (Đã căn chỉnh) --%>
        <div class="stat-card stat-card-link">
            <h4><fmt:message key="station.stats.viewMap" /></h4>
            <p style="font-size: 2rem; text-align: center; margin-top: 10px;">
                 <a href="#link-to-your-map-page" title="View Station Map">
                    <i class="fas fa-map-location-dot"></i>
                 </a>
            </p>
        </div>
    </div>
    <%-- ============================================= --%>
    <%-- NEW FILTER BAR --%>
    <%-- ============================================= --%>
    <div class="filter-bar">
        <%-- Form submits to MainController which forwards to ManageStationController --%>
        <form method="get" action="${pageContext.request.contextPath}/MainController" class="new-filter-form">
            <input type="hidden" name="action" value="manageStations">

            <%-- A. SEARCH INPUT (Left) --%>
            <div class="search-input-wrapper">
                <i class="search-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M9 3.5a5.5 5.5 0 100 11 5.5 5.5 0 000-11zM2 9a7 7 0 1112.452 4.391l3.328 3.329a.75.75 0 11-1.06 1.06l-3.329-3.328A7 7 0 012 9z" clip-rule="evenodd" /></svg>
                </i>
                <fmt:message key="stationList.search.placeholder" var="searchPlaceholder"/>
                <input
                    type="text"
                    name="searchName" 
                    id="searchNameInput"
                    value="${currentSearchName}"
                    placeholder="${searchPlaceholder}"
                    class="search-input-main">
            </div>

            <%-- B. ACTIONS (Right) --%>
            <div class="filter-actions-wrapper">
                <%-- B1. Status Filter --%>
                <select name="statusFilter" id="statusFilter" class="filter-select-dropdown">
                     <option value="" ${empty currentStatusFilter || currentStatusFilter == 'all' ? 'selected' : ''}>
                         <fmt:message key="stationList.filter.status"/>... <%-- Added ... --%>
                     </option>
                     <option value="Active" ${currentStatusFilter == 'Active' ? 'selected' : ''}>
                         <fmt:message key="status.active"/>
                     </option>
                      <option value="Inactive" ${currentStatusFilter == 'Inactive' ? 'selected' : ''}>
                          <fmt:message key="status.inactive"/>
                      </option>
                      <option value="Maintenance" ${currentStatusFilter == 'Maintenance' ? 'selected' : ''}>
                          Maintenance
                      </option>
                </select>

                <%-- B2. Filter Button --%>
                <button type="submit" class="btn btn-filter">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                      <path fill-rule="evenodd" d="M2.628 1.601C5.028 1.206 7.49 1 10 1s4.973.206 7.372.601a.75.75 0 01.628.74v2.288a2.25 2.25 0 01-.659 1.59l-4.682 4.683a2.25 2.25 0 00-.659 1.59v3.037c0 .684-.31 1.33-.844 1.757l-1.937 1.55A.75.75 0 018 18.25v-5.757a2.25 2.25 0 00-.659-1.59L2.659 6.22A2.25 2.25 0 012 4.629V2.34a.75.75 0 01.628-.74z" clip-rule="evenodd" />
                    </svg>
                    <fmt:message key="button.filter" />
                </button>

                <%-- B3. Clear Filter Link --%>
                <a href="${pageContext.request.contextPath}/MainController?action=manageStations" class="btn-clear-filter"><fmt:message key="button.clearFilter" /></a>
            </div>
        </form>
    </div>
    <%-- ============================================= --%>
    <%-- END NEW FILTER BAR --%>
    <%-- ============================================= --%>


    <%-- Station Grid (Unchanged) --%>
    <c:choose>
        <c:when test="${not empty stationList}">
            <div class="station-card-grid">
                <c:forEach var="station" items="${stationList}">
                    <div class="station-card">
                        <div class="station-card-header">
                            <i class="fa-solid fa-charging-station station-icon"></i>
                            <h3>${station.name}</h3>
                            <svg class="station-menu-btn" fill="currentColor" viewBox="0 0 20 20">
                               <path d="M10 6a2 2 0 110-4 2 2 0 010 4zM10 12a2 2 0 110-4 2 2 0 010 4zM10 18a2 2 0 110-4 2 2 0 010 4z" />
                            </svg>
                        </div>
                        <div class="station-card-footer">
                            <div class="station-info-item">
                                <span>Status</span>
                                <c:set var="statusClass" value="status-inactive" />
                                <c:if test="${station.status == 'Active'}"><c:set var="statusClass" value="status-active" /></c:if>
                                <c:if test="${station.status == 'Maintenance'}"><c:set var="statusClass" value="status-maintenance" /></c:if>
                                <strong class="status-badge ${statusClass}">${station.status}</strong>
                            </div>
                            <div class="station-info-item" style="text-align: right;">
                                <span>Slot</span>
                                <strong>${not empty station.connectorSummary ? station.connectorSummary : '0/0'}</strong>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <p style="text-align: center; margin-top: 30px; color: #8b949e;">No stations found matching your criteria.</p>
        </c:otherwise>
    </c:choose>

</div>
