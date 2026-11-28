<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Login - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card fade-in">
    <div class="brand-logo">
      <div class="logo-icon">&#127979;</div>
      <h2>QuizMaster</h2>
      <p class="subtitle">Sign in to your student account</p>
    </div>

    <% if (request.getParameter("registered") != null) { %>
      <div class="alert alert-success">&#10003; Registration successful! Please log in.</div>
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-danger">&#9888; ${error}</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/login" method="post">
      <div class="form-group">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" placeholder="Enter your username"
               value="${param.username}" required autofocus autocomplete="username">
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Enter your password"
               required autocomplete="current-password">
      </div>
      <button type="submit" class="btn btn-primary btn-block">Sign In</button>
    </form>

    <p style="text-align:center; margin-top:1.5rem; font-size:0.9rem; color:#78909C;">
      Don't have an account?
      <a href="${pageContext.request.contextPath}/register">Register here</a>
    </p>
    <p style="text-align:center; margin-top:0.5rem; font-size:0.85rem; color:#78909C;">
      <a href="${pageContext.request.contextPath}/admin/login">Admin Login &rarr;</a>
    </p>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
