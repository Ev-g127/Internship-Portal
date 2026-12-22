<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Applications - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .badge { padding:4px 10px; border-radius:12px; font-size:0.75rem; font-weight:600; text-transform:uppercase; }
        .badge-pending { background:#fff3cd; color:#856404; }
        .badge-approved { background:#d4edda; color:#155724; }
        .badge-rejected { background:#f8d7da; color:#721c24; }
        table { width:100%; border-collapse:collapse; background:white; border-radius:8px; overflow:hidden; box-shadow:0 2px 8px rgba(0,0,0,0.08); }
        th, td { padding:12px 14px; text-align:left; border-bottom:1px solid #e8ecf4; }
        th { background:#1a2744; color:white; }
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
            <a href="${pageContext.request.contextPath}/student/internships">Browse Internships</a>
            <a href="${pageContext.request.contextPath}/student/applications" class="active">My Applications</a>
        </nav>
        
        <main>
            <h2>My Applications</h2>
            
            <c:if test="${empty applications}">
                <div class="card" style="text-align:center; padding:30px;">
                    <p>You haven't applied to any internships yet.</p>
                    <a href="${pageContext.request.contextPath}/student/internships" class="btn btn-primary">Browse Internships</a>
                </div>
            </c:if>
            
            <c:if test="${not empty applications}">
                <div class="application-list">
                    <table>
                        <thead>
                            <tr>
                                <th>Internship</th>
                                <th>Company</th>
                                <th>Applied Date</th>
                                <th>Status</th>
                                <th>Feedback</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="app" items="${applications}">
                                <tr>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty app.internshipTitle}">${app.internshipTitle}</c:when>
                                            <c:otherwise>ID: ${app.internshipId}</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${not empty app.companyName ? app.companyName : '-'}</td>
                                    <td>${app.applicationDate}</td>
                                    <td>
                                        <span class="badge badge-${fn:toLowerCase(app.status)}">
                                            ${app.status}
                                        </span>
                                    </td>
                                    <td>${not empty app.adminFeedback ? app.adminFeedback : '-'}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
        </main>
    </div>
</body>
</html>