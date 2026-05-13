<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Error — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-body">
<div class="auth-card" style="text-align:center">
  <h1 style="font-size:4rem;color:var(--color-primary);margin-bottom:var(--space-2)">${pageContext.errorData.statusCode}</h1>
  <p>Something went wrong. <a href="${pageContext.request.contextPath}/dashboard">Go to Dashboard</a></p>
</div>
</body>
</html>