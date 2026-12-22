<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%
    com.ip302.assignment.model.User user = (com.ip302.assignment.model.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    if (!"ADMIN".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/student/dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .stats-grid { display:grid; grid-template-columns: repeat(3, 1fr); gap:16px; margin:20px 0; }
        .stat-card { background:white; padding:18px; border-radius:10px; box-shadow:0 2px 8px rgba(0,0,0,0.08); text-align:center; }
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
            <h1>Internship Portal - Admin</h1>
            <div class="user-info">
                <span>Welcome, ${sessionScope.user.fullName} (Admin)</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
            </div>
        </header>
        
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/applications">All Applications</a>
            <a href="${pageContext.request.contextPath}/admin/internships">Manage Internships</a>
        </nav>
        
        <main>
            <h2>Admin Dashboard</h2>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <h3>Total Internships</h3>
                    <div class="stat-number">${totalInternships != null ? totalInternships : 0}</div>
                </div>
                <div class="stat-card">
                    <h3>Total Applications</h3>
                    <div class="stat-number">${totalApplications != null ? totalApplications : 0}</div>
                </div>
                <div class="stat-card">
                    <h3>Pending Applications</h3>
                    <div class="stat-number">${pendingCount != null ? pendingCount : (pendingApplications != null ? pendingApplications : 0)}</div>
                </div>
            </div>
            
            <div class="card">
                <h3>Recent Applications</h3>
                <c:choose>
                    <c:when test="${empty recentApplications}">
                        <p>No applications submitted yet.</p>
                    </c:when>
                    <c:otherwise>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>Internship</th>
                                    <th>Status</th>
                                    <th>Date</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="app" items="${recentApplications}">
                                    <tr>
                                        <td>${not empty app.studentFullName ? app.studentFullName : app.studentNumber}</td>
                                        <td>${not empty app.internshipTitle ? app.internshipTitle : app.internshipId}</td>
                                        <td><span class="badge badge-${fn:toLowerCase(app.status)}">${app.status}</span></td>
                                        <td>${app.applicationDate}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        <div style="margin-top:12px;">
                            <a href="${pageContext.request.contextPath}/admin/applications">View All Applications</a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="card">
                <h3>Quick Actions</h3>
                <a href="${pageContext.request.contextPath}/admin/internships" class="btn btn-primary">Manage Internships</a>
            </div>
        </main>
    </div>
</body>
</html>