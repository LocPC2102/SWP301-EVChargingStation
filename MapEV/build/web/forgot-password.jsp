<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quên mật khẩu - EV Charging</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .forgot-card {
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
                <div class="card forgot-card">
                    <div class="card-header bg-warning text-white text-center py-4">
                        <h3><i class="fas fa-key"></i> Quên mật khẩu</h3>
                    </div>
                    <div class="card-body p-4">
                        <p class="text-muted text-center mb-4">
                            Nhập email để nhận mã OTP khôi phục mật khẩu
                        </p>
                        
                        <% 
                        String error = (String) request.getAttribute("error");
                        if (error != null) { 
                        %>
                        <div class="alert alert-danger">
                            <i class="fas fa-exclamation-circle"></i> <%= error %>
                        </div>
                        <% } %>
                        
                        <form id="forgotPasswordForm" action="ForgotPasswordServlet" method="post">
                            <div class="mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" id="resetEmail" name="email" class="form-control" required>
                            </div>
                            
                            <button type="submit" class="btn btn-warning w-100 text-white">
                                <i class="fas fa-paper-plane"></i> Gửi mã OTP
                            </button>
                        </form>
                        
                        <div class="text-center mt-3">
                            <small>
                                <a href="login.jsp" class="text-decoration-none">
                                    <i class="fas fa-arrow-left"></i> Quay lại đăng nhập
                                </a>
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>