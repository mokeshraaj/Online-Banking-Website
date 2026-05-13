<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Register — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-body">
<div class="auth-card auth-card-wide">
  <div class="auth-logo">
    <svg width="40" height="40" viewBox="0 0 40 40" fill="none">
      <rect width="40" height="40" rx="10" fill="var(--color-primary)"/>
      <path d="M8 28L20 10L32 28H8Z" fill="none" stroke="white" stroke-width="2.5" stroke-linejoin="round"/>
      <line x1="14" y1="28" x2="26" y2="28" stroke="white" stroke-width="2.5" stroke-linecap="round"/>
    </svg>
    <span class="auth-brand">SecureBank</span>
  </div>

  <h1>Open an account</h1>
  <p class="auth-subtitle">It only takes a minute</p>

  <c:if test="${not empty error}">
    <div class="alert alert-error">${error}</div>
  </c:if>

  <form action="${pageContext.request.contextPath}/register" method="post" class="auth-form">
    <div class="form-row">
      <div class="form-group">
        <label for="fullName">Full name</label>
        <input type="text" id="fullName" name="fullName" placeholder="John Doe" required>
      </div>
      <div class="form-group">
        <label for="phone">Phone number</label>
        <input type="tel" id="phone" name="phone" placeholder="9876543210" required>
      </div>
    </div>
    <div class="form-group">
      <label for="email">Email address</label>
      <input type="email" id="email" name="email" placeholder="you@example.com" required>
    </div>
    <div class="form-group">
      <label for="accountType">Account type</label>
      <select id="accountType" name="accountType">
        <option value="SAVINGS">Savings Account</option>
        <option value="CURRENT">Current Account</option>
        <option value="FIXED_DEPOSIT">Fixed Deposit</option>
      </select>
    </div>
    <div class="form-row">
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Min. 8 characters" required>
      </div>
      <div class="form-group">
        <label for="confirmPassword">Confirm password</label>
        <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Repeat password" required>
      </div>
    </div>
    <button type="submit" class="btn btn-primary btn-full">Create Account</button>
  </form>

  <p class="auth-footer">Already have an account?
    <a href="${pageContext.request.contextPath}/login">Sign in</a>
  </p>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>