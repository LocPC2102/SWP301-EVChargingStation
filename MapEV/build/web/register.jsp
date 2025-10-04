<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - EV Charging</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .register-card {
            margin-top: 50px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            border-radius: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card register-card">
                    <div class="card-header bg-success text-white text-center py-4">
                        <h3><i class="fas fa-user-plus"></i> Đăng ký tài khoản</h3>
                    </div>
                    <div class="card-body p-4">
                        
                        <!-- Error/Success messages -->
                        <% 
                        String error = (String) request.getAttribute("error");
                        String success = (String) request.getAttribute("success");
                        if (error != null) { 
                        %>
                        <div class="alert alert-danger">
                            <i class="fas fa-exclamation-circle"></i> <%= error %>
                        </div>
                        <% } %>
                        
                        <% if (success != null) { %>
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle"></i> <%= success %>
                        </div>
                        <% } %>
                        
                        <form action="RegisterServlet" method="post" onsubmit="return validateForm()">
                            <div class="mb-3">
                                <label class="form-label">Họ và tên *</label>
                                <input type="text" name="fullName" id="fullName" class="form-control" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Email *</label>
                                <input type="email" name="email" id="email" class="form-control" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Số điện thoại *</label>
                                <input type="tel" name="phone" id="phone" class="form-control" 
                                       placeholder="0987654321 hoặc +84987654321" 
                                       pattern="^(\+84|0)[0-9]{9,10}$" required>
                                <small class="text-muted">Định dạng: 0987654321 hoặc +84987654321</small>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Mật khẩu *</label>
                                <input type="password" name="password" id="password" class="form-control" required minlength="6">
                                <small class="text-muted">Tối thiểu 6 ký tự</small>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Xác nhận mật khẩu *</label>
                                <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" required>
                            </div>
                            
                            <div class="mb-3 form-check">
                                <input type="checkbox" class="form-check-input" id="terms" required>
                                <label class="form-check-label" for="terms">
                                    Tôi đồng ý với <a href="#">điều khoản sử dụng</a>
                                </label>
                            </div>
                            
                            <button type="submit" class="btn btn-success w-100">
                                <i class="fas fa-user-plus"></i> Đăng ký
                            </button>
                        </form>
                        
                        <div class="text-center mt-3">
                            <small>
                                Đã có tài khoản? 
                                <a href="login.jsp" class="text-decoration-none">Đăng nhập ngay</a>
                            </small>
                        </div>
                    </div>
                </div>
                
                <div class="text-center mt-3">
                    <a href="login-page.html" class="text-white text-decoration-none">
                        <i class="fas fa-arrow-left"></i> Quay lại trang chủ
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        function validateForm() {
            var password = document.getElementById('password').value;
            var confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                alert('Mật khẩu xác nhận không khớp!');
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>