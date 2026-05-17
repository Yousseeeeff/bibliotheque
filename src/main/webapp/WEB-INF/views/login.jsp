<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>BiblioApp — Connexion</title>
<style>
  * { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
  body { background:#f0f2f5; min-height:100vh; display:flex; align-items:center; justify-content:center; }
  .container { width:100%; max-width:420px; padding:20px; }
  .logo-box { text-align:center; margin-bottom:28px; }
  .logo-icon { font-size:52px; }
  .logo-title { font-size:28px; font-weight:700; color:#1a1a2e; margin-top:6px; }
  .logo-sub { font-size:13px; color:#888; margin-top:4px; }
  .card { background:#fff; border-radius:20px; padding:36px; box-shadow:0 8px 30px rgba(0,0,0,0.08); }
  .card h2 { font-size:20px; font-weight:700; color:#1a1a2e; margin-bottom:24px; }
  .alert { padding:12px 16px; border-radius:12px; font-size:13px; margin-bottom:16px; }
  .alert-error { background:#fff0f0; border:1px solid #fcc; color:#c0392b; }
  .alert-success { background:#f0fff4; border:1px solid #c3e6cb; color:#1a7a40; }
  .field { margin-bottom:18px; }
  .field label { display:block; font-size:12px; font-weight:700; color:#555; margin-bottom:7px; }
  .field input { width:100%; padding:11px 14px; background:#f7f8fa; border:1.5px solid #e8eaed;
    border-radius:12px; font-size:14px; color:#1a1a2e; outline:none; transition:all .2s; }
  .field input:focus { border-color:#1a1a2e; background:#fff; }
  .btn { width:100%; padding:13px; background:#1a1a2e; color:#fff; border:none;
    border-radius:12px; font-size:15px; font-weight:700; cursor:pointer; transition:background .2s; margin-top:6px; }
  .btn:hover { background:#2d2d4e; }
  .footer-text { text-align:center; font-size:11px; color:#aaa; margin-top:20px; }
</style>
</head>
<body>
<div class="container">
  <div class="logo-box">
    <div class="logo-icon">📚</div>
    <div class="logo-title">BiblioApp</div>
    <div class="logo-sub">Système de gestion de bibliothèque</div>
  </div>
  <div class="card">
    <h2>Connexion Admin</h2>
    <c:if test="${not empty erreur}">
      <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/login" method="post">
      <div class="field">
        <label>Adresse email</label>
        <input type="email" name="email" required placeholder="admin@biblio.ma"/>
      </div>
      <div class="field">
        <label>Mot de passe</label>
        <input type="password" name="password" required placeholder="••••••••"/>
      </div>
      <button type="submit" class="btn">Se connecter</button>
    </form>
  </div>
  <div class="footer-text">2A ISITD • BiblioApp v1.0 • 2025/2026</div>
</div>
</body>
</html>
