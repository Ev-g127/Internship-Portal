<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container" style="max-width:450px; margin:40px auto; background:white; padding:30px; border-radius:12px; box-shadow:0 4px 24px rgba(0,0,0,0.12);">
    <h2 style="color:#1a2744;">Student Registration</h2>

    <%
        String error = (String) session.getAttribute("error");
        java.util.List<String> errors = (java.util.List<String>) session.getAttribute("errors");
        if (error != null) { %><p style="color:red;"><%=error%></p><% session.removeAttribute("error"); }
        if (errors != null) { for(String e: errors){ %><p style="color:red;"><%=e%></p><% } session.removeAttribute("errors"); }
    %>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <input type="hidden" name="action" value="register">
        <input type="text" name="studentNumber" placeholder="Student Number" required style="width:100%; padding:10px; margin:6px 0;"><br>
        <input type="text" name="fullName" placeholder="Full Name" required style="width:100%; padding:10px; margin:6px 0;"><br>
        <input type="email" name="email" placeholder="Email" required style="width:100%; padding:10px; margin:6px 0;"><br>
        <input type="password" name="password" placeholder="Password" required style="width:100%; padding:10px; margin:6px 0;"><br>
        <input type="password" name="confirmPassword" placeholder="Confirm Password" required style="width:100%; padding:10px; margin:6px 0;"><br>
        <button type="submit" class="btn btn-primary" style="width:100%; padding:12px; margin-top:10px;">Register</button>
    </form>

    <p style="margin-top:16px;"><a href="${pageContext.request.contextPath}/login">Already have account? Login</a></p>
</div>
</body>
</html>