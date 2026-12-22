<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><title>My Applications</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head>
<body>
<div class="container">
    <header class="header"><h1>Internship Portal</h1>
        <div class="user-info"><span>${sessionScope.user.fullName}</span> <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a></div>
    </header>
    <nav class="nav">
        <a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/student/internships">Browse Internships</a>
        <a href="${pageContext.request.contextPath}/student/applications" class="active">My Applications</a>
    </nav>
    <main>
        <h2>My Applications</h2>
        <c:if test="${empty applications}"><div class="card"><p>No applications yet.</p></div></c:if>
        <c:if test="${not empty applications}">
            <div class="card">
            <table class="table" style="width:100%">
                <tr><th>Internship</th><th>Company</th><th>Status</th><th>Date</th></tr>
                <c:forEach var="app" items="${applications}">
                    <tr>
                        <td><c:out value="${app.internshipTitle}"/></td>
                        <td><c:out value="${app.companyName}"/></td>
                        <td><c:out value="${app.status}"/></td>
                        <td><c:out value="${app.applicationDate}"/></td>
                    </tr>
                </c:forEach>
            </table>
            </div>
        </c:if>
    </main>
</div>
</body>
</html>