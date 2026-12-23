# Progression

> Fichier tenu à jour par Claude après chaque correction, indice, solution et bilan.
> Légende : ⬜ à faire · ✅ validé · 🟡 correct, à améliorer · ❌ incorrect (en cours) · 💡 solution demandée · ⭐ approfondissement

## Tableau de bord

| | |
|---|---|
| **Semaine** | 1 / 13 (début le lundi 7 décembre 2026) — voir `docs/PLANNING.md` |
| **Module en cours** | M1 — Docker & Terraform (M0-E06 à E12 reportés, voir journal) |
| **Niveau SQL en cours** | 2 — Agrégats |
| **Niveaux SQL terminés** | 1 / 10 |
| **Modules terminés** | 0 / 5 (phase 1) |
| **Heures déclarées** | ≈ 9–10 h (niveau 1) · 17 h 35 (M0) |
| **Indices / solutions** | 4 / 1 |
| **Hygiène Git** | C — en progrès, voir « À retravailler » |
| **Prochain bilan** | fin de semaine 2 (20 décembre) |

## Parcours data engineering

| Module | Thème | Statut | Note |
|---|---|---|---|
| M0 | Fondations : poste de travail, Git avancé, bash, Python, CI | ⏸ interrompu après E05 ; E06–E12 reportés | — |
| M1 | Docker & Terraform (GCP) | 🔵 publié le 16/12 | — |
| M2 | Orchestration (Kestra, data lake GCS) | 🔒 | — |
| M3 | Entrepôt de données (BigQuery) | 🔒 | — |
| M4 | Analytics engineering (dbt, CI dbt) | 🔒 | — |
| P | Projet final (OpenSky Network) | 🔒 | — |
| *Phase 2* | M8 Kubernetes · M7 Streaming · M6 Spark · M5 Bruin | 🔒 | — |

### M0 — Fondations

