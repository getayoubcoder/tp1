-- =====================================================================
--  requetes.sql — TP 1 : les premières questions de la direction
--  Binôme : NOM Prénom · NOM Prénom
--  Base : novadistrib (PostgreSQL 16)
--
--  Exécution, dans psql :
--     Docker ou Codespaces :   \i /workspace/tp1/requetes.sql
--     Installation directe :   \i tp1/requetes.sql
--
--  Règles : mots-clés en MAJUSCULES, une clause par ligne, un « ; » à la fin.
--  Après chaque requête qui marche : git add, puis git commit (un commit par requête).
-- =====================================================================

\c novadistrib

-- Exemple (déjà fait) : les produits en rupture de stock.
-- Algèbre : π designation ( σ stock = 0 (produit) )
\echo '--- Exemple'
SELECT designation
FROM produit
WHERE stock = 0;

-- Q1. Dans quelles villes avons-nous des clients ? (chaque ville une seule fois,
--     par ordre alphabétique)
\echo '--- Q1'


-- Q2. Quels produits coûtent entre 1 000 et 3 000 DH, bornes comprises ?
--     (désignation et prix, du plus cher au moins cher)
\echo '--- Q2'


-- Q3. Quels clients habitent Rabat ou Casablanca ? (numéro, nom et ville)
\echo '--- Q3'


-- Q4. Quels produits ont « pouces » dans leur désignation ?
\echo '--- Q4'


-- Q5. Quels clients n'ont pas d'e-mail ? (numéro et nom)
\echo '--- Q5'


-- Q6. Quels produits n'ont jamais été vendus ? (leur numéro)
\echo '--- Q6'


-- Q7 (bonus). Quels produits sont proposés à la fois par le fournisseur 51
--     et par le fournisseur 52 ? (leur numéro)
\echo '--- Q7 (bonus)'

