<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Internship - Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .form-group { margin-bottom:16px; }
        .form-group label { display:block; font-weight:600; margin-bottom:6px; }
        .form-group input, .form-group textarea { width:100%; padding:10px 12px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box; }
        .form-group textarea { height:110px; resize:vertical; }
        .alert-danger { background:#f8d7da; color:#721c24; padding:12px; border-radius:6px; margin-bottom:16px; }
    </style>
</head>
<body>
    <div class="container">
        <header class="header">
            <h1>Create New Internship</h1>
            <div class="user-info">
                <span>Admin: ${sessionScope.user.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
            </div>
        </header>
        
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/applications">Applications</a>
            <a href="${pageContext.request.contextPath}/admin/internships" class="active">Manage Internships</a>
        </nav>
        
        <main>
            <div class="card">
                <c:if test="${not empty errors}">
                    <div class="alert alert-danger">
                        <ul style="margin:0; padding-left:18px;">
                            <c:forEach var="error" items="${errors}">
                                <li>${error}</li>
                            </c:forEach>
                        </ul>
                    </div>
                </c:if>
                
                <%-- FIXED ACTION: align with servlet /admin/internships/create --%>
                <form action="${pageContext.request.contextPath}/admin/internships/create" method="post">
                    <div class="form-group">
                        <label for="title">Internship Title *</label>
                        <input type="text" id="title" name="title" 
                               value="${internship.title}" required placeholder="e.g., Software Developer Intern">
                    </div>
                    
                    <div class="form-group">
                        <label for="company">Company *</label>
                        <input type="text" id="company" name="company" 
                               value="${internship.company}" required placeholder="e.g., Google">
                    </div>
                    
                    <div class="form-group">
                        <label for="location">Location *</label>
                        <input type="text" id="location" name="location" 
                               value="${internship.location}" required placeholder="e.g., Durban / Remote">
                    </div>
                    
                    <div class="form-group">
                        <label for="description">Description *</label>
                        <textarea id="description" name="description" required placeholder="Describe the internship role...">${internship.description}</textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="requirements">Requirements *</label>
                        <textarea id="requirements" name="requirements" required placeholder="e.g., Java, SQL, 2nd year+...">${internship.requirements}</textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">Create Internship</button>
                    <a href="${pageContext.request.contextPath}/admin/internships" class="btn btn-secondary">Cancel</a>
                </form>
            </div>
        </main>
    </div>
</body>
</html>