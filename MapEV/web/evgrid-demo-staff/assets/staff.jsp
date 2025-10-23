<!-- filepath: c:\Users\phoen\SWP301-EVChargingStation\MapEV\web\evgrid-demo-staff\assets\staff.jsp -->
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="dto.User" %>
<%
    User user = null;
    if (session != null) user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Incident - Staff Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/evgrid-demo-staff/assets/css/stylestaff.css">
    <style>
        .form-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            border: 1px solid #e5e7eb;
            margin-bottom: 24px;
        }

        .form-card h2 {
            margin-top: 0;
            font-size: 22px;
            font-weight: 600;
            color: #111827;
            border-bottom: 1px solid #e5e7eb;
            padding-bottom: 16px;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group label {
            font-weight: 500;
            color: #374151;
            display: block;
            margin-bottom: 8px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 14px;
        }

        .form-group textarea {
            resize: none;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
            outline: none;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 16px;
        }

        .btn {
            padding: 12px 24px;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            border: none;
            transition: all 0.2s;
            font-size: 14px;
        }

        .btn-primary {
            background-color: #111827;
            color: white;
        }

        .btn-primary:hover {
            background-color: #374151;
        }

        .btn-secondary {
            background-color: #e5e7eb;
            color: #374151;
            border: 1px solid #d1d5db;
        }

        .btn-secondary:hover {
            background-color: #d1d5db;
        }

        .success-message {
            color: #198754;
            font-weight: 600;
            margin-bottom: 16px;
        }
    </style>
</head>
<body>
    <div class="app-container">
        <!-- Sidebar -->
        <jsp:include page="staff-sidebar.jsp" />
        
        <!-- Main Content -->
        <div class="main-content">
            <div class="content-wrapper">
                <!-- Form Card -->
                <div class="form-card">
                    <h2>📋 Report Incident</h2>
                    
                    <% if (request.getAttribute("msg") != null) { %>
                        <div class="success-message"><%= request.getAttribute("msg") %></div>
                    <% } %>
                    
                    <form method="post" action="<%= request.getContextPath() %>/MainController">
                        <input type="hidden" name="action" value="submitIncident" />
                        
                        <div class="form-group">
                            <label for="connectorId">Connector ID (UUID):</label>
                            <input type="text" id="connectorId" name="connectorId" required />
                        </div>
                        
                        <div class="form-group">
                            <label for="poleId">Pole ID (UUID):</label>
                            <input type="text" id="poleId" name="poleId" required />
                        </div>
                        
                        <div class="form-group">
                            <label for="incidentType">Incident Type:</label>
                            <select id="incidentType" name="incidentType">
                                <option value="MALFUNCTION">Malfunction</option>
                                <option value="STATUS_CHANGE">Status Change</option>
                                <option value="MAINTENANCE">Maintenance</option>
                                <option value="GAS_LEAK">Gas Leak</option>
                                <option value="OVERHEAT">Overheat</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="severity">Severity:</label>
                            <select id="severity" name="severity">
                                <option value="Low">Low</option>
                                <option value="Medium" selected>Medium</option>
                                <option value="High">High</option>
                                <option value="Urgent">Urgent</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="description">Detailed Description:</label>
                            <textarea id="description" name="description" rows="6" required></textarea>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Submit Report</button>
                            <button type="reset" class="btn btn-secondary">Reset</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>