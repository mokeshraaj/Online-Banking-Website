<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Panel — SecureBank</title>
<link href="https://api.fontshare.com/v2/css?f[]=satoshi@400,500,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="app-body">
<%@ include file="sidebar.jsp" %>
<div class="app-main">
  <%@ include file="header.jsp" %>
  <main class="main-content">
    <div class="page-header"><h1>Admin Panel</h1></div>

    <!-- KPI Stats -->
    <div class="kpi-grid">
      <div class="kpi-card">
        <span class="kpi-label">Total Users</span>
        <span class="kpi-value">${users.size()}</span>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Total Accounts</span>
        <span class="kpi-value">${accounts.size()}</span>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Transactions (last 50)</span>
        <span class="kpi-value">${transactions.size()}</span>
      </div>
    </div>

    <!-- Users Table -->
    <section class="section">
      <h2 class="section-title">All Users</h2>
      <div class="table-wrapper">
        <table class="data-table">
          <thead>
            <tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Role</th><th>Status</th><th>Action</th></tr>
          </thead>
          <tbody>
            <c:forEach var="u" items="${users}">
              <tr>
                <td>${u.id}</td>
                <td>${u.fullName}</td>
                <td>${u.email}</td>
                <td>${u.phone}</td>
                <td><span class="role-badge">${u.role}</span></td>
                <td>
                  <span class="status-dot ${u.active ? 'status-success' : 'status-failed'}">
                    ${u.active ? 'Active' : 'Inactive'}
                  </span>
                </td>
                <td>
                  <form method="post" action="${pageContext.request.contextPath}/admin" style="display:inline">
                    <input type="hidden" name="action" value="toggleStatus">
                    <input type="hidden" name="userId" value="${u.id}">
                    <button type="submit" class="btn btn-xs ${u.active ? 'btn-danger' : 'btn-success'}">
                      ${u.active ? 'Deactivate' : 'Activate'}
                    </button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </section>

    <!-- Transactions Table -->
    <section class="section">
      <h2 class="section-title">Recent Transactions</h2>
      <div class="table-wrapper">
        <table class="data-table">
          <thead>
            <tr><th>ID</th><th>Type</th><th>From</th><th>To</th><th>Amount</th><th>Status</th><th>Date</th></tr>
          </thead>
          <tbody>
            <c:forEach var="tx" items="${transactions}">
              <tr>
                <td>${tx.id}</td>
                <td><span class="badge badge-${tx.transactionType.toLowerCase()}">${tx.transactionType}</span></td>
                <td class="text-sm">${tx.fromAccountNumber}</td>
                <td class="text-sm">${tx.toAccountNumber}</td>
                <td class="tabular-nums">₹<fmt:formatNumber value="${tx.amount}" pattern="#,##0.00"/></td>
                <td><span class="status-dot status-${tx.status.toLowerCase()}">${tx.status}</span></td>
                <td class="text-sm text-muted">${tx.createdAt}</td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </section>
  </main>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>