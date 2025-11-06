<%-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff-report-incidents.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    request.setAttribute("activePage", "incidents");
    String poleId = request.getParameter("poleId");
    String poleName = request.getParameter("poleName");
    String connectorId = request.getParameter("connectorId");
    String connectorName = request.getParameter("connectorName");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Report Incident - EVGrid Staff</title>
        <!--<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">-->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/css/responsive.css">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background: #f8f9fa;
                color: #1f2937;
                min-height: 100vh;
            }
            .app-container {
                display: flex;
                min-height: 100vh;
            }
            .main-content {
                flex: 1;
                margin-left: 256px;
                padding: 24px;
                overflow-x: hidden;
            }
            
            /* THAY ĐỔI 1: Sửa lại CSS của form-wrapper */
            .form-wrapper {
                max-width: 800px; /* Kích thước ban đầu */
                margin: 0 auto;   /* Căn giữa */
            }

            .form-card {
                background: white;
                border-radius: 16px;
                padding: 32px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
                border: 1px solid #e5e7eb;
            }
            .form-card h2 {
                margin-bottom: 24px;
                font-size: 20px;
                font-weight: 600;
                color: #1f2937;
                border-bottom: 1px solid #e5e7eb;
                padding-bottom: 16px;
            }

            .form-group {
                margin-bottom: 20px;
            }
            .form-group label {
                display: block;
                font-weight: 500;
                color: #374151;
                margin-bottom: 8px;
                font-size: 14px;
            }
            .form-group input, .form-group select, .form-group textarea {
                width: 100%;
                padding: 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
                font-family: 'Poppins', sans-serif;
                background: #fff;
                color: #1f2937;
            }
            .form-group input:disabled, .form-group input[readonly] {
                background: #f3f4f6;
                color: #6b7280;
                cursor: not-allowed;
            }
            .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
                border-color: #10b981; 
                box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1); 
                outline: none;
            }
            .form-group textarea {
                resize: vertical;
                min-height: 120px;
            }

            .form-actions {
                display: flex;
                gap: 12px;
                margin-top: 32px;
                padding-top: 24px;
                border-top: 1px solid #e5e7eb;
            }
            .btn {
                flex: 1;
                padding: 14px 24px;
                border-radius: 8px;
                cursor: pointer;
                text-decoration: none;
                font-weight: 600;
                border: none;
                font-size: 14px;
                text-align: center;
                transition: all 0.3s ease;
            }
            
            .btn-primary {
                background: #10b981;
                color: white;
            }
            .btn-primary:hover {
                background: #059669;
            }
            
            .btn-danger {
                background: #EF4444;
                color: white;
            }
            .btn-danger:hover {
                background: #DC2626;
            }
            .btn-secondary {
                background: #f3f4f6;
                color: #374151;
                border: 2px solid #e5e7eb;
            }
            .btn-secondary:hover {
                background: #e5e7eb;
            }

            .success-message {
                background: #D1FAE5;
                color: #065F46;
                padding: 16px;
                border-radius: 8px;
                margin-bottom: 24px;
                border: 1px solid #10B981;
            }
            .error-message {
                background: #FEE2E2;
                color: #991B1B;
                padding: 16px;
                border-radius: 8px;
                margin-bottom: 24px;
                border: 1px solid #EF4444;
            }
            .info-box {
                background: #DBEAFE;
                border-left: 4px solid #3B82F6;
                padding: 12px 16px;
                border-radius: 8px;
                margin-bottom: 24px;
                font-size: 14px;
                color: #1E40AF;
            }
            
            .page-header-top {
                background: transparent;
                padding: 0;
                margin-bottom: 16px;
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
            .page-breadcrumb a {
                color: #9ca3af;
                text-decoration: none;
            }
            .page-breadcrumb a:hover {
                text-decoration: underline;
            }
            .page-breadcrumb span {
                color: #9ca3af;
                margin: 0 5px;
            }
            .page-title-main {
                font-size: 28px;
                font-weight: 700;
                color: #1f2937;
                margin: 0;
            }
            .page-separator {
                height: 1px;
                background: linear-gradient(to right, #e5e7eb, #d1d5db, #e5e7eb);
                margin: 24px 0;
            }
            
            @media (max-width: 1024px) {
                .main-content {
                    margin-left: 0;
                }
            }
        </style>
    </head>
    <body>
        <div class="app-container">
            <div class="staff-mobile-header hide-on-pc">
                <button type="button" id="staff-sidebar-toggle" class="staff-hamburger-btn" title="Open Menu">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>
            </div>
            <%@ include file="staff-sidebar.jsp" %>
            <div id="sidebar-backdrop" class="sidebar-backdrop hide-on-pc"></div>
            <div class="main-content">
                
                <div class="page-header-top">
                    <div class="page-header-left">
                        <p class="page-breadcrumb">
                            <a href="${pageContext.request.contextPath}/staff-dashboard.jsp">Dashboard</a>
                            <span>/</span>
                            <a href="${pageContext.request.contextPath}/PoleConnectorController">Poles & Connectors</a>
                            <span>/</span>
                            Report Incident
                        </p>
                        <h1 class="page-title-main">Report Incident</h1>
                    </div>
                </div>
                
                <div class="page-separator"></div>

                <div class="form-wrapper"> 
                    <% if (request.getAttribute("msg") != null) { %>
                    <div class="success-message"><%= request.getAttribute("msg") %></div>
                    <% } %>

                    <% if (request.getAttribute("error") != null) { %>
                    <div class="error-message"><%= request.getAttribute("error") %></div>
                    <% } %>

                    <div class="form-card">
                        <h2>Incident Report Form</h2>

                        <div class="info-box">
                            <strong>Note:</strong> Please provide detailed information about the incident for faster resolution.
                        </div>

                        <form method="POST" action="<%= request.getContextPath() %>/MainController">
                            <input type="hidden" name="action" value="submitIncident" />

                            <div class="form-group">
                                <label>Pole Name:</label>
                                <input type="text" value="<%= (poleName != null ? poleName : "") %>" disabled />
                            </div>

                            <div class="form-group">
                                <label>Pole ID: <span style="color: #EF4444;">*</span></label>
                                <input type="text" name="poleId" value="<%= (poleId != null ? poleId : "") %>" readonly style="font-size: 11px;"/>
                            </div>

                            <div class="form-group">
                                <label>Connector Name:</label>
                                <input type="text" value="<%= (connectorName != null ? connectorName : "") %>" disabled />
                            </div>

                            <div class="form-group">
                                <label>Connector ID:</label>
                                <input type="text" name="connectorId" value="<%= (connectorId != null ? connectorId : "") %>" readonly style="font-size: 11px;"/>
                            </div>

                            <div class="form-group">
                                <label>Incident Type: <span style="color: #EF4444;">*</span></label>
                                <select name="incidentType" required>
                                    <option value="">-- Select Type --</option>
                                    <option value="MALFUNCTION"> Malfunction</option>
                                    <option value="STATUS_CHANGE"> Status Change</option>
                                    <option value="MAINTENANCE"> Maintenance Required</option>
                                    <option value="OVERHEAT"> Overheat</option>
                                    <option value="ELECTRICAL_ISSUE"> Electrical Issue</option>
                                    <option value="PHYSICAL_DAMAGE"> Physical Damage</option>
                                    <option value="OTHER"> Other</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label>Severity: <span style="color: #EF4444;">*</span></label>
                                <select name="severity" required>
                                    <option value="Low">Low - Minor issue</option>
                                    <option value="Medium" selected> Medium - Needs attention</option>
                                    <option value="High"> High - Important</option>
                                    <option value="Urgent"> Urgent - Immediate action required</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label>Detailed Description: <span style="color: #EF4444;">*</span></label>
                                <textarea name="description" placeholder="Describe the incident in detail... What happened? When did it occur? Are there any safety concerns?" required></textarea>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary"> Submit Report</button>
                                <a href="${pageContext.request.contextPath}/PoleConnectorController" class="btn btn-secondary">Cancel</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <script>
        document.addEventListener('DOMContentLoaded', () => {
            const sidebar = document.getElementById('staff-sidebar');
            const toggleBtn = document.getElementById('staff-sidebar-toggle');
            const closeBtn = document.getElementById('staff-sidebar-close');
            const backdrop = document.getElementById('sidebar-backdrop');

            if (sidebar && toggleBtn && closeBtn && backdrop) {
                // Mở sidebar
                toggleBtn.addEventListener('click', () => {
                    sidebar.classList.add('open');
                    backdrop.classList.add('show');
                });

                // Đóng sidebar (bằng nút X)
                closeBtn.addEventListener('click', () => {
                    sidebar.classList.remove('open');
                    backdrop.classList.remove('show');
                });

                // Đóng sidebar (bằng cách click vào backdrop)
                backdrop.addEventListener('click', () => {
                    sidebar.classList.remove('open');
                    backdrop.classList.remove('show');
                });
            }
        });
    </script>
    </body>
</html>