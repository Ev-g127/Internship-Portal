<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Security check - only ADMIN allowed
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
    <title>Admin Dashboard - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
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
            <a href="${pageContext.request.contextPath}/admin/admin-dashboard" class="active">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/applications">All Applications</a>
            <a href="${pageContext.request.contextPath}/admin/internships">Manage Internships</a>
        </nav>
        
        <main>
            <h2>Admin Dashboard</h2>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <h3>Total Internships</h3>
                    <div class="stat-number">${totalInternships}</div>
                </div>
                <div class="stat-card">
                    <h3>Total Applications</h3>
                    <div class="stat-number">${totalApplications}</div>
                </div>
                <div class="stat-card">
                    <h3>Pending Applications</h3>
                    <div class="stat-number">${pendingApplications}</div>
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
                                        <td><c:out value="${app.studentFullName}"/></td>
                                        <td><c:out value="${app.internshipTitle}"/></td>
                                        <td><span class="badge badge-${app.status}"><c:out value="${app.status}"/></span></td>
                                        <td><c:out value="${app.applicationDate}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        <a href="${pageContext.request.contextPath}/admin/applications">View All Applications</a>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="card">
                <h3>Quick Actions</h3>
                <a href="${pageContext.request.contextPath}/admin/internships" class="btn btn-primary">Manage Internships</a>
                <a href="${pageContext.request.contextPath}/admin/applications" class="btn btn-secondary">View Applications</a>
            </div>
        </main>
    </div>
</body>
</html>