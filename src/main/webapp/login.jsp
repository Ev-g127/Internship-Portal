<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Internship Portal</title>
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
        .container { width: 100%; max-width: 440px; margin: 0 auto; padding: 0; }
        .auth-card {
            background: white;
            padding: 40px 36px;
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
            animation: slideUp 0.6s ease-out;
        }
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .auth-card h1 { text-align: center; font-size: 1.8rem; font-weight: 700; color: #1a2744; margin-bottom: 4px; }
        .auth-card h2 { text-align: center; font-size: 1rem; font-weight: 400; color: #6c757d; margin-bottom: 28px; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; font-weight: 600; font-size: 0.85rem; color: #1a2744; margin-bottom: 6px; }
        .form-group input {
            width: 100%; padding: 12px 14px; border: 2px solid #e0e5ec; border-radius: 10px;
            font-size: 1rem; background: #f8f9fc; box-sizing: border-box;
        }
        .form-group input:focus { outline: none; border-color: #1a2744; background: white; box-shadow: 0 0 0 4px rgba(26, 39, 68, 0.1); }
        .checkbox-group { display: flex; align-items: center; gap: 10px; margin-bottom: 22px; }
        .checkbox-group input[type="checkbox"] { width: 18px; height: 18px; accent-color: #1a2744; cursor: pointer; }
        .checkbox-group label { font-size: 0.9rem; color: #4a5a7a; cursor: pointer; margin-bottom: 0; }
        .btn { display: inline-block; padding: 12px 28px; border: none; border-radius: 10px; font-size: 1rem; font-weight: 600; cursor: pointer; width: 100%; text-align: center; box-sizing: border-box; }
        .btn-primary { background: linear-gradient(135deg, #1a2744, #2c3d60); color: white; }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 8px 25px rgba(26, 39, 68, 0.35); }
        .alert { padding: 12px 16px; border-radius: 10px; margin-bottom: 16px; font-size: 0.9rem; }
        .alert-danger { background-color: #fde8e8; border: 1px solid #f5c6cb; color: #721c24; }
        .alert-success { background-color: #d4edda; border: 1px solid #c3e6cb; color: #155724; }
        .divider { border: none; border-top: 1px solid #e0e5ec; margin: 22px 0 18px 0; }
        .text-center { text-align: center; }
        .register-link { color: #1a2744; text-decoration: none; font-weight: 600; }
        .register-link:hover { text-decoration: underline; }
        .demo-info { background: #f0f2f5; padding: 10px 16px; border-radius: 8px; font-size: 0.8rem; color: #4a5a7a; margin-top: 16px; text-align: center; }
        .alert:empty { display: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="auth-card">
            <h1>🎓 Internship Portal</h1>
            <h2>Sign in to your account</h2>

            <div id="errorMessage" class="alert alert-danger" style="display:none;"></div>
            <div id="successMessage" class="alert alert-success" style="display:none;"></div>

            <form id="loginForm" action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label for="studentNumber">Student Number / Username</label>
                    <input type="text" id="studentNumber" name="studentNumber" placeholder="Enter your student number" required>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>
                <div class="checkbox-group">
                    <input type="checkbox" id="rememberMe" name="rememberMe" value="on">
                    <label for="rememberMe">Remember my preference</label>
                </div>
                <button type="submit" class="btn btn-primary">Login</button>
            </form>

            <hr class="divider">

            <p class="text-center">
                Don't have an account? 
                <a href="${pageContext.request.contextPath}/register" class="register-link">Register</a>
            </p>

            <div class="demo-info">
                <strong>Demo Admin:</strong> admin / Demo1234
            </div>
        </div>
    </div>
    <script>
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            const error = urlParams.get('error');
            const success = urlParams.get('success');
            if (error) { document.getElementById('errorMessage').textContent = decodeURIComponent(error); document.getElementById('errorMessage').style.display = 'block'; }
            if (success) { document.getElementById('successMessage').textContent = decodeURIComponent(success); document.getElementById('successMessage').style.display = 'block'; }
        };
    </script>
</body>
</html>