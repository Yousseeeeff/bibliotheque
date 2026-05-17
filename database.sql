-- ================================================
-- BiblioApp — Script SQL Supabase
-- 2A ISITD 2025/2026
-- ================================================

-- Table admin
CREATE TABLE IF NOT EXISTS admin (
    id           SERIAL PRIMARY KEY,
    email        VARCHAR(150) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(64)  NOT NULL  -- Hash SHA-256
);

-- Table livres
CREATE TABLE IF NOT EXISTS livres (
    id       SERIAL PRIMARY KEY,
    titre    VARCHAR(200) NOT NULL,
    auteur   VARCHAR(100) NOT NULL,
    genre    VARCHAR(50)  NOT NULL,
    quantite INT          NOT NULL DEFAULT 1
);

-- Table emprunts
CREATE TABLE IF NOT EXISTS emprunts (
    id               SERIAL PRIMARY KEY,
    id_livre         INT REFERENCES livres(id) ON DELETE CASCADE,
    emprunteur_nom   VARCHAR(100) NOT NULL,
    emprunteur_email VARCHAR(150) NOT NULL,
    date_emprunt     DATE NOT NULL,
    date_retour      DATE NOT NULL,
    statut           VARCHAR(20) DEFAULT 'En cours'
);

-- ================================================
-- Compte admin de test
-- Email    : admin@biblio.ma
-- Mot de passe : admin123
-- (Hash SHA-256 avec sel BiblioApp2025@ISITD)
-- ================================================
INSERT INTO admin (email, mot_de_passe) VALUES (
    'admin@biblio.ma',
    'a99f6597bea88a1ef09afd129421ebcead035f428dcf28875da9ec0f2f8d504f'
);
-- ⚠️ Si le hash ci-dessus ne fonctionne pas, génère le tien :
-- Exécute PasswordUtils.hacher("admin123") depuis Java
-- et remplace le hash dans cette requête.

-- Quelques livres de test
INSERT INTO livres (titre, auteur, genre, quantite) VALUES
    ('Le Petit Prince',          'Antoine de Saint-Exupéry', 'Roman',          5),
    ('1984',                     'George Orwell',             'Science-Fiction', 3),
    ('Clean Code',               'Robert C. Martin',          'Informatique',    2),
    ('L''Alchimiste',            'Paulo Coelho',              'Roman',           4),
    ('Le Nom de la Rose',        'Umberto Eco',               'Policier',        2);
