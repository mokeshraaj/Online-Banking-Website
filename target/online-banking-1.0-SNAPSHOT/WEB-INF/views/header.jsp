<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header class="app-header">
  <button class="hamburger" id="hamburger" aria-label="Toggle sidebar">
    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/>
    </svg>
  </button>
  <div class="header-right">
    <button data-theme-toggle aria-label="Toggle dark mode" class="icon-btn">
      <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"/>
      </svg>
    </button>
    <div class="user-chip">
      <span>${sessionScope.user.fullName}</span>
      <span class="role-badge">${sessionScope.user.role}</span>
    </div>
  </div>
</header>