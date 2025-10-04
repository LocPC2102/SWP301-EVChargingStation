<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.test.model.GoogleUser" %>
<%@page import="java.sql.*" %>
<%@page import="com.test.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập thành công</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <%
                    GoogleUser googleUser = (GoogleUser) session.getAttribute("googleUser");
                    String rawUserInfo = (String) session.getAttribute("rawUserInfo");
                    
                    if (googleUser != null) {
                        // Lấy thông tin từ Users table
                        String sql = "SELECT * FROM Users WHERE Email = ? AND SocialProviderName = 'Google'";
                        try (Connection conn = DBConnection.getConnection();
                             PreparedStatement stmt = conn.prepareStatement(sql)) {
                            
                            stmt.setString(1, googleUser.getEmail());
                            ResultSet rs = stmt.executeQuery();
                            
                            if (rs.next()) {
                %>
                
                <div class="alert alert-success" role="alert">
                    <h4 class="alert-heading">
                        <i class="fas fa-check-circle"></i> Đăng nhập Google thành công!
                    </h4>
                    <p>Dữ liệu đã được lưu vào database Users table.</p>
                </div>
                
                <div class="card shadow">
                    <div class="card-header bg-primary text-white">
                        <h5><i class="fas fa-user-circle"></i> Thông tin người dùng</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-3 text-center">
                                <% 
                                String avatarUrl = rs.getString("AvatarUrl");
                                if (avatarUrl != null && !avatarUrl.isEmpty()) { 
                                %>
                                <img src="<%= avatarUrl %>" 
                                     class="img-fluid rounded-circle mb-3" 
                                     alt="Avatar" style="max-width: 120px;">
                                <% } else { %>
                                <div class="bg-secondary rounded-circle d-inline-flex align-items-center justify-content-center" 
                                     style="width: 120px; height: 120px;">
                                    <i class="fas fa-user fa-3x text-white"></i>
                                </div>
                                <% } %>
                            </div>
                            <div class="col-md-9">
                                <h4><%= rs.getString("FullName") %></h4>
                                <p class="text-muted"><%= rs.getString("Email") %></p>
                                
                                <table class="table table-sm">
                                    <tr>
                                        <td><strong>User ID:</strong></td>
                                        <td><%= rs.getString("UserId") %></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Full Name:</strong></td>
                                        <td><%= rs.getString("FullName") %></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Email:</strong></td>
                                        <td><%= rs.getString("Email") %></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Role:</strong></td>
                                        <td><span class="badge bg-info"><%= rs.getString("Role") %></span></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Status:</strong></td>
                                        <td><span class="badge bg-success"><%= rs.getString("Status") %></span></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Social Provider:</strong></td>
                                        <td><i class="fab fa-google text-danger"></i> <%= rs.getString("SocialProviderName") %></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Wallet Balance:</strong></td>
                                        <td><%= String.format("%,.0f", rs.getDouble("WalletBalance")) %> VND</td>
                                    </tr>
                                    <tr>
                                        <td><strong>Created At:</strong></td>
                                        <td><%= rs.getTimestamp("CreatedAt") %></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Raw Data từ Google API -->
                <% if (rawUserInfo != null) { %>
                <div class="card mt-3">
                    <div class="card-header">
                        <h6><i class="fas fa-code"></i> Raw Data từ Google API</h6>
                    </div>
                    <div class="card-body">
                        <pre class="bg-light p-3 rounded small"><%= rawUserInfo %></pre>
                    </div>
                </div>
                <% } %>
                
                <div class="text-center mt-4">
                    <a href="login-page.html" class="btn btn-primary">
                        <i class="fas fa-arrow-left"></i> Quay lại trang Login
                    </a>
                    <a href="#" onclick="logout()" class="btn btn-secondary ms-2">
                        <i class="fas fa-sign-out-alt"></i> Đăng xuất
                    </a>
                </div>
                
                <%
                            } else {
                %>
                <div class="alert alert-warning">Không tìm thấy user trong database.</div>
                <%
                            }
                        } catch (SQLException e) {
                            out.println("<div class='alert alert-danger'>Database error: " + e.getMessage() + "</div>");
                        }
                    } else {
                %>
                <div class="alert alert-danger" role="alert">
                    <h4 class="alert-heading">Lỗi!</h4>
                    <p>Không tìm thấy thông tin người dùng trong session.</p>
                    <a href="login-page.html" class="btn btn-primary">Đăng nhập lại</a>
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </div>
    
    <script>
        function logout() {
            if (confirm('Bạn có chắc muốn đăng xuất?')) {
                window.location.href = 'index.html';
            }
        }
    </script>
</body>
</html>