<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Apply - ${internship.title}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .card { background:white; padding:24px; border-radius:10px; box-shadow:0 2px 8px rgba(0,0,0,0.08); max-width:700px; margin:20px auto; }
        input, textarea { width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box; }
        textarea { height:120px; }
        .info { background:#e8ecf4; padding:12px; border-radius:6px; margin-bottom:16px; }
    </style>
</head>
<body>
<div class="container">
    <header class="header"><h1>Apply for Internship</h1><a href="${pageContext.request.contextPath}/student/internships">Back</a></header>
    <main>
        <div class="card">
            <div class="info">
                <h3><c:out value="${internship.title}"/></h3>
                <p><strong>Company:</strong> <c:out value="${internship.company}"/></p>
                <p><strong>Location:</strong> <c:out value="${internship.location}"/></p>
            </div>
            <c:if test="${not empty error}"><div style="background:#f8d7da; padding:10px; border-radius:6px; margin-bottom:12px;">${error}</div></c:if>

            <form method="post" action="${pageContext.request.contextPath}/student/apply" enctype="multipart/form-data">
                <input type="hidden" name="internshipId" value="${internship.id}">
                
                <label>Cover Letter *</label><br>
                <textarea name="coverLetter" required>${param.coverLetter}</textarea>
                <br><br>

                <label>Upload CV (PDF) *</label><br>
                <input type="file" name="cvFile" accept=".pdf" required>
                <br><br>
                
                <button type="submit" class="btn btn-primary" style="padding:10px 20px; background:#007bff; color:white; border:none; border-radius:6px;">Submit Application</button>
            </form>
        </div>
    </main>
</div>
</body>
</html>