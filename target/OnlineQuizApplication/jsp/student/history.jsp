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
  <title>Quiz History - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
  <div class="navbar-brand"><span>&#127979;</span> QuizMaster</div>
  <div style="display:flex;align-items:center;gap:1rem;">
    <span class="navbar-user">Hello, <%= student.getFullName() %>!</span>
    <div class="navbar-links">
      <a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a>
      <a href="${pageContext.request.contextPath}/student/history" class="active">History</a>
      <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
  </div>
</nav>

<div class="page-wrapper">
  <div class="page-header fade-in">
    <div>
      <h1>&#128203; Quiz History</h1>
      <p>All your previous quiz attempts</p>
    </div>
    <a href="${pageContext.request.contextPath}/student/dashboard" class="btn btn-secondary">
      &#127381; Take a Quiz
    </a>
  </div>

  <c:choose>
    <c:when test="${empty attempts}">
      <div class="empty-state fade-in">
        <div class="empty-icon">&#128196;</div>
        <h3>No Quiz Attempts Yet</h3>
        <p>You haven't taken any quizzes. Start one from the dashboard!</p>
        <a href="${pageContext.request.contextPath}/student/dashboard" class="btn btn-primary" style="margin-top:1rem;">
          Go to Dashboard
        </a>
      </div>
    </c:when>
    <c:otherwise>
      <div class="card fade-in">
        <div class="table-wrapper">
          <table>
            <thead>
              <tr>
                <th>#</th>
                <th>Quiz Title</th>
                <th>Score</th>
                <th>Percentage</th>
                <th>Result</th>
                <th>Date &amp; Time</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="a" items="${attempts}" varStatus="status">
                <tr>
                  <td>${status.index + 1}</td>
                  <td><strong>${a.quizTitle}</strong></td>
                  <td>${a.score} / ${a.totalQuestions}</td>
                  <td>
                    <span class="percent-badge" style="color:${a.percentage >= 50 ? '#2E7D32' : '#C62828'}">
                      ${a.percentage}%
                    </span>
                  </td>
                  <td>
                    <c:choose>
                      <c:when test="${a.percentage >= 50}">
                        <span class="badge badge-success">&#10003; Pass</span>
                      </c:when>
                      <c:otherwise>
                        <span class="badge badge-danger">&#10007; Fail</span>
                      </c:otherwise>
                    </c:choose>
                  </td>
                  <td style="font-size:0.85rem;color:#78909C;">${a.attemptedAt}</td>
                  <td>
                    <a href="${pageContext.request.contextPath}/student/result?attemptId=${a.id}"
                       class="btn btn-sm btn-primary">View</a>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<div class="footer">&copy; 2024 QuizMaster &mdash; Online Quiz Application</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
