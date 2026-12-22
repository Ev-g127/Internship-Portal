<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Internship</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h2>Create New Internship</h2>
    <form action="create-internship" method="post" class="card">
        <input type="text" name="title" placeholder="Title" required><br><br>
        <input type="text" name="company" placeholder="Company" required><br><br>
        <textarea name="description" placeholder="Description" required></textarea><br><br>
        <button type="submit" class="btn btn-primary">Create</button>
        <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="btn">Cancel</a>
    </form>
</div>
</body>
</html>