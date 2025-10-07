<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reset Password - EV Charging</title>
        <link rel="stylesheet" href="styles.css">
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
        <style>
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

            .password-requirements {
                background-color: #f8f9fa;
                border: 1px solid #e9ecef;
                border-radius: 8px;
                padding: 15px;
                margin: 15px 0;
                font-size: 13px;
                color: #6c757d;
            }

            .password-requirements h4 {
                margin: 0 0 10px 0;
                font-size: 14px;
                color: #495057;
            }

            .password-requirements ul {
                margin: 0;
                padding-left: 20px;
            }

            .password-requirements li {
                margin-bottom: 5px;
            }

            .security-info {
                text-align: center;
                color: #666;
                font-size: 12px;
                margin-top: 15px;
                padding: 10px;
                background-color: #f8f9fa;
                border-radius: 6px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="wrapper">
                <!-- Reset Password Form -->
                <div class="forms-container">
                    <div class="form-box login active">
                        <h2><i class='bx bx-key'></i> Reset Password</h2>

                        <% 
                        String success = (String) request.getAttribute("success");
                        String email = (String) request.getAttribute("email");
                        String error = (String) request.getAttribute("error");
                        String token = (String) request.getParameter("token");
                    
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

                        <form action="ResetPasswordServlet" method="post" id="resetPasswordForm">
                            <input type="hidden" name="action" value="resetPassword">
                            <input type="hidden" name="token" value="<%= token != null ? token : "" %>">

                            <% if (email != null) { %>
                            <p class="otp-info">
                                <i class='bx bx-envelope'></i> 
                                Resetting password for <strong><%= email %></strong>
                            </p>
                            <% } %>

                            <div class="input-box">
                                <input type="password" name="newPassword" id="newPassword" required minlength="6">
                                <label>New Password</label>
                                <i class='bx bx-show password-toggle' id="newPasswordToggle"></i>
                            </div>

                            <div class="input-box">
                                <input type="password" name="confirmPassword" id="confirmPassword" required minlength="6">
                                <label>Confirm New Password</label>
                                <i class='bx bx-show password-toggle' id="confirmPasswordToggle"></i>
                            </div>

                            <div class="password-requirements">
                                <h4><i class='bx bx-info-circle'></i> Password Requirements:</h4>
                                <ul>
                                    <li>At least 6 characters long</li>
                                    <li>Contains both uppercase and lowercase letters</li>
                                    <li>Contains at least one number</li>
                                    <li>Contains at least one special character (!@#$%^&*)</li>
                                </ul>
                            </div>

                            <button type="submit" class="btn">
                                <i class='bx bx-check'></i> Reset Password
                            </button>

                            <div class="security-info">
                                <i class='bx bx-shield-alt'></i> Your password will be encrypted and stored securely
                            </div>

                            <div class="switch-form">
                                <p>Remember your password? 
                                    <button type="button" onclick="window.location.href = 'index.html'" class="login-link">Back to Login</button>
                                </p>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Right Side - Image (same as index.html) -->
                <div class="image-container">
                    <img src="evgrid-demo.pbminfotech.com/html-demo/images/EV charge.jpg" alt="Reset Password background"/>

                    <!-- Title overlay -->
                    <div class="welcome-title welcome-title-login">
                        <div class="welcome-content">
                            <h2>Create New Password!</h2>
                        </div>
                    </div>

                    <!-- Description overlay -->
                    <div class="welcome-description welcome-description-login">
                        <div class="welcome-content">
                            <p>Choose a strong password to secure your account</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Password toggle functionality
                const toggleButtons = document.querySelectorAll('.password-toggle');

                toggleButtons.forEach(toggle => {
                    toggle.addEventListener('click', function () {
                        const passwordInput = this.previousElementSibling.previousElementSibling;
                        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                        passwordInput.setAttribute('type', type);

                        // Toggle icon
                        this.classList.toggle('bx-show');
                        this.classList.toggle('bx-hide');
                    });
                });

                // Password validation
                const form = document.getElementById('resetPasswordForm');
                const newPassword = document.getElementById('newPassword');
                const confirmPassword = document.getElementById('confirmPassword');

                form.addEventListener('submit', function (e) {
                    if (newPassword.value !== confirmPassword.value) {
                        e.preventDefault();
                        alert('Passwords do not match!');
                        return false;
                    }

                    // Password strength validation
                    const password = newPassword.value;
                    const minLength = password.length >= 6;
                    const hasUpper = /[A-Z]/.test(password);
                    const hasLower = /[a-z]/.test(password);
                    const hasNumber = /\d/.test(password);
                    const hasSpecial = /[!@#$%^&*(),.?":{}|<>]/.test(password);

                    if (!minLength || !hasUpper || !hasLower || !hasNumber || !hasSpecial) {
                        e.preventDefault();
                        alert('Password does not meet the requirements!');
                        return false;
                    }
                });

                // Real-time password match validation
                confirmPassword.addEventListener('input', function () {
                    if (this.value !== newPassword.value) {
                        this.setCustomValidity('Passwords do not match');
                    } else {
                        this.setCustomValidity('');
                    }
                });

                // Auto focus on first input
                newPassword.focus();
            });
        </script>
    </body>
</html>