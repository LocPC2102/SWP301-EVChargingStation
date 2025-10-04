<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xác thực OTP - EV Charging</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .otp-card {
            margin-top: 100px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            border-radius: 15px;
        }
        .otp-input {
            font-size: 24px;
            text-align: center;
            letter-spacing: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card otp-card">
                    <div class="card-header bg-info text-white text-center py-4">
                        <h3><i class="fas fa-shield-alt"></i> Xác thực OTP</h3>
                    </div>
                    <div class="card-body p-4">
                        
                        <% 
                        String success = (String) request.getAttribute("success");
                        String showOTP = (String) request.getAttribute("showOTP");
                        String email = (String) request.getAttribute("email");
                        String error = (String) request.getAttribute("error");
                        
                        if (success != null) { 
                        %>
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle"></i> <%= success %>
                        </div>
                        <% } %>
                        
                        <% if (error != null) { %>
                        <div class="alert alert-danger">
                            <i class="fas fa-exclamation-circle"></i> <%= error %>
                        </div>
                        <% } %>
                        
                        <% if (showOTP != null) { %>
                        <div class="alert alert-warning">
                            <i class="fas fa-info-circle"></i>
                            <strong>Demo OTP:</strong> <%= showOTP %>
                            <br><small>(Trong ứng dụng thật, OTP sẽ được gửi qua email)</small>
                        </div>
                        <% } %>
                        
                        <p class="text-muted text-center mb-4">
                            Mã OTP đã được gửi đến <strong><%= email %></strong>
                        </p>
                        
                        <form action="ResetPasswordServlet" method="post">
                            <input type="hidden" name="action" value="verifyOTP">
                            
                            <div class="mb-3">
                                <label class="form-label">Nhập mã OTP (6 số)</label>
                                <input type="text" name="otp" class="form-control otp-input" 
                                       maxlength="6" pattern="\d{6}" required>
                            </div>
                            
                            <button type="submit" class="btn btn-info w-100 text-white">
                                <i class="fas fa-check"></i> Xác thực
                            </button>
                        </form>
                        
                        <div class="text-center mt-3">
                            <small class="text-muted">
                                Mã OTP có hiệu lực trong 5 phút
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>