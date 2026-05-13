<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Login — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-body">

<div class="auth-card">
  <!-- Logo -->
  <div class="auth-logo">
    <svg width="40" height="40" viewBox="0 0 40 40" fill="none" aria-label="SecureBank">
      <rect width="40" height="40" rx="10" fill="var(--color-primary)"/>
      <path d="M8 28L20 10L32 28H8Z" fill="none" stroke="white" stroke-width="2.5" stroke-linejoin="round"/>
      <line x1="14" y1="28" x2="26" y2="28" stroke="white" stroke-width="2.5" stroke-linecap="round"/>
    </svg>
    <span class="auth-brand">SecureBank</span>
  </div>

  <h1>Welcome back</h1>
  <p class="auth-subtitle">Sign in to your account</p>

  <c:if test="${not empty error}">
    <div class="alert alert-error">${error}</div>
  </c:if>
  <c:if test="${not empty success}">
    <div class="alert alert-success">${success}</div>
  </c:if>

  <form action="${pageContext.request.contextPath}/login" method="post" class="auth-form">
    <div class="form-group">
      <label for="email">Email address</label>
      <input type="email" id="email" name="email" placeholder="you@example.com" required autofocus>
    </div>
    <div class="form-group">
      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Enter your password" required>
    </div>
    <button type="submit" class="btn btn-primary btn-full">Sign In</button>
  </form>

  <p class="auth-footer">Don't have an account?
    <a href="${pageContext.request.contextPath}/register">Create one</a>
  </p>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>