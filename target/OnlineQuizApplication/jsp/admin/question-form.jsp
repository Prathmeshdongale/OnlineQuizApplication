<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.quiz.model.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) { response.sendRedirect(request.getContextPath() + "/admin/login"); return; }
    boolean isEdit = request.getAttribute("question") != null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= isEdit ? "Edit Question" : "Add Question" %> - QuizMaster Admin</title>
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

<div class="page-wrapper" style="max-width:680px;">
  <div class="page-header fade-in">
    <div>
      <h1><%= isEdit ? "&#9998; Edit Question" : "&#43; Add Question" %></h1>
      <p>Quiz: <strong>${quiz.title}</strong></p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/question?action=list&quizId=${quiz.id}"
       class="btn btn-secondary">&#8592; Back</a>
  </div>

  <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger">&#9888; ${error}</div>
  <% } %>

  <div class="card fade-in">
    <div class="card-header">
      <h3><%= isEdit ? "Edit Question Details" : "New Question" %></h3>
    </div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/admin/question" method="post">
        <input type="hidden" name="action" value="<%= isEdit ? "edit" : "add" %>">
        <input type="hidden" name="quizId" value="${quiz.id}">
        <c:if test="${question != null}">
          <input type="hidden" name="questionId" value="${question.id}">
        </c:if>

        <div class="form-group">
          <label for="questionText">Question Text <span style="color:red">*</span></label>
          <textarea id="questionText" name="questionText" rows="3"
                    placeholder="Enter the question..."
                    required>${question != null ? question.questionText : ''}</textarea>
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;">
          <div class="form-group">
            <label for="optionA">Option A <span style="color:red">*</span></label>
            <input type="text" id="optionA" name="optionA"
                   placeholder="Option A"
                   value="${question != null ? question.optionA : ''}" required>
          </div>
          <div class="form-group">
            <label for="optionB">Option B <span style="color:red">*</span></label>
            <input type="text" id="optionB" name="optionB"
                   placeholder="Option B"
                   value="${question != null ? question.optionB : ''}" required>
          </div>
          <div class="form-group">
            <label for="optionC">Option C <span style="color:red">*</span></label>
            <input type="text" id="optionC" name="optionC"
                   placeholder="Option C"
                   value="${question != null ? question.optionC : ''}" required>
          </div>
          <div class="form-group">
            <label for="optionD">Option D <span style="color:red">*</span></label>
            <input type="text" id="optionD" name="optionD"
                   placeholder="Option D"
                   value="${question != null ? question.optionD : ''}" required>
          </div>
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;">
          <div class="form-group">
            <label for="correctOption">Correct Answer <span style="color:red">*</span></label>
            <select id="correctOption" name="correctOption" required>
              <option value="">-- Select --</option>
              <c:forEach var="opt" items="${['A','B','C','D']}">
                <option value="${opt}"
                  <c:if test="${question != null && question.correctOption == opt}">selected</c:if>
                >${opt}</option>
              </c:forEach>
            </select>
          </div>
          <div class="form-group">
            <label for="questionOrder">Display Order</label>
            <input type="number" id="questionOrder" name="questionOrder"
                   placeholder="e.g. 1"
                   value="${question != null ? question.questionOrder : '1'}"
                   min="1">
          </div>
        </div>

        <div style="display:flex;gap:1rem;justify-content:flex-end;margin-top:1.5rem;">
          <a href="${pageContext.request.contextPath}/admin/question?action=list&quizId=${quiz.id}"
             class="btn btn-secondary">Cancel</a>
          <button type="submit" class="btn btn-primary">
            <%= isEdit ? "&#10003; Update Question" : "&#43; Add Question" %>
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

<div class="footer">&copy; 2024 QuizMaster Admin Panel</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
