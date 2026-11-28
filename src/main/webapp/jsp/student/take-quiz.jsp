<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.quiz.model.Student" %>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    if (request.getAttribute("quiz") == null) { response.sendRedirect(request.getContextPath() + "/student/dashboard"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${quiz.title} - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
  <div class="navbar-brand"><span>&#127979;</span> QuizMaster</div>
  <span class="navbar-user" style="color:rgba(255,255,255,.85);">
    <%= student.getFullName() %> &mdash; ${quiz.title}
  </span>
</nav>

<!-- Countdown Timer -->
<div id="timer-container">
  <div class="timer-label">&#9201; Time Left</div>
  <div id="timer-display" data-seconds="${quiz.timeLimitMinutes * 60}">
    ${quiz.timeLimitMinutes}:00
  </div>
</div>

<div class="page-wrapper" style="padding-top:1rem;">
  <div class="quiz-wrapper">

    <!-- Progress Bar -->
    <div class="card" style="margin-bottom:1.5rem;">
      <div class="card-body" style="padding:1rem 1.5rem;">
        <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:0.4rem;">
          <strong style="color:#1A237E;">${quiz.title}</strong>
          <span id="progress-label" style="font-size:0.85rem;color:#78909C;"></span>
        </div>
        <div class="progress-bar-wrapper">
          <div class="progress-bar-fill" id="progress-fill" style="width:0%"></div>
        </div>
      </div>
    </div>

    <!-- Question Navigation Dots -->
    <div class="quiz-nav" id="quiz-nav">
      <c:forEach var="q" items="${questions}" varStatus="status">
        <button type="button" class="quiz-nav-btn" data-idx="${status.index}">${status.index + 1}</button>
      </c:forEach>
    </div>

    <!-- Quiz Form -->
    <form id="quiz-form" action="${pageContext.request.contextPath}/student/submit-quiz" method="post">
      <input type="hidden" name="quizId" value="${quiz.id}">

      <c:forEach var="q" items="${questions}" varStatus="status">
        <div class="question-card" id="qcard-${status.index}" style="display:none;">
          <div class="question-num">Question ${status.index + 1} of ${questions.size()}</div>
          <div class="question-text">${q.questionText}</div>
          <div class="options-grid">
            <!-- Option A -->
            <label class="option-label">
              <input type="radio" name="answer_${q.id}" value="A">
              <span class="option-badge">A</span>
              <span class="option-text">${q.optionA}</span>
            </label>
            <!-- Option B -->
            <label class="option-label">
              <input type="radio" name="answer_${q.id}" value="B">
              <span class="option-badge">B</span>
              <span class="option-text">${q.optionB}</span>
            </label>
            <!-- Option C -->
            <label class="option-label">
              <input type="radio" name="answer_${q.id}" value="C">
              <span class="option-badge">C</span>
              <span class="option-text">${q.optionC}</span>
            </label>
            <!-- Option D -->
            <label class="option-label">
              <input type="radio" name="answer_${q.id}" value="D">
              <span class="option-badge">D</span>
              <span class="option-text">${q.optionD}</span>
            </label>
          </div>
        </div>
      </c:forEach>

      <!-- Action Bar -->
      <div class="quiz-action-bar">
        <button type="button" id="btn-prev" class="btn btn-secondary">&#8592; Previous</button>
        <button type="button" id="btn-next" class="btn btn-primary">Next &#8594;</button>
        <button type="submit" id="btn-submit-quiz" class="btn btn-success"
                formnovalidate>
          &#10003; Submit Quiz
        </button>
      </div>
    </form>

  </div>
</div>

<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