| Exercice | Statut | Tentatives | Indices | Temps | Appréciation |
|---|---|---|---|---|---|
| M0-E01 Poste de travail | ✅ | 2 | 0 | 15 min | 🟡 → ✅ : dépôt recloné dans WSL (`~/sql-exercice`), preuve ajoutée à `ENVIRONNEMENT.md`. Critères remplis : 5 sorties, Compose v2+ (`docker compose`, v5), Python 3.12.16 via uv, Debian sous WSL, 24 Go. Commits : référence en majuscules (`M0-E01`), type `refactor` inadapté (`docs`), double espace ; auteur `Your Name <you@example.com>` (identité Git non configurée, à corriger en M0-E02) |
| M0-E02 Configurer Git | ✅ | 3 | 0 | 35 min | ❌ → 🟡 → ✅ : email valide (masqué dans le fichier public), `core.editor=code --wait`, ligne de commande clarifiée dans `ENVIRONNEMENT.md`. Reste : référence `M0-E02` en majuscules dans 2 commits sur 3 (corrigée au 3ᵉ) ; l'ancien commit 18855be garde l'email invalide ; type `refactor` au lieu de `fix`/`docs` pour le dernier commit |
| M0-E03 Protéger `main` | ✅ | 4 | 0 | 30 min | ❌ ❌ → 🟡 → ✅ : statut `rejouer` (GitHub Actions) exigé, PR obligatoire, pas de push forcé ni de suppression, aucun contournement (admin inclus), nom du ruleset corrigé (« Main Protection »). Les 2 premiers ❌ venaient d'une modification non enregistrée. Commit initial `feat(m0-E03): proctection…` (casse, faute, type) |
| M0-E04 Conflit | 💡 | 3 | 1 | 55 min | ❌ ❌ ❌ : toujours **aucun commit de merge** dans `module-00` (historique linéaire, la ligne 3 a été retapée à la main : `retired` → `lost`) ; `exp/conflit` jamais fusionnée, capture `git lg` avec la branche encore à côté et le pager (`:`) visible. `CONFLIT.md` : texte inchangé, le choix cite une branche qui n'a pas été fusionnée. Commits : `fit(…)`, références en majuscules, messages peu clairs (« perdu », « retrouvé mais retiré »). **Rectification (bug du 12/12)** : le merge avait bien été fait en local (reflog : commit de merge présent), mais un `git pull` avec `pull.rebase=true` l'a aplati avant le push ; commits de progression de Claude poussés sur `module-00` à l'origine de la divergence. Reste à repousser un vrai commit de merge |
| M0-E05 Rebase | 🟡 | 1 | 0 | 2 h | Parcours Git conforme (reflog : squash de `exp/rebase`, rebase sur `module-00`, `merge --ff-only`, branche supprimée en local et à l'origine, historique linéaire, un seul commit `docs(m0-e05)` à l'arrivée de `REBASE.md`). 4 points traités avec schémas. À améliorer : titre `##` vide en tête du fichier, fautes (« exemple », « courrante », « dans l'état du dépôt local connaît »), ligne vide manquante avant `## git reflog`, entrées du reflog inaccessibles expirant en réalité après ~30 j (pas 90). Commit `a8f9aed` : type `doc` au lieu de `docs`, touche aussi `ENVIRONNEMENT.md` (hors sujet) |
| M0-E06 Script bash | ✅ | 4 | 0 | 2 h 30 | ❌ → 🟡 → 🟡 → ✅ : sorties d'erreur, dates impossibles (code 2), conteneur absent (code 1), 20 vols le 13/04, ShellCheck propre, 100755, code mort retiré, aide avec exemple valide. Reste : espace en fin de ligne dans l'aide ; 4 allers-retours dont 2 pour des détails de finition (relire l'aide avant `réponse:`). Commit initial annonçait 4 h, 2 h déclarées |
| M0-E07 Projet uv | ✅ | 2 | 0 | 40 min | 🟡 → ✅ : règles ruff `E`, `F`, `I`, `B`, `UP` (+ `SIM`) au complet, `target-version` retiré, auteur et description renseignés ; `uv sync`, import, `ruff check` et `ruff format --check` passent sur un clone propre, `uv.lock` commité, ni `.venv/` ni `__pycache__/`. Reste : l'email personnel est écrit en clair dans `pyproject.toml` (dépôt public ; masqué en M0-E02), `README.md` vide, nom d'auteur différent de l'identité Git. Commit : `refactor` adapté, double espace |
| M0-E08 Fonction et tests | 🟡 | 2 | 0 | 10 h 10 | ❌ → 🟡 : fichiers `versions.py` / `test_versions.py`, `0.0.0` et `01.2.3` acceptés, 32 cas verts, ruff propre, tri correct, liste d'entrée non modifiée. À améliorer : `parse_version -> tuple` au lieu de `tuple[int, int, int]` ; `isdigit()` accepte des chiffres non ASCII (`١.٢.٣`) ; quicksort maison au lieu du tri de Python avec une clé ; tests : pas de `"1.12"` ni `" 1.2.3"` (cas listés dans l'énoncé), pas de test de non-mutation, aucune vérification directe de `quicksort_versions`/`compare_versions` ; docstring de `compare_versions` avec guillemet parasite, helpers sans annotation. Commits : `fix` adapté, 2 commits quasi identiques (un oubli de push), fautes et double espace. 10 h pour ≈ 3 h prévues : à examiner au bilan |
| M0-E09 Script d'export | ⏸ reporté (repris en M1-E04) | 0 | 0 | | |
| M0-E10 Première CI | ⏸ reporté (repris en M1-E11) | 0 | 0 | | |
| M0-E11 (défi) Test d'intégration | ⏸ reporté | 0 | 0 | | |
| M0-E12 (bonus) pre-commit | ⏸ reporté | 0 | 0 | | |

**Bilan du module** : —

### M1 — Docker & Terraform

| Exercice | Statut | Tentatives | Indices | Temps | Appréciation |
|---|---|---|---|---|---|
| M1-E01 Images, conteneurs, volumes, réseaux | ⬜ | 0 | 0 | | |
| M1-E02 Google Cloud et alerte de budget | ⬜ | 0 | 0 | | |
| M1-E03 Projet Python `skyops-ingest` | ⬜ | 0 | 0 | | |
| M1-E04 Script d'ingestion | ⬜ | 0 | 0 | | |
| M1-E05 Dockerfile | ⬜ | 0 | 0 | | |
| M1-E06 Docker Compose | ⬜ | 0 | 0 | | |
| M1-E07 Terraform : installation, auth, provider | ⬜ | 0 | 0 | | |
| M1-E08 Bucket GCS | ⬜ | 0 | 0 | | |
| M1-E09 Dataset BigQuery | ⬜ | 0 | 0 | | |
| M1-E10 Reproductibilité (destroy / apply) | ⬜ | 0 | 0 | | |
| M1-E11 Première CI du module | ⬜ | 0 | 0 | | |
| M1-E12 (défi) `terraform plan` en CI sans clé | ⬜ | 0 | 0 | | |
| M1-E13 (bonus) Envoi vers GCS depuis le conteneur | ⬜ | 0 | 0 | | |

**Bilan du module** : —

## Parcours SQL

| Niveau | Thème | Statut | Note |
|---|---|---|---|
| 1 | Les bases du `SELECT` | ✅ terminé (PR mergée le 5 déc.) | B |
| 2 | Agrégats, `GROUP BY`, `HAVING`, dates | 🔵 en cours | — |
| 3 | Jointures (internes, externes, auto-jointures, anti-jointures) | 🔒 | — |
| 4 | Sous-requêtes, `EXISTS`, opérateurs ensemblistes | 🔒 | — |
| 5 | CTE, texte, expressions régulières, fuseaux horaires, `generate_series` | 🔒 | — |
| 6 | Fonctions de fenêtrage | 🔒 | — |
| 7 | CTE récursives, `jsonb`, tableaux, intervalles (`tstzrange`) — *phase 2* | 🔒 | — |
| 8 | Patterns experts : gaps & islands, division relationnelle, pivot, `LATERAL`, qualité de données — *phase 2* | 🔒 | — |
| 9 | Modification des données & DDL : `MERGE`, contraintes, vues, transactions — *phase 2* | 🔒 | — |
| 10 | Performance & programmation : `EXPLAIN`, index, partitions, PL/pgSQL, triggers, RLS — *phase 2* | 🔒 | — |

### Niveau 2 — Agrégats

| Question | Statut | Tentatives | Indices | Temps | Appréciation |
|---|---|---|---|---|---|
| N2-Q01 | ⬜ | 0 | 0 | | |
| N2-Q02 | ⬜ | 0 | 0 | | |
| N2-Q03 | ⬜ | 0 | 0 | | |
| N2-Q04 | ⬜ | 0 | 0 | | |
| N2-Q05 | ⬜ | 0 | 0 | | |
| N2-Q06 | ⬜ | 0 | 0 | | |
| N2-Q07 | ⬜ | 0 | 0 | | |
| N2-Q08 | ⬜ | 0 | 0 | | |
| N2-Q09 | ⬜ | 0 | 0 | | |
| N2-Q10 | ⬜ | 0 | 0 | | |
| N2-Q11 (défi) | ⬜ | 0 | 0 | | |
| N2-Q12 (bonus) | ⬜ | 0 | 0 | | |

**Bilan du niveau** : —

### Niveau 1 — Les bases du `SELECT` ✅

| Question | Statut | Tentatives | Indices | Appréciation |
|---|---|---|---|---|
| N1-Q01 | ✅ | 3 | 0 | ❌ → 🟡 → ✅ : tri ajouté puis critère secondaire (nom) pour un résultat déterministe. Le fix a été commité sous la mauvaise référence (n1-q03) |
| N1-Q02 | ✅ | 2 | 0 | ❌ → ✅ : critère VTOL ajouté (lecture incomplète de l'énoncé au 1er essai). Tri secondaire correct |
| N1-Q03 | ✅ | 1 | 0 | Correct du 1er coup : `IS NULL` écarté (2 prix NULL sur 23 modèles, piège évité avec `DESC`), tri secondaire déterministe. Fichier d'abord nommé `q.03.sql` (corrigé en `q03.sql`) ; message de commit initial avec double espace et faute d'accord |
| N1-Q04 | ✅ | 2 | 0 | 🟡 → ✅ : retouche après remarques (parenthèses et `IS NOT NULL` retirés). Original : Résultat correct du 1er coup. `DISTINCT (country_code)` : les parenthèses laissent croire que DISTINCT est une fonction (il porte sur toute la ligne du `SELECT`). Message de commit avec fautes (`list`, `un moins`) |
| N1-Q05 | ✅ | 2 | 0 | ❌ → ✅ : colonne `city` ajoutée. Filtre, tri déterministe et lisibilité corrects. Commits : fautes (`colone`), référence `n1:05` mal formée |
| N1-Q06 | ✅ | 2 | 0 | ❌ → ✅ : ordre des colonnes corrigé. Filtres parenthésés et tri corrects. Fautes dans les messages de commit |
| N1-Q07 | ✅ | 2 | 0 | ❌ → ✅ : alias corrigé en `ratio_charge_poids`, condition `> 0` plus lisible. 2 commits de correction pour une seule faute (à regrouper) |
| N1-Q08 | ✅ | 2 | 0 | 🟡 → ✅ : bornes du `WHERE` écrites avec fuseau explicite, colonne non transformée, résultat indépendant du fuseau de session (vérifié en UTC et Los Angeles). Bonne compréhension des fuseaux après plusieurs questions |
| N1-Q09 | ✅ | 1 | 0 | Correct du 1er coup (24 missions) : `IS NULL` bien utilisé (et non `= NULL`), tri par code. Table non qualifiée (`missions` au lieu de `ops.missions`) : fonctionne grâce au `search_path` par défaut, qualifier reste plus robuste. Fautes dans les messages de commit |
| N1-Q10 | ✅ | 2 | 0 | ❌ → ✅ : départage par `serial_number` ajouté. `CASE` et filtre annuel corrects. Table non qualifiée (`drones`, fonctionne via `search_path`). Référence de commit initiale inversée (`q1-n10`) |
| N1-Q11 (défi) | ✅ | 2 | 1 | ❌ → 🟡 → ✅ : ordre des colonnes corrigé, `trim` inutile retiré, commentaires de debug supprimés, table qualifiée `fleet.drones`. Piège du `NULL` maîtrisé (416 lignes). Détail : en-tête `N1-Q11:` sans espace avant les deux-points |
| N1-Q12 (bonus) | ✅ | 2 | 2 | 🟡 → ✅ : tri sémantique correct (version découpée en 3 entiers), `JOIN` sur le nom du modèle (variante valable). En-tête corrigé (« la plus récente »), commentaire personnel et espaces retirés. 2 indices utilisés |

**Bilan du niveau — note B** : 12 questions validées sur 12, 3 indices, aucune solution demandée. Le SQL est
compris (pièges du `NULL`, fuseaux horaires, tri sémantique). La note n'est pas A à cause du nombre
d'allers-retours (13 retours ❌, 🟡 ou refus avant validation, pour 12 questions), presque tous dus à la lecture de
l'énoncé (colonnes, ordre, alias, tri) et non au SQL. Temps total ≈ 9–10 h.
Hygiène Git : C, avec beaucoup de fautes dans les messages et de mauvaises références, mais une nette
amélioration en fin de niveau.

## Points forts

- Pièges du `NULL` maîtrisés (`IS NULL`, `NULL` en tête du tri décroissant, `<>` qui exclut les `NULL`)
- Bonne compréhension des fuseaux horaires (N1-Q08 vérifiée en UTC et à Los Angeles)
- Persévérance : aucune solution demandée, chaque remarque prise en compte jusqu'au ✅

## À retravailler

- Lire l'énoncé en entier et respecter **exactement** colonnes, ordre, alias et tri → `docs/CHECKLIST.md` avant chaque `réponse:`
- Messages de commit : bonne référence **en minuscules** (`n2-q03`, `m0-e06` ; récidive en M0-E01 et M0-E02), orthographe relue, un message qui dit ce que fait le changement
- Fichiers de réponse : nom `qNN.sql`, en-tête `-- N2-Qnn : titre`, pas de code de debug, tables qualifiées
- Historique Git propre (pas de revert inutile, pas de HEAD détaché, pas de message `suite`) → travaillé en M0-E04 et M0-E05
- `DISTINCT` n'est pas une fonction : pas de parenthèses autour de la colonne

## Journal

| Date | Événement |
|---|---|
| 2026-12-03 | Mise en place du dépôt, de la base SkyOps et du niveau 1 |
| 2026-12-04 | indice N1-Q11 1/3 |
| 2026-12-04 | indice N1-Q12 1/3 |
| 2026-12-05 | réponse N1-Q01 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q01 : 🟡 (tentative 2) |
| 2026-12-05 | réponse N1-Q01 : ✅ (tentative 3) |
| 2026-12-05 | réponse N1-Q02 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q02 : ✅ (tentative 2) |
| 2026-12-05 | réponse N1-Q02 : re-vérifiée après commit de l'en-tête, toujours ✅ (pas de nouvelle tentative) |
| 2026-12-05 | réponse N1-Q03 : refusée (fichier `q.03.sql` mal nommé, pas de tentative) |
| 2026-12-05 | réponse N1-Q03 : ✅ (tentative 1) |
| 2026-12-05 | réponse N1-Q04 : 🟡 (tentative 1) |
| 2026-12-05 | réponse N1-Q04 : ✅ après correction de style (tentative 2) |
| 2026-12-05 | réponse N1-Q05 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q05 : ✅ (tentative 2) |
| 2026-12-05 | réponse N1-Q06 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q06 : ✅ (tentative 2) |
| 2026-12-05 | réponse N1-Q07 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q07 : ✅ (tentative 2) |
| 2026-12-05 | réponse N1-Q08 : 🟡 (tentative 1) |
| 2026-12-05 | réponse N1-Q08 : ✅ après refactor (tentative 2) |
| 2026-12-05 | réponse N1-Q09 : ✅ (tentative 1) |
| 2026-12-05 | réponse N1-Q10 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q10 : ✅ (tentative 2) |
| 2026-12-05 | réponse N1-Q11 : ❌ (tentative 1) |
| 2026-12-05 | réponse N1-Q11 : 🟡 (tentative 2) |
| 2026-12-05 | réponse N1-Q11 : ✅ après refactor (tentative 2) |
| 2026-12-05 | indice N1-Q12 2/3 |
| 2026-12-05 | réponse N1-Q12 : 🟡 (tentative 1) |
| 2026-12-05 | réponse N1-Q12 : ✅ après refactor (tentative 2) |
| 2026-12-05 | PR niveau-01 mergée dans `main` : niveau 1 terminé (note B) |
| 2026-12-05 | projet : passage au parcours data engineering (15 h/semaine, phase 2 validée). Publication du module 0 et du niveau SQL 2 |
| 2026-12-06 | réponse M0-E01 : 🟡 (tentative 1, 10 min) |
| 2026-12-07 | réponse M0-E01 : ✅ (tentative 2, 5 min) |
| 2026-12-07 | réponse M0-E02 : ❌ (tentative 1, 15 min) |
| 2026-12-07 | réponse M0-E02 : 🟡 (tentative 2, 15 min) |
| 2026-12-07 | réponse M0-E02 : ✅ (tentative 3, 5 min) |
| 2026-12-07 | réponse M0-E03 : ❌ (tentative 1, 15 min) |
| 2026-12-12 | réponse M0-E03 : ❌ (tentative 2, 5 min) |
| 2026-12-12 | réponse M0-E03 : 🟡 (tentative 3, 5 min) |
| 2026-12-12 | bug M0-E03 : consigne ambiguë sur la preuve du push refusé, énoncé précisé, remarque retirée |
| 2026-12-12 | réponse M0-E03 : ✅ (tentative 4, 5 min) |
| 2026-12-12 | réponse M0-E04 : ❌ (tentative 1, 30 min) |
| 2026-12-12 | réponse M0-E04 : ❌ (tentative 2, 15 min) |
| 2026-12-12 | réponse M0-E04 : ❌ (tentative 3, 10 min ; le message « 20min » précédent a été interrompu, non traité) |
| 2026-12-12 | bug M0-E04 : confirmé, `pull.rebase=true` + `git pull` aplatit le merge local ; avertissement ajouté à l'énoncé |
| 2026-12-12 | indice M0-E04 1/3 |
| 2026-12-12 | solution M0-E04 (demandée) |
| 2026-12-16 | projet : M0-E06 à E12 reportés (M0-E05 non évalué), publication du module 1. CI obligatoire à partir de M1-E11 (au lieu de M0-E10) |
| 2026-12-23 | réponse M0-E05 : 🟡 (tentative 1, 2 h) |
| 2026-12-23 | réponse M0-E06 : ❌ (tentative 1, 2 h) |
| 2026-12-23 | réponse M0-E06 : 🟡 (tentative 2, 20 min) |
| 2026-12-23 | réponse M0-E06 : 🟡 (tentative 3, 5 min) |
| 2026-12-23 | réponse M0-E06 : ✅ (tentative 4, 5 min) |
| 2026-12-23 | réponse M0-E07 : 🟡 (tentative 1, 30 min) |
| 2026-12-23 | réponse M0-E07 : ✅ (tentative 2, 10 min) |
| 2026-12-23 | réponse M0-E09 : refusée (aucun `export_vols.py` ; le commit `m0-e09` contient le travail de M0-E08), pas de tentative, temps non enregistré |
| 2026-12-23 | réponse M0-E08 : ❌ (tentative 1, 10 h) |
| 2026-12-23 | réponse M0-E08 : refusée (commit non poussé), pas de tentative |
| 2026-12-23 | réponse M0-E08 : 🟡 (tentative 2, 10 min) |
