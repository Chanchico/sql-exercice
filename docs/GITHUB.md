# Travailler proprement avec Git et GitHub

Le dépôt GitHub est **la seule source de vérité** : tes réponses, ta progression et l'état de la base
se reconstruisent à partir de lui, sur n'importe quel PC. Ce qui n'est pas commité et poussé n'existe pas,
et je ne le corrigerai pas.

## Règles

1. **On ne commite jamais sur `main`.** `main` ne reçoit que des pull requests, avec une CI verte
   (tu mettras en place cette protection dans l'exercice M0-E03).
2. **Une branche par niveau SQL et une par module** : `niveau-02`, `module-00`, … créées depuis un `main` à jour.
   Les deux parcours avancent en parallèle : tu as donc souvent deux branches ouvertes, et tu changes de
   branche avec `git switch` selon ce que tu travailles. Certains exercices demandent une branche
   d'expérimentation courte (`exp/<sujet>`).
3. **SQL : un fichier par question** : `exercices/niveau-02-agregats/reponses/q03.sql` (numéro sur deux chiffres).
   **Code : les chemins sont donnés dans chaque exercice** (dans `modules/MM-<sujet>/`).
4. **Des commits petits et ciblés**, poussés tout de suite. Si je réponds ❌, tu corriges avec un **nouveau** commit
   (pas de `--amend` ni de `push --force` sur ce qui est déjà poussé, sauf sur tes branches `exp/*`
   quand un exercice te l'apprend, et alors avec `--force-with-lease`).
5. **Messages de commit normalisés** (format « Conventional Commits ») :

   | Préfixe | Quand | Exemple |
   |---|---|---|
   | `feat(n2-q03):` | première réponse à une question SQL | `feat(n2-q03): prix moyen des modèles et modèles sans prix` |
   | `feat(m0-e06):` | nouvelle fonctionnalité dans un exercice | `feat(m0-e06): script bash des vols par base` |
   | `fix(...):` | correction après un ❌ ou 🟡 | `fix(m0-e06): code de sortie 2 si la date est invalide` |
   | `test(...):` | ajout ou modification de tests | `test(m0-e08): cas des versions invalides` |
   | `refactor(...):` | réécriture sans changement de comportement | `refactor(n2-q03): alias plus lisibles` |
   | `ci(...):` | workflows GitHub Actions | `ci(m0-e10): lint et tests Python` |
   | `docs(...):` | documentation, notes | `docs(m0-e04): explication du conflit` |
   | `chore(...):` | outillage, config | `chore(m0-e07): ignore le dossier .venv` |

   Le message dit **ce que fait** le changement, pas « réponse q3 », « suite » ni « update ».
6. **Fin de niveau ou de module** : pull request vers `main`, je la relis, tu merges quand c'est validé.
7. On ne commite **jamais** de secret : fichier `.env`, clé de compte de service Google Cloud (`*.json`),
   mot de passe dans le code.

## Le cycle d'une question

```bash
git switch niveau-02
```

```bash
git pull
```

Écris ta requête dans `exercices/niveau-02-agregats/reponses/q03.sql`, en commençant par un en-tête :

```sql
-- N2-Q03 : prix moyen des modèles
SELECT ...;
```

Teste-la (`psql` ou ton client SQL), puis :

```bash
git add exercices/niveau-02-agregats/reponses/q03.sql
```

```bash
git commit -m "feat(n2-q03): prix moyen des modèles et modèles sans prix"
```

```bash
git push
```

Passe la checklist (`docs/CHECKLIST.md`), puis envoie-moi `réponse: N2-Q03 (temps passé)`.

## Commencer un niveau ou un module

```bash
git switch main
```

```bash
git pull
```

```bash
git switch -c niveau-02
```

```bash
git push -u origin niveau-02
```

## Terminer un niveau ou un module

Sur GitHub : **Pull requests → New pull request**, base `main` ← compare `niveau-02` (ou `module-00`).
Le modèle de description se remplit automatiquement : complète-le. Une fois le niveau validé, merge-la,
puis repars d'un `main` à jour pour le niveau suivant.

La vérification automatique (GitHub Actions, onglet **Actions**) rejoue toutes tes réponses sur une base
neuve à chaque push : si elle est rouge, une de tes requêtes ne s'exécute pas.

## Changer de PC

```bash
git clone https://github.com/chanchico/sql-exercice.git
```

```bash
cd sql-exercice
```

```bash
docker compose up -d
```

Si tes réponses modifient la base (à partir des niveaux avancés), reconstruis l'état exact où tu t'étais arrêté :

```bash
./scripts/rejouer.sh --reset
```

## Commandes utiles

| Besoin | Commande |
|---|---|
| Où suis-je, qu'est-ce qui a changé ? | `git status` |
| Historique lisible | `git log --oneline --graph --all` |
| Voir ce que je vais commiter | `git diff --staged` |
| Annuler une modif non commitée d'un fichier | `git restore <fichier>` |
| Récupérer le travail distant | `git pull` |
