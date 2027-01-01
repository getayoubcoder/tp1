# Compte rendu — TP 1 : Git et premier SQL

**Binôme :** AMZAL Ayoub · ASSATA Brahim
**Groupe :** …  **Date :** 31/12/2026

> Les requêtes sont dans `requetes.sql`, dans l'ordre des questions.
> Pour Q1 à Q6, la ligne **Papier** dit si la requête de la feuille était juste du premier
> coup, et si le résultat prévu était le bon. Si non, écrivez l'erreur en une phrase. Une
> erreur trouvée et expliquée compte autant qu'une réponse juste du premier coup.
> Symboles à copier-coller : σ π ρ ∪ ∩ − × ⋈ ≥ ≤ ≠ ∧ ∨

## La feuille

| Partie | Photo | Commit de la photo (`git log --oneline`) |
|---|---|---|
| 3 (Q1–Q6) | ![partie 3](1000097607.jpg) | … |

Sans téléphone : écrivez ici « feuille signée ».

## 1. Git

**R1.** Quelle différence entre `git add` et `git commit` ?

`git add` place les modifications dans l'index (zone de préparation). `git commit` enregistre le contenu de l'index dans l'historique du dépôt local.

**R2.** Juste après un `git commit`, votre travail est-il sur GitHub ? Pourquoi ?

Non. `git commit` enregistre seulement dans le dépôt local ; il faut faire `git push` pour envoyer le commit sur GitHub.

**R3.** En G3, qu'a fait `git restore requetes.sql` ?

Il a annulé les modifications non indexées de `requetes.sql` : le fichier est revenu à la version de l'index (ici celle du dernier commit, si rien n'avait été ajouté). Ces modifications sont perdues.

## 2. Le schéma (exercice guidé)

**G4.** Les 4 trous complétés :

```sql
-- trou 1 : CHECK (poste IN ('directeur', 'chef des ventes', 'vendeur'))
-- trou 2 : REFERENCES employe (id_emp)
-- trou 3 : REFERENCES produit (id_prod)
-- trou 4 : PRIMARY KEY (id_cmd, num_ligne)
```

**G6.** Pourquoi `employe` doit-elle être créée avant `commande` ?

Parce que `commande.id_vendeur` est une clé étrangère qui référence `employe (id_emp)` : la table référencée doit déjà exister.

## 3. Fournisseurs (A1)

**Erreur 1** (`fournit` créée avant `fournisseur`) — message de PostgreSQL :

```
ERROR:  relation "fournisseur" does not exist
```

Explication : la clé étrangère `fournit.id_fourn` référence `fournisseur`, qui n'existe pas encore. Il faut créer la table référencée en premier.

**Erreur 2** (`INSERT` avec le fournisseur 54) — message de PostgreSQL :

```
ERROR:  insert or update on table "fournit" violates foreign key constraint "fournit_id_fourn_fkey"
DETAIL:  Key (id_fourn)=(54) is not present in table "fournisseur".
```

Explication : la clé étrangère refuse la ligne, car le fournisseur 54 n'existe pas. Le nom `fournit_id_fourn_fkey` a été choisi par PostgreSQL.

**Erreur 3** (`INSERT` au prix 0.00) — message de PostgreSQL :

```
ERROR:  new row for relation "fournit" violates check constraint "fournit_prix_positif"
DETAIL:  Failing row contains (53, 6, 0.00).
```

Explication : la contrainte `CHECK (prix_achat > 0)` refuse un prix nul. Le nom `fournit_prix_positif` a été choisi par nous, avec `CONSTRAINT`.

## 4. Les requêtes (A2)

> Q1 à Q6 : d'abord la feuille et sa photo, puis la machine. Q7 (bonus) : machine seule.

### Q1. Dans quelles villes avons-nous des clients ?

Algèbre : π ville (client)

```sql
SELECT DISTINCT ville
FROM client
ORDER BY ville;
```

Résultat :

| ville |
|---|
| Casablanca |
| Fès |
| Marrakech |
| Rabat |

Papier : …

### Q2. Les produits entre 1 000 et 3 000 DH

Algèbre : π designation, prix_vente ( σ prix_vente ≥ 1000 ∧ prix_vente ≤ 3000 (produit) )

```sql
SELECT designation, prix_vente
FROM produit
WHERE prix_vente BETWEEN 1000 AND 3000
ORDER BY prix_vente DESC;
```

Résultat :

| designation | prix_vente |
|---|---|
| Écran 27 pouces | 2290.00 |
| Imprimante laser | 1790.00 |
| Écran 24 pouces | 1390.00 |

Papier : …

### Q3. Les clients de Rabat ou de Casablanca

Algèbre : π id_client, nom, ville ( σ ville = 'Rabat' ∨ ville = 'Casablanca' (client) )

```sql
SELECT id_client, nom, ville
FROM client
WHERE ville IN ('Rabat', 'Casablanca');
```

Résultat :

| id_client | nom | ville |
|---|---|---|
| 22 | Berrada Omar | Casablanca |
| 23 | Alaoui Nadia | Rabat |
| 25 | Bureau Plus | Casablanca |
| 26 | Fassi Leila | Rabat |

Papier : …

### Q4. Les produits « pouces »

Algèbre : π designation ( σ designation LIKE '%pouces%' (produit) )

```sql
SELECT designation
FROM produit
WHERE designation LIKE '%pouces%';
```

Résultat :

| designation |
|---|
| Portable 14 pouces |
| Portable 16 pouces |
| Écran 24 pouces |
| Écran 27 pouces |

Papier : …

### Q5. Les clients sans e-mail

Algèbre : π id_client, nom ( σ email IS NULL (client) )

```sql
SELECT id_client, nom
FROM client
WHERE email IS NULL;
```

Résultat :

| id_client | nom |
|---|---|
| 21 | Idrissi Sara |
| 25 | Bureau Plus |

Papier : …

### Q6. Les produits jamais vendus

Algèbre : π id_prod (produit) − π id_prod (ligne_commande)

```sql
SELECT id_prod
FROM produit
EXCEPT
SELECT id_prod
FROM ligne_commande;
```

Résultat :

| id_prod |
|---|
| 4 |
| 6 |

Papier : …

### Q7 (bonus). Les produits proposés par 51 et par 52

Algèbre : π id_prod ( σ id_fourn = 51 (fournit) ) ∩ π id_prod ( σ id_fourn = 52 (fournit) )

```sql
SELECT id_prod
FROM fournit
WHERE id_fourn = 51
INTERSECT
SELECT id_prod
FROM fournit
WHERE id_fourn = 52;
```

Résultat :

| id_prod |
|---|
| 1 |

## 5. Historique

Collez ici la sortie de `git log --oneline` :

```
…
```

## Difficultés rencontrées
- …
