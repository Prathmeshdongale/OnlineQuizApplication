<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.quiz.model.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) { response.sendRedirect(request.getContextPath() + "/admin/login"); return; }
    boolean isEdit = request.getAttribute("quiz") != null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= isEdit ? "Edit Quiz" : "Add Quiz" %> - QuizMaster Admin</title>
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

<div class="page-wrapper" style="max-width:600px;">
  <div class="page-header fade-in">
    <div>
      <h1><%= isEdit ? "&#9998; Edit Quiz" : "&#43; Add New Quiz" %></h1>
      <p><%= isEdit ? "Update quiz details" : "Create a new quiz" %></p>
    </div>
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">&#8592; Back</a>
  </div>

  <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger">&#9888; ${error}</div>
  <% } %>

  <div class="card fade-in">
    <div class="card-header">
      <h3><%= isEdit ? "Edit Quiz Details" : "New Quiz Details" %></h3>
    </div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/admin/quiz" method="post">
        <input type="hidden" name="action" value="<%= isEdit ? "edit" : "add" %>">
        <c:if test="${quiz != null}">
          <input type="hidden" name="quizId" value="${quiz.id}">
        </c:if>

        <div class="form-group">
          <label for="title">Quiz Title <span style="color:red">*</span></label>
          <input type="text" id="title" name="title"
                 placeholder="e.g. Java Fundamentals Quiz"
                 value="${quiz != null ? quiz.title : ''}" required>
        </div>

        <div class="form-group">
          <label for="description">Description</label>
          <textarea id="description" name="description"
                    placeholder="Brief description of the quiz..."
                    rows="3">${quiz != null ? quiz.description : ''}</textarea>
        </div>

        <div class="form-group">
          <label for="timeLimitMinutes">Time Limit (Minutes) <span style="color:red">*</span></label>
          <input type="number" id="timeLimitMinutes" name="timeLimitMinutes"
                 placeholder="e.g. 10"
                 value="${quiz != null ? quiz.timeLimitMinutes : '10'}"
                 min="1" max="300" required>
        </div>

        <div style="display:flex; gap:1rem; justify-content:flex-end; margin-top:1.5rem;">
          <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">Cancel</a>
          <button type="submit" class="btn btn-primary">
            <%= isEdit ? "&#10003; Update Quiz" : "&#43; Create Quiz" %>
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
