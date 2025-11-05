<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Terms of Service - EVGrid</title>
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
            background-image: url('evgrid-demo.pbminfotech.com/html-demo/images/city.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            min-height: 100vh;
            padding: 2rem;
            color: #1f2937;
        }

        .terms-container {
            max-width: 900px;
            margin: 0 auto;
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
            padding: 3rem 2.5rem 1.5rem;
            text-align: center;
            color: #065f46;
            position: relative;
            overflow: hidden;
            border-bottom: 2px solid #e5e7eb;
        }

        .terms-header::before {
            /* Ẩn hiệu ứng sáng mờ vì nền đã đổi */
            display: none;
        }

        .terms-header h1 {
            /* THAY ĐỔI 5: Đồng bộ font-size/weight với h2 của index.html */
            font-size: 2.3rem;
            font-weight: 700;
            color: #065f46;
            margin: 0 0 0.5rem 0;
            position: relative;
            z-index: 1;
        }

        .terms-header .icon {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            color: #10b981;
        }

        .terms-header p {
            font-size: 1.125rem;
            opacity: 1;
            color: #4b5563;
            position: relative;
            z-index: 1;
        }

        .terms-meta {
            background: #f8f9fa;
            padding: 1.5rem 2.5rem;
            border-bottom: 2px solid #e5e7eb;
            display: flex;
            gap: 2rem;
            flex-wrap: wrap;
            justify-content: center;
            font-size: 0.9rem;
            color: #6b7280;
        }

        .terms-meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .terms-meta-item strong {
            color: #111827;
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
            background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
            padding: 2rem;
            border-radius: 16px;
            border-left: 4px solid #f59e0b;
            margin-bottom: 2.5rem;
        }

        .terms-intro h2 {
            color: #92400e;
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }

        .terms-intro p {
            color: #78350f;
            font-size: 1.05rem;
            margin: 0.5rem 0;
        }

        .terms-section h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #10b981;
            margin: 0 0 1rem 0;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #e5e7eb;
        }

        .terms-section h4 {
            font-size: 1.15rem;
            font-weight: 600;
            color: #111827;
            margin: 1.5rem 0 0.75rem 0;
        }

        .terms-section p {
            color: #4b5563;
            margin-bottom: 1rem;
            font-size: 1rem;
        }

        .terms-section ul {
            list-style: none;
            padding: 0;
            margin: 1rem 0;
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

        .terms-table {
            width: 100%;
            border-collapse: collapse;
            margin: 1.5rem 0;
            font-size: 0.95rem;
        }

        .terms-table th,
        .terms-table td {
            padding: 12px;
            text-align: left;
            border: 1px solid #e5e7eb;
        }

        .terms-table th {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            font-weight: 600;
        }

        .terms-table tbody tr:nth-child(even) {
            background: #f9fafb;
        }

        .highlight-box {
            background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
            border-left: 4px solid #3b82f6;
            padding: 1.5rem;
            border-radius: 12px;
            margin: 1.5rem 0;
        }

        .highlight-box strong {
            color: #1e40af;
            display: block;
            margin-bottom: 0.5rem;
        }

        .highlight-box p {
            color: #1e3a8a;
            margin: 0.25rem 0;
        }

        .warning-box {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            border-left: 4px solid #dc2626;
            padding: 1.5rem;
            border-radius: 12px;
            margin: 1.5rem 0;
        }

        .warning-box strong {
            color: #991b1b;
            display: block;
            margin-bottom: 0.5rem;
        }

        .warning-box p {
            color: #7f1d1d;
            margin: 0.25rem 0;
        }

        .terms-footer {
            background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
            border-left: 4px solid #10b981;
            padding: 2rem;
            border-radius: 16px;
            margin-top: 3rem;
        }

        .terms-footer strong {
            color: #065f46;
            display: block;
            margin-bottom: 1rem;
            font-size: 1.25rem;
        }

        .terms-footer p {
            color: #047857;
            margin: 0.5rem 0;
            font-size: 1rem;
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
                padding: 2rem 1.5rem 1rem;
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

            .terms-section h3 {
                font-size: 1.25rem;
            }

            .btn-container {
                padding: 0 1.5rem 2rem;
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }

            .terms-meta {
                flex-direction: column;
                gap: 0.5rem;
                align-items: flex-start;
            }
        }

        /* THAY ĐỔI 7: Đồng bộ nút Scroll-top với nút "Back" của index.html */
        .scroll-top {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            color: #065f46;
            border: 2px solid #10b981;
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
            <h1>EVGrid – Terms of Service</h1>
            <p>Electric Vehicle Charging Management Platform</p>
        </div>

        <!-- Metadata -->
        <div class="terms-meta">
            <div class="terms-meta-item">
                <span><strong>Effective Date:</strong> January 1, 2025</span>
            </div>
            <div class="terms-meta-item">
                <span><strong>Applies to:</strong> All users located in Vietnam</span>
            </div>
            <div class="terms-meta-item">
                <span><strong>Last Updated:</strong> January 1, 2025</span>
            </div>
        </div>

        <!-- Body Content -->
        <div class="terms-body">
            <!-- Introduction -->
            <div class="terms-intro">
                <h2>Introduction</h2>
                <p>Welcome to <strong>EVGrid</strong>, an electric vehicle (EV) charging management platform operated in Vietnam.</p>
                <p>By registering for, accessing, or using EVGrid's website, mobile, or related services, you agree to comply with these Terms of Service ("Terms").</p>
                <p><strong>If you do not agree with any part of these Terms, please discontinue the use of EVGrid immediately.</strong></p>
            </div>

            <!-- Section 2: Definitions -->
            <div class="terms-section">
                <h3>2. Definitions</h3>
                <ul>
                    <li><strong>"User"</strong> or <strong>"EV Driver"</strong> refers to any individual who creates an EVGrid account and uses EV charging services.</li>
                    <li><strong>"Staff"</strong> refers to individuals authorized by EVGrid or assigned to a specific charging station to perform management and support operations.</li>
                    <li><strong>"Admin"</strong> refers to EVGrid system administrators responsible for oversight and management of users, staff, and stations.</li>
                    <li><strong>"Wallet"</strong> refers to the user's in-app digital wallet for all transactions on EVGrid.</li>
                    <li><strong>"Subscription"</strong> refers to a package plan purchased or granted to a user that provides special privileges, such as free kWh or charging discounts.</li>
                </ul>
            </div>

            <!-- Section 3: Account Registration and Verification -->
            <div class="terms-section">
                <h3>3. Account Registration and Verification</h3>
                
                <h4>3.1. Registration Requirements</h4>
                <p>All users, including those registering via Google, must provide:</p>
                <ul>
                    <li>Full name, phone number, email address, password, and</li>
                    <li>Upload front and back photos of their Vietnamese Citizen ID (CCCD).</li>
                </ul>

                <h4>3.2. Verification Process</h4>
                <p>After registration, the account will remain in <strong>Pending</strong> status until verified by an Admin.</p>

                <h4>3.3. Account Status</h4>
                <p>Accounts may be set to one of the following statuses:</p>
                <ul>
                    <li><strong>Pending</strong> – awaiting verification.</li>
                    <li><strong>Active</strong> – verified and approved by Admin.</li>
                    <li><strong>Rejected</strong> – verification rejected (reason provided via email; user may re-upload CCCD).</li>
                    <li><strong>Banned</strong> – permanently disabled due to violation of Terms or fraudulent activity.</li>
                </ul>

                <h4>3.4. Email Notifications</h4>
                <p>Whenever the Admin updates an account status, the system automatically sends an email to the user detailing the change and, if applicable, the reason.</p>

                <h4>3.5. Restrictions</h4>
                <div class="warning-box">
                    <strong>⚠️ Important:</strong>
                    <p>Pending or Rejected accounts cannot:</p>
                    <p>• Top up wallet</p>
                    <p>• Book charging ports</p>
                    <p>• Start charging sessions</p>
                    <p>However, they may still edit profile information and manage vehicle records.</p>
                </div>
            </div>

            <!-- Section 4: Wallet and Payment Policy -->
            <div class="terms-section">
                <h3>4. Wallet and Payment Policy</h3>

                <h4>4.1. Digital Wallet System</h4>
                <p>EVGrid operates exclusively with a digital wallet system.</p>

                <h4>4.2. Cash Payments</h4>
                <p>Physical cash payments are not supported directly; users must top up their wallet balance.</p>

                <h4>4.3. Wallet Top-ups</h4>
                <ul>
                    <li>Funds are credited instantly once payment is confirmed.</li>
                    <li>Top-ups processed by Staff (via user-provided CCCD) are also instant.</li>
                </ul>

                <h4>4.4. Non-Refundable Policy</h4>
                <div class="warning-box">
                    <strong>⚠️ Non-Refundable:</strong>
                    <p>All wallet top-ups are final and non-refundable. Funds cannot be withdrawn, reversed, or transferred under any circumstance.</p>
                </div>

                <h4>4.5. Low-Balance Notification</h4>
                <p>If the wallet balance falls below <strong>VND 10,000</strong>, the system sends a reminder email once every seven (7) days until the balance is replenished.</p>

                <h4>4.6. Charging Cutoff</h4>
                <p>If the wallet balance reaches zero during a charging session, the system automatically stops the session and deducts the remaining balance.</p>
            </div>

            <!-- Section 5: Vehicle Management -->
            <div class="terms-section">
                <h3>5. Vehicle Management</h3>
                <p>Users must register at least one vehicle before starting any charging session.</p>
                <p>If no default vehicle is set, the system will prompt the user to select one when scanning the QR code.</p>
            </div>

            <!-- Section 6: Booking Policy -->
            <div class="terms-section">
                <h3>6. Booking Policy</h3>

                <h4>6.1. Booking Rules</h4>
                <ul>
                    <li>Users may book charging ports in advance.</li>
                    <li>Each booking lasts <strong>30 minutes</strong> from the booking time.</li>
                    <li>Unattended bookings are automatically canceled after 30 minutes.</li>
                    <li>Cancelled or expired bookings still count toward the daily booking limit.</li>
                </ul>

                <h4>6.2. Booking Fees</h4>
                <p>Each booking costs <strong>VND 15,000</strong>, which is non-refundable.</p>

                <h4>6.3. Daily Booking Limits by Subscription Type</h4>
                <table class="terms-table">
                    <thead>
                        <tr>
                            <th>Subscription Plan</th>
                            <th>Max Bookings per Day</th>
                            <th>Booking Fee</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Free Plan</td>
                            <td>2</td>
                            <td>15,000 VND</td>
                        </tr>
                        <tr>
                            <td>Standard Plan</td>
                            <td>3</td>
                            <td>15,000 VND</td>
                        </tr>
                        <tr>
                            <td>Premium Plan</td>
                            <td>5</td>
                            <td>Free</td>
                        </tr>
                    </tbody>
                </table>

                <h4>6.4. Payment Deduction</h4>
                <p>Booking credits and payments are automatically deducted from the user's wallet.</p>
            </div>

            <!-- Section 7: Subscription Policy -->
            <div class="terms-section">
                <h3>7. Subscription Policy</h3>

                <h4>7.1. Free Plan for New Users</h4>
                <p>Each newly verified user automatically receives a <strong>Free Plan</strong> with <strong>10 kWh</strong> of complimentary energy.</p>

                <h4>7.2. Automatic Benefits</h4>
                <p>Subscription benefits (free kWh, discounts, and limits) apply automatically during charging sessions.</p>

                <h4>7.3. Billing After Free kWh</h4>
                <div class="highlight-box">
                    <strong>💡 Example:</strong>
                    <p>Once the free kWh is used up, charging is billed according to the discounted rate of the subscribed plan.</p>
                    <p>A Pro Plan offers 15% off — if the base rate is 3,300 VND/kWh, the discounted rate will be 2,805 VND/kWh.</p>
                </div>
            </div>

            <!-- Section 8: Charging Sessions -->
            <div class="terms-section">
                <h3>8. Charging Sessions</h3>

                <h4>8.1. Session Requirements</h4>
                <p>Charging sessions can only start if:</p>
                <ul>
                    <li>The account is <strong>Active</strong>,</li>
                    <li>The wallet has a positive balance, and</li>
                    <li>At least one vehicle is registered and selected.</li>
                </ul>

                <h4>8.2. kWh Tracking</h4>
                <p>Each session's total kWh usage is tracked and charged based on the connected port type (AC/DC).</p>

                <h4>8.3. Insufficient Balance</h4>
                <p>If the wallet balance becomes insufficient mid-session, the system stops charging immediately.</p>
            </div>

            <!-- Section 9: Staff Responsibilities -->
            <div class="terms-section">
                <h3>9. Staff Responsibilities</h3>

                <h4>9.1. Assignment</h4>
                <p>Staff are assigned to specific charging stations and may only access data related to those stations.</p>

                <h4>9.2. Staff Capabilities</h4>
                <p>Staff can:</p>
                <ul>
                    <li>View and update port statuses (Available, Unavailable, Maintenance)</li>
                    <li>Report incidents (hardware or port issues)</li>
                    <li>Assist users by topping up their wallet after receiving cash payments</li>
                    <li>View booking and incident histories</li>
                </ul>

                <h4>9.3. Restrictions</h4>
                <p>Staff cannot modify user data or perform administrative actions outside their assigned station.</p>
            </div>

            <!-- Section 10: Admin Responsibilities -->
            <div class="terms-section">
                <h3>10. Admin Responsibilities</h3>
                <p>Admins have full access and control over the EVGrid system, including:</p>
                <ul>
                    <li>Managing and verifying user accounts (approve, reject, ban)</li>
                    <li>Adding, viewing, or removing staff and assigning them to stations</li>
                    <li>Managing all charging stations and ports</li>
                    <li>Viewing, resolving, or deleting incident reports</li>
                    <li>Managing subscription packages (add or delete only)</li>
                    <li>Monitoring system activity and user compliance</li>
                </ul>
            </div>

            <!-- Section 11: Communication and Notifications -->
            <div class="terms-section">
                <h3>11. Communication and Notifications</h3>
                <p>All important account, wallet, and booking updates are communicated via system-generated emails.</p>
                <p>By using EVGrid, you consent to receive these communications.</p>
            </div>

            <!-- Section 12: Limitation of Liability -->
            <div class="terms-section">
                <h3>12. Limitation of Liability</h3>
                <p>EVGrid shall not be held liable for:</p>
                <ul>
                    <li>Loss of funds caused by user error or negligence</li>
                    <li>Interruptions due to insufficient wallet balance</li>
                    <li>Technical failures or maintenance downtime</li>
                    <li>Misuse or violation of these Terms by any actor</li>
                </ul>
                <p>Users are responsible for maintaining accurate personal information and ensuring adequate wallet balance before use.</p>
            </div>

            <!-- Section 13: Governing Law -->
            <div class="terms-section">
                <h3>13. Governing Law</h3>
                <p>These Terms are governed by and construed in accordance with the laws of the <strong>Socialist Republic of Vietnam</strong>.</p>
                <p>All disputes arising under these Terms shall be resolved under Vietnamese jurisdiction.</p>
            </div>

            <!-- Section 14: Contact -->
            <div class="terms-section">
                <h3>14. Contact</h3>
                <p>For questions, assistance, or complaints regarding these Terms, please contact:</p>
                <div class="highlight-box">
                    <strong>EVGrid Support Team</strong>
                    <p>Email: support@evgrid.vn</p>
                    <p>Phone: +84 XXX XXX XXX</p>
                    <p>Address: [Insert Office Address, Vietnam]</p>
                </div>
            </div>

            <!-- Footer -->
            <div class="terms-footer">
                <strong>📋 Agreement</strong>
                <p>By creating an account or using EVGrid services, you confirm that you have read, understood, and agreed to these Terms of Service.</p>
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
                Close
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
                window.opener.postMessage({ type: 'TERMS_ACCEPTED' }, '*');
                window.close();
            } else {
                // THAY ĐỔI: If opened directly, redirect back with a URL parameter
                window.location.href = 'index.html?terms_accepted=true';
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
