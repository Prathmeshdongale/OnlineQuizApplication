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
  <title>Questions - ${quiz.title} - QuizMaster Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<nav class="navbar">
  <div class="navbar-brand"><span>&#9881;</span> QuizMaster Admin</div>
  <div class="navbar-links">
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/logout">Logout</a>
  </div>
</nav>

<div class="page-wrapper">
  <div class="page-header fade-in">
    <div>
      <h1>&#10067; Questions</h1>
      <p>Quiz: <strong>${quiz.title}</strong> &mdash; ${questions.size()} question(s)</p>
    </div>
    <div style="display:flex;gap:0.75rem;">
      <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">&#8592; Back</a>
      <a href="${pageContext.request.contextPath}/admin/question?action=add&quizId=${quiz.id}"
         class="btn btn-primary">&#43; Add Question</a>
    </div>
  </div>

  <c:choose>
    <c:when test="${empty questions}">
      <div class="empty-state card fade-in" style="padding:3rem;">
        <div class="empty-icon">&#10067;</div>
        <h3>No Questions Yet</h3>
        <p>Add questions to this quiz to make it available to students.</p>
        <a href="${pageContext.request.contextPath}/admin/question?action=add&quizId=${quiz.id}"
           class="btn btn-primary" style="margin-top:1rem;">&#43; Add First Question</a>
      </div>
    </c:when>
    <c:otherwise>
      <div class="card fade-in">
        <div class="table-wrapper">
          <table>
            <thead>
              <tr>
                <th>#</th>
                <th>Question</th>
                <th>Option A</th>
                <th>Option B</th>
                <th>Option C</th>
                <th>Option D</th>
                <th>Correct</th>
                <th>Order</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="q" items="${questions}" varStatus="status">
                <tr>
                  <td>${status.index + 1}</td>
                  <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"
                      title="${q.questionText}">
                    ${q.questionText}
                  </td>
                  <td>${q.optionA}</td>
                  <td>${q.optionB}</td>
                  <td>${q.optionC}</td>
                  <td>${q.optionD}</td>
                  <td><span class="badge badge-success">${q.correctOption}</span></td>
                  <td>${q.questionOrder}</td>
                  <td>
                    <div class="action-buttons">
                      <a href="${pageContext.request.contextPath}/admin/question?action=edit&id=${q.id}"
                         class="btn btn-sm btn-warning">&#9998; Edit</a>
                      <a href="${pageContext.request.contextPath}/admin/question?action=delete&id=${q.id}&quizId=${quiz.id}"
                         class="btn btn-sm btn-danger confirm-delete">&#128465; Del</a>
                    </div>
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

<div class="footer">&copy; 2024 QuizMaster Admin Panel</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
