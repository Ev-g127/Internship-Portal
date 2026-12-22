<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Internship Portal - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container" style="text-align:center; padding:60px 20px; max-width:800px; margin:0 auto;">
        <div style="background: white; border-radius: 12px; padding: 50px 40px; box-shadow: 0 4px 24px rgba(0,0,0,0.12);">
            <h1 style="color: #1a2744; font-size: 2.5rem; margin-bottom: 10px;">Internship Portal</h1>
            <p style="color: #4a4a6a; font-size: 1.2rem; margin-bottom: 30px;">Student Internship Application Portal</p>
            
            <div style="display: flex; gap: 16px; justify-content: center; flex-wrap: wrap;">
                <a href="${pageContext.request.contextPath}/login" class="btn btn-primary" style="padding: 14px 40px; font-size: 1.2rem; text-decoration:none;">
                    Login
                </a>
                <a href="${pageContext.request.contextPath}/register" class="btn btn-secondary" style="padding: 14px 40px; font-size: 1.2rem; text-decoration:none;">
                    Register
                </a>
            </div>
            
            <hr style="margin: 30px 0; border: none; border-top: 1px solid #e8ecf4;">
            
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; text-align: left; margin-top: 20px;">
                <div style="padding: 16px; background: #f8f9fc; border-radius: 8px;">
                    <h3 style="color: #1a2744; font-size: 1rem; margin-bottom: 8px;">Students</h3>
                    <ul style="list-style: none; padding: 0; margin: 0; font-size: 0.9rem; color: #4a4a6a;">
                        <li style="padding: 4px 0;">✓ Register & create profile</li>
                        <li style="padding: 4px 0;">✓ Browse internships</li>
                        <li style="padding: 4px 0;">✓ Apply with CV</li>
                        <li style="padding: 4px 0;">✓ Track application status</li>
                    </ul>
                </div>
                <div style="padding: 16px; background: #f8f9fc; border-radius: 8px;">
                    <h3 style="color: #1a2744; font-size: 1rem; margin-bottom: 8px;">Administrators</h3>
                    <ul style="list-style: none; padding: 0; margin: 0; font-size: 0.9rem; color: #4a4a6a;">
                        <li style="padding: 4px 0;">✓ Create internship listings</li>
                        <li style="padding: 4px 0;">✓ Review applications</li>
                        <li style="padding: 4px 0;">✓ Update status & feedback</li>
                        <li style="padding: 4px 0;">✓ Download CVs</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</body>
</html>