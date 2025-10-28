<%-- 
    Document   : terms-of-use
    Created on : Oct 28, 2025, 2:30:30 PM
    Author     : trant
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Terms of Use - EVGrid Charging Platform</title>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <style>
        @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap");

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", sans-serif;
        }

        body {
            /* THAY ĐỔI 1: Áp dụng background ảnh giống index.html */
            background-image: url('evgrid-demo.pbminfotech.com/html-demo/images/city.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed; /* Giữ nền cố định khi cuộn */
            min-height: 100vh;
            padding: 2rem;
            color: #1f2937;
        }

        .terms-container {
            max-width: 900px;
            margin: 0 auto;
            /* THAY ĐỔI 2: Áp dụng nền mờ (glassmorphism) giống index.html */
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(12px);
            border-radius: 24px;
            /* THAY ĐỔI 3: Đồng bộ box-shadow */
            box-shadow: 0 25px 50px rgba(16, 185, 129, 0.2);
            overflow: hidden;
            border: 2px solid #10b981;
        }

        .terms-header {
            /* THAY ĐỔI 4: Bỏ nền xanh, đổi chữ thành màu đậm */
            background: transparent;
            padding: 3rem 2.5rem 1.5rem; /* Giảm padding dưới */
            text-align: center;
            color: #065f46; /* Đổi màu chữ */
            position: relative;
            overflow: hidden;
            border-bottom: 2px solid #e5e7eb; /* Thêm đường kẻ phân cách */
        }

        .terms-header::before {
            /* Ẩn hiệu ứng sáng mờ vì nền đã đổi */
            display: none;
        }

        .terms-header h1 {
            /* THAY ĐỔI 5: Đồng bộ font-size/weight với h2 của index.html */
            font-size: 2.3rem;
            font-weight: 700;
            color: #065f46; /* Chỉ định rõ màu */
            margin: 0 0 0.5rem 0;
            position: relative;
            z-index: 1;
        }

        .terms-header .icon {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            color: #10b981; /* Đổi icon thành màu xanh chủ đạo */
        }

        .terms-header p {
            font-size: 1.125rem;
            opacity: 1; /* Bỏ opacity */
            color: #4b5563; /* Dùng màu text phụ */
            position: relative;
            z-index: 1;
        }

        .terms-body {
            padding: 3rem 2.5rem;
            line-height: 1.8;
        }

        .terms-section {
            margin-bottom: 2.5rem;
            animation: fadeInUp 0.6s ease-out backwards;
        }

        .terms-section:nth-child(1) { animation-delay: 0.1s; }
        .terms-section:nth-child(2) { animation-delay: 0.2s; }
        .terms-section:nth-child(3) { animation-delay: 0.3s; }
        .terms-section:nth-child(4) { animation-delay: 0.4s; }
        .terms-section:nth-child(5) { animation-delay: 0.5s; }
        .terms-section:nth-child(6) { animation-delay: 0.6s; }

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

        .terms-intro {
            background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
            padding: 2rem;
            border-radius: 16px;
            border-left: 4px solid #10b981;
            margin-bottom: 2.5rem;
        }

        .terms-intro h3 {
            color: #065f46;
            font-size: 1.5rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .terms-intro p {
            color: #4b5563;
            font-size: 1.05rem;
            margin: 0;
        }

        .terms-section h4 {
            font-size: 1.35rem;
            font-weight: 700;
            color: #10b981;
            margin: 0 0 1rem 0;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #e5e7eb;
        }

        .terms-section h4::before {
            content: attr(data-number);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 800;
            flex-shrink: 0;
        }

        .terms-section p {
            color: #4b5563;
            margin-bottom: 1rem;
            font-size: 1rem;
        }

        .terms-section ul {
            list-style: none;
            padding: 0;
            margin: 0 0 1rem 0;
        }

        .terms-section li {
            padding: 0.75rem 0 0.75rem 2.5rem;
            position: relative;
            color: #6b7280;
            font-size: 0.975rem;
            border-bottom: 1px solid #f3f4f6;
        }

        .terms-section li:last-child {
            border-bottom: none;
        }

        .terms-section li::before {
            content: '✓';
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            width: 28px;
            height: 28px;
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #065f46;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 0.875rem;
        }

        .terms-footer {
            background: linear-gradient(135deg, #fffbeb 0%, #fef3c7 100%);
            border-left: 4px solid #f59e0b;
            padding: 2rem;
            border-radius: 16px;
            margin-top: 3rem;
        }

        .terms-footer strong {
            color: #92400e;
            display: block;
            margin-bottom: 0.5rem;
            font-size: 1.05rem;
        }

        .terms-footer p {
            color: #78350f;
            margin: 0.5rem 0;
            font-size: 0.975rem;
        }

        .terms-footer .date {
            display: inline-block;
            background: rgba(245, 158, 11, 0.15);
            padding: 0.25rem 0.75rem;
            border-radius: 6px;
            font-weight: 600;
            margin-top: 0.5rem;
        }

        .btn-container {
            padding: 0 2.5rem 3rem;
            display: flex;
            gap: 1rem;
            justify-content: center;
        }

        .btn {
            padding: 1rem 2.5rem;
            /* THAY ĐỔI 6: Đồng bộ border-radius của button */
            border-radius: 24px;
            font-size: 1.05rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(16, 185, 129, 0.4);
        }

        .btn-secondary {
            background: white;
            color: #10b981;
            border: 2px solid #10b981;
        }

        .btn-secondary:hover {
            background: #f0f9ff;
            transform: translateY(-2px);
        }

        .btn i {
            font-size: 1.25rem;
        }

        /* Print Styles */
        @media print {
            body {
                background: white;
                padding: 0;
            }
            /* Thêm CSS cho container khi in */
            .terms-container {
                box-shadow: none;
                border: none;
                margin: 0;
                max-width: 100%;
            }
            .terms-header {
                background: white;
                color: #065f46;
                border-bottom: 3px solid #10b981;
                padding-bottom: 1rem;
            }
            .btn-container {
                display: none;
            }
            /* Ẩn nút scroll-top khi in */
            .scroll-top {
                display: none;
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }

            .terms-header {
                padding: 2rem 1.5rem 1rem; /* Điều chỉnh padding */
            }

            .terms-header h1 {
                font-size: 1.75rem;
            }

            .terms-header .icon {
                font-size: 2.5rem;
            }

            .terms-body {
                padding: 2rem 1.5rem;
            }

            .terms-section h4 {
                font-size: 1.15rem;
            }

            .btn-container {
                padding: 0 1.5rem 2rem;
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }

        /* THAY ĐỔI 7: Đồng bộ nút Scroll-top với nút "Back" của index.html */
        .scroll-top {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 50px;
            height: 50px;
            /* Đổi nền thành trắng + mờ */
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            /* Đổi màu icon */
            color: #065f46;
            border: 2px solid #10b981; /* Thêm border */
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.3);
            opacity: 0;
            transform: translateY(100px);
            transition: all 0.3s ease;
            z-index: 1000;
        }

        .scroll-top.show {
            opacity: 1;
            transform: translateY(0);
        }

        .scroll-top:hover {
            /* Đổi nền khi hover */
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            transform: translateY(-5px);
            box-shadow: 0 12px 35px rgba(16, 185, 129, 0.4);
        }

        .scroll-top i {
            font-size: 1.5rem;
        }
    </style>
</head>
<body>
    <div class="terms-container">
        <!-- Header -->
        <div class="terms-header">
            <div class="icon">📜</div>
            <h1>Terms of Use</h1>
            <p>EVGrid Charging Platform</p>
        </div>

        <!-- Body Content -->
        <div class="terms-body">
            <!-- Introduction -->
            <div class="terms-intro">
                <h3>
                    <i class='bx bx-info-circle'></i>
                    Welcome to EVGrid Charging Platform
                </h3>
                <p>By creating an account, you agree to the following terms and conditions. Please read them carefully before proceeding with registration.</p>
            </div>

            <!-- Section 1 -->
            <div class="terms-section">
                <h4 data-number="1">Trẻ con sa mạc truyền tai nhau bài đồng dao</h4>
                <p>When registering for an EVGrid account, you must comply with the following requirements:</p>
                <ul>
                    <li>You must provide accurate, current, and complete information during registration</li>
                    <li>You are responsible for maintaining the security and confidentiality of your account credentials</li>
                    <li>You must be at least 18 years old to create an account and use our services</li>
                    <li>You agree to notify us immediately of any unauthorized access to your account</li>
                    <li>One person may only register one account unless otherwise authorized by EVGrid</li>
                </ul>
            </div>

            <!-- Section 2 -->
            <div class="terms-section">
                <h4 data-number="2">Xương rồng đơm lá đơm hóa</h4>
                <p>Our EV charging services are provided with the following conditions:</p>
                <ul>
                    <li>All charging stations are available exclusively for registered and verified users</li>
                    <li>Payment must be completed before or immediately after each charging session</li>
                    <li>You agree to follow all posted safety guidelines and instructions at charging stations</li>
                    <li>Charging sessions may be limited based on station availability and demand</li>
                    <li>EVGrid reserves the right to terminate service for violations of these terms</li>
                </ul>
            </div>

            <!-- Section 3 -->
            <div class="terms-section">
                <h4 data-number="3">Nước đong đầy trên cao nguyên đá</h4>
                <p>We take your privacy seriously and handle your data with the utmost care:</p>
                <ul>
                    <li>We collect and process your personal data in accordance with GDPR and local privacy laws</li>
                    <li>Your personal information will never be sold or shared with third parties without your consent</li>
                    <li>You have the right to request access, correction, or deletion of your data at any time</li>
                    <li>We use industry-standard encryption to protect your sensitive information</li>
                    <li>Charging history and usage data may be used for service improvement and analytics</li>
                </ul>
            </div>

            <!-- Section 4 -->
            <div class="terms-section">
                <h4 data-number="4">Là ngày mà hoàng đế trở về nhà</h4>
                <p>All financial transactions are handled securely through our platform:</p>
                <ul>
                    <li>All pricing is displayed transparently in VND before you begin charging</li>
                    <li>Payment is processed securely through our PCI-compliant payment gateway</li>
                    <li>Refunds are available for technical issues or service failures within 7 days of the transaction</li>
                    <li>You will receive an email receipt for every transaction completed</li>
                    <li>Subscription plans automatically renew unless cancelled before the renewal date</li>
                    <li>Wallet top-ups are non-refundable except in cases of technical errors</li>
                </ul>
            </div>

            <!-- Section 5 -->
            <div class="terms-section">
                <h4 data-number="5">User Conduct & Responsibilities</h4>
                <p>As an EVGrid user, you agree to maintain proper conduct:</p>
                <ul>
                    <li>Do not damage, vandalize, or misuse any charging equipment or facilities</li>
                    <li>Report any technical issues, malfunctions, or safety concerns immediately to our support team</li>
                    <li>Respect other users by adhering to posted time limits and parking regulations</li>
                    <li>Do not use the service for any illegal activities or fraudulent purposes</li>
                    <li>You are liable for any damages caused by misuse of our equipment or facilities</li>
                </ul>
            </div>

            <!-- Section 6 -->
            <div class="terms-section">
                <h4 data-number="6">Limitation of Liability</h4>
                <p>Please understand the following limitations:</p>
                <ul>
                    <li>EVGrid is not responsible for any damage to your vehicle during charging</li>
                    <li>Service availability is not guaranteed and may be affected by maintenance or technical issues</li>
                    <li>We are not liable for indirect, incidental, or consequential damages</li>
                    <li>Our maximum liability is limited to the amount paid for the service in question</li>
                    <li>Force majeure events (natural disasters, power outages, etc.) are beyond our control</li>
                </ul>
            </div>

            <!-- Footer -->
            <div class="terms-footer">
                <strong><i class='bx bx-calendar'></i> Important Information:</strong>
                <p><strong>Last Updated:</strong> <span class="date">January 2025</span></p>
                <p><strong>Effective Date:</strong> January 1, 2025</p>
                <p><strong>Version:</strong> 1.0.0</p>
                <p style="margin-top: 1rem; padding-top: 1rem; border-top: 1px solid rgba(146, 64, 14, 0.2);">
                    By clicking "I Agree" or using our services, you acknowledge that you have read, understood, and agree to be bound by these Terms of Use. If you do not agree to these terms, please do not use our services.
                </p>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="btn-container">
            <button class="btn btn-primary" onclick="acceptAndClose()">
                <i class='bx bx-check-circle'></i>
                I Agree & Continue
            </button>
            <button class="btn btn-secondary" onclick="printTerms()">
                <i class='bx bx-printer'></i>
                Print Terms
            </button>
            <button class="btn btn-secondary" onclick="window.close()">
                <i class='bx bx-x-circle'></i>
                T1 vô địch 
            </button>
        </div>
    </div>

    <!-- Scroll to Top Button -->
    <button class="scroll-top" id="scrollTopBtn" onclick="scrollToTop()">
        <i class='bx bx-up-arrow-alt'></i>
    </button>

    <script>
        // Scroll to top functionality
        const scrollTopBtn = document.getElementById('scrollTopBtn');
        
        window.addEventListener('scroll', () => {
            if (window.pageYOffset > 300) {
                scrollTopBtn.classList.add('show');
            } else {
                scrollTopBtn.classList.remove('show');
            }
        });
        
        function scrollToTop() {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        }
        
        // Accept and close
        function acceptAndClose() {
            // If opened as popup from parent window
            if (window.opener && !window.opener.closed) {
                // Send message to parent window
                window.opener.postMessage({ type: 'TERMS_ACCEPTED' }, '*');
                window.close();
            } else {
                // If opened directly, redirect to registration
                alert('Terms accepted! Redirecting to registration...');
                window.location.href = 'index.html';
            }
        }
        
        // Print terms
        function printTerms() {
            window.print();
        }
        
        // Smooth scroll for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
    </script>
</body>
</html>
