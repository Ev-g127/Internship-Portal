<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // Security check - if not logged in, kick back to login
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - Internship Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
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
            <a href="${pageContext.request.contextPath}/student/dashboard" class="active">Dashboard</a>
            <a href="${pageContext.request.contextPath}/student/internships">Browse Internships</a>
            <a href="${pageContext.request.contextPath}/student/applications">My Applications</a>
        </nav>
        
        <main>
            <h2>My Applications</h2>
            
            <c:if test="${empty applications}">
                <div class="card">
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
                                <th>Applied</th>
                                <th>Status</th>
                                <th>Feedback</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="app" items="${applications}">
                                <tr>
                                    <td>
                                        <c:forEach var="internship" items="${internships}">
                                            <c:if test="${internship.id == app.internshipId}">
                                                ${internship.title}
                                            </c:if>
                                        </c:forEach>
                                    </td>
                                    <td>
                                        <c:forEach var="internship" items="${internships}">
                                            <c:if test="${internship.id == app.internshipId}">
                                                ${internship.company}
                                            </c:if>
                                        </c:forEach>
                                    </td>
                                    <td>${app.applicationDate}</td>
                                    <td><span class="badge badge-${app.status.toLowerCase()}">${app.statusDisplay}</span></td>
                                    <td>${app.adminFeedback != null ? app.adminFeedback : '-'}</td>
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