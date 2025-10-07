// Wait for DOM to be fully loaded
document.addEventListener('DOMContentLoaded', () => {
    console.log('🚀 DOM loaded - Initializing login/register system');
    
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
    const loginPassword = document.getElementById('loginPassword');
    const registerPassword = document.getElementById('registerPassword');
    const confirmPasswordToggle = document.getElementById('confirmPasswordToggle');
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
    
    // Log important elements for debugging
    console.log('📧 Forgot Password Link:', forgotPasswordLink);
    console.log('📝 Forgot Password Form:', forgotPasswordForm);
    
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
        
        // Reset forgot password form if switching back
        if (emailSubmitted) {
            resetForgotPasswordForm();
        }
    }
    
    function switchToForgotPassword() {
        console.log('🔐 Switching to Forgot Password form');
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
    }
    
    // ========== PASSWORD TOGGLE FUNCTION ==========
    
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
            console.log('🔐 Forgot Password link clicked!');
            switchToForgotPassword();
        });
    } else {
        console.error('❌ Forgot Password link not found!');
    }
    
    if (backToLoginLink) {
        backToLoginLink.addEventListener('click', (e) => {
            e.preventDefault();
            console.log('Back to Login link clicked');
            switchToLogin();
        });
    }
    
    // ========== PASSWORD TOGGLE EVENT LISTENERS ==========
    
    if (loginPasswordToggle && loginPassword) {
        loginPasswordToggle.addEventListener('click', (e) => {
            e.preventDefault();
            togglePassword(loginPassword, loginPasswordToggle);
        });
    }
    
    if (registerPasswordToggle && registerPassword) {
        registerPasswordToggle.addEventListener('click', (e) => {
            e.preventDefault();
            togglePassword(registerPassword, registerPasswordToggle);
        });
    }

    // Confirm password toggle
    if (confirmPasswordToggle && confirmPassword) {
        confirmPasswordToggle.addEventListener('click', (e) => {
            e.preventDefault();
            togglePassword(confirmPassword, confirmPasswordToggle);
        });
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
                    alert('⚠️ Please enter a valid email address');
                    return;
                }
                
                console.log('📧 Sending reset code to:', email);
                
                // Show OTP section with animation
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
                console.log('🔢 Mock OTP Code:', mockCode);
                alert(`✅ OTP Code sent to ${email}\n\n🔢 Mock Code: ${mockCode}\n\n(In production, this would be sent via email)`);
                
            } else {
                // Step 2: Verify OTP
                const otpCode = Array.from(otpInputs).map(input => input.value).join('');
                
                if (otpCode.length === 6) {
                    console.log('✅ Verifying OTP:', otpCode);
                    alert(`✅ OTP Verified Successfully!\n\nCode: ${otpCode}\n\n🔄 Password reset functionality would be implemented here.\n\nReturning to login...`);
                    
                    // Reset form and go back to login
                    resetForgotPasswordForm();
                } else {
                    alert('⚠️ Please enter all 6 digits of the OTP code');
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
                console.log('🔄 Resending code to:', email);
                
                // Mock: Generate new random code
                const mockCode = Math.floor(100000 + Math.random() * 900000);
                console.log('🔢 New Mock OTP Code:', mockCode);
                alert(`✅ New OTP Code sent to ${email}\n\n🔢 Mock Code: ${mockCode}`);
                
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
    
    // ========== SOCIAL LOGIN PLACEHOLDERS ==========
    
    document.querySelectorAll('.social-icons a').forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            const platform = link.querySelector('i').classList.contains('bxl-google') ? 'Google' : 'Facebook';
            alert(`${platform} login would be implemented here!`);
        });
    });
    
    // ========== KEYBOARD NAVIGATION ==========
    
    document.addEventListener('keydown', (e) => {
        // ESC key to close any active state
        if (e.key === 'Escape') {
            if (isRegister || isForgotPassword) {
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
        alert('reCAPTCHA expired. Please verify again!');
    };

    if (loginSubmitForm) {
        loginSubmitForm.addEventListener('submit', (e) => {
            if (!loginCaptchaVerified) {
                e.preventDefault();
                alert('Please complete reCAPTCHA verification before logging in!');
                return;
            }

            const email = loginSubmitForm.querySelector('input[name="email"]').value.trim();
            const password = loginSubmitForm.querySelector('input[name="password"]').value;

            if (!email || !password) {
                e.preventDefault();
                alert('Please enter both email and password!');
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
        alert('reCAPTCHA expired. Please verify again!');
    };

    if (registerSubmitForm) {
        registerSubmitForm.addEventListener('submit', (e) => {
            if (!registerCaptchaVerified) {
                e.preventDefault();
                alert('Please complete reCAPTCHA verification before registering!');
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
    
    // ========== INITIALIZE PAGE ==========
    
    // Ensure login form is active by default
    loginForm.classList.add('active');
    
    // Add loading animation
    setTimeout(() => {
        document.body.classList.add('loaded');
    }, 100);
    
        console.log('✅ Login/Register system initialized successfully!');
    });