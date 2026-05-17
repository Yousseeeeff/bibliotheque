<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="currentPage" value="emprunts"/>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8"/>
<title>BiblioApp — Emprunts</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { background:#f0f2f5; padding-top:76px; }
.page { max-width:1200px; margin:0 auto; padding:28px 24px; }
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
thead th { background:#f7f8fa; padding:13px 16px; text-align:left; font-size:12px;
           font-weight:700; color:#666; text-transform:uppercase; letter-spacing:.5px; border-bottom:1px solid #eee; }
tbody td { padding:13px 16px; font-size:13px; color:#333; border-bottom:1px solid #f5f5f5; }
tbody tr:last-child td { border-bottom:none; }
tbody tr:hover { background:#fafafa; }
.badge { display:inline-flex; align-items:center; padding:3px 11px; border-radius:20px; font-size:11px; font-weight:700; }
.badge-encours  { background:#e8f0fe; color:#2244cc; }
.badge-retourne { background:#e6f9ee; color:#1a7a40; }
.badge-retard   { background:#fff0f0; color:#c0392b; }
.btn-edit { padding:5px 12px; background:#eef2ff; color:#2244cc; border:none; border-radius:8px;
            font-size:12px; font-weight:600; cursor:pointer; margin-right:5px; transition:background .2s; }
.btn-edit:hover { background:#dde6ff; }
.btn-del  { padding:5px 12px; background:#fff0f0; color:#c0392b; border:none; border-radius:8px;
            font-size:12px; font-weight:600; cursor:pointer; transition:background .2s; }
.btn-del:hover { background:#ffd9d9; }
.overlay { display:none; position:fixed; inset:0; background:rgba(0,0,0,.45); z-index:200;
           align-items:center; justify-content:center; }
.overlay.show { display:flex; }
.modal { background:#fff; border-radius:20px; width:100%; max-width:500px;
         box-shadow:0 20px 60px rgba(0,0,0,.2); max-height:90vh; overflow-y:auto; }
.modal-header { display:flex; align-items:center; justify-content:space-between;
                padding:22px 26px 18px; border-bottom:1px solid #f0f0f0; position:sticky; top:0; background:#fff; }
.modal-header h3 { font-size:17px; font-weight:700; color:#1a1a2e; }
.modal-close { background:none; border:none; font-size:20px; cursor:pointer; color:#999; }
.modal-body { padding:22px 26px; }
.field { margin-bottom:16px; }
.field label { display:block; font-size:12px; font-weight:700; color:#555; margin-bottom:6px; }
.field input, .field select { width:100%; padding:10px 14px; background:#f7f8fa;
  border:1.5px solid #e8eaed; border-radius:10px; font-size:14px; color:#1a1a2e;
  outline:none; transition:all .2s; }
.field input:focus, .field select:focus { border-color:#1a1a2e; background:#fff; }
.grid-2 { display:grid; grid-template-columns:1fr 1fr; gap:12px; }
.modal-footer { display:flex; gap:10px; padding:0 26px 22px; }
.btn-cancel { flex:1; padding:11px; background:#f5f5f5; color:#555; border:none;
              border-radius:10px; font-size:14px; font-weight:600; cursor:pointer; }
.btn-save   { flex:1; padding:11px; background:#1a1a2e; color:#fff; border:none;
              border-radius:10px; font-size:14px; font-weight:700; cursor:pointer; }
.btn-save:hover { background:#2d2d4e; }
.empty { text-align:center; padding:60px; color:#aaa; }
.empty-icon { font-size:48px; margin-bottom:12px; }
</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="page">
  <div class="topbar">
    <div>
      <h1>🔄 Gestion des Emprunts</h1>
      <p>Suivez les emprunts et retours de livres</p>
    </div>
    <button class="btn-add" onclick="document.getElementById('modalAjout').classList.add('show')">
      ＋ Nouvel emprunt
    </button>
  </div>

  <c:if test="${param.success == 'ajout'}">
    <div class="alert alert-success">✓ Emprunt enregistré avec succès.</div>
  </c:if>
  <c:if test="${param.success == 'modif'}">
    <div class="alert alert-success">✓ Emprunt modifié avec succès.</div>
  </c:if>
  <c:if test="${param.success == 'suppression'}">
    <div class="alert alert-success">✓ Emprunt supprimé.</div>
  </c:if>
  <c:if test="${not empty erreur}">
    <div class="alert alert-error">⚠ ${erreur}</div>
  </c:if>

  <div class="table-card">
    <c:choose>
      <c:when test="${not empty emprunts}">
        <table>
          <thead>
            <tr>
              <th>#</th>
              <th>Livre</th>
              <th>Emprunteur</th>
              <th>Email</th>
              <th>Date emprunt</th>
              <th>Date retour</th>
              <th>Statut</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="e" items="${emprunts}">
              <tr>
                <td style="color:#aaa;font-size:12px;">${e.id}</td>
                <td style="font-weight:600;color:#1a1a2e;">${e.titreLivre}</td>
                <td>${e.emprunteurNom}</td>
                <td style="color:#888;font-size:12px;">${e.emprunteurEmail}</td>
                <td>${e.dateEmprunt}</td>
                <td>${e.dateRetour}</td>
                <td>
                  <c:choose>
                    <c:when test="${e.statutRes == 'Retourné' || e.statut == 'Retourné'}">
                      <span class="badge badge-retourne">✓ Retourné</span>
                    </c:when>
                    <c:when test="${e.statutRes == 'En retard' || e.statut == 'En retard'}">
                      <span class="badge badge-retard">⚠ En retard</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge badge-encours">● En cours</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <button class="btn-edit"
                    onclick="ouvrirModif('${e.id}','${e.idLivre}','${e.emprunteurNom}','${e.emprunteurEmail}','${e.dateEmprunt}','${e.dateRetour}','${e.statut}')">
                    ✏ Modifier
                  </button>
                  <form method="post" action="${pageContext.request.contextPath}/emprunts"
                        style="display:inline;" onsubmit="return confirm('Supprimer cet emprunt ?')">
                    <input type="hidden" name="action" value="supprimer"/>
                    <input type="hidden" name="id" value="${e.id}"/>
                    <button type="submit" class="btn-del">🗑</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </c:when>
      <c:otherwise>
        <div class="empty">
          <div class="empty-icon">🔄</div>
          <p>Aucun emprunt enregistré. Ajoutez-en un !</p>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<!-- MODAL AJOUT -->
<div id="modalAjout" class="overlay">
  <div class="modal">
    <div class="modal-header">
      <h3>Nouvel emprunt</h3>
      <button class="modal-close" onclick="document.getElementById('modalAjout').classList.remove('show')">✕</button>
    </div>
    <form action="${pageContext.request.contextPath}/emprunts" method="post">
      <input type="hidden" name="action" value="ajouter"/>
      <div class="modal-body">
        <div class="field">
          <label>Livre *</label>
          <select name="idLivre" required>
            <option value="">-- Choisir un livre --</option>
            <c:forEach var="l" items="${livres}">
              <option value="${l.id}">${l.titre} — ${l.auteur}</option>
            </c:forEach>
          </select>
        </div>
        <div class="grid-2">
          <div class="field">
            <label>Nom emprunteur *</label>
            <input type="text" name="emprunteurNom" required placeholder="Ex : Youssef Elbasri"/>
          </div>
          <div class="field">
            <label>Email emprunteur *</label>
            <input type="email" name="emprunteurEmail" required placeholder="email@domaine.ma"/>
          </div>
        </div>
        <div class="grid-2">
          <div class="field">
            <label>Date d'emprunt *</label>
            <input type="date" name="dateEmprunt" required/>
          </div>
          <div class="field">
            <label>Date de retour prévue *</label>
            <input type="date" name="dateRetour" required/>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn-cancel"
                onclick="document.getElementById('modalAjout').classList.remove('show')">Annuler</button>
        <button type="submit" class="btn-save">Enregistrer</button>
      </div>
    </form>
  </div>
</div>

<!-- MODAL MODIFICATION -->
<div id="modalModif" class="overlay">
  <div class="modal">
    <div class="modal-header">
      <h3>Modifier l'emprunt</h3>
      <button class="modal-close" onclick="document.getElementById('modalModif').classList.remove('show')">✕</button>
    </div>
    <form action="${pageContext.request.contextPath}/emprunts" method="post">
      <input type="hidden" name="action" value="modifier"/>
      <input type="hidden" name="id" id="modifId"/>
      <div class="modal-body">
        <div class="field">
          <label>Livre *</label>
          <select name="idLivre" id="modifIdLivre" required>
            <c:forEach var="l" items="${livres}">
              <option value="${l.id}">${l.titre} — ${l.auteur}</option>
            </c:forEach>
          </select>
        </div>
        <div class="grid-2">
          <div class="field">
            <label>Nom emprunteur *</label>
            <input type="text" name="emprunteurNom" id="modifNom" required/>
          </div>
          <div class="field">
            <label>Email emprunteur *</label>
            <input type="email" name="emprunteurEmail" id="modifEmail" required/>
          </div>
        </div>
        <div class="grid-2">
          <div class="field">
            <label>Date d'emprunt *</label>
            <input type="date" name="dateEmprunt" id="modifDateEmprunt" required/>
          </div>
          <div class="field">
            <label>Date de retour *</label>
            <input type="date" name="dateRetour" id="modifDateRetour" required/>
          </div>
        </div>
        <div class="field">
          <label>Statut *</label>
          <select name="statut" id="modifStatut" required>
            <option value="En cours">En cours</option>
            <option value="Retourné">Retourné</option>
            <option value="En retard">En retard</option>
          </select>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn-cancel"
                onclick="document.getElementById('modalModif').classList.remove('show')">Annuler</button>
        <button type="submit" class="btn-save">Sauvegarder</button>
      </div>
    </form>
  </div>
</div>

<script>
function ouvrirModif(id, idLivre, nom, email, dateEmprunt, dateRetour, statut) {
  document.getElementById('modifId').value          = id;
  document.getElementById('modifIdLivre').value     = idLivre;
  document.getElementById('modifNom').value         = nom;
  document.getElementById('modifEmail').value       = email;
  document.getElementById('modifDateEmprunt').value = dateEmprunt;
  document.getElementById('modifDateRetour').value  = dateRetour;
  document.getElementById('modifStatut').value      = statut;
  document.getElementById('modalModif').classList.add('show');
}
document.querySelectorAll('.overlay').forEach(o => {
  o.addEventListener('click', function(e) {
    if (e.target === this) this.classList.remove('show');
  });
});
</script>
</body>
</html>
