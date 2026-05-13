<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Dashboard — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-body">

<%@ include file="sidebar.jsp" %>

<div class="app-main">
  <%@ include file="header.jsp" %>

  <main class="main-content">
    <div class="page-header">
      <h1>Dashboard</h1>
      <span class="text-muted">Welcome back, <strong>${sessionScope.user.fullName}</strong></span>
    </div>

    <!-- Flash messages -->
    <c:if test="${not empty sessionScope.success}">
      <div class="alert alert-success">${sessionScope.success}</div>
      <c:remove var="success" scope="session"/>
    </c:if>
    <c:if test="${not empty error}">
      <div class="alert alert-error">${error}</div>
    </c:if>

    <!-- Account Cards -->
    <section class="section">
      <h2 class="section-title">My Accounts</h2>
      <div class="account-grid">
        <c:forEach var="acc" items="${accounts}">
          <div class="account-card">
            <div class="account-card-header">
              <span class="account-type-badge">${acc.accountType}</span>
              <span class="account-number">${acc.accountNumber}</span>
            </div>
            <div class="account-balance">
              <span class="balance-label">Available Balance</span>
              <span class="balance-amount">
                ₹<fmt:formatNumber value="${acc.balance}" pattern="#,##0.00"/>
              </span>
            </div>
            <div class="account-card-footer">
              <a href="${pageContext.request.contextPath}/deposit" class="btn btn-sm btn-outline">Deposit</a>
              <a href="${pageContext.request.contextPath}/withdraw" class="btn btn-sm btn-outline">Withdraw</a>
              <a href="${pageContext.request.contextPath}/transfer" class="btn btn-sm btn-primary">Transfer</a>
            </div>
          </div>
        </c:forEach>
        <c:if test="${empty accounts}">
          <div class="empty-state">
            <p>No active accounts found.</p>
          </div>
        </c:if>
      </div>
    </section>

    <!-- Quick Actions -->
    <section class="section">
      <h2 class="section-title">Quick Actions</h2>
      <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/transfer" class="action-card">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M5 12h14M12 5l7 7-7 7"/>
          </svg>
          <span>Fund Transfer</span>
        </a>
        <a href="${pageContext.request.contextPath}/deposit" class="action-card">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M12 5v14M5 12l7 7 7-7"/>
          </svg>
          <span>Deposit</span>
        </a>
        <a href="${pageContext.request.contextPath}/withdraw" class="action-card">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M12 19V5M5 12l7-7 7 7"/>
          </svg>
          <span>Withdraw</span>
        </a>
        <a href="${pageContext.request.contextPath}/profile" class="action-card">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/>
          </svg>
          <span>Profile</span>
        </a>
      </div>
    </section>

    <!-- Recent Transactions -->
    <section class="section">
      <h2 class="section-title">Recent Transactions</h2>
      <div class="table-wrapper">
        <table class="data-table">
          <thead>
            <tr>
              <th>Date</th>
              <th>Type</th>
              <th>Description</th>
              <th>From / To</th>
              <th>Amount</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="tx" items="${transactions}">
              <tr>
                <td class="text-muted text-sm">
                  ${tx.createdAt}
                </td>
                <td>
                  <span class="badge badge-${tx.transactionType.toLowerCase()}">${tx.transactionType}</span>
                </td>
                <td>${tx.description}</td>
                <td class="text-sm text-muted">
                  <c:choose>
                    <c:when test="${tx.transactionType == 'DEPOSIT'}">→ ${tx.toAccountNumber}</c:when>
                    <c:when test="${tx.transactionType == 'WITHDRAWAL'}">${tx.fromAccountNumber} →</c:when>
                    <c:otherwise>${tx.fromAccountNumber} → ${tx.toAccountNumber}</c:otherwise>
                  </c:choose>
                </td>
                <td class="tabular-nums amount-${tx.transactionType.toLowerCase()}">
                  <c:choose>
                    <c:when test="${tx.transactionType == 'DEPOSIT'}">+</c:when>
                    <c:otherwise>−</c:otherwise>
                  </c:choose>₹<fmt:formatNumber value="${tx.amount}" pattern="#,##0.00"/>
                </td>
                <td>
                  <span class="status-dot status-${tx.status.toLowerCase()}">${tx.status}</span>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty transactions}">
              <tr><td colspan="6" class="empty-row">No transactions yet.</td></tr>
            </c:if>
          </tbody>
        </table>
      </div>
    </section>
  </main>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>