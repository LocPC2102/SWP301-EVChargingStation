<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập - EV Charging System</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 20px;
            }

            .login-container {
                display: flex;
                background: white;
                border-radius: 20px;
                box-shadow: 0 20px 60px rgba(0,0,0,0.3);
                overflow: hidden;
                max-width: 950px;
                width: 100%;
            }

            .login-left {
                flex: 1;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                padding: 60px 40px;
                color: white;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            .login-left h1 {
                font-size: 2.5rem;
                font-weight: 700;
                margin-bottom: 20px;
            }

            .login-left p {
                font-size: 1.1rem;
                opacity: 0.9;
                line-height: 1.6;
            }

            .feature-list {
                margin-top: 40px;
            }

            .feature-item {
                display: flex;
                align-items: center;
                margin-bottom: 20px;
            }

            .feature-icon {
                width: 50px;
                height: 50px;
                background: rgba(255,255,255,0.2);
                border-radius: 10px;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 15px;
            }

            .login-right {
                flex: 1;
                padding: 60px 50px;
            }

            .login-header {
                text-align: center;
                margin-bottom: 40px;
            }

            .login-header h2 {
                color: #333;
                font-size: 2rem;
                font-weight: 700;
                margin-bottom: 10px;
            }

            .login-header p {
                color: #666;
            }

            .form-group {
                margin-bottom: 25px;
            }

            .form-label {
                display: block;
                margin-bottom: 8px;
                color: #333;
                font-weight: 600;
                font-size: 0.9rem;
            }

            .form-control {
                width: 100%;
                padding: 12px 15px;
                border: 2px solid #e0e0e0;
                border-radius: 10px;
                font-size: 1rem;
                transition: all 0.3s;
            }

            .form-control:focus {
                outline: none;
                border-color: #667eea;
                box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
            }

            .input-icon {
                position: relative;
            }

            .input-icon i {
                position: absolute;
                left: 15px;
                top: 50%;
                transform: translateY(-50%);
                color: #999;
            }

            .input-icon .form-control {
                padding-left: 45px;
            }

            .password-toggle {
                position: absolute;
                right: 60px;
                top: 50%;
                transform: translateY(-50%);
                cursor: pointer;
                color: #999;
                font-size: 1.1rem;
            }

            .btn-login {
                width: 100%;
                padding: 14px;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                border: none;
                border-radius: 10px;
                font-size: 1rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                margin-top: 10px;
            }

            .btn-login:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
            }

            .divider {
                display: flex;
                align-items: center;
                margin: 30px 0;
            }

            .divider::before,
            .divider::after {
                content: '';
                flex: 1;
                height: 1px;
                background: #e0e0e0;
            }

            .divider span {
                padding: 0 15px;
                color: #999;
                font-size: 0.9rem;
            }

            .social-login {
                display: grid;
                gap: 12px;
            }

            .btn-social {
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 12px;
                border: 2px solid #e0e0e0;
                border-radius: 10px;
                background: white;
                color: #333;
                text-decoration: none;
                font-weight: 600;
                transition: all 0.3s;
            }

            .btn-social i {
                margin-right: 10px;
                font-size: 1.2rem;
            }

            .btn-google {
                border-color: #db4437;
                color: #db4437;
            }

            .btn-google:hover {
                background: #db4437;
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(219, 68, 55, 0.3);
            }

            .btn-facebook {
                border-color: #1877f2;
                color: #1877f2;
            }

            .btn-facebook:hover {
                background: #1877f2;
                color: white;
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(24, 119, 242, 0.3);
            }

            .forgot-password {
                text-align: right;
                margin-top: 10px;
            }

            .forgot-password a {
                color: #667eea;
                text-decoration: none;
                font-size: 0.9rem;
            }

            .forgot-password a:hover {
                text-decoration: underline;
            }

            .signup-link {
                text-align: center;
                margin-top: 30px;
                padding-top: 30px;
                border-top: 1px solid #e0e0e0;
            }

            .signup-link a {
                color: #667eea;
                text-decoration: none;
                font-weight: 600;
            }

            .signup-link a:hover {
                text-decoration: underline;
            }

            .back-home {
                position: absolute;
                top: 20px;
                left: 20px;
            }

            .back-home a {
                color: white;
                text-decoration: none;
                font-weight: 600;
                padding: 10px 20px;
                background: rgba(255,255,255,0.2);
                border-radius: 8px;
                transition: all 0.3s;
            }

            .back-home a:hover {
                background: rgba(255,255,255,0.3);
            }

            .alert {
                padding: 15px;
                border-radius: 10px;
                margin-bottom: 20px;
                animation: slideDown 0.3s ease;
            }

            @keyframes slideDown {
                from {
                    opacity: 0;
                    transform: translateY(-10px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .alert-danger {
                background: #fee;
                border-left: 4px solid #dc3545;
                color: #721c24;
            }

            .alert-warning {
                background: #fff3cd;
                border-left: 4px solid #ffc107;
                color: #856404;
            }

            .alert-success {
                background: #d4edda;
                border-left: 4px solid #28a745;
                color: #155724;
            }

            .alert i {
                margin-right: 8px;
            }

            @media (max-width: 768px) {
                .login-left {
                    display: none;
                }

                .login-right {
                    padding: 40px 30px;
                }

                .back-home {
                    position: static;
                    text-align: center;
                    margin-bottom: 20px;
                }
            }
        </style>
    </head>
    <body>
        <div class="back-home">
            <a href="login-page.html">
                <i class="fas fa-arrow-left"></i> Trang chủ
            </a>
        </div>

        <div class="login-container">
            <!-- Left Side -->
            <div class="login-left">
                <div>
                    <i class="fas fa-charging-station fa-4x mb-4"></i>
                    <h1>EV Charging System</h1>
                    <p>Hệ thống sạc xe điện thông minh, nhanh chóng và tiện lợi nhất Việt Nam</p>

                    <div class="feature-list">
                        <div class="feature-item">
                            <div class="feature-icon">
                                <i class="fas fa-bolt fa-lg"></i>
                            </div>
                            <div>
                                <strong>Sạc siêu nhanh</strong><br>
                                <small>Tiết kiệm thời gian của bạn</small>
                            </div>
                        </div>

                        <div class="feature-item">
                            <div class="feature-icon">
                                <i class="fas fa-map-marked-alt fa-lg"></i>
                            </div>
                            <div>
                                <strong>Tìm trạm dễ dàng</strong><br>
                                <small>Hàng nghìn trạm trên toàn quốc</small>
                            </div>
                        </div>

                        <div class="feature-item">
                            <div class="feature-icon">
                                <i class="fas fa-wallet fa-lg"></i>
                            </div>
                            <div>
                                <strong>Thanh toán tiện lợi</strong><br>
                                <small>Nhiều phương thức thanh toán</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Side - Login Form -->
            <div class="login-right">
                <div class="login-header">
                    <h2>Đăng nhập</h2>
                    <p>Chào mừng bạn quay trở lại!</p>
                </div>

                <!-- Alert Messages -->
                <% 
                String error = (String) request.getAttribute("error");
                String success = (String) request.getAttribute("success");
                String cancelled = request.getParameter("cancelled");
            
                if (error != null) { 
                %>
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i>
                    <strong>Lỗi:</strong> <%= error %>
                </div>
                <% } %>
                
                <% if (success != null) { %>
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    <strong>Thành công:</strong> <%= success %>
                </div>
                <% } %>

                <% if (cancelled != null && "true".equals(cancelled)) { %>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Thông báo:</strong> Bạn đã hủy đăng nhập. Vui lòng thử lại!
                </div>
                <% } %>

                <!-- Login Form -->
                <form action="LoginServlet" method="post">
                    <div class="form-group">
                        <label class="form-label">Email</label>
                        <div class="input-icon">
                            <i class="fas fa-envelope"></i>
                            <input type="email" name="email" class="form-control" 
                                   placeholder="your@email.com" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Mật khẩu</label>
                        <div class="input-icon">
                            <i class="fas fa-lock"></i>
                            <input type="password" name="password" id="password" 
                                   class="form-control" placeholder="••••••••" required>
                            <span class="password-toggle" onclick="togglePassword()">
                                <i class="fas fa-eye"></i>
                            </span>
                        </div>
                    </div>

                    <div class="forgot-password">
                        <a href="forgot-password.jsp">Quên mật khẩu?</a>
                    </div>

                    <button type="submit" class="btn-login">
                        <i class="fas fa-sign-in-alt"></i> Đăng nhập
                    </button>
                </form>

                <!-- Social Login -->
                <div class="divider">
                    <span>Hoặc đăng nhập bằng</span>
                </div>

                <div class="social-login">
                    <a href="google-login" class="btn-social btn-google">
                        <i class="fab fa-google"></i>
                        Đăng nhập với Google
                    </a>

                    <a href="facebook-login" class="btn-social btn-facebook">
                        <i class="fab fa-facebook-f"></i>
                        Đăng nhập với Facebook
                    </a>
                </div>

                <!-- Signup Link -->
                <div class="signup-link">
                    Chưa có tài khoản? <a href="register.jsp">Đăng ký ngay</a>
                </div>
            </div>
        </div>

        <script>
            function togglePassword() {
                const passwordInput = document.getElementById('password');
                const toggleIcon = document.querySelector('.password-toggle');

                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    toggleIcon.classList.remove('fa-eye');
                    toggleIcon.classList.add('fa-eye-slash');
                } else {
                    passwordInput.type = 'password';
                    toggleIcon.classList.remove('fa-eye-slash');
                    toggleIcon.classList.add('fa-eye');
                }
            }

            // Auto hide alerts after 5 seconds
            setTimeout(() => {
                const alerts = document.querySelectorAll('.alert');
                alerts.forEach(alert => {
                    alert.style.animation = 'slideDown 0.3s ease reverse';
                    setTimeout(() => alert.remove(), 300);
                });
            }, 5000);
        </script>
    </body>
</html>