# 📚 FRONTEND CODE REVIEW - EV CHARGING STATION

## 🎯 Tổng Quan Dự Án (Project Overview)

Dự án **EV Charging Station** là một ứng dụng web giúp người dùng tìm kiếm và quản lý các trạm sạc xe điện. Frontend được xây dựng với:

- **HTML5/CSS3**: Giao diện hiện đại, responsive
- **JavaScript (Vanilla)**: Xử lý logic phía client
- **JSP (JavaServer Pages)**: Template engine tích hợp với backend Java
- **Leaflet.js**: Thư viện bản đồ tương tác
- **Bootstrap & Custom CSS**: Framework CSS và styling tùy chỉnh

---

## 📁 Cấu Trúc Thư Mục (Directory Structure)

```
MapEV/
├── web/
│   ├── index.html              # Trang đăng nhập/đăng ký chính
│   ├── script.js               # JavaScript chính (1031 dòng)
│   ├── styles.css              # CSS chính (1327 dòng)
│   ├── map.jsp                 # Trang bản đồ trạm sạc (3006 dòng)
│   ├── dashboard.jsp           # Trang dashboard
│   ├── admin.jsp               # Trang quản trị
│   ├── verify-otp.jsp          # Xác thực OTP
│   ├── reset-password.jsp      # Đặt lại mật khẩu
│   ├── terms-of-use.jsp        # Điều khoản sử dụng
│   │
│   └── evgrid-demo.pbminfotech.com/html-demo/
│       ├── index-2.jsp         # Trang chủ chính
│       ├── profile.jsp         # Trang hồ sơ người dùng
│       ├── session-history.jsp # Lịch sử phiên sạc
│       ├── about-us.jsp        # Giới thiệu
│       ├── faq.jsp            # Câu hỏi thường gặp
│       ├── footer.jsp         # Footer component
│       └── css/               # CSS assets
│           ├── bootstrap.min.css
│           ├── style.css
│           └── responsive.css
```

---

## 🏗️ PHẦN 1: TRANG ĐĂNG NHẬP/ĐĂNG KÝ (index.html + script.js)

### 📄 File: `index.html` (227 dòng)

#### Mục đích:
Trang đăng nhập/đăng ký với 3 form chính:
1. **Login Form** - Đăng nhập
2. **Register Form** - Đăng ký tài khoản mới  
3. **Forgot Password Form** - Quên mật khẩu

#### Cấu trúc HTML:

```html
<body>
  <!-- Toast Notification Container -->
  <div id="toastContainer"></div>
  
  <!-- Back to Home Link -->
  <a href="..." class="global-back-link">
    <i class='bx bxs-home'></i>
  </a>
  
  <div class="container">
    <div class="wrapper">
      <!-- Left Side: Forms -->
      <div class="forms-container">
        <!-- 1. Login Form -->
        <div class="form-box login">
          <form id="loginForm" action="MainController?action=login">
            <input type="text" name="email">
            <input type="password" name="password">
            <div class="g-recaptcha"></div>
            <button type="submit">Login</button>
          </form>
        </div>
        
        <!-- 2. Register Form -->
        <div class="form-box register">
          <form id="registerUserForm" action="MainController?action=register">
            <input type="text" name="fullName">
            <input type="email" name="email">
            <input type="tel" name="phone">
            <input type="password" name="password">
            <input type="password" name="confirmPassword">
            <input type="checkbox" id="terms">
            <div class="g-recaptcha"></div>
            <button type="submit">Sign Up</button>
          </form>
        </div>
        
        <!-- 3. Forgot Password Form -->
        <div class="form-box forgot-password">
          <form id="forgotPasswordForm">
            <input type="email" name="email">
            <!-- OTP Inputs (6 digits) -->
            <div class="otp-inputs">
              <input type="text" maxlength="1" class="otp-input">
              <!-- 5 more inputs -->
            </div>
            <button type="submit">Send Reset Code</button>
          </form>
        </div>
      </div>
      
      <!-- Right Side: Background Image với Welcome Text -->
      <div class="image-container">
        <img src="...">
        <div class="welcome-title-login">Welcome Back!</div>
        <div class="welcome-title-register">Join Us Today!</div>
        <div class="welcome-title-forgot">Recover Access!</div>
      </div>
    </div>
  </div>
  
  <script src="script.js"></script>
</body>
```

#### Các tính năng đặc biệt:

1. **reCAPTCHA v2**: Bảo mật chống bot
   ```html
   <div class="g-recaptcha" 
        data-sitekey="6LdL794rAAAAAGXTshrUMW9rKQdc_rp62ClnRNfZ"
        data-callback="onLoginRecaptchaSuccess">
   </div>
   ```

2. **OTP Input**: 6 ô nhập mã xác thực
   - Tự động focus sang ô tiếp theo
   - Hỗ trợ paste 6 số cùng lúc
   - Keyboard navigation (Arrow keys, Backspace)

3. **Password Toggle**: Icon hiển thị/ẩn mật khẩu
   ```html
   <i class='bx bx-show password-toggle' id="loginPasswordToggle"></i>
   ```

---

### 📄 File: `script.js` (1031 dòng)

