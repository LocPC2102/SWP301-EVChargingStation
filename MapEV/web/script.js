// ========== TOAST NOTIFICATION SYSTEM ==========
class ToastManager {
    constructor() {
        this.container = document.getElementById('toastContainer');
        this.toasts = [];
    }

    show(options) {
        const {
            type = 'success', // 'success' or 'error'
            title = '',
            message = '',
            duration = 5000,
            closable = true
        } = options;

        // Create toast element
        const toast = document.createElement('div');
        toast.className = `toast ${type}`;
        
        const iconClass = type === 'success' ? 'bx-check-circle' : 'bx-x-circle';
        
        toast.innerHTML = `
            <div class="toast-icon">
                <i class='bx ${iconClass}'></i>
            </div>
            <div class="toast-content">
                ${title ? `<div class="toast-title">${title}</div>` : ''}
                ${message ? `<div class="toast-message">${message}</div>` : ''}
            </div>
            ${closable ? '<button class="toast-close" type="button"><i class="bx bx-x"></i></button>' : ''}
        `;

        // Add to container
        this.container.appendChild(toast);
        this.toasts.push(toast);

        // Close button event
        if (closable) {
            const closeBtn = toast.querySelector('.toast-close');
            closeBtn.addEventListener('click', () => {
                this.remove(toast);
            });
        }

        // Auto remove after duration
        if (duration > 0) {
            setTimeout(() => {
                this.remove(toast);
            }, duration);
        }

        return toast;
    }

    remove(toast) {
        if (!toast || !toast.parentElement) return;
        
        toast.classList.add('removing');
        setTimeout(() => {
            if (toast.parentElement) {
                toast.parentElement.removeChild(toast);
            }
            const index = this.toasts.indexOf(toast);
            if (index > -1) {
                this.toasts.splice(index, 1);
            }
        }, 300);
    }

    success(title, message = '', duration = 5000) {
        return this.show({
            type: 'success',
            title,
            message,
            duration
        });
    }

    error(title, message = '', duration = 5000) {
        return this.show({
            type: 'error',
            title,
            message,
            duration
        });
    }

    clearAll() {
        this.toasts.forEach(toast => this.remove(toast));
    }
}

// Initialize Toast Manager
const toast = new ToastManager();

