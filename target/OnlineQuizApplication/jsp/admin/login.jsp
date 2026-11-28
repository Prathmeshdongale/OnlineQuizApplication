<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Login - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card fade-in">
    <div class="brand-logo">
      <div class="logo-icon" style="background:linear-gradient(135deg,#0D47A1,#1565C0);">&#9881;</div>
      <h2>Admin Panel</h2>
      <p class="subtitle">QuizMaster Administration</p>
    </div>

    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-danger">&#9888; ${error}</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/admin/login" method="post">
      <div class="form-group">
        <label for="username">Admin Username</label>
        <input type="text" id="username" name="username" placeholder="admin" required autofocus autocomplete="username">
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="••••••••" required autocomplete="current-password">
      </div>
      <button type="submit" class="btn btn-primary btn-block">&#9881; Sign In as Admin</button>
    </form>

    <p style="text-align:center; margin-top:1.5rem; font-size:0.85rem; color:#78909C;">
      <a href="${pageContext.request.contextPath}/login">&#8592; Back to Student Login</a>
    </p>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