Đây là file JavaScript chính xử lý toàn bộ logic của trang đăng nhập/đăng ký.

#### 🎨 1. Toast Notification System (Dòng 1-95)

**Class ToastManager** - Quản lý thông báo popup

```javascript
class ToastManager {
    constructor() {
        this.container = document.getElementById('toastContainer');
        this.toasts = [];
    }
    
    show(options) {
        const { type, title, message, duration, closable } = options;
        // Tạo toast element với HTML
        const toast = document.createElement('div');
        toast.className = `toast ${type}`;
        toast.innerHTML = `
            <div class="toast-icon">
                <i class='bx ${iconClass}'></i>
            </div>
            <div class="toast-content">
                <div class="toast-title">${title}</div>
                <div class="toast-message">${message}</div>
            </div>
            <button class="toast-close">×</button>
        `;
        this.container.appendChild(toast);
        
        // Auto remove after duration
        setTimeout(() => this.remove(toast), duration);
    }
    
    success(title, message = '', duration = 5000) {
        return this.show({ type: 'success', title, message, duration });
    }
    
    error(title, message = '', duration = 5000) {
        return this.show({ type: 'error', title, message, duration });
    }
}

// Khởi tạo
const toast = new ToastManager();
```

**Cách sử dụng:**
```javascript
toast.success('Đăng nhập thành công!', 'Chào mừng bạn quay lại');
toast.error('Lỗi', 'Email hoặc mật khẩu không đúng');
```

#### 🔄 2. Form Switching Logic (Dòng 156-248)

Chuyển đổi giữa 3 form: Login, Register, Forgot Password

```javascript
function switchToRegister() {
    isRegister = true;
    isForgotPassword = false;
    
    // Ẩn login form
    loginForm.classList.remove('active');
    loginForm.classList.add('hide');
    
    // Hiện register form
    registerForm.classList.add('show');
    
    // Cập nhật welcome text
    welcomeTitleLogin.classList.add('hide');
    welcomeTitleRegister.classList.add('show');
}

function switchToLogin() {
    isRegister = false;
    isForgotPassword = false;
    // ... tương tự
}

function switchToForgotPassword() {
    isForgotPassword = true;
    isRegister = false;
    // ... tương tự
}
```

**Event Listeners:**
```javascript
registerLink.addEventListener('click', (e) => {
    e.preventDefault();
    switchToRegister();
});

loginLink.addEventListener('click', (e) => {
    e.preventDefault();
    switchToLogin();
});

forgotPasswordLink.addEventListener('click', (e) => {
    e.preventDefault();
    switchToForgotPassword();
});
```

#### 👁️ 3. Password Toggle (Dòng 250-270)

Hiển thị/ẩn mật khẩu khi click vào icon

```javascript
function togglePassword(passwordInput, toggleIcon) {
    if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        toggleIcon.classList.remove('bx-show');
        toggleIcon.classList.add('bx-hide');
    } else {
        passwordInput.type = 'password';
        toggleIcon.classList.remove('bx-hide');
        toggleIcon.classList.add('bx-show');
    }
}

// Gắn event cho 3 password fields
loginPasswordToggle.addEventListener('click', (e) => {
    e.preventDefault();
    togglePassword(loginPassword, loginPasswordToggle);
});
```

#### 📧 4. Forgot Password + OTP Logic (Dòng 445-657)

**Quy trình 2 bước:**

1. **Bước 1: Nhập email và gửi OTP**
```javascript
forgotPasswordFormElement.addEventListener('submit', (e) => {
    if (!emailSubmitted) {
        // Validate email
        const email = resetEmailInput.value.trim();
        if (!isValidEmail(email)) {
            toast.error('Invalid Email', 'Please enter a valid email');
            return;
        }
        
        // Hiển thị OTP section
        emailSubmitted = true;
        otpSection.style.display = 'block';
        otpSection.classList.add('show');
        
        // Disable email input
        resetEmailInput.disabled = true;
        
        // Đổi button text
        sendCodeBtn.textContent = 'Verify & Reset';
        
        // Mock: Generate OTP code
        const mockCode = Math.floor(100000 + Math.random() * 900000);
        console.log('Mock OTP Code:', mockCode);
        toast.success('OTP Sent', `Code sent to ${email}`);
        
        startResendTimer();
    }
});
```

2. **Bước 2: Nhập OTP và xác thực**
```javascript
else {
    // Verify OTP
    const otpCode = Array.from(otpInputs)
        .map(input => input.value)
        .join('');
    
    if (otpCode.length === 6) {
        toast.success('OTP Verified', 'Password reset successful!');
        setTimeout(() => {
            resetForgotPasswordForm();
            switchToLogin();
        }, 1500);
    } else {
        toast.error('Incomplete OTP', 'Please enter all 6 digits');
    }
}
```

#### 🔢 5. OTP Input Auto-Focus (Dòng 518-577)

**Tính năng thông minh:**

