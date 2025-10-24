<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\Staff-edit-status.jsp -->
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dto.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    
    String poleId = request.getParameter("poleId");
    String poleName = request.getParameter("poleName");
    String connectorId = request.getParameter("connectorId");
    String connectorName = request.getParameter("connectorName");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Edit Status - Staff Dashboard</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background: #f3f4f6;
            }
            .app-container {
                display: flex;
                min-height: 100vh;
            }
            .main-content {
                flex: 1;
                padding: 24px;
                max-width: 800px;
                margin: 0 auto;
            }

            .page-header {
                margin-bottom: 24px;
            }
            .page-title {
                font-size: 28px;
                font-weight: 700;
                color: #111827;
                margin-bottom: 8px;
            }
            .breadcrumb {
                font-size: 14px;
                color: #6B7280;
            }
            .breadcrumb a {
                color: #667eea;
                text-decoration: none;
            }
            .breadcrumb a:hover {
                text-decoration: underline;
            }

            .form-card {
                background: white;
                border-radius: 16px;
                padding: 32px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            }
            .form-card h2 {
                margin-bottom: 24px;
                font-size: 20px;
                font-weight: 600;
                color: #111827;
                border-bottom: 2px solid #E5E7EB;
                padding-bottom: 12px;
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
            .form-group input, .form-group select {
                width: 100%;
                padding: 12px;
                border: 1px solid #d1d5db;
                border-radius: 8px;
                font-size: 14px;
            }
            .form-group input:disabled {
                background: #F3F4F6;
                color: #6B7280;
                cursor: not-allowed;
            }
            .form-group input:focus, .form-group select:focus {
                border-color: #667eea;
                box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
                outline: none;
            }

            .form-actions {
                display: flex;
                gap: 12px;
                margin-top: 32px;
                padding-top: 24px;
                border-top: 2px solid #E5E7EB;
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
            }
            .btn-primary {
                background: #667eea;
                color: white;
            }
            .btn-primary:hover {
                background: #5568d3;
            }
            .btn-secondary {
                background: #6B7280;
                color: white;
            }
            .btn-secondary:hover {
                background: #4B5563;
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
        </style>
    </head>
    <body>
        <div class="app-container">
            <%@ include file="staff-sidebar.jsp" %>

            <div class="main-content">
                <div class="page-header">
                    <h1 class="page-title"> Edit Status</h1>
                    <div class="breadcrumb">
                        <a href="${pageContext.request.contextPath}/PoleConnectorController">Poles & Connectors</a> / Edit Status
                    </div>
                </div>

                <% if (request.getAttribute("msg") != null) { %>
                <div class="success-message"><%= request.getAttribute("msg") %></div>
                <% } %>

                <% if (request.getAttribute("error") != null) { %>
                <div class="error-message"><%= request.getAttribute("error") %></div>
                <% } %>

                <div class="form-card">
                    <h2> Update Status</h2>

                    <form method="POST" action="<%= request.getContextPath() %>/UpdateConnectorStatusController">
                        <div class="form-group">
                            <label>Pole Name:</label>
                            <input type="text" value="<%= poleName %>" disabled />
                        </div>

                        <div class="form-group">
                            <label>Pole ID:</label>
                            <input type="text" name="poleId" value="<%= poleId %>" readonly style="font-size: 11px;" />
                        </div>

                        <div class="form-group">
                            <label>Connector Name:</label>
                            <input type="text" value="<%= connectorName %>" disabled />
                        </div>

                        <div class="form-group">
                            <label>Connector ID:</label>
                            <input type="text" name="connectorId" value="<%= connectorId %>" readonly style="font-size: 11px;" />
                        </div>

                        <div class="form-group">
                            <label>New Status: <span style="color: #EF4444;">*</span></label>
                            <select name="status" required>
                                <option value="">-- Select Status --</option>
                                <option value="Available"> Available</option>
                                <option value="Unavailable"> Unavailable</option>
                                <option value="Maintenance"> Maintenance</option>
                            </select>
                        </div>

                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary"> Save Changes</button>
                            <a href="${pageContext.request.contextPath}/PoleConnectorController" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>