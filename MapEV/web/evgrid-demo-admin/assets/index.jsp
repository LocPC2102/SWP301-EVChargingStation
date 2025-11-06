<%--
    Document   : index
    Created on : Oct 16, 2025, 2:50:00 PM
    Author     : Gemini
--%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.0-beta1/dist/js/bootstrap.bundle.min.js"></script>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Admin Dashboard</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        /* --- General Styling --- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            height: 100%;
            font-family: 'Poppins', sans-serif;
            /* Màu chữ mặc định là màu xanh xám đậm, dễ đọc trên nền sáng */
            color: #1a2e24;
            overflow: hidden;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            
            /* --- NỀN GRADIENT TRẮNG-XANH LÁ CÂY TƯƠI MÁT --- */
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
        }

        /* --- Welcome Container Styling --- */
        .welcome-container {
            max-width: 600px;
            padding: 20px;
            animation: fadeInAndUp 1.2s cubic-bezier(0.25, 0.46, 0.45, 0.94) both;
        }

        /* --- Logo Styling --- */
        .logo {
            height: 60px;
            margin-bottom: 25px;
            /* Logo màu đen của bạn sẽ nổi bật tự nhiên trên nền sáng này */
            filter: drop-shadow(0 4px 6px rgba(0, 0, 0, 0.05));
        }

        /* --- Text Styling --- */
        h1 {
            font-size: 3rem; 
            font-weight: 700;
            letter-spacing: -1px;
            margin-bottom: 10px;
            color: #14532d; /* Màu xanh lá cây đậm cho tiêu đề chính */
        }

        .subtitle {
            font-size: 1.125rem; 
            font-weight: 400;
            color: #3f6212; /* Màu xanh ô liu cho chữ phụ */
            margin-bottom: 40px;
        }

        /* --- Action Button Styling (Nút bấm gradient xanh lá) --- */
        .action-button {
            display: inline-block;
            padding: 14px 32px;
            border: none;
            border-radius: 50px;
            color: #ffffff; /* Chữ trắng */
            text-decoration: none;
            font-weight: 600;
            font-size: 1rem;
            /* Nút bấm có nền gradient xanh lá cây sống động */
            background: linear-gradient(45deg, #22c55e, #84cc16);
            box-shadow: 0 4px 15px rgba(34, 197, 94, 0.2);
            transition: all 0.3s ease-in-out;
        }

        .action-button:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 7px 25px rgba(34, 197, 94, 0.3);
        }

        /* --- Animation Keyframes --- */
        @keyframes fadeInAndUp {
            0% {
                opacity: 0;
                transform: translateY(40px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>

    <div class="welcome-container">
        <img src="https://evgrid-demo.pbminfotech.com/html-demo/images/logo.svg" alt="Company Logo" class="logo">
        
        <h1>Admin Dashboard</h1>
        
        <p class="subtitle">Welcome back!</p>
        
        <a href="<%= request.getContextPath() %>/MainController?action=showAddStaff" class="action-button">Go to dashboard</a>
    </div>

</body>
</html>