-- =====================================================================
--  schema.sql — TP 1 : le schéma de NovaDistrib (création des tables)
--  BDR · INPT 1A · PostgreSQL 16
--
--  G4. Complétez les 4 trous « ____ » (repère : À COMPLÉTER).
--  A1. Ajoutez vos deux tables fournisseur et fournit, à la fin du fichier.
--
--  Exécution, dans psql :
--     Docker ou Codespaces :   \i /workspace/tp1/schema.sql
--     Installation directe :   \i tp1/schema.sql   (psql lancé depuis le dossier bdr)
--
--  Le script peut être relancé autant de fois que vous voulez : il supprime
--  puis recrée toutes les tables (les données se rechargent avec donnees.sql).
-- =====================================================================

\set ON_ERROR_STOP on
\c novadistrib

-- On repart de zéro. Un seul DROP pour les 8 tables : PostgreSQL les supprime
-- ensemble, quel que soit l'ordre de la liste.
DROP TABLE IF EXISTS fournit, fournisseur, ligne_commande, commande,
                     employe, client, produit, categorie;

-- ---------------------------------------------------------------------
--  1. categorie et produit : les tables du TP 0, inchangées
-- ---------------------------------------------------------------------
CREATE TABLE categorie (
    id_cat   INTEGER     PRIMARY KEY,
    libelle  VARCHAR(40) NOT NULL
);

CREATE TABLE produit (
    id_prod      INTEGER       PRIMARY KEY,
    designation  VARCHAR(80)   NOT NULL,
    prix_vente   NUMERIC(10,2) NOT NULL CHECK (prix_vente > 0),
    stock        INTEGER       NOT NULL DEFAULT 0 CHECK (stock >= 0),
    id_cat       INTEGER       NOT NULL REFERENCES categorie (id_cat)
);

-- ---------------------------------------------------------------------
--  2. client : un particulier ou une entreprise (modèle à lire)
-- ---------------------------------------------------------------------
CREATE TABLE client (
    id_client    INTEGER      PRIMARY KEY,
    nom          VARCHAR(80)  NOT NULL,
    email        VARCHAR(120) UNIQUE,              -- facultatif, mais jamais en double
    ville        VARCHAR(40)  NOT NULL,
    type_client  VARCHAR(12)  NOT NULL
                 CHECK (type_client IN ('particulier', 'entreprise'))
);

-- ---------------------------------------------------------------------
--  3. employe — À COMPLÉTER (2 trous)
--    trou 1 : le poste vaut 'directeur', 'chef des ventes' ou 'vendeur'
--    trou 2 : id_chef fait référence à la colonne id_emp de ... employe
--             (un employé est encadré par un autre employé ; le directeur
--              n'a pas de chef : id_chef reste vide, NULL)
-- ---------------------------------------------------------------------
CREATE TABLE employe (
    id_emp         INTEGER       PRIMARY KEY,
    nom            VARCHAR(40)   NOT NULL,
    prenom         VARCHAR(40)   NOT NULL,
    poste          VARCHAR(20)   NOT NULL CHECK (____),
    date_embauche  DATE          NOT NULL,
    salaire        NUMERIC(10,2) NOT NULL CHECK (salaire > 0),
    id_chef        INTEGER       REFERENCES ____
);

-- ---------------------------------------------------------------------
--  4. commande : un client, un vendeur (modèle à lire)
-- ---------------------------------------------------------------------
CREATE TABLE commande (
    id_cmd      INTEGER     PRIMARY KEY,
    date_cmd    DATE        NOT NULL,
    statut      VARCHAR(10) NOT NULL DEFAULT 'en cours'
                CHECK (statut IN ('en cours', 'livree', 'annulee')),
    id_client   INTEGER     NOT NULL REFERENCES client (id_client),
    id_vendeur  INTEGER     NOT NULL REFERENCES employe (id_emp)
);

-- ---------------------------------------------------------------------
--  5. ligne_commande — À COMPLÉTER (2 trous)
--    trou 3 : id_prod fait référence à la colonne id_prod de produit
--    trou 4 : la clé primaire est le couple (numéro de commande, numéro de ligne)
-- ---------------------------------------------------------------------
CREATE TABLE ligne_commande (
    id_cmd         INTEGER       NOT NULL REFERENCES commande (id_cmd),
    num_ligne      INTEGER       NOT NULL CHECK (num_ligne > 0),
    id_prod        INTEGER       NOT NULL REFERENCES ____,
    quantite       INTEGER       NOT NULL CHECK (quantite > 0),
    prix_unitaire  NUMERIC(10,2) NOT NULL CHECK (prix_unitaire >= 0),
    PRIMARY KEY (____),
    UNIQUE (id_cmd, id_prod)     -- un produit au plus une fois par commande (TD 3)
);

-- ---------------------------------------------------------------------
--  6. A1 — Vos deux tables : fournisseur, puis fournit
--     (schéma du TD 2 : voir l'énoncé, partie 3)
-- ---------------------------------------------------------------------


\echo 'Schéma créé. Tapez  \\dt  pour voir vos tables.'
