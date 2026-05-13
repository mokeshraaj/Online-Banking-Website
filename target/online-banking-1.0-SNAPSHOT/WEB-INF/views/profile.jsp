<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Profile — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-body">
<%@ include file="sidebar.jsp" %>
<div class="app-main">
  <%@ include file="header.jsp" %>
  <main class="main-content">
    <div class="page-header"><h1>My Profile</h1></div>
    <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>
    <c:if test="${not empty success}"><div class="alert alert-success">${success}</div></c:if>

    <div class="profile-grid">
      <!-- Update Profile -->
      <div class="form-card">
        <h2 class="card-title">Personal Information</h2>
        <form action="${pageContext.request.contextPath}/profile" method="post">
          <input type="hidden" name="action" value="updateProfile">
          <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="fullName" value="${sessionScope.user.fullName}" required>
          </div>
          <div class="form-group">
            <label>Email</label>
            <input type="email" value="${sessionScope.user.email}" disabled>
          </div>
          <div class="form-group">
            <label>Phone</label>
            <input type="tel" name="phone" value="${sessionScope.user.phone}">
          </div>
          <button type="submit" class="btn btn-primary">Save Changes</button>
        </form>
      </div>

      <!-- Change Password -->
      <div class="form-card">
        <h2 class="card-title">Change Password</h2>
        <form action="${pageContext.request.contextPath}/profile" method="post">
          <input type="hidden" name="action" value="changePassword">
          <div class="form-group">
            <label>Current Password</label>
            <input type="password" name="currentPassword" required>
          </div>
          <div class="form-group">
            <label>New Password</label>
            <input type="password" name="newPassword" placeholder="Min. 8 characters" required>
          </div>
          <div class="form-group">
            <label>Confirm New Password</label>
            <input type="password" name="confirmPassword" required>
          </div>
          <button type="submit" class="btn btn-primary">Update Password</button>
        </form>
      </div>
    </div>
  </main>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>