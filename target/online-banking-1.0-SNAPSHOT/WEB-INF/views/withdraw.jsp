<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Withdraw — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-body">
<%@ include file="sidebar.jsp" %>
<div class="app-main">
  <%@ include file="header.jsp" %>
  <main class="main-content">
    <div class="page-header"><h1>Withdraw Funds</h1></div>
    <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>
    <div class="form-card">
      <form action="${pageContext.request.contextPath}/withdraw" method="post">
        <div class="form-group">
          <label for="accountId">Select Account</label>
          <select id="accountId" name="accountId" required>
            <c:forEach var="acc" items="${accounts}">
              <option value="${acc.id}">${acc.accountNumber} — ₹${acc.balance}</option>
            </c:forEach>
          </select>
        </div>
        <div class="form-group">
          <label for="amount">Withdrawal Amount (₹)</label>
          <input type="number" id="amount" name="amount" min="1" step="0.01" placeholder="0.00" required>
        </div>
        <div class="form-group">
          <label for="description">Remarks</label>
          <input type="text" id="description" name="description" placeholder="e.g. ATM withdrawal">
        </div>
        <button type="submit" class="btn btn-primary">Withdraw</button>
        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-outline">Cancel</a>
      </form>
    </div>
  </main>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>