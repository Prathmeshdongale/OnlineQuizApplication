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
  <title>Quiz Result - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
  <div class="navbar-brand"><span>&#127979;</span> QuizMaster</div>
  <div class="navbar-links">
    <a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/student/history">History</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
  </div>
</nav>

<div class="page-wrapper medium">

  <!-- Result Banner -->
  <c:set var="passed" value="${attempt.percentage >= 50}" />
  <div class="result-banner ${passed ? 'pass' : 'fail'} fade-in">
    <div class="score-circle">
      <span class="score-num">${attempt.score}</span>
      <span class="score-denom">/ ${attempt.totalQuestions}</span>
    </div>
    <h2>${passed ? '&#127881; Congratulations!' : '&#128532; Better Luck Next Time'}</h2>
    <p>${attempt.quizTitle}</p>

    <div class="result-stats">
      <div class="rs-item">
        <div class="rs-val">${attempt.score}</div>
        <div class="rs-label">Correct</div>
      </div>
      <div class="rs-item">
        <div class="rs-val">${attempt.totalQuestions - attempt.score}</div>
        <div class="rs-label">Incorrect</div>
      </div>
      <div class="rs-item">
        <div class="rs-val">
          <c:out value="${attempt.percentage}" />%
        </div>
        <div class="rs-label">Score %</div>
      </div>
    </div>
  </div>

  <!-- Action Buttons -->
  <div style="display:flex; gap:1rem; justify-content:center; margin-bottom:2rem; flex-wrap:wrap;">
    <a href="${pageContext.request.contextPath}/student/dashboard" class="btn btn-primary">
      &#127381; Try Another Quiz
    </a>
    <a href="${pageContext.request.contextPath}/student/history" class="btn btn-secondary">
      &#128203; View History
    </a>
  </div>

  <!-- Detailed Review -->
  <div class="section-title">&#128270; Answer Review</div>
  <c:forEach var="d" items="${details}" varStatus="status">
    <div class="question-review ${d.correct ? 'correct' : 'incorrect'} fade-in">
      <div class="q-num">Question ${status.index + 1}
        &nbsp;
        <c:choose>
          <c:when test="${d.correct}"><span class="badge badge-success">&#10003; Correct</span></c:when>
          <c:otherwise><span class="badge badge-danger">&#10007; Incorrect</span></c:otherwise>
        </c:choose>
      </div>
      <div class="q-text">${d.questionText}</div>

      <div style="margin-top:0.75rem; font-size:0.88rem;">
        <div style="margin-bottom:0.3rem;">
          <strong>Options:</strong>
          A) ${d.optionA} &nbsp;&nbsp;
          B) ${d.optionB} &nbsp;&nbsp;
          C) ${d.optionC} &nbsp;&nbsp;
          D) ${d.optionD}
        </div>
        <div class="q-answers">
          <div class="q-answer-item">
            <span class="label">Your answer:</span>
            <span style="color:${d.correct ? '#2E7D32' : '#C62828'}; font-weight:700;">
              <c:choose>
                <c:when test="${empty d.selectedOption}">Not answered</c:when>
                <c:otherwise>${d.selectedOption}</c:otherwise>
              </c:choose>
            </span>
          </div>
          <div class="q-answer-item">
            <span class="label">Correct answer:</span>
            <span style="color:#2E7D32; font-weight:700;">${d.correctOption}</span>
          </div>
        </div>
      </div>
    </div>
  </c:forEach>

</div>

<div class="footer">&copy; 2024 QuizMaster &mdash; Online Quiz Application</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
