<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<html>
<head>
    <title>Manage Internships - Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .card { background:white; padding:20px; border-radius:10px; margin:16px 0; box-shadow:0 2px 8px rgba(0,0,0,0.08); }
        .form-grid { display:grid; grid-template-columns:1fr 1fr; gap:12px; }
        .form-grid .full { grid-column: 1 / -1; }
        input, textarea { width:100%; padding:10px 12px; border:1px solid #ccc; border-radius:6px; box-sizing:border-box; font-family:inherit; }
        textarea { height:90px; resize:vertical; }
        table { width:100%; border-collapse:collapse; }
        th, td { padding:10px 12px; border-bottom:1px solid #e8ecf4; text-align:left; }
        th { background:#1a2744; color:white; }
        .btn-danger { background:#dc3545; color:white; padding:6px 10px; border-radius:4px; text-decoration:none; font-size:0.8rem; }
        .btn-primary { background:#007bff; color:white; padding:8px 14px; border-radius:6px; border:none; cursor:pointer; }
    </style>
</head>
<body>
    <div class="container">
        <header class="header">
            <h1>Admin Panel</h1>
            <div class="user-info">
                <span>Admin: ${sessionScope.user.fullName}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-secondary">Logout</a>
            </div>
        </header>
        <nav class="nav">
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/internships" class="active">Manage Internships</a>
            <a href="${pageContext.request.contextPath}/admin/applications">Applications</a>
        </nav>
        <main>
            <h2>Manage Internships</h2>

            <c:if test="${not empty sessionScope.success}">
                <div style="background:#d4edda; padding:12px; border-radius:6px; margin-bottom:12px;">${sessionScope.success}</div>
                <c:remove var="success" scope="session"/>
            </c:if>
            <c:if test="${not empty sessionScope.error}">
                <div style="background:#f8d7da; padding:12px; border-radius:6px; margin-bottom:12px;">${sessionScope.error}</div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <div class="card">
                <h3>Add New Internship</h3>
                <form method="post" action="${pageContext.request.contextPath}/admin/internships">
                    <div class="form-grid">
                        <input type="text" name="title" placeholder="Title *" required>
                        <input type="text" name="company" placeholder="Company *" required>
                        <input type="text" name="location" placeholder="Location *" required class="full">
                        <textarea name="description" placeholder="Description *" required class="full"></textarea>
                        <textarea name="requirements" placeholder="Requirements *" required class="full"></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary" style="margin-top:12px;">Add Internship</button>
                    <a href="${pageContext.request.contextPath}/admin/internships/create" class="btn btn-secondary" style="text-decoration:none; padding:8px 14px; margin-left:8px;">Use Full Form</a>
                </form>
            </div>

            <div class="card">
                <h3>All Internships (${fn:length(internships)})</h3>
                <c:if test="${empty internships}">
                    <p>No internships created yet.</p>
                </c:if>
                <c:if test="${not empty internships}">
                <table class="table">
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Company</th>
                        <th>Location</th>
                        <th>Action</th>
                    </tr>
                    <c:forEach var="intern" items="${internships}">
                        <tr>
                            <td>${intern.id}</td>
                            <td><c:out value="${intern.title}"/></td>
                            <td><c:out value="${intern.company}"/></td>
                            <td><c:out value="${intern.location}"/></td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/admin/internships" style="display:inline;" onsubmit="return confirm('Delete this internship?')">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${intern.id}">
                                    <button type="submit" class="btn-danger">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
                </c:if>
            </div>
        </main>
    </div>
</body>
</html>