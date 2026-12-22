<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Applications - Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .badge { padding:4px 10px; border-radius:12px; font-size:0.75rem; font-weight:600; text-transform:uppercase; }
        .badge-pending { background:#fff3cd; color:#856404; }
        .badge-approved { background:#d4edda; color:#155724; }
        .badge-rejected { background:#f8d7da; color:#721c24; }
        table { width:100%; border-collapse:collapse; background:white; border-radius:8px; overflow:hidden; box-shadow:0 2px 8px rgba(0,0,0,0.08); }
        th, td { padding:12px 14px; text-align:left; border-bottom:1px solid #e8ecf4; font-size:0.9rem; }
        th { background:#1a2744; color:white; }
        .btn-sm { padding:4px 10px; font-size:0.8rem; text-decoration:none; border-radius:4px; margin-right:4px; }
        .btn-success { background:#28a745; color:white; }
        .btn-danger { background:#dc3545; color:white; }
        .btn-primary { background:#007bff; color:white; }
    </style>
</head>
<body>
    <div class="container">
        <header class="header">
            <h1>All Applications</h1>
            <div class="user-info">
                <span>Admin: ${sessionScope.user.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
            </div>
        </header>
        
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/applications" class="active">Applications</a>
            <a href="${pageContext.request.contextPath}/admin/internships">Manage Internships</a>
        </nav>
        
        <main>
            <h2>All Applications</h2>
            
            <c:if test="${empty applications}">
                <div class="card">
                    <p>No applications submitted yet.</p>
                </div>
            </c:if>
            
            <c:if test="${not empty applications}">
                <div class="application-list">
                    <table>
                        <thead>
                            <tr>
                                <th>Student</th>
                                <th>Internship</th>
                                <th>Company</th>
                                <th>Status</th>
                                <th>Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="app" items="${applications}">
                                <tr>
                                    <td>${not empty app.studentFullName ? app.studentFullName : app.studentNumber}</td>
                                    <td>${not empty app.internshipTitle ? app.internshipTitle : app.internshipId}</td>
                                    <td>${not empty app.companyName ? app.companyName : '-'}</td>
                                    <td><span class="badge badge-${fn:toLowerCase(app.status)}">${app.status}</span></td>
                                    <td>${app.applicationDate}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/application-detail?id=${app.id}" class="btn btn-sm btn-primary">View</a>
                                        <c:if test="${app.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/admin/applications?action=approve&id=${app.id}" class="btn btn-sm btn-success">Approve</a>
                                            <a href="${pageContext.request.contextPath}/admin/applications?action=reject&id=${app.id}" class="btn btn-sm btn-danger">Reject</a>
                                        </c:if>
                                    </td>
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