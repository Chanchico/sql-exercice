# Module 0 — Fondations : poste de travail, Git avancé, bash, Python, CI

**Semaines 1 et 2** (≈ 22 h). Ce module prépare tout le reste : chaque module suivant réutilisera ton
environnement, ton workflow Git, ton projet Python et ta CI.

**Objectifs**
- Un poste de travail prêt pour le data engineering.
- Git au-delà des bases : protéger `main`, résoudre un conflit, réécrire un historique local proprement.
- Des scripts bash robustes.
- Un projet Python professionnel : environnement reproductible (`uv`), tests (`pytest`), lint (`ruff`).
- Une première CI GitHub Actions qui protège `main`.

## Consignes

- Branche `module-00`, créée depuis un `main` à jour. Tous les livrables vont dans `modules/00-fondations/`,
  sauf les workflows (`.github/workflows/`) et les réglages GitHub.
- Commits petits et ciblés : `feat(m0-e06): …`, `test(m0-e08): …`, `ci(m0-e10): …`, `docs(m0-e04): …`.
- Chaque exercice liste des **critères d'acceptation** : coche-les tous avant `réponse: M0-ENN (temps passé)`.
- Sous Windows, travaille dans **WSL 2** (Ubuntu) : Docker Desktop l'utilise déjà, et tout le module suppose un
  terminal Linux. Clone le dépôt **dans** WSL (`~/…`), pas dans `/mnt/c/…`.

---

### M0-E01 — Le poste de travail (≈ 1 h)

