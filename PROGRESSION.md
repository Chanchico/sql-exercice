# Progression

> Fichier tenu à jour par Claude après chaque correction, indice, solution et bilan.
> Légende : ⬜ à faire · ✅ validé · 🟡 correct, à améliorer · ❌ incorrect (en cours) · 💡 solution demandée · ⭐ approfondissement

## Tableau de bord

| | |
|---|---|
| **Semaine** | 1 / 13 (début le lundi 7 décembre 2026) — voir `docs/PLANNING.md` |
| **Module en cours** | M0 — Fondations |
| **Niveau SQL en cours** | 2 — Agrégats |
| **Niveaux SQL terminés** | 1 / 10 |
| **Modules terminés** | 0 / 5 (phase 1) |
| **Heures déclarées** | ≈ 9–10 h (niveau 1) · 5 h 50 (niveau 2) |
| **Indices / solutions** | 7 / 1 |
| **Hygiène Git** | C — en progrès, voir « À retravailler » |
| **Prochain bilan** | fin de semaine 2 (20 décembre) |

## Parcours data engineering

| Module | Thème | Statut | Note |
|---|---|---|---|
| M0 | Fondations : poste de travail, Git avancé, bash, Python, CI | 🔵 en cours | — |
| M1 | Docker & Terraform (GCP) | 🔒 | — |
| M2 | Orchestration (Kestra, data lake GCS) | 🔒 | — |
| M3 | Entrepôt de données (BigQuery) | 🔒 | — |
| M4 | Analytics engineering (dbt, CI dbt) | 🔒 | — |
| P | Projet final (OpenSky Network) | 🔒 | — |
| *Phase 2* | M8 Kubernetes · M7 Streaming · M6 Spark · M5 Bruin | 🔒 | — |

### M0 — Fondations

