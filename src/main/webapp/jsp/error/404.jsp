<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>404 Not Found - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <div class="navbar-brand"><span>&#127979;</span> QuizMaster</div>
</nav>
<div class="auth-wrapper">
  <div class="auth-card" style="text-align:center;">
    <div style="font-size:5rem;">&#128531;</div>
    <h2 style="font-size:3rem;color:#1565C0;margin:0.5rem 0;">404</h2>
    <p style="font-size:1.1rem;color:#78909C;margin-bottom:1.5rem;">Page Not Found</p>
    <a href="${pageContext.request.contextPath}/login" class="btn btn-primary">Go Home</a>
  </div>
</div>
</body>
</html>
