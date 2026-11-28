<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.quiz.model.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) { response.sendRedirect(request.getContextPath() + "/admin/login"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
  <div class="navbar-brand"><span>&#9881;</span> QuizMaster Admin</div>
  <div style="display:flex;align-items:center;gap:1rem;">
    <span class="navbar-user">Welcome, <%= admin.getUsername() %>!</span>
    <div class="navbar-links">
      <a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard</a>
      <a href="${pageContext.request.contextPath}/admin/logout">Logout</a>
    </div>
  </div>
</nav>

<div class="page-wrapper">

  <!-- Header -->
  <div class="page-header fade-in">
    <div>
      <h1>&#128202; Admin Dashboard</h1>
      <p>Manage quizzes and questions</p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/quiz?action=add" class="btn btn-primary">
      &#43; Add New Quiz
    </a>
  </div>

  <!-- Stats -->
  <div class="stats-grid fade-in">
    <div class="stat-card">
      <div class="stat-icon">&#127979;</div>
      <div class="stat-value">${quizzes.size()}</div>
      <div class="stat-label">Total Quizzes</div>
    </div>
  </div>

  <!-- Quiz Table -->
  <div class="card fade-in">
    <div class="card-header">
      <h3>&#127979; All Quizzes</h3>
      <a href="${pageContext.request.contextPath}/admin/quiz?action=add" class="btn btn-sm"
         style="background:rgba(255,255,255,0.2);color:white;">&#43; Add Quiz</a>
    </div>
    <c:choose>
      <c:when test="${empty quizzes}">
        <div class="card-body">
          <div class="empty-state">
            <div class="empty-icon">&#128196;</div>
            <h3>No quizzes yet</h3>
            <p>Click "Add New Quiz" to create your first quiz.</p>
          </div>
        </div>
      </c:when>
      <c:otherwise>
        <div class="table-wrapper">
          <table>
            <thead>
              <tr>
                <th>#</th>
                <th>Quiz Title</th>
                <th>Description</th>
                <th>Time Limit</th>
                <th>Questions</th>
                <th>Created</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="quiz" items="${quizzes}" varStatus="status">
                <tr>
                  <td>${status.index + 1}</td>
                  <td><strong>${quiz.title}</strong></td>
                  <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">
                    ${quiz.description}
                  </td>
                  <td>${quiz.timeLimitMinutes} min</td>
                  <td>
                    <span class="badge badge-info">${quiz.totalQuestions}</span>
                  </td>
                  <td style="font-size:0.82rem;color:#78909C;">${quiz.createdAt}</td>
                  <td>
                    <div class="action-buttons">
                      <a href="${pageContext.request.contextPath}/admin/question?action=list&quizId=${quiz.id}"
                         class="btn btn-sm btn-primary">&#10067; Questions</a>
                      <a href="${pageContext.request.contextPath}/admin/quiz?action=edit&id=${quiz.id}"
                         class="btn btn-sm btn-warning">&#9998; Edit</a>
                      <a href="${pageContext.request.contextPath}/admin/quiz?action=delete&id=${quiz.id}"
                         class="btn btn-sm btn-danger confirm-delete">&#128465; Delete</a>
                    </div>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </div>

</div>

<div class="footer">&copy; 2024 QuizMaster Admin Panel</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
