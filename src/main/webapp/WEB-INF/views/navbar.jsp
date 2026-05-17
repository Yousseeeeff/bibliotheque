<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<nav style="background:#1a1a2e;padding:0 32px;display:flex;align-items:center;height:60px;position:fixed;top:0;left:0;right:0;z-index:100;box-shadow:0 2px 12px rgba(0,0,0,0.15);">
  <div style="display:flex;align-items:center;gap:10px;flex:1;">
    <span style="font-size:22px;">📚</span>
    <span style="color:#fff;font-weight:700;font-size:17px;">BiblioApp</span>
  </div>
  <div style="display:flex;align-items:center;gap:6px;">
    <a href="${pageContext.request.contextPath}/livres"
       style="padding:8px 18px;border-radius:10px;font-size:13px;font-weight:600;text-decoration:none;
              color:${currentPage=='livres' ? '#1a1a2e' : '#ccc'};
              background:${currentPage=='livres' ? '#fff' : 'transparent'};
              transition:all .2s;">
      📖 Livres
    </a>
    <a href="${pageContext.request.contextPath}/emprunts"
       style="padding:8px 18px;border-radius:10px;font-size:13px;font-weight:600;text-decoration:none;
              color:${currentPage=='emprunts' ? '#1a1a2e' : '#ccc'};
              background:${currentPage=='emprunts' ? '#fff' : 'transparent'};
              transition:all .2s;">
      🔄 Emprunts
    </a>
    <div style="width:1px;height:28px;background:#333;margin:0 8px;"></div>
    <span style="color:#888;font-size:12px;margin-right:8px;">${sessionScope.admin.email}</span>
    <a href="${pageContext.request.contextPath}/logout"
       style="padding:8px 18px;border-radius:10px;font-size:13px;font-weight:600;text-decoration:none;
              color:#ff6b6b;background:rgba(255,107,107,.1);transition:all .2s;">
      ⎋ Déconnexion
    </a>
  </div>
</nav>