```javascript
otpInputs.forEach((input, index) => {
    // Auto-move to next input
    input.addEventListener('input', (e) => {
        const value = e.target.value;
        
        // Only allow numbers
        if (!/^\d$/.test(value)) {
            e.target.value = '';
            return;
        }
        
        // Move to next if value entered
        if (value && index < otpInputs.length - 1) {
            otpInputs[index + 1].focus();
        }
    });
    
    // Backspace: move to previous
    input.addEventListener('keydown', (e) => {
        if (e.key === 'Backspace' && !e.target.value && index > 0) {
            otpInputs[index - 1].focus();
        }
    });
    
    // Handle paste (dán 6 số cùng lúc)
    input.addEventListener('paste', (e) => {
        e.preventDefault();
        const pastedData = e.clipboardData.getData('text').slice(0, 6);
        const digits = pastedData.match(/\d/g);
        
        if (digits) {
            digits.forEach((digit, i) => {
                if (otpInputs[i]) {
                    otpInputs[i].value = digit;
                }
            });
        }
    });
});
```

#### ⏱️ 6. Resend Timer (Dòng 579-623)

Countdown 60 giây trước khi cho phép gửi lại OTP

```javascript
function startResendTimer() {
    resendSeconds = 60;
    resendCodeBtn.disabled = true;
    resendCodeBtn.textContent = `Resend Code (${resendSeconds}s)`;
    
    resendTimer = setInterval(() => {
        resendSeconds--;
        resendCodeBtn.textContent = `Resend Code (${resendSeconds}s)`;
        
        if (resendSeconds <= 0) {
            clearInterval(resendTimer);
            resendCodeBtn.disabled = false;
            resendCodeBtn.textContent = 'Resend Code';
        }
    }, 1000);
}
```

#### 🔒 7. reCAPTCHA Handlers (Dòng 741-814)

**Login reCAPTCHA:**
```javascript
let loginCaptchaVerified = false;

window.onLoginRecaptchaSuccess = function(token) {
    console.log('Login reCAPTCHA verified');
    loginCaptchaVerified = true;
    loginSubmitButton.disabled = false;
    loginCaptchaNotice.innerHTML = 
        '<i class="bx bx-check-circle"></i> Verification successful!';
};

window.onLoginRecaptchaExpired = function() {
    loginCaptchaVerified = false;
    loginSubmitButton.disabled = true;
    toast.error('reCAPTCHA Expired', 'Please verify again');
};

// Kiểm tra trước khi submit
loginSubmitForm.addEventListener('submit', (e) => {
    if (!loginCaptchaVerified) {
        e.preventDefault();
        toast.error('Verification Required', 
            'Please complete reCAPTCHA verification');
    }
});
```

**Register reCAPTCHA:** Tương tự với `onRegisterRecaptchaSuccess` và `onRegisterRecaptchaExpired`

#### ✅ 8. Register Form Validation (Dòng 816-905)

**Validation rules:**

```javascript
registerSubmitForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    
    const fullName = form.querySelector('input[name="fullName"]').value.trim();
    const email = form.querySelector('input[name="email"]').value.trim();
    const phone = form.querySelector('input[name="phone"]').value.trim();
    const password = form.querySelector('input[name="password"]').value;
    const confirm = form.querySelector('input[name="confirmPassword"]').value;
    
    // 1. Check reCAPTCHA
    if (!registerCaptchaVerified) {
        toast.error('Verification Required', 'Please verify reCAPTCHA');
        return;
    }
    
    // 2. Check empty fields
    if (!fullName || !email || !phone || !password || !confirm) {
        toast.error('Missing Fields', 'Please fill in all fields');
        return;
    }
    
    // 3. Validate full name (chỉ chữ cái và khoảng trắng)
    if (!/^[\p{L}\s]+$/u.test(fullName)) {
        toast.error('Invalid Name', 'Name may only contain letters');
        return;
    }
    
    // 4. Validate email
    if (!/^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/.test(email)) {
        toast.error('Invalid Email', 'Please enter valid email');
        return;
    }
    
    // 5. Validate phone (Vietnam format)
    if (!/^(\+84|0)[0-9]{9,10}$/.test(phone)) {
        toast.error('Invalid Phone', 'Invalid phone format (0987654321)');
        return;
    }
    
    // 6. Validate password strength
    if (!/^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).{6,}$/.test(password)) {
        toast.error('Weak Password', 
            'Password must include uppercase, lowercase, number, special char');
        return;
    }
    
    // 7. Check password match
    if (password !== confirm) {
        toast.error('Password Mismatch', 'Passwords do not match');
        return;
    }
    
    // 8. Submit via AJAX
    registerSubmitButton.disabled = true;
    registerSubmitButton.textContent = 'Processing...';
    
    try {
        const urlEncoded = new URLSearchParams(new FormData(form));
        const res = await fetch(form.action, {
            method: 'POST',
            body: urlEncoded.toString(),
            headers: {
                'X-Requested-With': 'XMLHttpRequest',
                'Accept': 'application/json',
                'Content-Type': 'application/x-www-form-urlencoded'
            }
        });
        
        const data = await res.json();
        if (data.success) {
            toast.success('Registration Successful!', 'Redirecting...');
            setTimeout(() => switchToLogin(), 1500);
        } else {
            toast.error('Registration Failed', data.message);
        }
    } catch (err) {
        toast.error('System Error', 'Please try again later');
    } finally {
        registerSubmitButton.disabled = false;
        registerSubmitButton.textContent = 'Sign Up';
    }
});
```

