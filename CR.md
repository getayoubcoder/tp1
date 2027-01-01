# Compte rendu — TP 1 : Git et premier SQL

**Binôme :** Ayoub Amzal · Brahim Assata
**Groupe :2…  **Date :26/12/2026 …

> Les requêtes sont dans `requetes.sql`, dans l'ordre des questions.
> Pour Q1 à Q6, la ligne **Papier** dit si la requête de la feuille était juste du premier
> coup, et si le résultat prévu était le bon. Si non, écrivez l'erreur en une phrase. Une
> erreur trouvée et expliquée compte autant qu'une réponse juste du premier coup.
> Symboles à copier-coller : σ π ρ ∪ ∩ − × ⋈ ≥ ≤ ≠ ∧ ∨

## La feuille

| Partie | Photo | Commit de la photo (`git log --oneline`) |
|---|---|---|
| 3 (Q1–Q6) | ![partie 3](C:\Users\lenovo\Downloads\1000097607.jpg) | … |

Sans téléphone : écrivez ici « feuille signée ».

## 1. Git

**R1.** Quelle différence entre `git add` et `git commit` ?

…

**R2.** Juste après un `git commit`, votre travail est-il sur GitHub ? Pourquoi ?

…

**R3.** En G3, qu'a fait `git restore requetes.sql` ?

…

## 2. Le schéma (exercice guidé)

**G4.** Les 4 trous complétés :

```sql
-- trou 1 :
-- trou 2 :
-- trou 3 :
-- trou 4 :
```

**G6.** Pourquoi `employe` doit-elle être créée avant `commande` ?

…

## 3. Fournisseurs (A1)

**Erreur 1** (`fournit` créée avant `fournisseur`) — message de PostgreSQL :

```
…
```

Explication : …

**Erreur 2** (`INSERT` avec le fournisseur 54) — message de PostgreSQL :

```
…
```

Explication : …

**Erreur 3** (`INSERT` au prix 0.00) — message de PostgreSQL :

```
…
```

Explication : …

## 4. Les requêtes (A2)

> Q1 à Q6 : d'abord la feuille et sa photo, puis la machine. Q7 (bonus) : machine seule.

### Q1. Dans quelles villes avons-nous des clients ?

Algèbre : …

```sql
-- requête
```

Résultat :

| ville |
|---|
| … |

Papier : …

### Q2. Les produits entre 1 000 et 3 000 DH

Algèbre : …

```sql
-- requête
```

Résultat : …

Papier : …

### Q3. Les clients de Rabat ou de Casablanca

Algèbre : …

```sql
-- requête
```

Résultat : …

Papier : …

### Q4. Les produits « pouces »

Algèbre : …

```sql
-- requête
```

Résultat : …

Papier : …

### Q5. Les clients sans e-mail

Algèbre : …

```sql
-- requête
```

Résultat : …

Papier : …

### Q6. Les produits jamais vendus

Algèbre : …

```sql
-- requête
```

Résultat : …

Papier : …

### Q7 (bonus). Les produits proposés par 51 et par 52

Algèbre : …

```sql
-- requête
```

Résultat : …

## 5. Historique

Collez ici la sortie de `git log --oneline` :

```
…
```

## Difficultés rencontrées
- …
