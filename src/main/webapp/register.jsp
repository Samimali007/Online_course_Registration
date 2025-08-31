<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Enrollment - Register</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --bg-color: #f4f6fa;
            --text-color: #1f2937;
            --sidebar-color: #ffffff;
            --primary-color: #FF6F61;
            --card-color: #ffffff;
            --progress-bg: #e5e7eb;
            --primary-hover: #ff5a4a;
            --text-secondary: #6b7280;
            --border-color: #e5e7eb;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            min-height: 100vh;
            line-height: 1.6;
        }

        /* Animated Background Elements */
        .bg-decoration {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }

        .floating-element {
            position: absolute;
            border-radius: 50%;
            opacity: 0.05;
            animation: float 20s infinite ease-in-out;
        }

        .floating-element:nth-child(1) {
            width: 100px;
            height: 100px;
            background-color: var(--primary-color);
            top: 10%;
            left: 10%;
            animation-delay: 0s;
        }

        .floating-element:nth-child(2) {
            width: 150px;
            height: 150px;
            background-color: var(--primary-color);
            top: 60%;
            right: 15%;
            animation-delay: 7s;
        }

        .floating-element:nth-child(3) {
            width: 80px;
            height: 80px;
            background-color: var(--primary-color);
            bottom: 20%;
            left: 20%;
            animation-delay: 14s;
        }

        @keyframes float {
            0%, 100% { 
                transform: translateY(0px) translateX(0px) rotate(0deg); 
            }
            25% { 
                transform: translateY(-20px) translateX(10px) rotate(90deg); 
            }
            50% { 
                transform: translateY(-10px) translateX(-10px) rotate(180deg); 
            }
            75% { 
                transform: translateY(-30px) translateX(5px) rotate(270deg); 
            }
        }

        /* Main Container */
        .container {
            display: flex;
            min-height: 100vh;
            position: relative;
        }

        /* Left Panel - Course Info */
        .left-panel {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 3rem 2rem;
            position: relative;
        }

        .course-info {
            background: var(--card-color);
            border-radius: 20px;
            padding: 3rem;
            text-align: center;
            max-width: 500px;
            box-shadow: var(--shadow-lg);
            transform: translateY(30px);
            opacity: 0;
            animation: slideUp 1s ease 0.2s forwards;
            border: 1px solid var(--border-color);
        }

        .brand-logo {
            width: 90px;
            height: 90px;
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 2rem auto;
            font-size: 2.5rem;
            color: white;
            box-shadow: var(--shadow);
        }
        
        

        .course-info h1 {
            font-family: 'Poppins', sans-serif;
            font-size: 2.8rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--text-color);
            background: linear-gradient(135deg, var(--primary-color), var(--primary-hover));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .course-info p {
            font-size: 1.1rem;
            color: var(--text-secondary);
            line-height: 1.7;
            margin-bottom: 2.5rem;
        }

        .features {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.5rem;
            margin-top: 2rem;
        }

        .feature {
            background: var(--bg-color);
            padding: 1.5rem;
            border-radius: 15px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .feature:hover {
            transform: translateY(-5px);
        }

        .feature-icon {
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .feature-title {
            font-weight: 600;
            color: var(--text-color);
            margin-bottom: 0.25rem;
        }

        .feature-desc {
            font-size: 0.9rem;
            color: var(--text-secondary);
        }

        .stats {
            display: flex;
            justify-content: space-around;
            margin-top: 2.5rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border-color);
        }

        .stat {
            text-align: center;
        }

        .stat-number {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--primary-color);
            display: block;
        }

        .stat-label {
            font-size: 0.9rem;
            color: var(--text-secondary);
            margin-top: 0.25rem;
        }

        /* Right Panel - Registration Form */
        .right-panel {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            background: var(--sidebar-color);
        }

        .form-container {
            background: var(--card-color);
            border-radius: 20px;
            padding: 3rem;
            width: 100%;
            max-width: 450px;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            transform: translateY(30px);
            opacity: 0;
            animation: slideUp 1s ease 0.4s forwards;
        }

        .form-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .form-header h2 {
            font-family: 'Poppins', sans-serif;
            font-size: 2.2rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: var(--text-color);
        }

        .form-header p {
            color: var(--text-secondary);
            font-size: 1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group label {
            display: block;
            font-weight: 500;
            margin-bottom: 0.5rem;
            color: var(--text-color);
            font-size: 0.95rem;
        }

        .input-wrapper {
            position: relative;
        }

        .form-group input {
            width: 100%;
            padding: 1rem 3rem 1rem 1.25rem;
            background: var(--bg-color);
            border: 2px solid var(--border-color);
            border-radius: 12px;
            color: var(--text-color);
            font-size: 1rem;
            transition: all 0.3s ease;
            font-family: 'Inter', sans-serif;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary-color);
            background: var(--card-color);
            box-shadow: 0 0 0 3px rgba(255, 111, 97, 0.1);
            transform: translateY(-2px);
        }

        .form-group input::placeholder {
            color: var(--text-secondary);
        }

        .input-icon {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-secondary);
            font-size: 1.2rem;
            pointer-events: none;
        }

        .submit-btn {
            width: 100%;
            padding: 1rem;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-hover));
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 1.5rem 0;
            position: relative;
            overflow: hidden;
            box-shadow: var(--shadow);
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 111, 97, 0.3);
        }

        .submit-btn:active {
            transform: translateY(-1px);
        }

        .submit-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.6s;
        }

        .submit-btn:hover::before {
            left: 100%;
        }

        .divider {
            display: flex;
            align-items: center;
            margin: 1.5rem 0;
            color: var(--text-secondary);
            font-size: 0.9rem;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border-color);
        }

        .divider span {
            padding: 0 1rem;
            background: var(--card-color);
        }

        .social-login {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .social-btn {
            flex: 1;
            padding: 0.875rem;
            background: var(--bg-color);
            border: 2px solid var(--border-color);
            border-radius: 12px;
            color: var(--text-color);
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .social-btn:hover {
            background: var(--card-color);
            border-color: var(--primary-color);
            transform: translateY(-2px);
            box-shadow: var(--shadow);
        }

        .login-link {
            text-align: center;
            color: var(--text-secondary);
            font-size: 0.95rem;
        }

        .login-link a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
            color: var(--primary-hover);
            text-decoration: underline;
        }

        /* Animations */
        @keyframes slideUp {
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .pulse-animation {
            animation: pulse 0.6s ease-in-out;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.02); }
            100% { transform: scale(1); }
        }

        /* Loading state */
        .loading {
            position: relative;
            pointer-events: none;
            color: transparent;
        }

        .loading::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 20px;
            height: 20px;
            margin: -10px 0 0 -10px;
            border: 2px solid transparent;
            border-top: 2px solid #fff;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        /* Error states */
        .error {
            border-color: #ef4444 !important;
            background-color: #fef2f2 !important;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .container {
                flex-direction: column;
            }
            
            .left-panel {
                min-height: auto;
                padding: 2rem 1rem;
            }
            
            .course-info {
                padding: 2rem;
                margin-bottom: 1rem;
            }
            
            .course-info h1 {
                font-size: 2.2rem;
            }
            
            .form-container {
                padding: 2rem;
            }
            
            .features {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
        }

        @media (max-width: 640px) {
            .course-info,
            .form-container {
                padding: 1.5rem;
                border-radius: 16px;
            }
            
            .social-login {
                flex-direction: column;
            }
            
            .stats {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }
            
            .form-header h2 {
                font-size: 1.8rem;
            }
            
            .course-info h1 {
                font-size: 1.9rem;
            }
        }

        /* Success feedback */
        .success {
            border-color: #10b981 !important;
            background-color: #f0fdf4 !important;
        }
    </style>