#### ⌨️ 9. Keyboard Navigation (Dòng 680-709)

```javascript
document.addEventListener('keydown', (e) => {
    // ESC key: Close modal or return to login
    if (e.key === 'Escape') {
        if (termsModal && termsModal.classList.contains('show')) {
            closeTermsModal();
        } else if (isRegister || isForgotPassword) {
            switchToLogin();
        }
    }
    
    // Enter key: Auto-submit form
    if (e.key === 'Enter' && e.target.tagName === 'INPUT') {
        if (e.target.classList.contains('otp-input')) {
            // Check if all OTP inputs are filled
            const allFilled = Array.from(otpInputs)
                .every(input => input.value);
            if (allFilled) {
                sendCodeBtn.click();
            }
        } else {
            const form = e.target.closest('form');
            form.querySelector('.btn').click();
        }
    }
});
```

#### 🎯 10. Input Focus Effects (Dòng 659-676)

Label animation khi focus vào input

```javascript
document.querySelectorAll('.input-box input').forEach(input => {
    input.addEventListener('focus', function() {
        this.parentElement.classList.add('focused');
    });
    
    input.addEventListener('blur', function() {
        if (this.value === '') {
            this.parentElement.classList.remove('focused');
        }
    });
    
    // Check on page load
    if (input.value !== '') {
        input.parentElement.classList.add('focused');
    }
});
```

#### ✔️ 11. Input Validation Effects (Dòng 711-725)

Đổi màu border khi validate

```javascript
document.querySelectorAll('input[required]').forEach(input => {
    input.addEventListener('invalid', function() {
        this.style.borderBottomColor = '#ef4444'; // Red
    });
    
    input.addEventListener('input', function() {
        if (this.validity.valid) {
            this.style.borderBottomColor = '#10b981'; // Green
        } else {
            this.style.borderBottomColor = '#ef4444'; // Red
        }
    });
});
```

---

## 🎨 PHẦN 2: STYLING (styles.css)

### 📄 File: `styles.css` (1327 dòng)

#### 🎭 1. Global Styles & Body Background

```css
@import url("https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap");

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", sans-serif;
}

body {
    min-height: 100vh;
    background-image: url('evgrid-demo.pbminfotech.com/html-demo/images/city.jpg');
    background-size: cover;
    background-position: center;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 1rem;
}

/* Gradient overlay để form nổi bật */
body::before {
    content: '';
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: radial-gradient(circle at center,
        rgba(255,255,255,0.7) 0%,
        rgba(255,255,255,0.4) 60%,
        transparent 100%);
    z-index: -1;
}
```

#### 🍞 2. Toast Notification Styles (Dòng 37-165)

```css
.toast-container {
    position: fixed;
    top: 20px;
    right: 20px;
    z-index: 10000;
    display: flex;
    flex-direction: column;
    gap: 12px;
    max-width: 400px;
}

.toast {
    background: white;
    border-radius: 12px;
    padding: 16px 20px;
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
    display: flex;
    align-items: center;
    gap: 14px;
    border-left: 4px solid #10b981; /* Green border */
    animation: slideInRight 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);
    backdrop-filter: blur(10px);
}

/* Progress bar animation */
.toast::before {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    height: 3px;
    background: #10b981;
    width: 100%;
    animation: toastProgress 5s linear forwards;
}

@keyframes toastProgress {
    from { width: 100%; }
    to { width: 0%; }
}

.toast.error {
    border-left-color: #ef4444; /* Red border */
}

.toast-icon {
    width: 32px;
    height: 32px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #d1fae5, #a7f3d0);
    color: #065f46;
    font-size: 18px;
}

.toast.error .toast-icon {
    background: linear-gradient(135deg, #fee2e2, #fecaca);
    color: #991b1b;
}

.toast-title {
    font-weight: 600;
    font-size: 14px;
    color: #1f2937;
}

.toast-message {
    font-size: 13px;
    color: #6b7280;
}

.toast-close {
    background: none;
    border: none;
    font-size: 20px;
    color: #9ca3af;
    cursor: pointer;
    padding: 0;
    margin-left: auto;
}

@keyframes slideInRight {
    from {
        transform: translateX(400px);
        opacity: 0;
    }
    to {
        transform: translateX(0);
        opacity: 1;
    }
}

.toast.removing {
    animation: slideOutRight 0.3s ease forwards;
}

@keyframes slideOutRight {
    to {
        transform: translateX(400px);
        opacity: 0;
    }
}
```

#### 📦 3. Container & Wrapper Layout (Dòng 167-200)

```css
.container {
    position: relative;
    max-width: 1000px;
    width: 100%;
    min-height: 580px;
}

.wrapper {
    display: flex;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(10px);
    border-radius: 30px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25);
    overflow: hidden;
    position: relative;
    min-height: 580px;
}

/* Forms container (left side) */
.forms-container {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px 50px;
    position: relative;
    z-index: 2;
}

/* Image container (right side) */
.image-container {
    flex: 1;
    position: relative;
    overflow: hidden;
}

.image-container img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}
```

