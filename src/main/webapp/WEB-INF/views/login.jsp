<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container" style="max-width:400px; margin:60px auto; background:white; padding:30px; border-radius:12px; box-shadow:0 4px 24px rgba(0,0,0,0.12);">
    <h2 style="color:#1a2744;">Login</h2>
    
    <% 
        String error = (String) session.getAttribute("error");
        String success = (String) session.getAttribute("success");
        if (error != null) { %><p style="color:red;"><%=error%></p><% session.removeAttribute("error"); }
        if (success != null) { %><p style="color:green;"><%=success%></p><% session.removeAttribute("success"); }
    %>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <input type="hidden" name="action" value="login">
        <label>Username / Student Number</label><br>
        <input type="text" name="username" required style="width:100%; padding:10px; margin:8px 0 16px;"><br>
        <label>Password</label><br>
        <input type="password" name="password" required style="width:100%; padding:10px; margin:8px 0 16px;"><br>
        <button type="submit" class="btn btn-primary" style="width:100%; padding:12px;">Login</button>
    </form>

    <p style="margin-top:16px;">No account? <a href="${pageContext.request.contextPath}/register">Register</a></p>
    <p><a href="${pageContext.request.contextPath}/index.jsp">Back to Home</a></p>
    <hr>
    <small>Test admin: admin / admin123</small>
</div>
</body>
</html>