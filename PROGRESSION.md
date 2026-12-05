# Progression

> Fichier tenu à jour par Claude après chaque correction, indice ou solution.
> Légende : ⬜ à faire · ✅ validé · 🟡 correct, à améliorer · ❌ incorrect (en cours) · 💡 solution demandée

## Tableau de bord

| | |
|---|---|
| **Niveau en cours** | 1 — Les bases du `SELECT` |
| **Niveaux terminés** | 0 / 10 |
| **Questions validées** | 12 |
| **Indices utilisés** | 3 |
| **Solutions demandées** | 0 |
| **Hygiène Git** | — (pas encore évaluée) |

## Feuille de route

| Niveau | Thème | Statut | Note |
|---|---|---|---|
| 1 | Les bases du `SELECT` | 🔵 en cours | — |
| 2 | Agrégats, `GROUP BY`, `HAVING`, dates | 🔒 | — |
| 3 | Jointures (internes, externes, auto-jointures, anti-jointures) | 🔒 | — |
| 4 | Sous-requêtes, `EXISTS`, opérateurs ensemblistes | 🔒 | — |
| 5 | CTE, texte, expressions régulières, fuseaux horaires, `generate_series` | 🔒 | — |
| 6 | Fonctions de fenêtrage | 🔒 | — |
| 7 | CTE récursives, `jsonb`, tableaux, intervalles (`tstzrange`) | 🔒 | — |
| 8 | Patterns experts : gaps & islands, division relationnelle, pivot, `LATERAL`, qualité de données | 🔒 | — |
| 9 | Modification des données & DDL : `MERGE`, contraintes, vues, transactions | 🔒 | — |
| 10 | Performance & programmation : `EXPLAIN`, index, partitions, PL/pgSQL, triggers, RLS | 🔒 | — |

## Niveau 1 — Les bases du `SELECT`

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
| N1-Q12 (bonus) | 🟡 | 1 | 2 | Tri sémantique correct (découpage de la version en 3 entiers, 9 lignes), `JOIN` sur le nom du modèle au lieu du `model_id` en dur (variante valable). À améliorer : en-tête qui dit « la plus ancienne » alors que le tri est du plus récent, `:` manquant, commentaire personnel et espaces en fin de fichier. Référence de commit `n1-12` mal formée |

**Bilan du niveau** : —

## Points forts

—

## À retravailler

- Respecter exactement la liste des colonnes demandées, ordre compris (N1-Q05 : `city` oubliée ; N1-Q06 : ordre inversé ; N1-Q07 : alias mal orthographié ; N1-Q11 : ordre inversé)
- Lire l'énoncé en entier : repérer chaque critère (et/ou) avant d'écrire le `WHERE`
- Git : référence de question dans les messages de commit (`n2-q02` au lieu de `n1-q02`, `n1-q03` pour un fix de Q01)
- Relire l'énoncé : tri (`ORDER BY`) demandé explicitement
- `DISTINCT` n'est pas une fonction : pas de parenthèses autour de la colonne
- Git : format de référence `n1-q05` (pas `n1:05`) ; relire l'orthographe des messages
- Hygiène des fichiers de réponse : pas de code commenté / debug, en-tête `-- N1-Qnn : titre`, tables qualifiées par leur schéma
- Git : nom de fichier `qNN.sql` à vérifier avant commit ; messages de commit soignés (espaces, orthographe)
- Git : historique brouillon (revert inutile, HEAD détaché, messages `suite`, guillemet dans un message de commit)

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
