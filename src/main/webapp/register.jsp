<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: linear-gradient(135deg, #1a2744 0%, #2c3d60 50%, #1a2744 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            padding: 20px;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
        }
        .container { width: 100%; max-width: 460px; margin: 0 auto; padding: 0; }
        .auth-card {
            background: white;
            padding: 40px 36px;
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
            animation: slideUp 0.6s ease-out;
        }
        @keyframes slideUp { from { opacity: 0; transform: translateY(40px); } to { opacity: 1; transform: translateY(0); } }
        .auth-card h1 { text-align: center; font-size: 1.8rem; font-weight: 700; color: #1a2744; margin-bottom: 4px; }
        .auth-card h2 { text-align: center; font-size: 1rem; font-weight: 400; color: #6c757d; margin-bottom: 28px; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-weight: 600; font-size: 0.85rem; color: #1a2744; margin-bottom: 5px; }
        .form-group input {
            width: 100%; padding: 11px 14px; border: 2px solid #e0e5ec; border-radius: 10px;
            font-size: 1rem; background: #f8f9fc; box-sizing: border-box;
        }
        .form-group input:focus { outline: none; border-color: #1a2744; background: white; box-shadow: 0 0 0 4px rgba(26, 39, 68, 0.1); }
        .btn { display: inline-block; padding: 12px 28px; border: none; border-radius: 10px; font-size: 1rem; font-weight: 600; cursor: pointer; width: 100%; text-align: center; box-sizing: border-box; }
        .btn-primary { background: linear-gradient(135deg, #1a2744, #2c3d60); color: white; }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 8px 25px rgba(26, 39, 68, 0.35); }
        .alert { padding: 12px 16px; border-radius: 10px; margin-bottom: 16px; font-size: 0.9rem; }
        .alert-danger { background-color: #fde8e8; border: 1px solid #f5c6cb; color: #721c24; }
        .divider { border: none; border-top: 1px solid #e0e5ec; margin: 22px 0 18px 0; }
        .text-center { text-align: center; }
        .login-link { color: #1a2744; text-decoration: none; font-weight: 600; }
        .login-link:hover { text-decoration: underline; }
        .alert:empty { display: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="auth-card">
            <h1>🎓 Internship Portal</h1>
            <h2>Student Registration</h2>

            <div id="errorMessage" class="alert alert-danger" style="display:none;"></div>

            <form id="registerForm" action="${pageContext.request.contextPath}/register" method="post">
                <div class="form-group">
                    <label for="studentNumber">Student Number (6-12 digits)</label>
                    <input type="text" id="studentNumber" name="studentNumber" placeholder="Enter your student number" required>
                </div>
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" placeholder="Enter your full name" required>
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Enter your email address" required>
                </div>
                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="tel" id="phone" name="phone" placeholder="Enter your phone number" required>
                </div>
                <div class="form-group">
                    <label for="course">Course</label>
                    <input type="text" id="course" name="course" placeholder="Enter your course name" required>
                </div>
                <div class="form-group">
                    <label for="password">Password (min 8 characters)</label>
                    <input type="password" id="password" name="password" placeholder="Enter password" required>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required>
                </div>
                <button type="submit" class="btn btn-primary">Register</button>
            </form>

            <hr class="divider">

            <p class="text-center">
                Already have an account? 
                <a href="${pageContext.request.contextPath}/login" class="login-link">Login</a>
            </p>
        </div>
    </div>

    <script>
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const studentNumber = document.getElementById('studentNumber').value.trim();
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            let errors = [];
            if (!/^\d{6,12}$/.test(studentNumber)) { errors.push('Student number must contain 6-12 digits only.'); }
            if (password.length < 8) { errors.push('Password must contain at least 8 characters.'); }
            if (password !== confirmPassword) { errors.push('Passwords do not match.'); }
            if (errors.length > 0) {
                e.preventDefault();
                const el = document.getElementById('errorMessage');
                el.innerHTML = '<ul><li>' + errors.join('</li><li>') + '</li></ul>';
                el.style.display = 'block';
            }
        });
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            const error = urlParams.get('error');
            if (error) {
                const el = document.getElementById('errorMessage');
                el.innerHTML = decodeURIComponent(error);
                el.style.display = 'block';
            }
        };
    </script>
</body>
</html>