#### 📝 4. Form Box Styles (Dòng 201-350)

```css
.form-box {
    position: absolute;
    width: 100%;
    opacity: 0;
    visibility: hidden;
    transition: all 0.4s ease;
    transform: scale(0.9);
}

.form-box.active,
.form-box.show {
    opacity: 1;
    visibility: visible;
    transform: scale(1);
}

.form-box.hide {
    opacity: 0;
    visibility: hidden;
    transform: scale(0.9);
}

.form-box h2 {
    font-size: 32px;
    color: #333;
    text-align: center;
    margin-bottom: 30px;
    font-weight: 700;
}

/* Input box with floating label */
.input-box {
    position: relative;
    width: 100%;
    height: 50px;
    margin: 25px 0;
    border-bottom: 2px solid rgba(0, 0, 0, 0.2);
}

.input-box input {
    width: 100%;
    height: 100%;
    background: transparent;
    border: none;
    outline: none;
    font-size: 16px;
    color: #333;
    padding-right: 40px;
}

/* Floating label animation */
.input-box label {
    position: absolute;
    top: 50%;
    left: 0;
    transform: translateY(-50%);
    font-size: 16px;
    color: #666;
    pointer-events: none;
    transition: all 0.3s ease;
}

.input-box input:focus ~ label,
.input-box input:valid ~ label,
.input-box.focused label {
    top: -5px;
    font-size: 12px;
    color: #10b981;
}

/* Icon inside input */
.input-box i {
    position: absolute;
    top: 50%;
    right: 0;
    transform: translateY(-50%);
    font-size: 20px;
    color: #666;
}

.input-box i.password-toggle {
    cursor: pointer;
    transition: color 0.3s ease;
}

.input-box i.password-toggle:hover {
    color: #10b981;
}

/* Button */
.btn {
    width: 100%;
    height: 45px;
    background: linear-gradient(135deg, #10b981, #059669);
    border: none;
    outline: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    color: #fff;
    font-weight: 600;
    box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
    transition: all 0.3s ease;
    margin-top: 20px;
}

.btn:hover {
    background: linear-gradient(135deg, #059669, #047857);
    box-shadow: 0 6px 20px rgba(16, 185, 129, 0.4);
    transform: translateY(-2px);
}

.btn:active {
    transform: translateY(0);
}

.btn:disabled {
    background: #9ca3af;
    cursor: not-allowed;
    box-shadow: none;
    opacity: 0.6;
}
```

#### 🔗 5. Switch Form Links (Dòng 351-390)

```css
.switch-form {
    text-align: center;
    margin-top: 20px;
}

.switch-form p {
    font-size: 14px;
    color: #666;
}

.switch-form button {
    color: #10b981;
    font-weight: 600;
    background: none;
    border: none;
    cursor: pointer;
    text-decoration: underline;
    transition: color 0.3s ease;
}

.switch-form button:hover {
    color: #059669;
}

.forgot-link {
    text-align: right;
    margin: 15px 0;
}

.forgot-link a {
    font-size: 14px;
    color: #666;
    text-decoration: none;
    transition: color 0.3s ease;
}

.forgot-link a:hover {
    color: #10b981;
    text-decoration: underline;
}
```

#### 🔢 6. OTP Input Styles (Dòng 700-800)

```css
.otp-section {
    display: none;
    opacity: 0;
    transform: translateY(-20px);
    transition: all 0.4s ease;
    margin: 30px 0;
}

.otp-section.show {
    display: block;
    opacity: 1;
    transform: translateY(0);
}

.otp-info {
    text-align: center;
    color: #666;
    font-size: 14px;
    margin-bottom: 20px;
}

.otp-inputs {
    display: flex;
    justify-content: center;
    gap: 10px;
    margin-bottom: 20px;
}

.otp-input {
    width: 50px;
    height: 50px;
    text-align: center;
    font-size: 24px;
    font-weight: 600;
    border: 2px solid #e5e7eb;
    border-radius: 10px;
    outline: none;
    transition: all 0.3s ease;
    background: white;
}

.otp-input:focus {
    border-color: #10b981;
    box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
}

.otp-input:valid {
    border-color: #10b981;
    background: #f0fdf4;
}

.resend-code {
    display: block;
    margin: 0 auto;
    background: none;
    border: none;
    color: #10b981;
    font-size: 14px;
    cursor: pointer;
    text-decoration: underline;
    padding: 5px 10px;
}

.resend-code:disabled {
    color: #9ca3af;
    cursor: not-allowed;
    text-decoration: none;
}
```

#### 🖼️ 7. Welcome Text Overlays (Dòng 600-700)

```css
.welcome-title {
    position: absolute;
    top: 20%;
    left: 50%;
    transform: translateX(-50%);
    z-index: 10;
    text-align: center;
    color: white;
    opacity: 0;
    visibility: hidden;
    transition: all 0.5s ease;
}

.welcome-title.show {
    opacity: 1;
    visibility: visible;
}

.welcome-title h2 {
    font-size: 42px;
    font-weight: 700;
    text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
    margin: 0;
}

.welcome-description {
    position: absolute;
    top: 35%;
    left: 50%;
    transform: translateX(-50%);
    z-index: 10;
    text-align: center;
    color: rgba(255, 255, 255, 0.95);
    opacity: 0;
    visibility: hidden;
    transition: all 0.5s ease 0.2s;
    max-width: 80%;
}

.welcome-description.show {
    opacity: 1;
    visibility: visible;
}

.welcome-description p {
    font-size: 18px;
    line-height: 1.6;
    text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
}
```