Installe ou vérifie : Git, Docker (avec Compose), [uv](https://docs.astral.sh/uv/) (il installera Python pour toi),
un éditeur (VS Code conseillé, avec les extensions Python, Ruff et YAML).

Livrable : `modules/00-fondations/ENVIRONNEMENT.md`, qui contient :
- ton système d'exploitation (et la distribution WSL si Windows), ta RAM ;
- la sortie de `git --version`, `docker --version`, `docker compose version`, `uv --version`,
  `uv run --python 3.12 python --version`.

Critères d'acceptation
- [ ] Le fichier existe, au bon chemin, avec les 5 sorties de commande dans des blocs de code.
- [ ] Docker Compose est en version 2 (`docker compose`, sans tiret) et uv fournit un Python 3.12.

### M0-E02 — Configurer Git (≈ 30 min)

Configure Git **globalement** : ton nom et ton email, `main` comme branche par défaut des nouveaux dépôts,
ton éditeur, `pull` en mode rebase par défaut, et un alias `git lg` qui affiche l'historique en graphe
sur une ligne par commit (toutes les branches).

Livrable : une section « Configuration Git » dans `ENVIRONNEMENT.md` avec la sortie de
`git config --global --list` (retire l'email si tu ne veux pas qu'il soit public : le dépôt est **public**)
et une capture texte de `git lg` (les 10 premières lignes suffisent).

Critères d'acceptation
- [ ] `init.defaultBranch=main`, `pull.rebase=true` et l'alias `lg` apparaissent.
- [ ] `git lg` montre le graphe (branches et merges visibles).

### M0-E03 — Protéger `main` (≈ 30 min)

Sur GitHub (**Settings → Branches** ou **Rules → Rulesets**), protège `main` :
- aucune modification sans pull request ;
- les vérifications de statut doivent réussir avant le merge (au minimum `rejouer`, le job qui rejoue
  les réponses SQL) ;
- pas de push forcé, pas de suppression de la branche.
- ces règles s'appliquent **aussi aux administrateurs** (par défaut, toi, le propriétaire, pourrais les contourner).

Ne demande pas d'approbation obligatoire : tu es seul sur le dépôt et tu ne pourrais plus merger.

Livrable : rien dans le dépôt, je vérifie la configuration via l'API GitHub. Ajoute simplement une ligne
dans `ENVIRONNEMENT.md` : « main protégée le JJ/MM ».

Critères d'acceptation
- [ ] Un `git push origin main` direct est refusé (essaie-le avec un commit vide **sur une copie locale jetable** de `main`, puis supprime ce commit local). Ce test est pour toi : rien à livrer, je le déduis de la configuration lue via l'API.
- [ ] La règle exige le statut `rejouer` et ne peut pas être contournée par l'administrateur.

### M0-E04 — Provoquer et résoudre un conflit (≈ 1 h 30)

1. Sur `module-00`, crée `modules/00-fondations/git/flotte.txt` avec 5 lignes (une par drone de ton choix :
   `numéro de série;statut`). Commite et pousse.
2. Crée une branche `exp/conflit` depuis `module-00`. Sur `exp/conflit`, change le statut de la **3ᵉ ligne**.
   Commite.
3. Reviens sur `module-00` et change **la même ligne** autrement. Commite.
4. Merge `exp/conflit` dans `module-00` : un conflit apparaît. Résous-le en gardant une version que tu justifies,
   termine le merge, pousse `module-00`, puis supprime `exp/conflit` (en local et sur GitHub si tu l'as poussée).
5. Explique dans `modules/00-fondations/git/CONFLIT.md` : ce que signifient les marqueurs `<<<<<<<`, `=======`,
   `>>>>>>>`, ce que tu as choisi et pourquoi, et la sortie de `git lg` autour du merge.

Critères d'acceptation
- [ ] L'historique de `module-00` contient un **commit de merge** (deux parents) qui touche `flotte.txt`.
- [ ] Aucun marqueur de conflit ne reste dans le fichier.
- [ ] `CONFLIT.md` répond aux trois points.

> ⚠️ **Piège de M0-E04** : avec `pull.rebase=true` (réglé en M0-E02), un `git pull` **rejoue tes commits locaux
> un par un et supprime les commits de merge**. Fais ton `git pull` **avant** de créer `exp/conflit`, puis
> enchaîne conflit → merge → `git push` **sans aucun `git pull` entre le merge et le push**. Si le push est refusé
> parce que `origin/module-00` a avancé, ne fais pas `git pull` : demande-toi pourquoi (un `indice:` est possible).

### M0-E05 — Un historique propre avec rebase (≈ 2 h)

1. Crée `exp/rebase` depuis `module-00`. Ajoute `modules/00-fondations/git/REBASE.md` en **trois** commits
   volontairement brouillons (`wip`, `wip 2`, `oups`). **Pousse** `exp/rebase`.
2. Pendant ce temps, fais un petit commit sur `module-00` (par exemple dans `ENVIRONNEMENT.md`) et pousse-le.
3. Sur `exp/rebase`, avec un **rebase interactif**, fusionne les trois commits en **un seul** commit au message
   conventionnel (`docs(m0-e05): …`), puis rebase la branche sur le dernier `module-00`.
4. Pousse la branche réécrite avec `--force-with-lease`, puis intègre-la dans `module-00` **sans commit de merge**
   (`git merge --ff-only`). Supprime `exp/rebase`.
5. `REBASE.md` explique : la différence entre merge et rebase, pourquoi on ne réécrit jamais une branche partagée,
   la différence entre `--force` et `--force-with-lease`, et comment `git reflog` permet de récupérer un commit perdu.

Critères d'acceptation
- [ ] Sur `module-00`, `REBASE.md` arrive par **un seul** commit `docs(m0-e05): …`, sans `wip` dans l'historique.
- [ ] L'historique de `module-00` est linéaire à cet endroit (pas de commit de merge pour cet exercice).
- [ ] `REBASE.md` répond aux quatre points.

### M0-E06 — Un script bash robuste (≈ 3 h)

Écris `modules/00-fondations/bash/vols_par_base.sh`, qui affiche au format CSV le nombre de vols ayant décollé
un jour donné (heure de Paris), par base de départ.

Interface :
```
./vols_par_base.sh AAAA-MM-JJ
./vols_par_base.sh --help
```

Sortie (sur la sortie standard, rien d'autre) : une ligne d'en-tête `base_id,nb_vols`, puis une ligne par base,
triée par `nb_vols` décroissant puis `base_id`. Le script interroge la base via `docker exec` et `psql`.

Critères d'acceptation
- [x] Commence par un shebang et `set -euo pipefail`.
- [x] `--help` affiche l'usage et sort avec le code `0`.
- [x] Sans argument, avec trop d'arguments ou avec une date au mauvais format (`13/04/2026`, `2026-4-13`) :
      message d'erreur sur la **sortie d'erreur** et code de sortie `2`.
- [x] Si le conteneur PostgreSQL ne tourne pas : message clair sur la sortie d'erreur et code de sortie `1`.
- [x] `./vols_par_base.sh 2026-04-13` affiche 20 vols au total, répartis sur les bases.
- [x] Le fichier est exécutable dans Git (`git ls-files -s` affiche le mode `100755`).
- [x] [ShellCheck](https://www.shellcheck.net/) ne signale rien.

### M0-E07 — Un projet Python avec uv (≈ 1 h 30)

Crée un projet Python **empaqueté** dans `modules/00-fondations/python/` :
- nom du projet `skyops-tools`, paquet importable `skyops_tools`, disposition `src/` ;
- Python ≥ 3.12 ;
- dépendance : `psycopg[binary]` ; dépendances de développement : `pytest` et `ruff` ;
- `uv.lock` commité, le dossier `.venv` ignoré par Git ;
- configuration de ruff dans `pyproject.toml` (longueur de ligne 100, et au minimum les règles `E`, `F`, `I`, `B`, `UP`).

Critères d'acceptation
- [x] Depuis `modules/00-fondations/python/`, `uv sync` puis `uv run python -c "import skyops_tools"` fonctionnent.
- [x] `uv run ruff check` et `uv run ruff format --check` passent.
- [x] Ni `.venv/` ni `__pycache__/` ne sont commités.

### M0-E08 — Une fonction et ses tests (≈ 3 h)

Tu te souviens de N1-Q12 ? On le refait en Python, proprement.

Dans `src/skyops_tools/versions.py` :
- `parse_version(version: str) -> tuple[int, int, int]` : transforme `"1.12.0"` en `(1, 12, 0)` ;
  lève `ValueError` avec un message clair si la chaîne n'est pas de la forme `entier.entier.entier`
  (`"1.12"`, `"1.a.0"`, `""`, `"1.2.3.4"`, `" 1.2.3"`…) ;
- `sort_versions(versions: list[str], descending: bool = False) -> list[str]` : trie selon l'ordre sémantique,
  sans modifier la liste reçue.

Dans `tests/test_versions.py` : au moins 8 tests, dont des tests **paramétrés** (`pytest.mark.parametrize`)
pour les chaînes invalides.

Critères d'acceptation
- [ ] `uv run pytest` passe, avec au moins 8 tests.
- [ ] `sort_versions(["1.9.0", "1.12.0", "1.10.1"])` renvoie `["1.9.0", "1.10.1", "1.12.0"]`.
- [ ] Les fonctions ont des annotations de type et une docstring.
- [ ] ruff (lint et format) passe.

### M0-E09 — Un script d'export (≈ 4 h)

Écris `src/skyops_tools/export_vols.py`, utilisable ainsi :

```
uv run python -m skyops_tools.export_vols --date 2026-04-13 --sortie vols_2026-04-13.csv
```

Il exporte en CSV les vols qui ont décollé ce jour-là (heure de Paris), avec l'en-tête
`flight_id,drone_id,takeoff_at,landing_at,status`, triés par `takeoff_at` puis `flight_id`.

Critères d'acceptation
- [ ] Connexion configurée **uniquement** par les variables d'environnement standard de PostgreSQL
      (`PGHOST`, `PGPORT`, `PGUSER`, `PGPASSWORD`, `PGDATABASE`) ; aucun mot de passe dans le code.
      Un fichier `modules/00-fondations/python/.env.example` documente ces variables.
- [ ] Requête **paramétrée** : la date n'est jamais insérée dans le SQL par concaténation ou f-string.
- [ ] Le nombre de lignes exportées est affiché sur la sortie d'erreur, via le module `logging`.
- [ ] Date invalide → message clair et code de sortie `2` (laisse `argparse` faire le travail).
- [ ] Base injoignable → message clair (pas de trace d'erreur Python brute) et code de sortie `1`.
- [ ] Pour le 13 avril 2026 : 20 lignes, et le vol sans atterrissage a un `landing_at` vide.
- [ ] Les fichiers CSV produits ne sont pas commités.

### M0-E10 — Ta première CI (≈ 3 h)

Crée `.github/workflows/fondations.yml` :
- déclenché sur les `push` et les `pull_request` qui touchent `modules/00-fondations/**` ou le workflow lui-même ;
- un job `python` : installe uv (action officielle `astral-sh/setup-uv`), puis lance `ruff check`,
  `ruff format --check` et `pytest` depuis `modules/00-fondations/python/` ;
- un job `bash` : lance ShellCheck sur les scripts de `modules/00-fondations/bash/`.

Puis ajoute les jobs `python` et `bash` aux vérifications obligatoires de `main` (M0-E03), et un badge de statut
du workflow en haut de `modules/00-fondations/ENVIRONNEMENT.md`.

Critères d'acceptation
- [ ] Le workflow est vert sur `module-00`.
- [ ] Un commit qui casse volontairement un test rend le workflow rouge (fais-le sur une branche `exp/ci-rouge`,
      constate, puis supprime la branche) ; donne le lien du run rouge dans ton message `réponse:`.
- [ ] Les jobs `python` et `bash` sont exigés par la protection de `main`.

### M0-E11 (défi) — Un test d'intégration en CI (≈ 3 h)

Ajoute `tests/test_export_integration.py`, marqué `@pytest.mark.integration`, qui lance réellement l'export du
13 avril 2026 sur une vraie base PostgreSQL et vérifie le fichier produit (20 lignes, en-tête, tri).
- En local, ces tests sont **ignorés** si la base n'est pas joignable (`pytest.skip`), et les tests unitaires
  restent rapides (`uv run pytest -m "not integration"`).
- En CI, un job `integration` démarre la base avec `docker compose up -d postgres` et `./scripts/attendre_init.sh`,
  puis lance `uv run pytest -m integration`.

Critères d'acceptation
- [ ] Le job `integration` est vert et exécute réellement le test (il n'est pas « skipped » : vérifie le log).
- [ ] Le marqueur `integration` est déclaré dans `pyproject.toml` (pas d'avertissement pytest).

### M0-E12 (bonus) — Des hooks pre-commit (≈ 1 h)

Ajoute `.pre-commit-config.yaml` à la racine du dépôt : ruff (lint et format), ShellCheck, suppression des espaces
en fin de ligne, fin de fichier, détection des gros fichiers et des clés privées. Installe-le avec
`uvx pre-commit install` et lance-le une fois sur tout le dépôt.

Critères d'acceptation
- [ ] `uvx pre-commit run --all-files` passe.
- [ ] Explique en 3 lignes dans `ENVIRONNEMENT.md` la différence entre un hook pre-commit et la CI.
