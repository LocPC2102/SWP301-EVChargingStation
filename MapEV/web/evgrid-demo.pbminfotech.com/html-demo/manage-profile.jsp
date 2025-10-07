<%-- 
    Document   : manage-profile
    Created on : Oct 4, 2025, 6:45:13 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dto.ChargingSessionDTO"%>
<%@page import="dto.User"%>
<%@page import="dao.ChargingSessionDAO"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý hồ sơ - EV Station</title>
        <style>
            /* Import Poppins Font */
            @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap');

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
                background: linear-gradient(135deg, #f5f5f7 0%, #e8e8ed 100%);
                min-height: 100vh;
                padding: 0;
                overflow-x: hidden;
                position: relative;
            }

            /* Animated Background */
            body::before {
                content: '';
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background:
                    radial-gradient(circle at 20% 80%, rgba(107, 114, 128, 0.1) 0%, transparent 50%),
                    radial-gradient(circle at 80% 20%, rgba(75, 85, 99, 0.1) 0%, transparent 50%),
                    radial-gradient(circle at 40% 40%, rgba(107, 114, 128, 0.05) 0%, transparent 50%);
                animation: backgroundFloat 20s ease-in-out infinite;
                pointer-events: none;
                z-index: -1;
            }

            @keyframes backgroundFloat {
                0%, 100% {
                    transform: translateY(0px) rotate(0deg);
                }
                33% {
                    transform: translateY(-20px) rotate(1deg);
                }
                66% {
                    transform: translateY(10px) rotate(-1deg);
                }
            }

            .container {
                max-width: 1000px;
                margin: 0 auto;
                padding: 40px 20px;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
                gap: 40px;
            }

            /* Header Section */
            .page-header {
                text-align: center;
                margin-bottom: 20px;
                animation: fadeInDown 0.8s ease-out;
            }

            .page-title {
                font-size: 2.75rem;
                font-weight: 800;
                background: linear-gradient(135deg, #374151, #1f2937);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
margin-bottom: 16px;
                text-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                position: relative;
            }

            .page-title::after {
                content: '';
                position: absolute;
                bottom: -8px;
                left: 50%;
                transform: translateX(-50%);
                width: 60px;
                height: 4px;
                background: linear-gradient(135deg, #6b7280, #4b5563);
                border-radius: 2px;
                animation: scaleInX 0.8s ease-out 0.5s both;
            }

            .page-subtitle {
                font-size: 1.25rem;
                color: #64748b;
                font-weight: 500;
                max-width: 500px;
                margin: 0 auto;
                line-height: 1.6;
            }

            /* Navigation Cards */
            .nav-container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 32px;
                width: 100%;
                max-width: 800px;
            }

            .nav-card {
                background: white;
                border-radius: 24px;
                padding: 40px 32px;
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
                border: 1px solid rgba(255, 255, 255, 0.2);
                backdrop-filter: blur(20px);
                position: relative;
                overflow: hidden;
                transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                text-decoration: none;
                color: inherit;
                display: block;
                animation: fadeInUp 0.8s ease-out;
            }

            .nav-card:nth-child(2) {
                animation-delay: 0.2s;
                animation-fill-mode: both;
            }

            .nav-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
                background: linear-gradient(135deg, #6b7280, #4b5563);
                transform: scaleX(0);
                transition: transform 0.3s ease;
            }

            .nav-card::after {
                content: '';
                position: absolute;
                top: -50%;
                left: -50%;
                width: 200%;
                height: 200%;
                background: radial-gradient(circle, rgba(107, 114, 128, 0.05) 0%, transparent 70%);
                opacity: 0;
                transition: opacity 0.3s ease;
                pointer-events: none;
            }

            .nav-card:hover {
                transform: translateY(-12px);
                box-shadow: 0 32px 64px rgba(0, 0, 0, 0.15);
            }

            .nav-card:hover::before {
                transform: scaleX(1);
            }

            .nav-card:hover::after {
                opacity: 1;
            }
.nav-card:active {
                transform: translateY(-8px);
            }

            .card-icon {
                width: 80px;
                height: 80px;
                background: linear-gradient(135deg, #6b7280, #4b5563);
                border-radius: 20px;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-bottom: 24px;
                box-shadow: 0 12px 32px rgba(107, 114, 128, 0.3);
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
            }

            .card-icon::before {
                content: '';
                position: absolute;
                top: -50%;
                left: -50%;
                width: 200%;
                height: 200%;
                background: linear-gradient(45deg, transparent, rgba(255, 255, 255, 0.3), transparent);
                transform: rotate(45deg);
                transition: all 0.5s ease;
                opacity: 0;
            }

            .nav-card:hover .card-icon::before {
                opacity: 1;
                animation: shimmer 1.5s ease-in-out infinite;
            }

            @keyframes shimmer {
                0% {
                    transform: translateX(-100%) translateY(-100%) rotate(45deg);
                }
                100% {
                    transform: translateX(100%) translateY(100%) rotate(45deg);
                }
            }

            .card-icon span {
                font-size: 2.5rem;
                color: white;
                position: relative;
                z-index: 2;
            }

            .nav-card:hover .card-icon {
                transform: scale(1.1) rotate(5deg);
                box-shadow: 0 16px 40px rgba(107, 114, 128, 0.4);
            }

            .card-content {
                position: relative;
                z-index: 2;
            }

            .card-title {
                font-size: 1.5rem;
                font-weight: 700;
                color: #1e293b;
                margin-bottom: 12px;
                transition: color 0.3s ease;
            }

            .nav-card:hover .card-title {
                color: #6b7280;
            }

            .card-description {
                font-size: 1rem;
                color: #64748b;
                line-height: 1.6;
                font-weight: 500;
            }

            .card-arrow {
                position: absolute;
                bottom: 32px;
                right: 32px;
                width: 40px;
                height: 40px;
                background: rgba(107, 114, 128, 0.1);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.3s ease;
                opacity: 0;
                transform: translateX(20px);
            }
.nav-card:hover .card-arrow {
                opacity: 1;
                transform: translateX(0);
                background: #6b7280;
            }

            .card-arrow span {
                font-size: 1.2rem;
                color: #6b7280;
                transition: color 0.3s ease;
            }

            .nav-card:hover .card-arrow span {
                color: white;
            }

            /* Back Button */
            .back-button {
                position: fixed;
                top: 32px;
                left: 32px;
                width: 56px;
                height: 56px;
                background: white;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                border: none;
                cursor: pointer;
                transition: all 0.3s ease;
                z-index: 100;
                text-decoration: none;
                backdrop-filter: blur(20px);
            }

            .back-button:hover {
                transform: scale(1.1);
                box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
                background: #6b7280;
            }

            .back-button span {
                font-size: 1.5rem;
                color: #64748b;
                transition: color 0.3s ease;
            }

            .back-button:hover span {
                color: white;
            }

            /* Status Indicator */
            .status-indicator {
                position: fixed;
                top: 32px;
                right: 32px;
                display: flex;
                align-items: center;
                gap: 12px;
                background: white;
                padding: 12px 20px;
                border-radius: 50px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
                backdrop-filter: blur(20px);
                animation: slideInRight 0.8s ease-out 0.5s both;
            }

            .status-dot {
                width: 12px;
                height: 12px;
                background: #6b7280;
                border-radius: 50%;
                animation: pulse 2s ease-in-out infinite;
            }

            .status-text {
                font-size: 0.9rem;
                font-weight: 600;
                color: #64748b;
            }

            @keyframes pulse {
                0%, 100% {
                    opacity: 1;
                    transform: scale(1);
                }
                50% {
                    opacity: 0.7;
                    transform: scale(1.1);
                }
            }

            /* Animations */
            @keyframes fadeInDown {
                from {
                    opacity: 0;
                    transform: translateY(-30px);
                }
                to {
                    opacity: 1;
transform: translateY(0);
                }
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            @keyframes scaleInX {
                from {
                    transform: translateX(-50%) scaleX(0);
                }
                to {
                    transform: translateX(-50%) scaleX(1);
                }
            }

            @keyframes slideInRight {
                from {
                    opacity: 0;
                    transform: translateX(100%);
                }
                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }

            /* Responsive Design */
            @media (max-width: 768px) {
                .container {
                    padding: 24px 16px;
                    gap: 32px;
                }

                .page-title {
                    font-size: 2.25rem;
                }

                .page-subtitle {
                    font-size: 1.125rem;
                }

                .nav-container {
                    grid-template-columns: 1fr;
                    gap: 24px;
                }

                .nav-card {
                    padding: 32px 24px;
                }

                .card-icon {
                    width: 70px;
                    height: 70px;
                }

                .card-icon span {
                    font-size: 2rem;
                }

                .back-button {
                    top: 20px;
                    left: 20px;
                    width: 48px;
                    height: 48px;
                }

                .status-indicator {
                    top: 20px;
                    right: 20px;
                    padding: 10px 16px;
                }
            }

            @media (max-width: 480px) {
                .container {
                    padding: 20px 12px;
                }

                .page-title {
                    font-size: 2rem;
                }

                .nav-card {
                    padding: 28px 20px;
                }

                .card-title {
                    font-size: 1.375rem;
                }

                .card-description {
                    font-size: 0.95rem;
                }
            }

            /* Focus states for accessibility */
            .nav-card:focus {
                outline: 3px solid rgba(107, 114, 128, 0.5);
                outline-offset: 4px;
            }

            .back-button:focus {
                outline: 3px solid rgba(107, 114, 128, 0.5);
                outline-offset: 4px;
            }

            /* Print styles */
            @media print {
                .back-button,
.status-indicator {
                    display: none;
                }

                body::before {
                    display: none;
                }

                .nav-card {
                    box-shadow: none;
                    border: 2px solid #e2e8f0;
                }
            }
        </style>
    </head>
    <body>
        <!-- Back Button -->
        <a href="index-2.jsp" class="back-button" title="Quay về Dashboard">
            <span>←</span>
        </a>

        <!-- Status Indicator -->
        <div class="status-indicator">
            <div class="status-dot"></div>
            <span class="status-text">Đang hoạt động</span>
        </div>

        <div class="container">
            <!-- Page Header -->
            <div class="page-header">
                <h1 class="page-title">Quản lý hồ sơ</h1>
                <p class="page-subtitle">
                    Truy cập và quản lý thông tin cá nhân, phương tiện của bạn một cách dễ dàng và an toàn
                </p>
            </div>

            <!-- Navigation Cards -->
            <div class="nav-container">
                <!-- Profile Management Card -->
                <a href="${pageContext.request.contextPath}/ViewProfileController" class="nav-card">
                    <div class="card-icon">
                        <span>👤</span>
                    </div>
                    <div class="card-content">
                        <h3 class="card-title">Hồ sơ cá nhân</h3>
                        <p class="card-description">
                            Xem và cập nhật thông tin cá nhân, thay đổi mật khẩu, quản lý tài khoản của bạn
                        </p>
                    </div>
                    <div class="card-arrow">
                        <span>→</span>
                    </div>
                </a>

                <a href="${pageContext.request.contextPath}/ViewTransactionController" class="nav-card">
                    <div class="card-icon">
                        <span>💰</span>
                    </div>
                    <div class="card-content">
                        <h3 class="card-title">Transaction history</h3>
                    </div>
                    <div class="card-arrow">
                        <span>→</span>
                    </div>
                </a>
                    
                <a href="${pageContext.request.contextPath}/dashboardDriver.jsp" class="nav-card">
                    <div class="card-icon">
                        <span>🏡</span>
                    </div>
                    <div class="card-content">
                        <h3 class="card-title">Dashboard</h3>
                    </div>
                    <div class="card-arrow">
                        <span>→</span>
                    </div>
                </a>    
            </div>
        </div>

        <script>
            // Enhanced interactions and animations
            document.addEventListener('DOMContentLoaded', function () {
                // Add smooth scrolling
                document.documentElement.style.scrollBehavior = 'smooth';

                // Card hover sound effect (optional)
                const cards = document.querySelectorAll('.nav-card');
                cards.forEach(card => {
                    card.addEventListener('mouseenter', function () {
                        // Add subtle vibration on mobile
                        if (navigator.vibrate) {
navigator.vibrate(50);
                        }
                    });

                    // Add click ripple effect
                    card.addEventListener('click', function (e) {
                        const ripple = document.createElement('div');
                        const rect = card.getBoundingClientRect();
                        const size = Math.max(rect.width, rect.height);
                        const x = e.clientX - rect.left - size / 2;
                        const y = e.clientY - rect.top - size / 2;

                        ripple.style.cssText = `
                            position: absolute;
                            width: ${size}px;
                            height: ${size}px;
                            left: ${x}px;
                            top: ${y}px;
                            background: radial-gradient(circle, rgba(107, 114, 128, 0.3) 0%, transparent 70%);
                            border-radius: 50%;
                            transform: scale(0);
                            animation: ripple 0.6s ease-out;
                            pointer-events: none;
                            z-index: 1;
                        `;

                        card.style.position = 'relative';
                        card.appendChild(ripple);

                        setTimeout(() => {
                            if (ripple.parentNode) {
                                ripple.parentNode.removeChild(ripple);
                            }
                        }, 600);
                    });
                });

                // Add CSS for ripple animation
                const style = document.createElement('style');
                style.textContent = `
                    @keyframes ripple {
                        to {
                            transform: scale(2);
                            opacity: 0;
                        }
                    }
                `;
                document.head.appendChild(style);

                // Keyboard navigation enhancement
                document.addEventListener('keydown', function (e) {
                    if (e.key === 'Escape') {
                        window.location.href = 'index.html';
                    }
                });

                // Add loading state for navigation
                cards.forEach(card => {
                    card.addEventListener('click', function (e) {
                        const title = card.querySelector('.card-title');
                        const originalText = title.textContent;

                        title.textContent = 'Đang tải...';
                        card.style.pointerEvents = 'none';
                        card.style.opacity = '0.7';

                        // Reset after a short delay if navigation fails
                        setTimeout(() => {
                            title.textContent = originalText;
                            card.style.pointerEvents = 'auto';
card.style.opacity = '1';
                        }, 3000);
                    });
                });

                // Add dynamic status updates
                const statusDot = document.querySelector('.status-dot');
                const statusText = document.querySelector('.status-text');

                // Simulate connection status
                setInterval(() => {
                    const isOnline = navigator.onLine;
                    if (isOnline) {
                        statusDot.style.background = '#6b7280';
                        statusText.textContent = 'Đang hoạt động';
                    } else {
                        statusDot.style.background = '#ef4444';
                        statusText.textContent = 'Mất kết nối';
                    }
                }, 1000);

                // Add particle effect on hover (optional enhancement)
                cards.forEach(card => {
                    card.addEventListener('mouseenter', function () {
                        createParticles(card);
                    });
                });

                function createParticles(element) {
                    for (let i = 0; i < 5; i++) {
                        setTimeout(() => {
                            const particle = document.createElement('div');
                            const rect = element.getBoundingClientRect();
                            const x = Math.random() * rect.width;
                            const y = Math.random() * rect.height;

                            particle.style.cssText = `
                                position: absolute;
                                width: 4px;
                                height: 4px;
                                background: #6b7280;
                                border-radius: 50%;
                                left: ${x}px;
                                top: ${y}px;
                                pointer-events: none;
                                z-index: 1;
                                animation: particleFloat 2s ease-out forwards;
                            `;

                            element.style.position = 'relative';
                            element.appendChild(particle);

                            setTimeout(() => {
                                if (particle.parentNode) {
                                    particle.parentNode.removeChild(particle);
                                }
                            }, 2000);
                        }, i * 100);
                    }
                }

                // Add particle animation
                const particleStyle = document.createElement('style');
                particleStyle.textContent = `
                    @keyframes particleFloat {
                        0% {
                            opacity: 1;
                            transform: translateY(0) scale(1);
                        }
                        100% {
opacity: 0;
                            transform: translateY(-50px) scale(0);
                        }
                    }
                `;
                document.head.appendChild(particleStyle);
            });
        </script>
    </body>
</html>
