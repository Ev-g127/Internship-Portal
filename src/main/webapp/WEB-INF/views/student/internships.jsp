<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Internships</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .internship-grid { display:grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap:20px; }
        .internship-card { background:white; padding:20px; border-radius:10px; box-shadow:0 2px 10px rgba(0,0,0,0.08); }
        .internship-card h3 { margin:0 0 8px; color:#1a2744; }
        .internship-card p { margin:6px 0; color:#4a4a6a; font-size:0.9rem; }
        .badge-loc { background:#e8ecf4; padding:4px 8px; border-radius:6px; font-size:0.75rem; }
    </style>
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Internship Portal</h1>
        <div class="user-info">
            <span>Welcome, ${sessionScope.user.fullName}</span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
        </div>
    </header>
    
    <nav class="nav">
        <a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/student/internships" class="active">Browse Internships</a>
        <a href="${pageContext.request.contextPath}/student/applications">My Applications</a>
    </nav>
    
    <main>
        <h2>Available Internships</h2>
        
        <c:if test="${not empty sessionScope.success}">
            <div class="alert alert-success" style="background:#d4edda; padding:12px; border-radius:6px; margin-bottom:16px;">${sessionScope.success}</div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="alert alert-danger" style="background:#f8d7da; padding:12px; border-radius:6px; margin-bottom:16px;">${sessionScope.error}</div>
            <c:remove var="error" scope="session"/>
        </c:if>
        
        <c:if test="${empty internships}">
            <div class="card"><p>No internships available at the moment.</p></div>
        </c:if>

        <c:if test="${not empty internships}">
            <div class="internship-grid">
                <c:forEach var="internship" items="${internships}">
                    <div class="internship-card">
                        <h3><c:out value="${internship.title}"/></h3>
                        <p><strong>Company:</strong> <c:out value="${internship.company}"/></p>
                        <p><span class="badge-loc"><c:out value="${internship.location}"/></span></p>
                        <p><c:out value="${fn:substring(internship.description,0,120)}"/>...</p>
                        <p><strong>Requirements:</strong> <c:out value="${internship.requirements}"/></p>
                        <p style="font-size:0.8rem; color:#888;">Posted: ${internship.postedDate}</p>
                        <div style="margin-top:12px;">
                            <!-- CORRECT FLOW: Go to apply page, not show huge form here -->
                            <a href="${pageContext.request.contextPath}/student/apply?internshipId=${internship.id}" class="btn btn-primary" style="text-decoration:none; padding:8px 16px;">Apply Now</a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </main>
</div>
</body>
</html>