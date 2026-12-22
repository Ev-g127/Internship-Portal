<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .stats-grid { display:grid; grid-template-columns: repeat(4, 1fr); gap:16px; margin:20px 0; }
        .stat-card { background:white; padding:18px; border-radius:10px; box-shadow:0 2px 8px rgba(0,0,0,0.08); text-align:center; }
        .stat-card h3 { margin:0 0 8px; font-size:0.9rem; color:#4a4a6a; }
        .stat-number { font-size:2rem; font-weight:700; color:#1a2744; }
        .badge { padding:4px 10px; border-radius:12px; font-size:0.75rem; font-weight:600; text-transform:uppercase; }
        .badge-pending { background:#fff3cd; color:#856404; }
        .badge-approved { background:#d4edda; color:#155724; }
        .badge-rejected { background:#f8d7da; color:#721c24; }
        .table { width:100%; border-collapse:collapse; background:white; border-radius:8px; overflow:hidden; box-shadow:0 2px 8px rgba(0,0,0,0.08); }
        .table th, .table td { padding:12px 14px; text-align:left; border-bottom:1px solid #e8ecf4; }
        .table th { background:#1a2744; color:white; }
    </style>
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Internship Portal</h1>
        <div class="user-info">
            <span>Welcome, <c:out value="${sessionScope.user.fullName}"/></span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
        </div>
    </header>

    <nav class="nav">
        <a href="${pageContext.request.contextPath}/student/dashboard" class="active">Dashboard</a>
        <a href="${pageContext.request.contextPath}/student/internships">Browse Internships</a>
        <a href="${pageContext.request.contextPath}/student/applications">My Applications</a>
    </nav>

    <main>
        <h2>Student Dashboard</h2>

        <div class="stats-grid">
            <div class="stat-card">
                <h3>Available Internships</h3>
                <div class="stat-number">${totalInternships != null ? totalInternships : 0}</div>
            </div>
            <div class="stat-card">
                <h3>My Applications</h3>
                <div class="stat-number">${totalApplications != null ? totalApplications : 0}</div>
            </div>
            <div class="stat-card">
                <h3>Pending</h3>
                <div class="stat-number">${pendingCount != null ? pendingCount : 0}</div>
            </div>
            <div class="stat-card">
                <h3>Approved</h3>
                <div class="stat-number">${approvedCount != null ? approvedCount : 0}</div>
            </div>
        </div>

        <div class="card">
            <h3>My Recent Applications</h3>
            <c:choose>
                <c:when test="${empty applications}">
                    <p>You have not applied yet. <a href="${pageContext.request.contextPath}/student/internships">Browse now</a></p>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Internship</th>
                                <th>Company</th>
                                <th>Status</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="app" items="${applications}" end="4">
                                <tr>
                                    <td>${not empty app.internshipTitle ? app.internshipTitle : app.internshipId}</td>
                                    <td>${not empty app.companyName ? app.companyName : '-'}</td>
                                    <td><span class="badge badge-${fn:toLowerCase(app.status)}">${app.status}</span></td>
                                    <td>${app.applicationDate}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <c:if test="${fn:length(applications) > 5}">
                        <div style="margin-top:12px;">
                            <a href="${pageContext.request.contextPath}/student/applications">View All Applications</a>
                        </div>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="card">
            <h3>Quick Actions</h3>
            <a href="${pageContext.request.contextPath}/student/internships" class="btn btn-primary">Browse Internships</a>
            <a href="${pageContext.request.contextPath}/student/applications" class="btn btn-secondary">My Applications</a>
        </div>
    </main>
</div>
</body>
</html>