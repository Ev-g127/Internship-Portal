<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Application Detail - Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .grid-2 { display:grid; grid-template-columns:1fr 1fr; gap:24px; }
        .form-group { margin-bottom:14px; }
        .form-group label { display:block; font-weight:600; margin-bottom:6px; }
        .form-group select, .form-group textarea { width:100%; padding:8px 12px; border:1px solid #ccc; border-radius:6px; }
    </style>
</head>
<body>
    <div class="container">
        <header class="header">
            <h1>Application Detail</h1>
            <div class="user-info">
                <span>Admin: ${sessionScope.user.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
            </div>
        </header>
        
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/applications" class="active">Applications</a>
            <a href="${pageContext.request.contextPath}/admin/internships">Manage Internships</a>
            <a href="${pageContext.request.contextPath}/admin/internships/create">Create Internship</a>
        </nav>
        
        <main>
            <c:if test="${empty application}">
                <div class="card"><p>Application not found.</p></div>
            </c:if>

            <c:if test="${not empty application}">
            <div class="card">
                <h3>Application #${application.id}</h3>
                
                <div class="grid-2">
                    <div>
                        <h4>Student Information</h4>
                        <p><strong>Student Number:</strong> ${application.studentNumber}</p>
                        <p><strong>Student Name:</strong> ${not empty application.studentFullName ? application.studentFullName : application.studentNumber}</p>
                        <p><strong>Application Date:</strong> ${application.applicationDate}</p>
                        <p><strong>Internship:</strong> ${not empty application.internshipTitle ? application.internshipTitle : application.internshipId}</p>
                        <p><strong>Company:</strong> ${application.companyName}</p>
                        <p><strong>Current Status:</strong> ${application.status}</p>
                        <p><strong>Cover Letter:</strong></p>
                        <div style="background:#f8f9fc; padding:12px; border-radius:6px; border-left:3px solid #1a2744;">
                            <c:out value="${application.coverLetter}"/>
                        </div>
                    </div>
                    <div>
                        <h4>CV</h4>
                        <c:choose>
                            <c:when test="${not empty application.cvPath}">
                                <p><strong>File:</strong> ${application.cvFileName}</p>
                                <a href="${pageContext.request.contextPath}/${application.cvPath}" target="_blank" class="btn btn-sm btn-primary">Download CV</a>
                                <br><br><small style="color:#666;">${application.cvPath}</small>
                            </c:when>
                            <c:otherwise>
                                <p>No CV uploaded.</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                
                <hr style="margin:20px 0;">
                
                <h4>Update Status</h4>
                <form action="${pageContext.request.contextPath}/admin/application-detail" method="post"></form>
                    <input type="hidden" name="id" value="${application.id}">
                    <div class="form-group">
                        <label for="status">Status *</label>
                        <select id="status" name="status" required>
                            <option value="PENDING" ${application.status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                            <option value="APPROVED" ${application.status == 'APPROVED' ? 'selected' : ''}>APPROVED</option>
                            <option value="REJECTED" ${application.status == 'REJECTED' ? 'selected' : ''}>REJECTED</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="feedback">Admin Feedback</label>
                        <textarea id="feedback" name="feedback" rows="4" placeholder="Give feedback to student...">${application.adminFeedback}</textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Update Application</button>
                    <a href="${pageContext.request.contextPath}/admin/applications" class="btn btn-secondary">Back to List</a>
                </form>
            </div>
            </c:if>
        </main>
    </div>
</body>
</html>