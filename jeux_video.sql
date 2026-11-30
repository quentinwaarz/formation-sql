-- =====================================================
-- Base de données : collection de jeux vidéo
-- =====================================================

-- 1. Nettoyage (ordre inverse des dépendances :
--    on supprime d'abord les tables qui référencent les autres)
DROP TABLE IF EXISTS jeu_plateforme;
DROP TABLE IF EXISTS jeu;
DROP TABLE IF EXISTS plateforme;
DROP TABLE IF EXISTS editeur;

-- 2. Création des tables
CREATE TABLE editeur (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nom TEXT NOT NULL,
  pays TEXT
);

CREATE TABLE jeu (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nom TEXT NOT NULL,
  annee_sortie INTEGER,
  id_editeur INTEGER,
  FOREIGN KEY (id_editeur) REFERENCES editeur(id)
);

CREATE TABLE plateforme (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nom TEXT NOT NULL
);

CREATE TABLE jeu_plateforme (
  id_jeu INTEGER,
  id_plateforme INTEGER,
  PRIMARY KEY (id_jeu, id_plateforme),
  FOREIGN KEY (id_jeu) REFERENCES jeu(id),
  FOREIGN KEY (id_plateforme) REFERENCES plateforme(id)
);

-- 3. Données
INSERT INTO editeur (nom, pays) VALUES ('Nintendo', 'Japon');
INSERT INTO editeur (nom, pays) VALUES ('Ubisoft', 'France');
INSERT INTO editeur (nom, pays) VALUES ('Sony', 'Japon');

INSERT INTO jeu (nom, annee_sortie, id_editeur) VALUES ('Super Mario Odyssey', 2017, 1);
INSERT INTO jeu (nom, annee_sortie, id_editeur) VALUES ('Zelda Breath of the Wild', 2017, 1);
INSERT INTO jeu (nom, annee_sortie, id_editeur) VALUES ('Rayman Legends', 2013, 2);

INSERT INTO plateforme (nom) VALUES ('Switch');
INSERT INTO plateforme (nom) VALUES ('Wii U');
INSERT INTO plateforme (nom) VALUES ('PC');

INSERT INTO jeu_plateforme (id_jeu, id_plateforme) VALUES (1, 1); -- Mario : Switch
INSERT INTO jeu_plateforme (id_jeu, id_plateforme) VALUES (1, 3); -- Mario : PC
INSERT INTO jeu_plateforme (id_jeu, id_plateforme) VALUES (2, 1); -- Zelda : Switch
INSERT INTO jeu_plateforme (id_jeu, id_plateforme) VALUES (2, 2); -- Zelda : Wii U
INSERT INTO jeu_plateforme (id_jeu, id_plateforme) VALUES (3, 3); -- Rayman : PC

-- 4. Requêtes

-- Tous les jeux avec leurs plateformes et leur éditeur, triés par nom
SELECT jeu.nom AS jeu, plateforme.nom AS plateforme, editeur.nom AS editeur
FROM jeu
JOIN jeu_plateforme ON jeu.id = jeu_plateforme.id_jeu
JOIN plateforme ON plateforme.id = jeu_plateforme.id_plateforme
JOIN editeur ON jeu.id_editeur = editeur.id
ORDER BY jeu.nom;

-- Seulement les jeux Nintendo
SELECT jeu.nom AS jeu, plateforme.nom AS plateforme
FROM jeu
JOIN jeu_plateforme ON jeu.id = jeu_plateforme.id_jeu
JOIN plateforme ON plateforme.id = jeu_plateforme.id_plateforme
JOIN editeur ON jeu.id_editeur = editeur.id
WHERE editeur.nom = 'Nintendo'
ORDER BY jeu.nom;