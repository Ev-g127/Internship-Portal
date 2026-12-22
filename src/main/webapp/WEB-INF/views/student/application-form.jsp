<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Internship</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header class="header">
            <h1>Apply for Internship</h1>
            <div class="user-info">
                <span>Welcome, ${sessionScope.user.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
            </div>
        </header>
        
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/student/internships">Browse Internships</a>
            <a href="${pageContext.request.contextPath}/student/applications">My Applications</a>
        </nav>
        
        <main>
            <div class="card">
                <h2>Apply for Internship</h2>
                
                <c:if test="${not empty sessionScope.error}">
                    <div class="alert alert-danger">${sessionScope.error}</div>
                    <c:remove var="error" scope="session" />
                </c:if>
                
                <c:if test="${not empty sessionScope.errors}">
                    <div class="alert alert-danger">
                        <ul>
                            <c:forEach var="err" items="${sessionScope.errors}">
                                <li>${err}</li>
                            </c:forEach>
                        </ul>
                    </div>
                    <c:remove var="errors" scope="session" />
                </c:if>
                
                <c:if test="${not empty internship}">
                    <div style="background: #f8f9fc; padding: 16px; border-radius: 8px; margin-bottom: 20px; border-left:4px solid #1a2744;">
                        <h3 style="margin-top:0;">${internship.title}</h3>
                        <p><strong>Company:</strong> ${internship.company}</p>
                        <p><strong>Location:</strong> ${internship.location}</p>
                        <p><strong>Description:</strong> ${internship.description}</p>
                        <p><strong>Requirements:</strong> ${internship.requirements}</p>
                    </div>
                </c:if>
                
                <!-- FIXED FORM WITH STUDENT DETAILS BEFORE CV -->
                <form action="${pageContext.request.contextPath}/student/apply" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="internshipId" value="${internship.id}">

                    <h3 style="color:#1a2744; margin-top:0;">1. Student Details</h3>
                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
                        <div class="form-group">
                            <label for="fullName">Full Name *</label>
                            <input type="text" id="fullName" name="fullName" value="${sessionScope.user.fullName}" required>
                        </div>
                        <div class="form-group">
                            <label for="studentNumber">Student Number *</label>
                            <input type="text" id="studentNumber" name="studentNumber" value="${sessionScope.user.studentNumber}" readonly style="background:#f0f0f0;">
                        </div>
                        <div class="form-group">
                            <label for="email">Email *</label>
                            <input type="email" id="email" name="email" value="${sessionScope.user.email}" required>
                        </div>
                        <div class="form-group">
                            <label for="phone">Phone Number *</label>
                            <input type="tel" id="phone" name="phone" value="${sessionScope.user.phoneNumber}" required placeholder="e.g. 0812345678">
                        </div>
                    </div>

                    <h3 style="color:#1a2744; margin-top:24px;">2. Application Details</h3>
                    <div class="form-group">
                        <label for="coverLetter">Cover Letter / Motivation *</label>
                        <textarea id="coverLetter" name="coverLetter" rows="6" required placeholder="Explain why you're interested in this position and why you are a good fit...">${application.coverLetter}</textarea>
                        <small class="text-muted">Min 50 characters</small>
                    </div>
                    
                    <h3 style="color:#1a2744; margin-top:24px;">3. Attach CV</h3>
                    <div class="form-group">
                        <label for="cvFile">Upload CV (PDF only, max 2MB) *</label>
                        <input type="file" id="cvFile" name="cvFile" accept=".pdf" required>
                        <small class="text-muted">Only PDF files up to 2MB are accepted</small>
                    </div>
                    
                    <div style="margin-top:24px;">
                        <button type="submit" class="btn btn-primary">Submit Application</button>
                        <a href="${pageContext.request.contextPath}/student/internships" class="btn btn-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>