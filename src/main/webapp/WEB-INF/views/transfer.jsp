<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Fund Transfer — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-body">
<%@ include file="sidebar.jsp" %>
<div class="app-main">
  <%@ include file="header.jsp" %>
  <main class="main-content">
    <div class="page-header"><h1>Fund Transfer</h1></div>

    <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>

    <div class="form-card">
      <form action="${pageContext.request.contextPath}/transfer" method="post">
        <div class="form-group">
          <label for="fromAccountId">From Account</label>
          <select id="fromAccountId" name="fromAccountId" required>
            <c:forEach var="acc" items="${accounts}">
              <option value="${acc.id}">${acc.accountNumber} — ₹${acc.balance} (${acc.accountType})</option>
            </c:forEach>
          </select>
        </div>
        <div class="form-group">
          <label for="toAccountNumber">To Account Number</label>
          <input type="text" id="toAccountNumber" name="toAccountNumber"
                 placeholder="12-digit account number" maxlength="12" required>
        </div>
        <!-- Quick pick from beneficiaries -->
        <c:if test="${not empty beneficiaries}">
          <div class="form-group">
            <label>Or pick a beneficiary</label>
            <div class="beneficiary-chips">
              <c:forEach var="b" items="${beneficiaries}">
                <button type="button" class="chip"
                  onclick="document.getElementById('toAccountNumber').value='${b.accountNumber}'">
                  ${b.name}
                </button>
              </c:forEach>
            </div>
          </div>
        </c:if>
        <div class="form-group">
          <label for="amount">Amount (₹)</label>
          <input type="number" id="amount" name="amount" min="1" step="0.01"
                 placeholder="0.00" required>
        </div>
        <div class="form-group">
          <label for="description">Remarks (optional)</label>
          <input type="text" id="description" name="description" placeholder="e.g. Rent for May">
        </div>
        <button type="submit" class="btn btn-primary">Transfer Now</button>
        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-outline">Cancel</a>
      </form>
    </div>
  </main>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>