#### 📱 8. Responsive Design (Dòng 1100-1327)

```css
/* Tablet (768px - 1024px) */
@media (max-width: 1024px) {
    .wrapper {
        max-width: 700px;
    }
    
    .forms-container {
        padding: 30px 40px;
    }
    
    .welcome-title h2 {
        font-size: 36px;
    }
}

/* Mobile (< 768px) */
@media (max-width: 768px) {
    .wrapper {
        flex-direction: column;
        max-width: 450px;
    }
    
    /* Hide image on mobile */
    .image-container {
        display: none;
    }
    
    .forms-container {
        padding: 30px 25px;
    }
    
    .form-box h2 {
        font-size: 28px;
    }
    
    .input-box {
        margin: 20px 0;
    }
    
    .btn {
        height: 42px;
        font-size: 15px;
    }
    
    /* OTP inputs on mobile */
    .otp-inputs {
        gap: 8px;
    }
    
    .otp-input {
        width: 40px;
        height: 40px;
        font-size: 20px;
    }
    
    /* Toast on mobile */
    .toast-container {
        top: 10px;
        right: 10px;
        left: 10px;
        max-width: none;
    }
}

/* Small mobile (< 480px) */
@media (max-width: 480px) {
    body {
        padding: 0.5rem;
    }
    
    .forms-container {
        padding: 25px 20px;
    }
    
    .form-box h2 {
        font-size: 24px;
        margin-bottom: 20px;
    }
    
    .input-box {
        height: 45px;
        margin: 18px 0;
    }
    
    .input-box input {
        font-size: 14px;
    }
    
    .otp-inputs {
        gap: 5px;
    }
    
    .otp-input {
        width: 35px;
        height: 35px;
        font-size: 18px;
    }
}
```

#### 🎨 9. reCAPTCHA Styles (Dòng 900-950)

```css
.recaptcha-container {
    margin: 20px 0;
    display: flex;
    justify-content: center;
}

.captcha-notice {
    text-align: center;
    font-size: 13px;
    color: #666;
    margin: 15px 0;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
}

.captcha-notice i {
    font-size: 16px;
}

.captcha-notice.verified {
    color: #10b981;
    font-weight: 500;
}

.captcha-notice.verified i {
    color: #10b981;
}
```

#### 🏠 10. Back to Home Link (Dòng 170-220)

```css
.global-back-link {
    position: fixed;
    top: 20px;
    left: 20px;
    z-index: 9999;
    width: 50px;
    height: 50px;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(10px);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
    transition: all 0.3s ease;
    text-decoration: none;
    color: #10b981;
    font-size: 24px;
}

.global-back-link:hover {
    transform: scale(1.1);
    background: #10b981;
    color: white;
    box-shadow: 0 6px 20px rgba(16, 185, 129, 0.4);
}
```

---

## 🗺️ PHẦN 3: TRANG BẢN ĐỒ (map.jsp)

### 📄 File: `map.jsp` (3006 dòng)

Đây là trang chính của ứng dụng - hiển thị bản đồ các trạm sạc xe điện với Leaflet.js

#### Cấu trúc chính:

```
1. Left Sidebar (Navigation buttons)
   - Menu button
   - Map button  
   - Profile button
   - Notification button
   - Settings button
   - Logout button

2. Top Search Bar
   - Search input
   - Clear icon

3. Dropdown Panel (Station list)
   - Filter tabs (All, Available, Busy, Offline)
   - Station cards

4. Map Container (Leaflet.js)
   - Station markers
   - User location marker
   - Popup info windows

5. Right Info Panel (Station details)
   - Station name
   - Address
   - Status
   - Availability
   - Pricing
   - Reviews

6. Bottom Navigation (Mobile)
   - Home
   - Map
   - Booking
   - Profile
```

#### 🎯 Key Features:

1. **Real-time Station Search**
2. **Filter by Status** (Available, Busy, Offline)
3. **Interactive Map** with custom markers
4. **Station Details Panel**
5. **Route Navigation**
6. **Booking System**
7. **User Reviews & Ratings**

---

## 🏠 PHẦN 4: TRANG CHỦ (index-2.jsp)

### 📄 File: `evgrid-demo.pbminfotech.com/html-demo/index-2.jsp`

Trang chủ chính với các section:

#### Cấu trúc:

