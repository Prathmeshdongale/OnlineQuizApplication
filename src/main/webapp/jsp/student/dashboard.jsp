<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.quiz.model.Student" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
  <div class="navbar-brand"><span>&#127979;</span> QuizMaster</div>
  <div style="display:flex;align-items:center;gap:1rem;">
    <span class="navbar-user">Hello, <%= student.getFullName() %>!</span>
    <div class="navbar-links">
      <a href="${pageContext.request.contextPath}/student/dashboard" class="active">Dashboard</a>
      <a href="${pageContext.request.contextPath}/student/history">History</a>
      <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
  </div>
</nav>

<div class="page-wrapper">
  <!-- Header -->
  <div class="page-header fade-in">
    <div>
      <h1>&#127381; Available Quizzes</h1>
      <p>Select a quiz below to test your knowledge</p>
    </div>
    <a href="${pageContext.request.contextPath}/student/history" class="btn btn-secondary">
      &#128203; My History
    </a>
  </div>

  <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger">${error}</div>
  <% } %>

  <!-- Quiz Grid -->
  <c:choose>
    <c:when test="${empty quizzes}">
      <div class="empty-state fade-in">
        <div class="empty-icon">&#128196;</div>
        <h3>No Quizzes Available</h3>
        <p>Check back later — the admin will add quizzes soon.</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="quiz-grid">
        <c:forEach var="quiz" items="${quizzes}">
          <div class="quiz-card fade-in">
            <div class="quiz-card-header">
              <h3>${quiz.title}</h3>
            </div>
            <div class="quiz-card-body">
              <p class="quiz-description">${quiz.description}</p>
              <div class="quiz-meta" style="margin-top:1rem;">
                <span>&#10067; ${quiz.totalQuestions} Questions</span>
                <span>&#9201; ${quiz.timeLimitMinutes} Minutes</span>
              </div>
            </div>
            <div class="quiz-card-footer">
              <a href="${pageContext.request.contextPath}/student/take-quiz?quizId=${quiz.id}"
                 class="btn btn-primary btn-block">
                &#9654; Start Quiz
              </a>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<div class="footer">&copy; 2024 QuizMaster &mdash; Online Quiz Application</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
