# BiblioApp — Guide de démarrage
## De zéro au serveur en 5 étapes

---

## ✅ PRÉREQUIS

- JDK 17+
- Maven 3.9+
- VS Code avec "Extension Pack for Java"
- Tomcat 10.1+

---

## 📁 ÉTAPE 1 — Structure du projet

```
bibliotheque/
├── pom.xml
├── database.sql
└── src/main/
    ├── java/com/biblio/
    │   ├── controller/   LoginServlet, LogoutServlet, LivreServlet, EmpruntServlet
    │   ├── dao/          AdminDAO, LivreDAO, EmpruntDAO
    │   ├── model/        Admin, Livre, Emprunt
    │   ├── filter/       AuthFilter, EncodingFilter
    │   └── utils/        DBConnection, PasswordUtils
    └── webapp/
        ├── index.jsp
        └── WEB-INF/
            ├── web.xml
            └── views/
                ├── login.jsp
                ├── navbar.jsp
                ├── livres.jsp
                └── emprunts.jsp
```

---

## 🗄️ ÉTAPE 2 — Base de données Supabase

1. Va sur https://supabase.com → ton projet → **SQL Editor**
2. Colle et exécute le contenu de `database.sql`
3. Note l'URL de connexion : **Settings → Database → URI**

---

## 🔧 ÉTAPE 3 — Configurer DBConnection.java

Ouvre `src/main/java/com/biblio/utils/DBConnection.java` :

```java
private static final String URL      = "jdbc:postgresql://db.XXXX.supabase.co:5432/postgres";
private static final String USER     = "postgres";
private static final String PASSWORD = "TON_MOT_DE_PASSE";
```

---

## 🚀 ÉTAPE 4 — Compiler et lancer

Dans le terminal VS Code (dossier `bibliotheque/`) :

```bash
# Compiler
mvn clean package

# Lancer avec Tomcat embarqué
mvn tomcat10:run
```

---

## 🌐 ÉTAPE 5 — Ouvrir dans le navigateur

```
http://localhost:8080/bibliotheque/login
```

**Compte admin de test :**
- Email : `admin@biblio.ma`
- Mot de passe : `admin123`

---

## 📌 URLs

| Page | URL |
|------|-----|
| Login | /bibliotheque/login |
| Livres | /bibliotheque/livres |
| Emprunts | /bibliotheque/emprunts |
| Logout | /bibliotheque/logout |
