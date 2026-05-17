<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="currentPage" value="livres"/>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8"/>
<title>BiblioApp — Livres</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { background:#f0f2f5; padding-top:76px; }
.page { max-width:1100px; margin:0 auto; padding:28px 24px; }
.topbar { display:flex; align-items:center; justify-content:space-between; margin-bottom:24px; }
.topbar h1 { font-size:22px; font-weight:700; color:#1a1a2e; }
.topbar p  { font-size:13px; color:#888; margin-top:2px; }
.btn-add { padding:10px 22px; background:#1a1a2e; color:#fff; border:none; border-radius:12px;
           font-size:13px; font-weight:700; cursor:pointer; transition:background .2s; }
.btn-add:hover { background:#2d2d4e; }
.alert { padding:12px 16px; border-radius:12px; font-size:13px; margin-bottom:18px; }
.alert-success { background:#f0fff4; border:1px solid #c3e6cb; color:#1a7a40; }
.alert-error   { background:#fff0f0; border:1px solid #fcc; color:#c0392b; }
.table-card { background:#fff; border-radius:16px; box-shadow:0 2px 16px rgba(0,0,0,.06); overflow:hidden; }
table { width:100%; border-collapse:collapse; }
thead th { background:#f7f8fa; padding:13px 18px; text-align:left; font-size:12px;
           font-weight:700; color:#666; text-transform:uppercase; letter-spacing:.5px; border-bottom:1px solid #eee; }
tbody td { padding:14px 18px; font-size:14px; color:#333; border-bottom:1px solid #f5f5f5; }
tbody tr:last-child td { border-bottom:none; }
tbody tr:hover { background:#fafafa; }
.badge { display:inline-flex; align-items:center; padding:3px 12px; border-radius:20px; font-size:12px; font-weight:700; }
.badge-ok    { background:#e6f9ee; color:#1a7a40; }
.badge-empty { background:#fff0f0; color:#c0392b; }
.btn-edit { padding:6px 14px; background:#eef2ff; color:#2244cc; border:none; border-radius:8px;
            font-size:12px; font-weight:600; cursor:pointer; margin-right:6px; transition:background .2s; }
.btn-edit:hover { background:#dde6ff; }
.btn-del  { padding:6px 14px; background:#fff0f0; color:#c0392b; border:none; border-radius:8px;
            font-size:12px; font-weight:600; cursor:pointer; transition:background .2s; }
.btn-del:hover { background:#ffd9d9; }
/* Modal */
.overlay { display:none; position:fixed; inset:0; background:rgba(0,0,0,.45); z-index:200;
           align-items:center; justify-content:center; }
.overlay.show { display:flex; }
.modal { background:#fff; border-radius:20px; width:100%; max-width:480px; padding:0;
         box-shadow:0 20px 60px rgba(0,0,0,.2); }
.modal-header { display:flex; align-items:center; justify-content:space-between;
                padding:22px 26px 18px; border-bottom:1px solid #f0f0f0; }
.modal-header h3 { font-size:17px; font-weight:700; color:#1a1a2e; }
.modal-close { background:none; border:none; font-size:20px; cursor:pointer; color:#999; }
.modal-body { padding:22px 26px; }
.field { margin-bottom:16px; }
.field label { display:block; font-size:12px; font-weight:700; color:#555; margin-bottom:6px; }
.field input, .field select { width:100%; padding:10px 14px; background:#f7f8fa; border:1.5px solid #e8eaed;
  border-radius:10px; font-size:14px; color:#1a1a2e; outline:none; transition:all .2s; }
.field input:focus, .field select:focus { border-color:#1a1a2e; background:#fff; }
.modal-footer { display:flex; gap:10px; padding:0 26px 22px; }
.btn-cancel { flex:1; padding:11px; background:#f5f5f5; color:#555; border:none;
              border-radius:10px; font-size:14px; font-weight:600; cursor:pointer; }
.btn-save   { flex:1; padding:11px; background:#1a1a2e; color:#fff; border:none;
              border-radius:10px; font-size:14px; font-weight:700; cursor:pointer; }
.btn-save:hover { background:#2d2d4e; }
.empty { text-align:center; padding:60px; color:#aaa; }
.empty .empty-icon { font-size:48px; margin-bottom:12px; }
</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="page">
  <div class="topbar">
    <div>
      <h1>📖 Gestion des Livres</h1>
      <p>Ajouter, modifier et supprimer les livres de la bibliothèque</p>
    </div>
    <button class="btn-add" onclick="document.getElementById('modalAjout').classList.add('show')">
      ＋ Ajouter un livre
    </button>
  </div>

  <c:if test="${param.success == 'ajout'}">
    <div class="alert alert-success">✓ Livre ajouté avec succès.</div>
  </c:if>
  <c:if test="${param.success == 'modif'}">
    <div class="alert alert-success">✓ Livre modifié avec succès.</div>
  </c:if>
  <c:if test="${param.success == 'suppression'}">
    <div class="alert alert-success">✓ Livre supprimé.</div>
  </c:if>
  <c:if test="${not empty erreur}">
    <div class="alert alert-error">⚠ ${erreur}</div>
  </c:if>

  <div class="table-card">
    <c:choose>
      <c:when test="${not empty livres}">
        <table>
          <thead>
            <tr>
              <th>#</th><th>Titre</th><th>Auteur</th><th>Genre</th><th>Quantité</th><th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="l" items="${livres}">
              <tr>
                <td style="color:#aaa;font-size:12px;">${l.id}</td>
                <td style="font-weight:600;color:#1a1a2e;">${l.titre}</td>
                <td>${l.auteur}</td>
                <td>
                  <span class="badge badge-ok">${l.genre}</span>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${l.quantite > 0}">
                      <span class="badge badge-ok">${l.quantite} ex.</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge badge-empty">Épuisé</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <button class="btn-edit"
                    onclick="ouvrirModif('${l.id}','${l.titre}','${l.auteur}','${l.genre}','${l.quantite}')">
                    ✏ Modifier
                  </button>
                  <form method="post" action="${pageContext.request.contextPath}/livres"
                        style="display:inline;" onsubmit="return confirm('Supprimer ce livre ?')">
                    <input type="hidden" name="action" value="supprimer"/>
                    <input type="hidden" name="id" value="${l.id}"/>
                    <button type="submit" class="btn-del">🗑 Supprimer</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </c:when>
      <c:otherwise>
        <div class="empty">
          <div class="empty-icon">📚</div>
          <p>Aucun livre pour l'instant. Ajoutez-en un !</p>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<!-- MODAL AJOUT -->
<div id="modalAjout" class="overlay">
  <div class="modal">
    <div class="modal-header">
      <h3>Ajouter un livre</h3>
      <button class="modal-close" onclick="document.getElementById('modalAjout').classList.remove('show')">✕</button>
    </div>
    <form action="${pageContext.request.contextPath}/livres" method="post">
      <input type="hidden" name="action" value="ajouter"/>
      <div class="modal-body">
        <div class="field"><label>Titre *</label><input type="text" name="titre" required placeholder="Ex : Le Petit Prince"/></div>
        <div class="field"><label>Auteur *</label><input type="text" name="auteur" required placeholder="Ex : Antoine de Saint-Exupéry"/></div>
        <div class="field"><label>Genre *</label>
          <select name="genre" required>
            <option value="">-- Choisir --</option>
            <option>Roman</option><option>Science-Fiction</option><option>Policier</option>
            <option>Histoire</option><option>Philosophie</option><option>Informatique</option><option>Autre</option>
          </select>
        </div>
        <div class="field"><label>Quantité *</label><input type="number" name="quantite" required min="1" placeholder="Ex : 5"/></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn-cancel" onclick="document.getElementById('modalAjout').classList.remove('show')">Annuler</button>
        <button type="submit" class="btn-save">Ajouter</button>
      </div>
    </form>
  </div>
</div>

<!-- MODAL MODIFICATION -->
<div id="modalModif" class="overlay">
  <div class="modal">
    <div class="modal-header">
      <h3>Modifier le livre</h3>
      <button class="modal-close" onclick="document.getElementById('modalModif').classList.remove('show')">✕</button>
    </div>
    <form action="${pageContext.request.contextPath}/livres" method="post">
      <input type="hidden" name="action" value="modifier"/>
      <input type="hidden" name="id" id="modifId"/>
      <div class="modal-body">
        <div class="field"><label>Titre *</label><input type="text" name="titre" id="modifTitre" required/></div>
        <div class="field"><label>Auteur *</label><input type="text" name="auteur" id="modifAuteur" required/></div>
        <div class="field"><label>Genre *</label>
          <select name="genre" id="modifGenre" required>
            <option value="">-- Choisir --</option>
            <option>Roman</option><option>Science-Fiction</option><option>Policier</option>
            <option>Histoire</option><option>Philosophie</option><option>Informatique</option><option>Autre</option>
          </select>
        </div>
        <div class="field"><label>Quantité *</label><input type="number" name="quantite" id="modifQuantite" required min="0"/></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn-cancel" onclick="document.getElementById('modalModif').classList.remove('show')">Annuler</button>
        <button type="submit" class="btn-save">Sauvegarder</button>
      </div>
    </form>
  </div>
</div>

<script>
function ouvrirModif(id, titre, auteur, genre, quantite) {
  document.getElementById('modifId').value       = id;
  document.getElementById('modifTitre').value    = titre;
  document.getElementById('modifAuteur').value   = auteur;
  document.getElementById('modifGenre').value    = genre;
  document.getElementById('modifQuantite').value = quantite;
  document.getElementById('modalModif').classList.add('show');
}
// Fermer en cliquant hors du modal
document.querySelectorAll('.overlay').forEach(o => {
  o.addEventListener('click', function(e) {
    if (e.target === this) this.classList.remove('show');
  });
});
</script>
</body>
</html>
