<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Check OTP verified
    Boolean otpVerified = (Boolean) session.getAttribute("otpVerified");
    if (otpVerified == null || !otpVerified) {
        response.sendRedirect("forgot-password.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password - EV Charging</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .reset-card {
            margin-top: 100px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            border-radius: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card reset-card">
                    <div class="card-header bg-success text-white text-center py-4">
                        <h3><i class="fas fa-lock"></i> Reset password</h3>
                    </div>
                    <div class="card-body p-4">
                        
                        <% 
                        String error = (String) request.getAttribute("error");
                        if (error != null) { 
                        %>
                        <div class="alert alert-danger">
                            <i class="fas fa-exclamation-circle"></i> <%= error %>
                        </div>
                        <% } %>
                        
                        <p class="text-muted text-center mb-4">
                            Enter a new password for your account
                        </p>
                        
                        <form action="ResetPasswordServlet" method="post" onsubmit="return validatePassword()">
                            <input type="hidden" name="action" value="resetPassword">
                            
                            <div class="mb-3">
                                <label class="form-label">New password</label>
                                <input type="password" name="newPassword" id="newPassword" 
                                       class="form-control" minlength="6" required>
                                <small class="text-muted">Minimum 6 characters</small>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Confirm password</label>
                                <input type="password" name="confirmPassword" id="confirmPassword" 
                                       class="form-control" minlength="6" required>
                            </div>
                            
                            <button type="submit" class="btn btn-success w-100">
                                Reset Password
                            </button>
                        </form>
                            
                       
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function validatePassword() {
            var newPassword = document.getElementById('newPassword').value;
            var confirmPassword = document.getElementById('confirmPassword').value;
            
            if (newPassword !== confirmPassword) {
                alert('Mật khẩu xác nhận không khớp!');
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>