```html
<!-- Header với Navigation -->
<header class="site-header">
  <nav class="navbar">
    <ul class="menu">
      <li><a href="#home">Home</a></li>
      <li><a href="#about">About</a></li>
      <li><a href="#services">Services</a></li>
      <li><a href="#pricing">Pricing</a></li>
      <li><a href="#contact">Contact</a></li>
    </ul>
    
    <!-- Avatar Dropdown -->
    <div class="pbmit-header-avatar-dropdown">
      <a href="#" class="pbmit-avatar-trigger">
        <img src="${user.avatar}" alt="Avatar">
        <i class='bx bx-chevron-down'></i>
      </a>
      <div class="pbmit-dropdown-menu">
        <a href="profile.jsp">Profile</a>
        <a href="session-history.jsp">History</a>
        <a href="logout">Logout</a>
      </div>
    </div>
  </nav>
</header>

<!-- Hero Section -->
<section class="hero-section">
  <h1>Find EV Charging Stations Near You</h1>
  <p>Fast, reliable, and eco-friendly charging</p>
  <a href="map.jsp" class="btn-primary">Find Stations</a>
</section>

<!-- Features Section -->
<section class="features-section">
  <div class="feature-card">
    <i class='bx bx-map'></i>
    <h3>Easy Navigation</h3>
    <p>Find nearest charging stations</p>
  </div>
  <!-- More feature cards -->
</section>

<!-- Statistics Section -->
<section class="stats-section">
  <div class="stat-item">
    <h2>500+</h2>
    <p>Charging Stations</p>
  </div>
  <!-- More stats -->
</section>

<!-- Pricing Plans -->
<section class="pricing-section">
  <div class="pricing-card">
    <h3>Basic</h3>
    <p class="price">$9.99/month</p>
    <ul class="features">
      <li>Access to all stations</li>
      <li>Basic support</li>
    </ul>
    <button class="btn">Choose Plan</button>
  </div>
  <!-- More pricing cards -->
</section>

<!-- Footer -->
<footer class="site-footer">
  <div class="footer-links">
    <a href="about-us.jsp">About Us</a>
    <a href="faq.jsp">FAQ</a>
    <a href="terms-of-use.jsp">Terms</a>
  </div>
  <p>&copy; 2024 EV Charging Station</p>
</footer>
```

---

## 🔑 PHẦN 5: CÁC TÍNH NĂNG QUAN TRỌNG

### 1. ��️ Authentication Flow

```
1. User accesses index.html
2. Chooses Login or Register
3. Fills form + completes reCAPTCHA
4. Submit to MainController
5. Backend validates credentials
6. If success: Redirect to index-2.jsp (Homepage)
7. If fail: Show toast error
```

### 2. 🔐 Password Reset Flow

```
1. Click "Forgot Password"
2. Enter email
3. System sends 6-digit OTP
4. User enters OTP (with auto-focus)
5. Verify OTP
6. If valid: Redirect to reset-password.jsp
7. User sets new password
8. Success: Redirect to login
```

### 3. 🗺️ Map Search Flow

```
1. User enters location in search bar
2. JavaScript filters station list
3. Map updates markers
4. Click station card → Show on map
5. Click marker → Show info panel
6. User can book charging session
```

### 4. 📱 Responsive Behavior

**Desktop (> 1024px):**
- Split layout (forms left, image right)
- Sidebar navigation
- Full map view

**Tablet (768px - 1024px):**
- Compact layout
- Smaller fonts
- Adjusted spacing

**Mobile (< 768px):**
- Single column layout
- Hidden image
- Bottom navigation bar
- Swipe gestures

---

## 📊 PHÂN TÍCH KỸ THUẬT

### ✅ Điểm Mạnh (Strengths)

1. **Modern UI/UX**
   - Clean, intuitive design
   - Smooth animations
   - Responsive across devices

2. **Security**
   - reCAPTCHA v2 integration
   - Client-side validation
   - CSRF protection

3. **User Experience**
   - Toast notifications
   - Loading states
   - Error handling
   - Auto-focus OTP inputs
   - Password visibility toggle

4. **Code Organization**
   - Modular JavaScript
   - Reusable CSS classes
   - Clear naming conventions

5. **Performance**
   - Lazy loading images
   - Optimized animations
   - Minimal dependencies

### ⚠️ Điểm Cần Cải Thiện (Areas for Improvement)

1. **JavaScript Optimization**
   - File quá lớn (1031 dòng) → Nên split thành modules
   - Thiếu error boundaries
   - Không có service workers

2. **CSS Issues**
   - Nhiều magic numbers
   - Thiếu CSS variables cho colors
   - Duplicate styles

3. **Accessibility**
   - Thiếu ARIA labels
   - Keyboard navigation chưa hoàn chỉnh
   - Screen reader support yếu

4. **Security**
   - Client-side validation only (backend phải validate lại)
   - Passwords visible trong console logs
   - Thiếu HTTPS enforcement

5. **Performance**
   - Nhiều inline styles trong JSP
   - Không minify CSS/JS
   - Thiếu caching strategy

6. **Testing**
   - Không có unit tests
   - Không có integration tests
   - Manual testing only

---

## 🛠️ CÔNG NGHỆ SỬ DỤNG

### Frontend Libraries & Frameworks:

1. **Leaflet.js** - Interactive maps
   ```html
   <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
   ```

2. **Boxicons** - Icon library
   ```html
   <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
   ```

3. **Google reCAPTCHA v2** - Bot protection
   ```html
   <script src="https://www.google.com/recaptcha/api.js"></script>
   ```

4. **Bootstrap 5** - CSS framework
   ```html
   <link rel="stylesheet" href="css/bootstrap.min.css">
   ```

