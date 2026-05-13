<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<nav class="sidebar" id="sidebar">
  <div class="sidebar-logo">
    <svg width="32" height="32" viewBox="0 0 40 40" fill="none">
      <rect width="40" height="40" rx="10" fill="var(--color-primary)"/>
      <path d="M8 28L20 10L32 28H8Z" fill="none" stroke="white" stroke-width="2.5" stroke-linejoin="round"/>
      <line x1="14" y1="28" x2="26" y2="28" stroke="white" stroke-width="2.5" stroke-linecap="round"/>
    </svg>
    <span>SecureBank</span>
  </div>

  <ul class="sidebar-nav">
    <li><a href="${pageContext.request.contextPath}/dashboard" class="nav-link">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
        <rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/>
      </svg> Dashboard</a></li>
    <li><a href="${pageContext.request.contextPath}/transfer" class="nav-link">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M5 12h14M12 5l7 7-7 7"/>
      </svg> Transfer</a></li>
    <li><a href="${pageContext.request.contextPath}/deposit" class="nav-link">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M12 5v14M5 12l7 7 7-7"/>
      </svg> Deposit</a></li>
    <li><a href="${pageContext.request.contextPath}/withdraw" class="nav-link">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M12 19V5M5 12l7-7 7 7"/>
      </svg> Withdraw</a></li>
    <li><a href="${pageContext.request.contextPath}/profile" class="nav-link">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/>
      </svg> Profile</a></li>
    <c:if test="${sessionScope.user.role == 'ADMIN'}">
    <li class="nav-divider"></li>
    <li><a href="${pageContext.request.contextPath}/admin" class="nav-link nav-link-admin">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 0 1 0 14.14"/>
        <path d="M4.93 4.93a10 10 0 0 0 0 14.14"/>
      </svg> Admin Panel</a></li>
    </c:if>
  </ul>

  <div class="sidebar-footer">
    <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
        <polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/>
      </svg> Logout
    </a>
  </div>
</nav>