</head>
<body>
    <div class="bg-decoration">
        <div class="floating-element"></div>
        <div class="floating-element"></div>
        <div class="floating-element"></div>
    </div>

    <div class="container">
        <!-- Left Panel - Course Information -->
        <div class="left-panel">
            <div class="course-info">
                <div class="brand-logo"> <img src="assests/logo.png" alt="Hot Air Balloon" class="balloon-img"></div>
                <h1>AIT Course Hub</h1>
                <p>Transform your career with our industry-leading courses. Join thousands of successful learners who've advanced their skills with us.</p>
                
                <div class="features">
                    <div class="feature">
                        <div class="feature-icon"></div>
                        <div class="feature-title">Expert Content</div>
                        <div class="feature-desc">Industry professionals</div>
                    </div>
                    <div class="feature">
                        <div class="feature-icon"></div>
                        <div class="feature-title">Certificates</div>
                        <div class="feature-desc">Recognized credentials</div>
                    </div>
                    <div class="feature">
                        <div class="feature-icon"></div>
                        <div class="feature-title">Support</div>
                        <div class="feature-desc">24/7 assistance</div>
                    </div>
                    <div class="feature">
                        <div class="feature-icon"></div>
                        <div class="feature-title">Lifetime Access</div>
                        <div class="feature-desc">Learn at your pace</div>
                    </div>
                </div>
                
                <div class="stats">
                    <div class="stat">
                        <span class="stat-number">45K+</span>
                        <div class="stat-label">Active Students</div>
                    </div>
                    <div class="stat">
                        <span class="stat-number">180+</span>
                        <div class="stat-label">Quality Courses</div>
                    </div>
                    <div class="stat">
                        <span class="stat-number">98%</span>
                        <div class="stat-label">Success Rate</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Panel - Registration Form -->
        <div class="right-panel">
            <div class="form-container">
                <div class="form-header">
                    <h2>Create Account</h2>
                    <p>Join our AIT Course Hub today</p>
                </div>

                <form action="RegisterServlet" method="post" id="registrationForm">
                    <div class="form-group">
                        <label for="name">Full Name</label>
                        <div class="input-wrapper">
                            <input type="text" id="name" name="name" placeholder="Enter your full name" required>
                            <span class="input-icon"></span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="username">Username</label>
                        <div class="input-wrapper">
                            <input type="text" id="username" name="username" placeholder="Choose a unique username" required>
                            <span class="input-icon"></span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <div class="input-wrapper">
                            <input type="email" id="email" name="email" placeholder="Enter your email address" required>
                            <span class="input-icon"></span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="input-wrapper">
                            <input type="password" id="password" name="password" placeholder="Create a strong password" required>
                            <span class="input-icon"></span>
                        </div>
                    </div>

                    <button type="submit" class="submit-btn" id="submitBtn">
                        Create Account
                    </button>
                </form>

                <div class="login-link">
                    Already have an account? <a href="login.jsp">Sign in here</a>
                </div>

                <div class="divider">
                    <span>or continue with</span>
                </div>

                <div class="social-login">
                    <button class="social-btn" type="button">
                    <img src="assests/Google.png" alt="Google icon">
                        
                        Google
                    </button>
                    <button class="social-btn" type="button">
                        <img src="assests/GitHub.png" alt="Google icon">
                        GitHub
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Enhanced form validation
        document.getElementById('registrationForm').addEventListener('submit', function(e) {
            const submitBtn = document.getElementById('submitBtn');
            const inputs = this.querySelectorAll('input[required]');
            let isValid = true;
            
            // Remove previous error states
            inputs.forEach(input => {
                input.classList.remove('error', 'success');
            });
            
            // Validate each field
            inputs.forEach(input => {
                if (!input.value.trim()) {
                    isValid = false;
                    input.classList.add('error');
                } else {
                    input.classList.add('success');
                }
            });
            
            // Email validation
            const email = document.getElementById('email');
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (email.value && !emailRegex.test(email.value)) {
                isValid = false;
                email.classList.remove('success');
                email.classList.add('error');
            }
            
            // Password strength validation
            const password = document.getElementById('password');
            if (password.value && password.value.length < 6) {
                isValid = false;
                password.classList.remove('success');
                password.classList.add('error');
            }
            
            // Username validation (alphanumeric + underscore)
            const username = document.getElementById('username');
            const usernameRegex = /^[a-zA-Z0-9_]+$/;
            if (username.value && !usernameRegex.test(username.value)) {
                isValid = false;
                username.classList.remove('success');
                username.classList.add('error');
            }
            
            if (!isValid) {
                e.preventDefault();
                return;
            }
            
            // Add loading state
            submitBtn.classList.add('loading');
            submitBtn.textContent = 'Creating Account...';
        });

        // Real-time input validation
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('input', function() {
                this.classList.remove('error', 'success');
                
                if (this.value.trim()) {
                    // Specific validations
                    if (this.type === 'email') {
                        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                        if (emailRegex.test(this.value)) {
                            this.classList.add('success');
                        }
                    } else if (this.type === 'password') {
                        if (this.value.length >= 6) {
                            this.classList.add('success');
                        }
                    } else if (this.name === 'username') {
                        const usernameRegex = /^[a-zA-Z0-9_]+$/;
                        if (usernameRegex.test(this.value)) {
                            this.classList.add('success');
                        }
                    } else {
                        this.classList.add('success');
                    }
                }
            });
            
            input.addEventListener('focus', function() {
                this.parentElement.parentElement.classList.add('pulse-animation');
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.parentElement.classList.remove('pulse-animation');
            });
        });

        // Interactive elements
        document.querySelectorAll('.feature').forEach(feature => {
            feature.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-8px) scale(1.02)';
            });
            
            feature.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });

        document.querySelectorAll('.stat').forEach(stat => {
            stat.addEventListener('mouseenter', function() {
                this.style.transform = 'scale(1.1)';
                this.style.transition = 'transform 0.3s ease';
            });
            
            stat.addEventListener('mouseleave', function() {
                this.style.transform = 'scale(1)';
            });
        });

        // Social login functionality placeholder
        document.querySelectorAll('.social-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const platform = this.textContent.trim();
                console.log(`Social login with ${platform} initiated`);
                // Add your social login integration here
            });
        });
    </script>
</body>
</html>