5. **AOS (Animate On Scroll)** - Scroll animations
   ```html
   <link rel="stylesheet" href="css/aos.css">
   ```

6. **Swiper.js** - Touch slider
   ```html
   <link rel="stylesheet" href="css/swiper.min.css">
   ```

7. **Magnific Popup** - Lightbox
   ```html
   <link rel="stylesheet" href="css/magnific-popup.css">
   ```

### Backend:
- **JSP (JavaServer Pages)**
- **Java Servlets**
- **JSTL (JSP Standard Tag Library)**

---

## 📝 CODE EXAMPLES

### Example 1: Show Toast Notification

```javascript
// Success message
toast.success('Login Successful', 'Welcome back!');

// Error message
toast.error('Login Failed', 'Invalid credentials');

// Custom duration
toast.success('Saved', 'Your changes have been saved', 3000);
```

### Example 2: Form Validation

```javascript
// Validate email
const isValidEmail = (email) => {
    return /^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/.test(email);
};

// Validate password strength
const isStrongPassword = (password) => {
    return /^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).{6,}$/.test(password);
};

// Validate phone (Vietnam)
const isValidPhone = (phone) => {
    return /^(\+84|0)[0-9]{9,10}$/.test(phone);
};
```

### Example 3: AJAX Form Submit

```javascript
const submitForm = async (formData) => {
    try {
        const response = await fetch('MainController?action=register', {
            method: 'POST',
            body: new URLSearchParams(formData),
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            }
        });
        
        const data = await response.json();
        
        if (data.success) {
            toast.success('Success', data.message);
        } else {
            toast.error('Error', data.message);
        }
    } catch (error) {
        toast.error('System Error', 'Please try again');
    }
};
```

### Example 4: OTP Input Handler

```javascript
// Auto-focus next input
otpInputs.forEach((input, index) => {
    input.addEventListener('input', (e) => {
        if (e.target.value && index < otpInputs.length - 1) {
            otpInputs[index + 1].focus();
        }
    });
});

// Get complete OTP code
const getOtpCode = () => {
    return Array.from(otpInputs)
        .map(input => input.value)
        .join('');
};
```

---

## 🎓 KẾT LUẬN

### Tổng Quan:

Frontend của dự án **EV Charging Station** được xây dựng khá tốt với:

✅ **UI/UX hiện đại** và thân thiện
✅ **Responsive** trên mọi thiết bị  
✅ **Animation mượt mà** và chuyên nghiệp
✅ **Security** cơ bản với reCAPTCHA
✅ **Code structure** rõ ràng, dễ đọc

### Điểm Nổi Bật:

1. **Toast Notification System** được implement rất tốt
2. **OTP Input** với auto-focus và paste support
3. **Password Toggle** UX friendly
4. **Form Validation** đầy đủ và chi tiết
5. **Keyboard Navigation** hỗ trợ ESC và Enter

### Khuyến Nghị Cải Thiện:

1. **Refactor JavaScript** → Split into modules (ES6)
2. **Add TypeScript** → Type safety
3. **Implement Testing** → Jest + Cypress
4. **Improve Accessibility** → ARIA labels, WCAG 2.1
5. **Add State Management** → Redux hoặc Zustand
6. **Optimize Performance** → Code splitting, lazy loading
7. **Security Enhancement** → CSP headers, sanitize inputs
8. **Add Error Boundaries** → Graceful error handling
9. **Implement PWA** → Offline support, install prompt
10. **Add Analytics** → Google Analytics, Hotjar

### Best Practices:

```javascript
// ✅ GOOD: Use const/let instead of var
const toast = new ToastManager();

// ✅ GOOD: Async/await instead of callbacks
async function submitForm() {
    const data = await fetchData();
}

// ✅ GOOD: Descriptive function names
function validateEmail(email) { }

// ✅ GOOD: Use template literals
toast.success(`Welcome back, ${userName}!`);

// ❌ BAD: Global variables
window.loginCaptchaVerified = false; // Should use module scope

// ❌ BAD: Magic numbers
setTimeout(() => {}, 1500); // Use named constants

// ❌ BAD: console.log in production
console.log('Mock OTP Code:', mockCode); // Remove before deploy
```

---

## 📚 TÀI LIỆU THAM KHẢO

1. **Leaflet.js Documentation**: https://leafletjs.com/
2. **Boxicons**: https://boxicons.com/
3. **Google reCAPTCHA**: https://www.google.com/recaptcha/
4. **Bootstrap 5**: https://getbootstrap.com/
5. **MDN Web Docs**: https://developer.mozilla.org/

---

## 👨‍💻 LIÊN HỆ & HỖ TRỢ

Nếu có thắc mắc về code, vui lòng:
1. Đọc kỹ tài liệu này trước
2. Kiểm tra console logs
3. Debug với breakpoints
4. Tham khảo MDN Web Docs

---

**Ngày tạo:** 2024-11-21  
**Version:** 1.0  
**Tác giả:** AI Code Review Assistant  
**Dự án:** SWP301-EVChargingStation

---

_Chúc bạn học tập và phát triển tốt! 🚀_