// Wait for DOM to be fully loaded
document.addEventListener('DOMContentLoaded', () => {
    console.log('ðŸš€ DOM loaded - Initializing login/register system');
    
    // ========== DOM ELEMENTS ==========
    const loginForm = document.querySelector('.form-box.login');
    const registerForm = document.querySelector('.form-box.register');
    const forgotPasswordForm = document.querySelector('.form-box.forgot-password');
    
    const registerLink = document.querySelector('.register-link');
    const loginLink = document.querySelector('.login-link');
    const forgotPasswordLink = document.querySelector('.forgot-password-link');
    const backToLoginLink = document.querySelector('.back-to-login-link');
    
    const welcomeTitleLogin = document.querySelector('.welcome-title-login');
    const welcomeTitleRegister = document.querySelector('.welcome-title-register');
    const welcomeTitleForgot = document.querySelector('.welcome-title-forgot');
    
    const welcomeDescriptionLogin = document.querySelector('.welcome-description-login');
    const welcomeDescriptionRegister = document.querySelector('.welcome-description-register');
    const welcomeDescriptionForgot = document.querySelector('.welcome-description-forgot');
    
    const loginPasswordToggle = document.getElementById('loginPasswordToggle');
    const registerPasswordToggle = document.getElementById('registerPasswordToggle');
    const confirmPasswordToggle = document.getElementById('confirmPasswordToggle');
    const loginPassword = document.getElementById('loginPassword');
    const registerPassword = document.getElementById('registerPassword');
    const confirmPassword = document.getElementById('confirmPassword');
    const registerSubmitForm = document.getElementById('registerUserForm');
    const registerSubmitButton = document.getElementById('registerBtn');
    const registerCaptchaNotice = document.getElementById('registerCaptchaNotice');
    
    // Forgot Password Elements
    const forgotPasswordFormElement = document.getElementById('forgotPasswordForm');
    const resetEmailInput = document.getElementById('resetEmail');
    const otpSection = document.getElementById('otpSection');
    const sendCodeBtn = document.getElementById('sendCodeBtn');
    const otpInputs = document.querySelectorAll('.otp-input');
    const resendCodeBtn = document.querySelector('.resend-code');
    
    // Modal Elements
    const openTermsLink = document.getElementById('openTermsModal');
    const openTermsPopup = document.getElementById('openTermsPopup');
    const termsModal = document.getElementById('termsModal');
    const closeTermsBtn = document.getElementById('closeTermsModal');
    const acceptTermsBtn = document.getElementById('acceptTermsBtn');
    
    // Back to Login Fixed Button
    const backToLoginFixed = document.querySelector('.back-to-login-fixed');
    const backToLoginFixedBtn = document.getElementById('backToLoginFixed');
    
    // ========== STATE VARIABLES ==========
    let isRegister = false;
    let isForgotPassword = false;
    let emailSubmitted = false;
    let resendTimer = null;
    let resendSeconds = 60;
    let registerCaptchaVerified = false;
    
    // ========== FORM SWITCHING FUNCTIONS ==========
    
    function switchToRegister() {
        console.log('Switching to Register form');
        isRegister = true;
        isForgotPassword = false;
        
        // Hide login and forgot password forms
        loginForm.classList.remove('active');
        loginForm.classList.add('hide');
        forgotPasswordForm.classList.remove('show');
        forgotPasswordForm.classList.add('hide');
        
        // Show register form
        registerForm.classList.add('show');
        
        // Update welcome overlays
        welcomeTitleLogin.classList.add('hide');
        welcomeTitleRegister.classList.add('show');
        welcomeTitleForgot.classList.remove('show');
        
        welcomeDescriptionLogin.classList.add('hide');
        welcomeDescriptionRegister.classList.add('show');
        welcomeDescriptionForgot.classList.remove('show');
        
        // Show back button
        if (backToLoginFixed) {
            backToLoginFixed.classList.add('show');
        }
    }
    
    function switchToLogin() {
        console.log('Switching to Login form');
        isRegister = false;
        isForgotPassword = false;
        
        // Hide register and forgot password forms
        registerForm.classList.remove('show');
        forgotPasswordForm.classList.remove('show');
        forgotPasswordForm.classList.add('hide');
        
        // Show login form
        loginForm.classList.remove('hide');
        loginForm.classList.add('active');
        
        // Update welcome overlays
        welcomeTitleLogin.classList.remove('hide');
        welcomeTitleRegister.classList.remove('show');
        welcomeTitleForgot.classList.remove('show');
        
        welcomeDescriptionLogin.classList.remove('hide');
        welcomeDescriptionRegister.classList.remove('show');
        welcomeDescriptionForgot.classList.remove('show');
        
        // Hide back button
        if (backToLoginFixed) {
            backToLoginFixed.classList.remove('show');
        }
        
        // Reset forgot password form if switching back
        if (emailSubmitted) {
            resetForgotPasswordForm();
        }
    }
    
    function switchToForgotPassword() {
        console.log('ðŸ”� Switching to Forgot Password form');
        isForgotPassword = true;
        isRegister = false;
        
        // Hide login and register forms
        loginForm.classList.remove('active');
        loginForm.classList.add('hide');
        registerForm.classList.remove('show');
        
        // Show forgot password form
        forgotPasswordForm.classList.add('show');
        forgotPasswordForm.classList.remove('hide');
        
        // Update welcome overlays
        welcomeTitleLogin.classList.add('hide');
        welcomeTitleRegister.classList.remove('show');
        welcomeTitleForgot.classList.add('show');
        
        welcomeDescriptionLogin.classList.add('hide');
        welcomeDescriptionRegister.classList.remove('show');
        welcomeDescriptionForgot.classList.add('show');
        
        // Show back button
        if (backToLoginFixed) {
            backToLoginFixed.classList.add('show');
        }
    }
    
    // ========== PASSWORD TOGGLE FUNCTION ==========
    
    function togglePassword(passwordInput, toggleIcon) {
        console.log('ðŸ”„ togglePassword() called');
        console.log('Current type:', passwordInput.type);
        console.log('Icon classes before:', toggleIcon.className);
        
        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            toggleIcon.classList.remove('bx-show');
            toggleIcon.classList.add('bx-hide');
            console.log('âœ… Changed to TEXT (visible)');
        } else {
            passwordInput.type = 'password';
            toggleIcon.classList.remove('bx-hide');
            toggleIcon.classList.add('bx-show');
            console.log('ðŸ”’ Changed to PASSWORD (hidden)');
        }
        
        console.log('Icon classes after:', toggleIcon.className);
    }
    
    // ========== EVENT LISTENERS FOR NAVIGATION ==========
    
    if (registerLink) {
        registerLink.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Register link clicked');
            switchToRegister();
        });
    }
    
    if (loginLink) {
        loginLink.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Login link clicked');
            switchToLogin();
        });
    }
    
    if (forgotPasswordLink) {
        forgotPasswordLink.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('ðŸ”� Forgot Password link clicked!');
            switchToForgotPassword();
        });
    }
    
    if (backToLoginLink) {
        backToLoginLink.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Back to Login link clicked');
            switchToLogin();
        });
    }
    
    // Back to Login Fixed Button
    if (backToLoginFixedBtn) {
        backToLoginFixedBtn.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Back to Login fixed button clicked');
            switchToLogin();
        });
    }
    
    // ========== TERMS OF USE MODAL LOGIC ==========
    
    function openTermsModal() {
        if (termsModal) {
            termsModal.classList.add('show');
            document.body.style.overflow = 'hidden';
        }
    }
    
    function closeTermsModal() {
        if (termsModal) {
            termsModal.classList.remove('show');
            document.body.style.overflow = 'auto';
        }
    }
    
    // Open terms in modal (overlay)
    if (openTermsLink) {
        openTermsLink.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Opening terms modal...');
            openTermsModal();
        });
    }
    
    // Open terms in popup window (new window)
    if (openTermsPopup) {
        openTermsPopup.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Opening terms in popup window...');
            
            const width = 900;
            const height = 700;
            const left = (window.screen.width - width) / 2;
            const top = (window.screen.height - height) / 2;
            
            const popup = window.open(
                'terms-of-use.jsp',
                'TermsOfUse',
                `width=${width},height=${height},left=${left},top=${top},scrollbars=yes,resizable=yes`
            );
            
            if (popup) {
                popup.focus();
            } else {
                toast.error('Popup Blocked', 'Please allow popups for this site');
            }
        });
    }
    
    // Listen for messages from popup window
    window.addEventListener('message', (event) => {
        if (event.data && event.data.type === 'TERMS_ACCEPTED') {
            const termsCheckbox = document.getElementById('terms');
            if (termsCheckbox) {
                termsCheckbox.checked = true;
            }
            toast.success('Terms Accepted', 'You can now proceed with registration');
        }
    });
    
    if (closeTermsBtn) {
        closeTermsBtn.addEventListener('click', closeTermsModal);
    }
    
    if (acceptTermsBtn) {
        acceptTermsBtn.addEventListener('click', () => {
            // Auto-check the terms checkbox
            const termsCheckbox = document.getElementById('terms');
            if (termsCheckbox) {
                termsCheckbox.checked = true;
            }
            closeTermsModal();
            toast.success('Terms Accepted', 'You can now proceed with registration');
        });
    }
    
    // Close modal when clicking outside
    if (termsModal) {
        termsModal.addEventListener('click', (e) => {
            if (e.target === termsModal) {
                closeTermsModal();
            }
        });
    }
    
    // ========== PASSWORD TOGGLE EVENT LISTENERS ==========
    
    console.log('ðŸ”� Password Toggle Elements:', {
        loginPasswordToggle,
        registerPasswordToggle,
        confirmPasswordToggle,
        loginPassword,
        registerPassword,
        confirmPassword
    });
    
    if (loginPasswordToggle && loginPassword) {
        console.log('âœ… Login password toggle attached');
        loginPasswordToggle.addEventListener('click', (e) => {
            console.log('ðŸ‘† Login password toggle clicked');
            e.preventDefault();
            togglePassword(loginPassword, loginPasswordToggle);
        });
    } else {
        console.error('â�Œ Login password toggle NOT found');
    }
    
    if (registerPasswordToggle && registerPassword) {
        console.log('âœ… Register password toggle attached');
        registerPasswordToggle.addEventListener('click', (e) => {
            console.log('ðŸ‘† Register password toggle clicked');
            e.preventDefault();
            togglePassword(registerPassword, registerPasswordToggle);
        });
    } else {
        console.error('â�Œ Register password toggle NOT found');
    }
    
    if (confirmPasswordToggle && confirmPassword) {
        console.log('âœ… Confirm password toggle attached');
        confirmPasswordToggle.addEventListener('click', (e) => {
            console.log('ðŸ‘† Confirm password toggle clicked');
            e.preventDefault();
            togglePassword(confirmPassword, confirmPasswordToggle);
        });
    } else {
        console.error('â�Œ Confirm password toggle NOT found');
    }

    // ========== FORGOT PASSWORD FORM LOGIC ==========
    
    // Email validation function
    function isValidEmail(email) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(email);
    }
    
    if (forgotPasswordFormElement) {
        forgotPasswordFormElement.addEventListener('submit', (e) => {
            const useMockOtp = forgotPasswordFormElement.dataset.mock === 'true';
            if (!useMockOtp) {
                return;
            }
            e.preventDefault();
            
            if (!emailSubmitted) {
                // Step 1: Send code to email
                const email = resetEmailInput.value.trim();
                
                if (!isValidEmail(email)) {
                    toast.error('Invalid Email', 'Please enter a valid email address');
                    return;
                }
                
                console.log('ðŸ“§ Sending reset code to:', email);
                
                // Show OTP section with animation
                emailSubmitted = true;
                otpSection.style.display = 'block';
                setTimeout(() => {
                    otpSection.classList.add('show');
                }, 10);
                
                // Disable email input
                resetEmailInput.disabled = true;
                resetEmailInput.style.opacity = '0.6';
                
                // Change button text
                sendCodeBtn.textContent = 'Verify & Reset';
                
                // Focus first OTP input
                setTimeout(() => {
                    otpInputs[0].focus();
                }, 300);
                
                // Start resend timer
                startResendTimer();
                
                // Mock: Generate random 6-digit code
                const mockCode = Math.floor(100000 + Math.random() * 900000);
                console.log('ðŸ”¢ Mock OTP Code:', mockCode);
                toast.success('OTP Sent', `Code sent to ${email}. Mock code: ${mockCode}`);
                
            } else {
                // Step 2: Verify OTP
                const otpCode = Array.from(otpInputs).map(input => input.value).join('');
                
                if (otpCode.length === 6) {
                    console.log('âœ… Verifying OTP:', otpCode);
                    toast.success('OTP Verified', 'Password reset successful! Returning to login...');
                    
                    // Reset form and go back to login
                    setTimeout(() => {
                        resetForgotPasswordForm();
                    }, 1500);
                } else {
                    toast.error('Incomplete OTP', 'Please enter all 6 digits of the OTP code');
                }
            }
        });
    }
    
    // ========== OTP INPUT AUTO-FOCUS LOGIC ==========
    
    otpInputs.forEach((input, index) => {
        // Auto-move to next input on digit entry
        input.addEventListener('input', (e) => {
            const value = e.target.value;
            
            // Only allow numbers
            if (!/^\d$/.test(value)) {
                e.target.value = '';
                return;
            }
            
            // Move to next input if value is entered
            if (value && index < otpInputs.length - 1) {
                otpInputs[index + 1].focus();
            }
        });
        
        // Keyboard navigation
        input.addEventListener('keydown', (e) => {
            // Move to previous input on backspace if current is empty
            if (e.key === 'Backspace' && !e.target.value && index > 0) {
                otpInputs[index - 1].focus();
            }
            
            // Move to next on arrow right
            if (e.key === 'ArrowRight' && index < otpInputs.length - 1) {
                otpInputs[index + 1].focus();
            }
            
            // Move to previous on arrow left
            if (e.key === 'ArrowLeft' && index > 0) {
                otpInputs[index - 1].focus();
            }
        });
        
        // Handle paste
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
                
                // Focus the next empty input or last input
                const nextEmpty = Array.from(otpInputs).findIndex(inp => !inp.value);
                if (nextEmpty !== -1) {
                    otpInputs[nextEmpty].focus();
                } else {
                    otpInputs[otpInputs.length - 1].focus();
                }
            }
        });
    });
    
    // ========== RESEND CODE FUNCTIONALITY ==========
    
    if (resendCodeBtn) {
        resendCodeBtn.addEventListener('click', () => {
            if (!resendCodeBtn.disabled) {
                const email = resetEmailInput.value;
                console.log('ðŸ”„ Resending code to:', email);
                
                // Mock: Generate new random code
                const mockCode = Math.floor(100000 + Math.random() * 900000);
                console.log('ðŸ”¢ New Mock OTP Code:', mockCode);
                toast.success('Code Resent', `New code sent to ${email}. Mock code: ${mockCode}`);
                
                // Clear OTP inputs
                otpInputs.forEach(input => {
                    input.value = '';
                });
                otpInputs[0].focus();
                
                // Restart timer
                startResendTimer();
            }
        });
    }
    
    function startResendTimer() {
        resendSeconds = 60;
        resendCodeBtn.disabled = true;
        resendCodeBtn.textContent = `Resend Code (${resendSeconds}s)`;
        
        if (resendTimer) {
            clearInterval(resendTimer);
        }
        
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
    
    function resetForgotPasswordForm() {
        emailSubmitted = false;
        
        if (resetEmailInput) {
            resetEmailInput.disabled = false;
            resetEmailInput.style.opacity = '1';
            resetEmailInput.value = '';
        }
        
        if (otpSection) {
            otpSection.classList.remove('show');
            setTimeout(() => {
                otpSection.style.display = 'none';
            }, 500);
        }
        
        if (sendCodeBtn) {
            sendCodeBtn.textContent = 'Send Reset Code';
        }
        
        otpInputs.forEach(input => {
            input.value = '';
        });
        
        if (resendTimer) {
            clearInterval(resendTimer);
        }
        
        // Go back to login after a delay
        setTimeout(() => {
            switchToLogin();
        }, 1500);
    }
    
    // ========== INPUT FOCUS EFFECTS ==========
    
    document.querySelectorAll('.input-box input').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.classList.add('focused');
        });
        
        input.addEventListener('blur', function() {
            if (this.value === '') {
                this.parentElement.classList.remove('focused');
            }
        });
        
        // Check if input has value on page load
        if (input.value !== '') {
            input.parentElement.classList.add('focused');
        }
    });
    
    // ========== KEYBOARD NAVIGATION ==========
    
    document.addEventListener('keydown', (e) => {
        // ESC key to close any active state
        if (e.key === 'Escape') {
            // Close modal first if open
            if (termsModal && termsModal.classList.contains('show')) {
                closeTermsModal();
            } else if (isRegister || isForgotPassword) {
                switchToLogin();
            }
        }
        
        // Enter key to submit forms
        if (e.key === 'Enter' && e.target.tagName === 'INPUT') {
            // Special handling for OTP inputs
            if (e.target.classList.contains('otp-input')) {
                const allFilled = Array.from(otpInputs).every(input => input.value);
                if (allFilled) {
                    sendCodeBtn.click();
                }
            } else {
                const form = e.target.closest('form');
                if (form) {
                    const submitBtn = form.querySelector('.btn');
                    if (submitBtn) {
                        submitBtn.click();
                    }
                }
            }
        }
    });
    
    // ========== INPUT VALIDATION EFFECTS ==========
    
    document.querySelectorAll('input[required]').forEach(input => {
        input.addEventListener('invalid', function() {
            this.style.borderBottomColor = '#ef4444';
        });
        
        input.addEventListener('input', function() {
            if (this.validity.valid) {
                this.style.borderBottomColor = '#10b981';
            } else {
                this.style.borderBottomColor = '#ef4444';
            }
        });
    });
    
    // ========== MOBILE RESPONSIVE ==========
    
    if (window.innerWidth <= 768) {
        document.body.style.overflowX = 'hidden';
    }
    
    window.addEventListener('resize', () => {
        if (window.innerWidth <= 768) {
            document.body.style.overflowX = 'hidden';
        } else {
            document.body.style.overflowX = 'auto';
        }
    });

    // ========== reCAPTCHA HANDLERS ========== 

    let loginCaptchaVerified = false;
    const loginSubmitButton = document.getElementById('loginBtn');
    const loginSubmitForm = document.getElementById('loginForm');
    const loginCaptchaNotice = document.getElementById('loginCaptchaNotice');

    window.onLoginRecaptchaSuccess = function (token) {
        console.log('Login reCAPTCHA verified successfully');
        loginCaptchaVerified = true;
        if (loginSubmitButton) {
            loginSubmitButton.disabled = false;
        }
        if (loginCaptchaNotice) {
            loginCaptchaNotice.classList.add('verified');
            loginCaptchaNotice.innerHTML = '<i class="bx bx-check-circle"></i> Verification successful!';
        }
    };

    window.onLoginRecaptchaExpired = function () {
        console.log('Login reCAPTCHA expired');
        loginCaptchaVerified = false;
        if (loginSubmitButton) {
            loginSubmitButton.disabled = true;
        }
        if (loginCaptchaNotice) {
            loginCaptchaNotice.classList.remove('verified');
            loginCaptchaNotice.innerHTML = '<i class="bx bx-shield-alt"></i> Please verify reCAPTCHA to continue';
        }
        toast.error('reCAPTCHA Expired', 'Please verify again to continue');
    };

    if (loginSubmitForm) {
        loginSubmitForm.addEventListener('submit', (e) => {
            if (!loginCaptchaVerified) {
                e.preventDefault();
                toast.error('Verification Required', 'Please complete reCAPTCHA verification before logging in');
                return;
            }

            const email = loginSubmitForm.querySelector('input[name="email"]').value.trim();
            const password = loginSubmitForm.querySelector('input[name="password"]').value;

            if (!email || !password) {
                e.preventDefault();
                toast.error('Missing Fields', 'Please enter both email and password');
            }
        });
    }

    window.onRegisterRecaptchaSuccess = function (token) {
        console.log('Register reCAPTCHA verified successfully');
        registerCaptchaVerified = true;
        if (registerSubmitButton) {
            registerSubmitButton.disabled = false;
        }
        if (registerCaptchaNotice) {
            registerCaptchaNotice.classList.add('verified');
            registerCaptchaNotice.innerHTML = '<i class="bx bx-check-circle"></i> Verification successful!';
        }
    };

    window.onRegisterRecaptchaExpired = function () {
        console.log('Register reCAPTCHA expired');
        registerCaptchaVerified = false;
        if (registerSubmitButton) {
            registerSubmitButton.disabled = true;
        }
        if (registerCaptchaNotice) {
            registerCaptchaNotice.classList.remove('verified');
            registerCaptchaNotice.innerHTML = '<i class="bx bx-shield-alt"></i> Please verify reCAPTCHA to continue';
        }
        toast.error('reCAPTCHA Expired', 'Please verify again to continue');
    };

    // AJAX submission for register form with toast notifications
    if (registerSubmitForm) {
        registerSubmitForm.addEventListener('submit', async (e) => {
            e.preventDefault();

            const fullName = registerSubmitForm.querySelector('input[name="fullName"]').value.trim();
            const email = registerSubmitForm.querySelector('input[name="email"]').value.trim();
            const phone = registerSubmitForm.querySelector('input[name="phone"]').value.trim();
            const password = registerSubmitForm.querySelector('input[name="password"]').value;
            const confirm = registerSubmitForm.querySelector('input[name="confirmPassword"]').value;

            // Validation with toast notifications
            if (!registerCaptchaVerified) {
                toast.error('Verification Required', 'Please verify reCAPTCHA to continue');
                return;
            }
            if (!fullName || !email || !phone || !password || !confirm) {
                toast.error('Missing Fields', 'Please fill in all required fields');
                return;
            }
            if (!/^[\p{L}\s]+$/u.test(fullName)) {
                toast.error('Invalid Name', 'Full name may only contain letters and spaces');
                return;
            }
            if (!/^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/.test(email)) {
                toast.error('Invalid Email', 'Please enter a valid email address');
                return;
            }
            if (!/^(\+84|0)[0-9]{9,10}$/.test(phone)) {
                toast.error('Invalid Phone', 'Invalid phone number format (e.g., 0987654321)');
                return;
            }
            if (!/^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!]).{6,}$/.test(password)) {
                toast.error('Weak Password', 'Password must include uppercase, lowercase, number, and special character');
                return;
            }
            if (password !== confirm) {
                toast.error('Password Mismatch', 'Confirm password does not match');
                return;
            }

            const originalBtnText = registerSubmitButton ? registerSubmitButton.textContent : '';
            if (registerSubmitButton) {
                registerSubmitButton.disabled = true;
                registerSubmitButton.textContent = 'Processing...';
            }

            try {
                const urlEncoded = new URLSearchParams(new FormData(registerSubmitForm));
                const res = await fetch(registerSubmitForm.action, {
                    method: 'POST',
                    body: urlEncoded.toString(),
                    headers: {
                        'X-Requested-With': 'XMLHttpRequest',
                        'Accept': 'application/json',
                        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
                    },
                    credentials: 'same-origin'
                });

                const contentType = res.headers.get('content-type') || '';
                if (contentType.includes('application/json')) {
                    const data = await res.json();
                    if (data.success) {
                        toast.success('Registration Successful!', 'Redirecting to login page...');
                        setTimeout(() => switchToLogin(), 1500);
                    } else {
                        toast.error('Registration Failed', data.message || 'Please try again');
                    }
                } else {
                    const text = await res.text();
                    if (res.ok && /Registration successful|success/i.test(text)) {
                        toast.success('Registration Successful!', 'Redirecting to login page...');
                        setTimeout(() => switchToLogin(), 1500);
                    } else {
                        toast.error('Registration Failed', text || 'Please try again');
                    }
                }
            } catch (err) {
                console.error('Register submit error:', err);
                toast.error('System Error', 'Please try again later');
            } finally {
                if (registerSubmitButton) {
                    registerSubmitButton.disabled = false;
                    registerSubmitButton.textContent = originalBtnText || 'Sign Up';
                }
            }
        });
    }

    window.addEventListener('load', () => {
        if (loginSubmitButton) {
            loginSubmitButton.disabled = true;
        }
        if (registerSubmitButton) {
            registerSubmitButton.disabled = true;
        }
    });
    
    // ========== CHECK URL PARAMETERS FOR ERRORS ==========
    
    const urlParams = new URLSearchParams(window.location.search);
    const errorParam = urlParams.get('error');
    const successParam = urlParams.get('success');
    
    // Handle error messages
    if (errorParam) {
        let errorTitle = 'Login Failed';
        let errorMessage = 'Please try again';
        
        switch (errorParam) {
            case 'invalid_credentials':
            case 'invalid_email_password':
                errorTitle = 'Invalid Credentials';
                errorMessage = 'Email or password is incorrect. Please check and try again.';
                break;
            case 'user_not_found':
                errorTitle = 'User Not Found';
                errorMessage = 'No account found with this email address.';
                break;
            case 'account_disabled':
                errorTitle = 'Account Disabled';
                errorMessage = 'Your account has been disabled. Please contact support.';
                break;
            case 'missing_fields':
                errorTitle = 'Missing Information';
                errorMessage = 'Please enter both email and password.';
                break;
            case 'session_expired':
                errorTitle = 'Session Expired';
                errorMessage = 'Your session has expired. Please login again.';
                break;
            case 'captcha_failed':
                errorTitle = 'Verification Failed';
                errorMessage = 'Please complete the reCAPTCHA verification.';
                break;
            case 'system_error':
                errorTitle = 'System Error';
                errorMessage = 'An unexpected error occurred. Please try again later.';
                break;
            default:
                errorTitle = 'Error';
                errorMessage = errorParam.replace(/_/g, ' ');
                break;
        }
        
        // Show error toast
        toast.error(errorTitle, errorMessage);
        
        // Clean URL (remove error parameter)
        const cleanUrl = window.location.pathname;
        window.history.replaceState({}, document.title, cleanUrl);
    }
    
    // Handle success messages
    if (successParam) {
        let successTitle = 'Success';
        let successMessage = 'Operation completed successfully';
        
        switch (successParam) {
            case 'logout':
                successTitle = 'Logged Out';
                successMessage = 'You have been successfully logged out.';
                break;
            case 'registered':
                successTitle = 'Registration Successful';
                successMessage = 'Please login with your new account.';
                switchToLogin();
                break;
            case 'password_reset':
                successTitle = 'Password Reset';
                successMessage = 'Your password has been reset successfully.';
                break;
            default:
                successMessage = successParam.replace(/_/g, ' ');
                break;
        }
        
        // Show success toast
        toast.success(successTitle, successMessage);
        
        // Clean URL (remove success parameter)
        const cleanUrl = window.location.pathname;
        window.history.replaceState({}, document.title, cleanUrl);
    }
    
    // ========== NEW LOGIC: CHECK FOR ACCEPTED TERMS ==========
    const termsAcceptedParam = urlParams.get('terms_accepted');
    
    if (termsAcceptedParam === 'true') {
        // 1. Check the box
        const termsCheckbox = document.getElementById('terms');
        if (termsCheckbox) {
            termsCheckbox.checked = true;
        }
        
        // 2. Switch to the register form
        switchToRegister();
        
        // 3. Clean the URL
        const cleanUrl = window.location.pathname;
        window.history.replaceState({}, document.title, cleanUrl);
        
    } else {
        // ========== INITIALIZE PAGE ==========
        
        // Ensure login form is active by default ONLY if terms were not just accepted
        loginForm.classList.add('active');
    }
    
    // Add loading animation
    setTimeout(() => {
        document.body.classList.add('loaded');
    }, 100);
    
<<<<<<< HEAD
    console.log('✅ Login/Register system initialized successfully!');
=======
    console.log('âœ… Login/Register system initialized successfully!');
>>>>>>> ad76b10b090dff1a05edd156407059914d4df6b2
});