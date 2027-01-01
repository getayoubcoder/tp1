# Compte rendu — TP 2 : Jointures et agrégats

**Binôme :** NOM Prénom · NOM Prénom
**Groupe :** …  **Date :** …

> Les requêtes sont dans `requetes.sql`, dans l'ordre des questions.
> Pour chaque question : la requête, un extrait du résultat (5 lignes au plus) et une phrase
> d'explication.
> Pour A1 à A4, la ligne **Papier** dit si la requête de la feuille était juste du premier
> coup. Si non, écrivez l'erreur en une phrase. Une erreur trouvée et expliquée compte autant
> qu'une réponse juste du premier coup.

## La feuille

| Partie | Photo | Commit de la photo (`git log --oneline`) |
|---|---|---|
| 4 (A1–A4) | ![partie 4](papier/partie4.jpg) | … |

Sans téléphone : écrivez ici « feuille signée ».

## 1. La base `gestion_commerciale`

**C1.** Nombre de lignes de `client`, `commande` et `ligne_commande` :

| client | commande | ligne_commande |
|---|---|---|
| … | … | … |

**C2.** Les deux différences entre `\d produit` et le `produit` de votre `tp1/schema.sql` :

1. …
2. …

## 2. Le piège du produit cartésien

**P1.** Résultat de `SELECT COUNT(*) FROM client, commande;` : …

D'où vient ce nombre ? …

**P2.** Message de PostgreSQL pour `JOIN` sans `ON` :

```
…
```

## 3. Les jointures (exercice guidé)

### J2. Les commandes du 2025-08-01, avec client et vendeur

```sql
-- requête
```

Résultat : …

Explication : …

### J3. Le détail de la commande 2867

```sql
-- requête
```

Résultat : …

Explication : …

### J4. Chaque employé et son chef

```sql
-- requête
```

Résultat (extrait) : …

Avec `JOIN` : … lignes. Avec `LEFT JOIN` : … lignes. Explication : …

### J5. Les absents

```sql
-- J5 a : clients sans commande
-- J5 b : produits jamais vendus
```

Résultat : … clients ; … produits.

Explication : …

## 4. Les agrégats (exercice autonome)

> A1 à A4 : d'abord la feuille et sa photo, puis la machine. A5 (bonus) : machine seule.

### A1. Le CA de chaque mois

Lignes prévues sur papier : … · Lignes obtenues : …

```sql
-- requête finale
```

Résultat (extrait) : …

Papier : …

### A2. Le top 5 des vendeurs

Lignes prévues sur papier : … · Lignes obtenues : …

```sql
-- requête finale
```

Résultat (extrait) : …

Papier : …

### A3. Les catégories au-dessus de 10 000 000 DH

Lignes prévues sur papier : … · Lignes obtenues : …

```sql
-- requête finale
```

Résultat (extrait) : …

Papier : …

### A4. Le nombre de commandes par employé

Lignes prévues sur papier : … · Lignes obtenues : …

```sql
-- requête finale
```

Résultat (extrait) : …

Papier : …

### A5 (bonus). Les clients d'au moins 21 commandes

```sql
-- requête
```

Résultat : …

## 5. Réflexion

**R1.** En J4, pourquoi `JOIN` donne-t-il 19 lignes alors que la table `employe` en a 20 ?

…

**R2.** En A4, que donne `COUNT(*)` à la place de `COUNT(co.id_cmd)` pour le directeur ? Pourquoi ?

…

**R3.** En A3, pourquoi le filtre « CA > 10 000 000 » va-t-il dans `HAVING`, alors que le filtre
sur le statut va dans `WHERE` ?

…

## 6. Historique

Collez ici la sortie de `git log --oneline` :

```
…
```

## Difficultés rencontrées
- …
