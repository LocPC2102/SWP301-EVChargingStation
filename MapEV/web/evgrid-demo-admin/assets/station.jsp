<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${sessionScope.currentLocale}" />
<fmt:setBundle basename="i18n.messages" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" integrity="sha512-9usAa10IRO0HhonpyAIVpjrylPvoDwiPUiKdWk5t3PyolY1cOd4DSE0Ga+ri4AuTroPR5aQvXU9xC6qOPnzFeg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-admin/assets/css/styleadmin.css">
<style>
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
</style>
<div>
    <h2><fmt:message key="sidebar.station" /> (${stationList.size()})</h2>

    <form method="get" action="${pageContext.request.contextPath}/MainController" class="filter-form">
        <input type="hidden" name="action" value="manageStations"> 

        <%-- Filter by Status --%>
        <div class="filter-group">
            <label for="statusFilter"><fmt:message key="staffList.filter.status"/>:</label>
            <select name="statusFilter" id="statusFilter">
                <option value="all" ${empty currentStatusFilter || currentStatusFilter == 'all' ? 'selected' : ''}>
                    <fmt:message key="filter.option.all" />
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
        </div>

        <%-- Search by Name --%>
        <div class="filter-group">
            <label for="searchName">Station Name:</label>
            <input type="text" name="searchName" id="searchName" value="${currentSearchName}" placeholder="Search by name...">
        </div>

        <%-- Filter and Clear Buttons --%>
        <button type="submit" class="btn btn-primary"><fmt:message key="button.filter" /></button>
        <a href="${pageContext.request.contextPath}/MainController?action=manageStations" class="btn btn-secondary"><fmt:message key="button.clearFilter" /></a>
    </form>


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
                                <strong>${not empty station.connectorSummary ? station.connectorSummary : '0'}</strong>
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