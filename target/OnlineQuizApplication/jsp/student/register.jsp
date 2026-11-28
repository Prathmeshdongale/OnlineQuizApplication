<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Registration - QuizMaster</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card fade-in" style="max-width:520px;">
    <div class="brand-logo">
      <div class="logo-icon">&#127979;</div>
      <h2>Create Account</h2>
      <p class="subtitle">Register to access quizzes</p>
    </div>

    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-danger">&#9888; ${error}</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post">
      <div class="form-group">
        <label for="fullName">Full Name</label>
        <input type="text" id="fullName" name="fullName" placeholder="e.g. John Smith"
               value="${param.fullName}" required autofocus>
      </div>
      <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" placeholder="e.g. john@example.com"
               value="${param.email}" required>
      </div>
      <div class="form-group">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" placeholder="4-20 chars, letters/numbers/_"
               value="${param.username}" required pattern="[A-Za-z0-9_]{4,20}">
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Minimum 6 characters" required minlength="6">
      </div>
      <div class="form-group">
        <label for="confirmPassword">Confirm Password</label>
        <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Repeat password" required>
      </div>
      <button type="submit" class="btn btn-primary btn-block">Create Account</button>
    </form>

    <p style="text-align:center; margin-top:1.5rem; font-size:0.9rem; color:#78909C;">
      Already have an account?
      <a href="${pageContext.request.contextPath}/login">Sign in here</a>
    </p>
  </div>
</div>
<script>
  // Client-side password match check
  document.querySelector("form").addEventListener("submit", function (e) {
    const p1 = document.getElementById("password").value;
    const p2 = document.getElementById("confirmPassword").value;
    if (p1 !== p2) {
      e.preventDefault();
      alert("Passwords do not match.");
    }
  });
</script>
<script src="${pageContext.request.contextPath}/js/quiz.js"></script>
</body>
</html>
