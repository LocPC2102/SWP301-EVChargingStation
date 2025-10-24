<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="dto.User" %>
<%
    User user = null;
    if (session != null) user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.html");
        return;
    }
    request.setAttribute("activePage", "incidents");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Incident - Staff Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
        }
        
        .app-container {
            display: flex;
            min-height: 100vh;
        }
        
        .main-content {
            flex: 1;
            margin-left: 256px;
            overflow-x: hidden;
            padding: 24px;
        }
        
        .content-wrapper {
            max-width: 900px;
            margin: 0 auto;
        }
        
        .form-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
            border: 1px solid #e5e7eb;
        }
        
        .form-card h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 32px;
            color: #1f2937;
            background: linear-gradient(135deg, #10b981, #059669);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        
        .success-message {
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #065f46;
            padding: 16px 20px;
            border-radius: 12px;
            margin-bottom: 24px;
            font-size: 14px;
            font-weight: 500;
            border-left: 4px solid #10b981;
            box-shadow: 0 2px 8px rgba(16, 185, 129, 0.15);
        }
        
        .form-group {
            margin-bottom: 24px;
        }
        
        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 8px;
        }
        
        .form-group input[type="text"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 14px;
            font-family: 'Poppins', sans-serif;
            color: #1f2937;
            background: #f9fafb;
            transition: all 0.3s ease;
        }
        
        .form-group input[type="text"]:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #10b981;
            background: white;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }
        
        .form-group select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%2310b981' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 12px center;
            background-size: 20px;
            padding-right: 40px;
        }
        
        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 32px;
        }
        
        .btn {
            padding: 14px 32px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            border: none;
            transition: all 0.3s ease;
            font-family: 'Poppins', sans-serif;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.25);
        }
        
        .btn-primary:hover {
            background: linear-gradient(135deg, #059669, #047857);
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.35);
            transform: translateY(-2px);
        }
        
        .btn-primary:active {
            transform: translateY(0);
        }
        
        .btn-secondary {
            background: #f3f4f6;
            color: #374151;
            border: 2px solid #e5e7eb;
        }
        
        .btn-secondary:hover {
            background: #e5e7eb;
            color: #1f2937;
            border-color: #d1d5db;
        }
        
        /* Severity Colors */
        .form-group select[name="severity"] option[value="Low"] {
            color: #059669;
        }
        
        .form-group select[name="severity"] option[value="Medium"] {
            color: #f59e0b;
        }
        
        .form-group select[name="severity"] option[value="High"] {
            color: #ef4444;
        }
        
        .form-group select[name="severity"] option[value="Urgent"] {
            color: #dc2626;
        }
        
        /* Helper Text */
        .helper-text {
            font-size: 12px;
            color: #6b7280;
            margin-top: 6px;
            font-style: italic;
        }
        
        /* Icon Indicators */
        .severity-indicator {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            margin-right: 8px;
        }
        
        .severity-low {
            background: #10b981;
        }
        
        .severity-medium {
            background: #f59e0b;
        }
        
        .severity-high {
            background: #ef4444;
        }
        
        .severity-urgent {
            background: #dc2626;
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.5;
            }
        }
        
        /* Required Field Indicator */
        .form-group label .required {
            color: #ef4444;
            margin-left: 4px;
        }
        
        /* Responsive */
        @media (max-width: 1024px) {
            .main-content {
                margin-left: 0;
            }
        }
        
        @media (max-width: 768px) {
            .main-content {
                padding: 16px;
            }
            
            .form-card {
                padding: 24px;
            }
            
            .form-card h2 {
                font-size: 24px;
                margin-bottom: 24px;
            }
            
            .form-actions {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
            }
        }
        
        /* Loading State */
        .btn-primary.loading {
            position: relative;
            color: transparent;
            pointer-events: none;
        }
        
        .btn-primary.loading::after {
            content: "";
            position: absolute;
            width: 16px;
            height: 16px;
            top: 50%;
            left: 50%;
            margin-left: -8px;
            margin-top: -8px;
            border: 2px solid #ffffff;
            border-radius: 50%;
            border-top-color: transparent;
            animation: spinner 0.6s linear infinite;
        }
        
        @keyframes spinner {
            to {
                transform: rotate(360deg);
            }
        }
        
        /* Info Banner */
        .info-banner {
            background: linear-gradient(135deg, #dbeafe, #bfdbfe);
            color: #1e40af;
            padding: 16px 20px;
            border-radius: 12px;
            margin-bottom: 24px;
            font-size: 14px;
            border-left: 4px solid #3b82f6;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .info-banner svg {
            flex-shrink: 0;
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
                    
                    <!-- Info Banner -->
                    <div class="info-banner">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"></circle>
                            <line x1="12" y1="16" x2="12" y2="12"></line>
                            <line x1="12" y1="8" x2="12.01" y2="8"></line>
                        </svg>
                        <span>Please provide detailed information about the incident to help us resolve it quickly.</span>
                    </div>
                    
                    <% if (request.getAttribute("msg") != null) { %>
                        <div class="success-message"><%= request.getAttribute("msg") %></div>
                    <% } %>
                    
                    <form method="post" action="<%= request.getContextPath() %>/MainController" onsubmit="handleSubmit(event)">
                        <input type="hidden" name="action" value="submitIncident" />
                        
                        <div class="form-group">
                            <label for="connectorId">
                                Connector ID (UUID)<span class="required">*</span>
                            </label>
                            <input 
                                type="text" 
                                id="connectorId" 
                                name="connectorId" 
                                required 
                                placeholder="e.g., 123e4567-e89b-12d3-a456-426614174000"
                                pattern="[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}"
                            />
                            <div class="helper-text">Enter the UUID of the affected connector</div>
                        </div>
                        
                        <div class="form-group">
                            <label for="poleId">
                                Pole ID (UUID)<span class="required">*</span>
                            </label>
                            <input 
                                type="text" 
                                id="poleId" 
                                name="poleId" 
                                required 
                                placeholder="e.g., 987fcdeb-51a2-43e7-b456-426614174001"
                                pattern="[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}"
                            />
                            <div class="helper-text">Enter the UUID of the charging pole</div>
                        </div>
                        
                        <div class="form-group">
                            <label for="incidentType">
                                Incident Type<span class="required">*</span>
                            </label>
                            <select id="incidentType" name="incidentType" required>
                                <option value="MALFUNCTION">🔧 Malfunction - Equipment not working properly</option>
                                <option value="STATUS_CHANGE">🔄 Status Change - Connector status update</option>
                                <option value="MAINTENANCE">⚙️ Maintenance - Scheduled or unscheduled maintenance</option>
                                <option value="GAS_LEAK">⚠️ Gas Leak - Safety hazard detected</option>
                                <option value="OVERHEAT">🌡️ Overheat - Temperature issue</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="severity">
                                Severity<span class="required">*</span>
                            </label>
                            <select id="severity" name="severity" required onchange="updateSeverityIndicator(this)">
                                <option value="Low">🟢 Low - Minor issue, no immediate action needed</option>
                                <option value="Medium" selected>🟡 Medium - Requires attention soon</option>
                                <option value="High">🟠 High - Urgent attention required</option>
                                <option value="Urgent">🔴 Urgent - Critical safety issue</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="description">
                                Detailed Description<span class="required">*</span>
                            </label>
                            <textarea 
                                id="description" 
                                name="description" 
                                rows="6" 
                                required
                                placeholder="Provide a detailed description of the incident including what happened, when it occurred, and any relevant observations..."
                                minlength="20"
                            ></textarea>
                            <div class="helper-text">Minimum 20 characters required</div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary" id="submitBtn">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                                    <polyline points="22 4 12 14.01 9 11.01"></polyline>
                                </svg>
                                Submit Report
                            </button>
                            <button type="reset" class="btn btn-secondary" onclick="resetForm()">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="1 4 1 10 7 10"></polyline>
                                    <path d="M3.51 15a9 9 0 1 0 2.13-9.36L1 10"></path>
                                </svg>
                                Reset
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function updateSeverityIndicator(select) {
            const value = select.value;
            const colors = {
                'Low': '#10b981',
                'Medium': '#f59e0b',
                'High': '#ef4444',
                'Urgent': '#dc2626'
            };
            select.style.borderColor = colors[value];
        }
        
        function handleSubmit(event) {
            const submitBtn = document.getElementById('submitBtn');
            submitBtn.classList.add('loading');
            submitBtn.disabled = true;
        }
        
        function resetForm() {
            const severity = document.getElementById('severity');
            setTimeout(() => {
                updateSeverityIndicator(severity);
            }, 0);
        }
        
        // Initialize severity indicator on page load
        document.addEventListener('DOMContentLoaded', function() {
            const severity = document.getElementById('severity');
            updateSeverityIndicator(severity);
        });
    </script>
</body>
</html>
