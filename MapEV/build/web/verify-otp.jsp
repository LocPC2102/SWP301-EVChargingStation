<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OTP Verification - EV Charging</title>
    <link rel="stylesheet" href="styles.css">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <style>
        .otp-inputs {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin: 20px 0;
        }
        
        .otp-input {
            width: 50px;
            height: 50px;
            text-align: center;
            font-size: 20px;
            font-weight: bold;
            border: 2px solid #ddd;
            border-radius: 8px;
            background: transparent;
            color: #333;
            transition: all 0.3s ease;
        }
        
        .otp-input:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.25);
        }
        
        .otp-info {
            text-align: center;
            color: #666;
            margin-bottom: 10px;
            font-size: 14px;
        }
        
        .resend-link {
            text-align: center;
            margin-top: 15px;
        }
        
        .resend-link a {
            color: #007bff;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.3s ease;
        }
        
        .resend-link a:hover {
            color: #0056b3;
        }
        
        .alert {
            padding: 12px 20px;
            margin-bottom: 20px;
            border: 1px solid transparent;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .alert-success {
            color: #155724;
            background-color: #d4edda;
            border-color: #c3e6cb;
        }
        
        .alert-danger {
            color: #721c24;
            background-color: #f8d7da;
            border-color: #f5c6cb;
        }
        
        .form-box h2 {
            margin-bottom: 30px;
        }
        
        .time-notice {
            text-align: center;
            color: #666;
            font-size: 12px;
            margin-top: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="wrapper">
            <!-- OTP Verification Form -->
            <div class="forms-container">
                <div class="form-box login active">
                    <h2><i class='bx bx-shield-alt'></i> OTP Verification</h2>
                    
                    <% 
                    String success = (String) request.getAttribute("success");
                    String email = (String) request.getAttribute("email");
                    String error = (String) request.getAttribute("error");
                    
                    if (success != null) { 
                    %>
                    <div class="alert alert-success">
                        <i class='bx bx-check-circle'></i> <%= success %>
                    </div>
                    <% } %>
                    
                    <% if (error != null) { %>
                    <div class="alert alert-danger">
                        <i class='bx bx-error-circle'></i> <%= error %>
                    </div>
                    <% } %>
                    
                    <form action="ResetPasswordServlet" method="post">
                        <input type="hidden" name="action" value="verifyOTP">
                        
                        <p class="otp-info">
                            <i class='bx bx-envelope'></i> 
                            OTP code has been sent to <strong><%= email != null ? email : "your email" %></strong>
                        </p>
                        
                        <div class="input-box">
                            <input type="text" name="otp" maxlength="6" required>
                            <label>Enter 6-digit OTP</label>
                            <i class='bx bx-key'></i>
                        </div>

                        <button type="submit" class="btn">
                            <i class='bx bx-check'></i> Verify OTP
                        </button>
                        
                        <div class="resend-link">
                            <a href="MainController?action=forgotPassword">
                                <i class='bx bx-refresh'></i> Didn't receive code? Resend
                            </a>
                        </div>
                        
                        <div class="time-notice">
                            <i class='bx bx-time'></i> OTP code is valid for 5 minutes
                        </div>
                        
                        <div class="switch-form">
                            <p>Remember your password? 
                                <button type="button" onclick="window.location.href='index.html'" class="login-link">Back to Login</button>
                            </p>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Right Side - Image (same as index.html) -->
            <div class="image-container">
                <img src="evgrid-demo.pbminfotech.com/html-demo/images/EV charge.jpg" alt="OTP Verification background"/>
                
                <!-- Title overlay -->
                <div class="welcome-title welcome-title-login">
                    <div class="welcome-content">
                        <h2>Secure Verification!</h2>
                    </div>
                </div>

                <!-- Description overlay -->
                <div class="welcome-description welcome-description-login">
                    <div class="welcome-content">
                        <p>Enter the verification code to secure your account</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Auto focus on OTP input
        document.addEventListener('DOMContentLoaded', function() {
            const otpInput = document.querySelector('input[name="otp"]');
            if (otpInput) {
                otpInput.focus();
                
                // Auto format OTP input (optional)
                otpInput.addEventListener('input', function(e) {
                    let value = e.target.value.replace(/\D/g, ''); // Only numbers
                    if (value.length <= 6) {
                        e.target.value = value;
                    }
                });
            }
        });
    </script>
</body>
</html>