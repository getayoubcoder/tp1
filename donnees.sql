-- =====================================================================
--  donnees.sql — TP 1 : les données de NovaDistrib (29 lignes)
--  BDR · INPT 1A · PostgreSQL 16
--
--  À exécuter APRÈS schema.sql, dans psql :
--     Docker ou Codespaces :   \i /workspace/tp1/donnees.sql
--     Installation directe :   \i tp1/donnees.sql
--
--  A1. Ajoutez à la fin vos INSERT pour fournisseur et fournit.
--  Données fictives.
-- =====================================================================

\set ON_ERROR_STOP on
\c novadistrib

-- Les tables référencées d'abord, les tables qui font référence ensuite.

-- 3 catégories et 6 produits : les lignes du TP 0
INSERT INTO categorie (id_cat, libelle) VALUES
    (1, 'Ordinateurs portables'),
    (2, 'Écrans'),
    (3, 'Imprimantes');

INSERT INTO produit (id_prod, designation, prix_vente, stock, id_cat) VALUES
    (1, 'Portable 14 pouces',      6490.00,  8, 1),
    (2, 'Portable 16 pouces',      8990.00,  3, 1),
    (3, 'Écran 24 pouces',         1390.00, 12, 2),
    (4, 'Écran 27 pouces',         2290.00,  0, 2),
    (5, 'Imprimante laser',        1790.00,  5, 3),
    (6, 'Imprimante jet d''encre',  690.00,  0, 3);

-- 6 clients (numéros 21 à 26)
INSERT INTO client (id_client, nom, email, ville, type_client) VALUES
    (21, 'Idrissi Sara',        NULL,                    'Fès',        'particulier'),
    (22, 'Berrada Omar',        'o.berrada@mail.ma',     'Casablanca', 'particulier'),
    (23, 'Alaoui Nadia',        'n.alaoui@mail.ma',      'Rabat',      'particulier'),
    (24, 'Sahara Informatique', 'achats@sahara-info.ma', 'Marrakech',  'entreprise'),
    (25, 'Bureau Plus',         NULL,                    'Casablanca', 'entreprise'),
    (26, 'Fassi Leila',         'l.fassi@mail.ma',       'Rabat',      'particulier');

-- 4 employés (numéros 11 à 14) : le chef est saisi avant ceux qu'il encadre
INSERT INTO employe (id_emp, nom, prenom, poste, date_embauche, salaire, id_chef) VALUES
    (11, 'Lahlou',  'Amine', 'directeur',       '2015-09-01', 30000.00, NULL),
    (12, 'Bennani', 'Salma', 'chef des ventes', '2018-03-15', 18000.00, 11),
    (13, 'Kettani', 'Hamza', 'vendeur',         '2022-01-10',  9500.00, 12),
    (14, 'Squalli', 'Imane', 'vendeur',         '2024-06-03',  8800.00, 12);

-- 4 commandes (numéros 201 à 204)
INSERT INTO commande (id_cmd, date_cmd, statut, id_client, id_vendeur) VALUES
    (201, '2026-11-03', 'livree',   23, 13),
    (202, '2026-11-10', 'livree',   22, 14),
    (203, '2026-11-10', 'en cours', 24, 13),
    (204, '2026-11-24', 'en cours', 23, 14);

-- 6 lignes de commande (prix payé : remise possible pour une entreprise)
INSERT INTO ligne_commande (id_cmd, num_ligne, id_prod, quantite, prix_unitaire) VALUES
    (201, 1, 3,  4, 1390.00),
    (201, 2, 1,  1, 6490.00),
    (202, 1, 5,  2, 1790.00),
    (203, 1, 2,  3, 8590.00),
    (203, 2, 3, 10, 1290.00),
    (204, 1, 5,  1, 1790.00);

-- ---------------------------------------------------------------------
--  A1 — Vos INSERT : 3 fournisseurs, puis 4 lignes de fournit
-- ---------------------------------------------------------------------


\echo 'Données chargées. Lancez l''autocontrôle :  \\i /workspace/tp1/verif_tp1.sql'