| Exercice | Statut | Tentatives | Indices | Temps | Appréciation |
|---|---|---|---|---|---|
| M0-E01 Poste de travail | ⬜ | 0 | 0 | | |
| M0-E02 Configurer Git | ⬜ | 0 | 0 | | |
| M0-E03 Protéger `main` | ⬜ | 0 | 0 | | |
| M0-E04 Conflit | ⬜ | 0 | 0 | | |
| M0-E05 Rebase | ⬜ | 0 | 0 | | |
| M0-E06 Script bash | ⬜ | 0 | 0 | | |
| M0-E07 Projet uv | ⬜ | 0 | 0 | | |
| M0-E08 Fonction et tests | ⬜ | 0 | 0 | | |
| M0-E09 Script d'export | ⬜ | 0 | 0 | | |
| M0-E10 Première CI | ⬜ | 0 | 0 | | |
| M0-E11 (défi) Test d'intégration | ⬜ | 0 | 0 | | |
| M0-E12 (bonus) pre-commit | ⬜ | 0 | 0 | | |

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
| N2-Q01 | ✅ | 1 | 0 | 24 min | Correct (6 437 vols, 6 371 atterris) : `FILTER` bien employé, table qualifiée. Détail : `as` en minuscules alors que les autres mots-clés sont en majuscules. Git : 2 envois `réponse:` refusés avant celui-ci (branche `niveau-2`, fichier `s01.sql`, commit référencé n2-q02 pour du Q01, puis mauvaise référence dans `réponse:`) ; renommage commité en `refactor` au lieu de `chore` |
| N2-Q02 | ✅ | 4 | 1 | 40 min + ? | 🟡 ×3 → ✅ : tentative 4, tri secondaire `status::text` réellement alphabétique, en-tête cohérent avec le code (piège de l'enum compris). Commit : double espace après les deux-points, espace avant la virgule. Tentative 3 (🟡) : `;` et départage rétablis, requête correcte et déterministe ; reste l'en-tête qui annonce un ordre alphabétique alors que le tri sur l'enum suit l'ordre de déclaration (déjà signalé en tentative 1). Commit tronqué (« ajout d'un ti »). Temps non indiqué. Tentative 2 (🟡) : `DISTINCT` retiré, mais `;` final supprimé et critère de départage retiré, en-tête approximatif (message de commit correct : « suppression du DISTINCT et [de l']ORDER BY », mal lu par Claude au départ). Tentative 1 : Résultat correct (4 statuts, 420 drones), `GROUP BY` compris après l'indice. À améliorer : `DISTINCT` redondant avec le `GROUP BY` ; tri secondaire sur un enum = ordre de déclaration et non alphabétique, contrairement à ce que dit l'en-tête (sans effet ici, pas d'égalité) ; en-tête « ordre croissant » faux (tri décroissant) ; `"status"` entre guillemets à un seul endroit ; pas de saut de ligne final. Commit : espace avant les deux-points, « drone », « status » |
| N2-Q03 | ✅ | 3 | 0 | 35 min | ❌ ❌ → ✅ : tentative 3, `ROUND(AVG(...), 1)` correct (89.5 / 36.4), `NULL` ignorés. Détail : l'en-tête recopie l'énoncé et cite max avant min alors que les colonnes sont min puis max ; `COUNT(*)` pour le nombre de modèles est correct. Tentative 2 ❌ : arrondi à 1 décimale et `COUNT(colonne)` corrigés, mais `SUM/COUNT` sur des entiers = division entière (89.0 au lieu de 89.5, 36.0 au lieu de 36.4) ; `AVG` n'a pas été testé. Fix commité avec la bonne référence. Tentative 1 : moyenne arrondie à 2 décimales au lieu de 1 (36.44 au lieu de 36.4). `SUM/COUNT(*)` à la place de `AVG` : équivalent ici, mais faux dès qu'il y a des `NULL` (`COUNT(*)` les compte). Colonnes, ordre, alias et tri corrects. Commit : référence `n2-q02` au lieu de `n2-q03`, message qui recopie l'en-tête |
| N2-Q04 | ✅ | 1 | 0 | 14 min | Correct du 1er coup (24 252.33 ; 2 modèles sans prix) : `AVG` ignore les `NULL`, `COUNT(*) - COUNT(col)` bien employé, table qualifiée, alias et colonnes conformes. Détail : en-tête sans majuscule initiale, pas de saut de ligne final. Commit correct, bonne référence |
| N2-Q05 | 💡 | 3 | 3 | 32 min | 💡 solution demandée puis requête recommitée proprement (même résultat dans 3 fuseaux, test retiré du fichier, bonne référence). À retravailler : `timestamptz` vs `timestamp`, `date_trunc`, borne de fin exclusive. Tentative 3 : ❌ tentative 3 : fuseau ajouté au `date_trunc` (comptages désormais indépendants du fuseau), mais le `::date` s'applique au `timestamptz` dans le fuseau de session : en UTC ou Los Angeles, `mois` affiche `2024-12-31`, `2025-01-31`… au lieu de `2025-01-01`… Tentative 2 : ❌ `date_trunc(…)::date` trouvé (mois au format date, tri correct), mais le fuseau n'est appliqué qu'au filtre (`AT TIME ZONE 'Europe/Paris'`), pas au `date_trunc` : le résultat change selon le fuseau de session (Los Angeles : 319 au lieu de 315 en janvier). Juste seulement parce que la session est en Paris. Fautes dans le message de commit. Tentative 1 : ❌ `mois` est un numéro (1 à 12) au lieu d'une date au premier jour du mois (`2025-01-01`) ; filtre `EXTRACT(YEAR …)` sur la colonne et regroupement dépendants du fuseau de session (leçon N1-Q08) ; code verbeux (`EXTRACT` sur 3 lignes). Tri et comptage corrects. Commit correct. Poussé par erreur par Claude avec le commit de progression (non poussé par le learner) |
| N2-Q06 | ✅ | 1 | 0 | 25 min | Correct du 1er coup (4 organisations : 3, 5, 7, 4) : `HAVING` bien employé, tri `DESC` puis identifiant, table qualifiée, alias conformes. Commits : faute `refarctor`, `inclu` pour `inclus`, message « ajout tabulation » peu informatif (2 commits pour une mise en forme : à regrouper) |
| N2-Q07 | ✅ | 2 | 0 | 30 min + 2 min | 🟡 → ❌ → ✅ : tentative 2, `AS` et `COUNT` corrects, en-tête `N2-Q07`, CI verte. Tentative 1 (🟡) : top 10 correct (307 : 1 778,17 km / 16 vols), indépendant du fuseau, bornes à fuseau explicite, tri déterministe. Tentative intermédiaire ❌ (CI rouge) : le remplacement de `as` avait supprimé les espaces (`)ASnb_vols`) ; non relancé en local avant le push. Git : `fix` correct mais `q11.sql` (non évaluée) commité par erreur avec ; non réécrit (pas d'amend sur branche partagée) |
| N2-Q08 | ✅ | 3 | 0 | 32 min | ❌ ❌ → 🟡 → ✅ : après refactor, `COUNT(*)` et mise en forme propre, résultat inchangé (8.5 pour delivery, 7.0 pour mapping, 4.2 pour search_rescue). Tentatives 1–2 ❌ : alias collés au `AS` (`asnb_missions`…), pourcentage resté entier, tri sur enum. Commits : messages tronqués ou à deux sujets, faute (« tout les lignes ») |
| N2-Q09 | ✅ | 1 | 0 | 35 min | 🟡 → ✅ : après refactor, `CASE` supprimé (tri direct sur l'enum `severity_level`), `ASC` retiré, résultat identique (13 lignes, crash/critical 385 483,27 en tête). `HAVING` et tri complet corrects. Détail : en-tête encore maladroit (fautes : « chaques », « couplé ») ; commits : fautes (« incidant », « inutil »), un `fix(n2-q9)` à la référence mal formée |
| N2-Q10 | 🟡 | 2 | 0 | 35 min + 1 h | 🟡 → 🟡 : `CASE` supprimé (tri direct sur l'enum `level`), résultat inchangé et correct (4 niveaux : 312, 552, 617, 66 alertes ; 42, 70, 89, 7 non acquittées ; délais 671, 705, 635, 513 min), CI verte. Reste : en-tête (« niveaux alertes », point et 2 espaces en fin de ligne) ; `EXTRACT(EPOCH FROM …)` éclaté sur 5 lignes très indentées ; dernière ligne du fichier faite d'espaces, sans saut de ligne final. Validé (🟡), pas de nouvelle tentative requise. Commits : `refactor(n2-q10)` correct |
| N2-Q11 (défi) | ❌ | 1 | 0 | 1 h | ❌ : calcul juste (7 jours, 6 437 vols au total, `FILTER` sur `completed` pour la durée, jour calculé en fuseau Paris), mais 2 écarts à l'énoncé : `jour` est un nom (`lundi`…) au lieu de l'entier 1 à 7 demandé ; alias `duree_moyen_min` au lieu de `duree_moy_min`. Tri alors fait sur l'`isodow` (correct). En-tête : « missions », « jours », faute d'accord, ne décrit pas la requête (ce sont des vols). `CASE` à 7 branches inutile. Commits : `feat(n2-q11):` avec double espace, « selectionnés par avec » |
| N2-Q12 (bonus) | ❌ | 1 | 0 | 1 h | ❌ : comptages justes en fuseau Paris (6 mois : 372, 370, 390, 362, 398, 317 vols ; `COUNT(DISTINCT)` pour drones et pilotes, bornes du `WHERE` à fuseau explicite, `GROUP BY` sur l'alias), mais `mois` change avec le fuseau de session (UTC ou Los Angeles : `2025-12-31`, `2026-01-31`… au lieu de `2026-01-01`…) : `DATE_TRUNC(…, 'Europe/Paris')::date` convertit le `timestamptz` en date dans le fuseau de la session. Même piège qu'en N2-Q05 (juste seulement parce que la session est à Paris). En-tête : « aillant rélaiser », décrit mal les colonnes. Alignement des alias par espaces. Commits corrects (références minuscules) |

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
- Messages de commit : bonne référence (`n2-q03`, `m0-e06`), orthographe relue, un message qui dit ce que fait le changement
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
| 2026-12-06 | réponse N2-Q02 refusée ×2 (rien de poussé pour Q02 : branche `niveau-2`, fichier `s01.sql`, travail de Q01 sous la référence Q02) |
| 2026-12-06 | réponse N2-Q01 : ✅ (tentative 1, 24 min) |
| 2026-12-06 | indice N2-Q02 1/3 |
| 2026-12-06 | réponse N2-Q02 : 🟡 (tentative 1, 32 min) |
| 2026-12-06 | réponse N2-Q02 : 🟡 (tentative 2, 3 min) |
| 2026-12-06 | réponse N2-Q02 : 🟡 (tentative 3, temps non indiqué) |
| 2026-12-06 | réponse N2-Q02 : ✅ (tentative 4, 5 min) |
| 2026-12-06 | réponse N2-Q03 : ❌ (tentative 1, 20 min) |
| 2026-12-06 | réponse N2-Q03 : ❌ (tentative 2, 10 min) |
| 2026-12-06 | réponse N2-Q03 : ✅ (tentative 3, 5 min) |
| 2026-12-06 | réponse N2-Q04 : ✅ (tentative 1, 14 min) |
| 2026-12-06 | réponse N2-Q05 refusée (commit local `feat(n2-q05)` non poussé, pas de tentative) |
| 2026-12-06 | réponse N2-Q05 : ❌ (tentative 1, 12 min) |
| 2026-12-06 | réponse N2-Q05 : ❌ (tentative 2, 5 min) |
| 2026-12-06 | réponse N2-Q05 : ❌ (tentative 3, 5 min) |
| 2026-12-06 | indice N2-Q05 1/3 |
| 2026-12-06 | indice N2-Q05 2/3 |
| 2026-12-06 | indice N2-Q05 3/3 |
| 2026-12-06 | solution N2-Q05 demandée (après 3 tentatives ❌ et 3 indices) |
| 2026-12-06 | réponse N2-Q05 : requête de la solution recommitée proprement, reste 💡 (10 min) |
| 2026-12-06 | réponse N2-Q06 : ✅ (tentative 1, 25 min) |
| 2026-12-12 | réponse N2-Q07 : 🟡 (tentative 1, 30 min) |
| 2026-12-12 | réponse N2-Q07 : ❌ (CI rouge, `ASnb_vols`) |
| 2026-12-12 | réponse N2-Q07 : ✅ (tentative 2, 2 min) |
| 2026-12-12 | réponse N2-Q08 : ❌ (tentative 1, 20 min) |
| 2026-12-12 | réponse N2-Q08 : ❌ (tentative 2, 5 min) |
| 2026-12-12 | réponse N2-Q08 : 🟡 (tentative 3, 5 min) |
| 2026-12-12 | réponse N2-Q08 : ✅ après refactor (2 min) |
| 2026-12-12 | réponse N2-Q09 : 🟡 (tentative 1, 30 min) |
| 2026-12-12 | réponse N2-Q09 : ✅ après refactor (5 min) |
| 2026-12-12 | réponse N2-Q10 : 🟡 (tentative 1, 35 min) |
| 2026-12-19 | réponse N2-Q10 : 🟡 (tentative 2, 1 h) |
| 2026-12-22 | réponse N2-Q11 : ❌ (tentative 1, 1 h) |
| 2026-12-23 | réponse N2-Q12 : ❌ (tentative 1, 1 h) |
