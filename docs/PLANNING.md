# Planning

**Budget** : 15 h par semaine pendant 13 semaines (≈ 195 h), du **lundi 7 décembre 2026 au dimanche 7 mars 2027**.
**Répartition type d'une semaine** : ≈ 4 h de SQL + ≈ 11 h de data engineering.

Le programme suit la structure du [Data Engineering Zoomcamp](https://github.com/DataTalksClub/data-engineering-zoomcamp)
de DataTalksClub, sans inscription à la cohorte. Il est rendu plus pratique : tu construis tout toi-même sur
l'univers SkyOps, avec Git, la CI/CD et Docker partout.

> Ce planning est un **objectif**, pas un contrat. On fait un `bilan` toutes les deux semaines :
> - **en avance** → exercices ⭐ d'approfondissement, puis sujets de la phase 2 remontés (Kubernetes en premier) ;
> - **en retard** → on retire d'abord les questions défi/bonus, puis on raccourcit les modules suivants.
>   On ne sacrifie jamais le projet final, la CI ni la pratique de Git.

## Phase 1 — la chaîne batch de bout en bout (13 semaines)

| Sem. | Dates | Data engineering (≈ 11 h) | SQL (≈ 4 h) | Bilan |
|---|---|---|---|---|
| 1 | 7 → 13 déc. | **M0 — Fondations** : poste de travail, Git avancé (protection de `main`, conflits, rebase) | Niveau 2 : agrégats | |
| 2 | 14 → 20 déc. | M0 : bash, Python propre (uv, pytest, ruff), script d'export, **première CI** | Niveau 2 | ✔ fin S2 |
| 3 | 21 → 27 déc. | **M1 — Docker & Terraform** : activation GCP + alerte de budget, Dockerfile du script d'ingestion | Niveau 3 : jointures | |
| 4 | 28 déc. → 3 janv. | M1 : Docker Compose, Terraform (bucket GCS, dataset BigQuery), `terraform plan` en CI | Niveau 3 | ✔ fin S4 |
| 5 | 4 → 10 janv. | **M2 — Orchestration** : Kestra, flux d'extraction SkyOps → data lake GCS | Niveau 4 : sous-requêtes | |
| 6 | 11 → 17 janv. | M2 : planification, backfill, reprise sur erreur | Niveau 4 | ✔ fin S6 |
| 7 | 18 → 24 janv. | **M3 — Entrepôt de données** : BigQuery, tables externes, partitionnement, clustering, coûts | Niveau 5 : CTE, texte, dates | |
| 8 | 25 → 31 janv. | **M4 — Analytics engineering** : dbt (DuckDB puis BigQuery), modèles en couches | Niveau 5 | ✔ fin S8 |
| 9 | 1er → 7 févr. | M4 : tests dbt (qualité des données), documentation, sources, snapshots | Niveau 6 : fenêtrage | |
| 10 | 8 → 14 févr. | M4 : **CI dbt** sur les pull requests, déploiement | Niveau 6 | ✔ fin S10 |
| 11 | 15 → 21 févr. | **Projet final** : cadrage, ingestion OpenSky Network, infrastructure Terraform | Révisions | |
| 12 | 22 → 28 févr. | Projet : entrepôt, transformations dbt, orchestration | Révisions | ✔ fin S12 |
| 13 | 1er → 7 mars | Projet : dashboard (2 tuiles), CI/CD, documentation, auto-évaluation | — | bilan final |

**Projet final** (grille d'évaluation du Zoomcamp, 0 à 4 points par critère) : description du problème, cloud et
infrastructure as code, ingestion orchestrée, entrepôt (partitionnement/clustering justifiés), transformations
(dbt), dashboard à 2 tuiles, reproductibilité. Les données viennent d'**OpenSky Network** (positions réelles
d'avions) : on reste dans l'aérien, avec de vraies données.

**Google Cloud** : l'essai gratuit (300 $) dure **90 jours**. Active-le en semaine 3, pas avant, pour qu'il couvre
le projet final. Première tâche : une alerte de budget. On détruit les ressources (`terraform destroy`) à la fin
de chaque séance qui en crée.

## Phase 2 — à ton rythme, après les 3 mois

| Module | Contenu |
|---|---|
| M8 — Kubernetes | cluster local (kind), déploiement des jobs, CronJob, Helm, déploiement continu depuis GitHub Actions |
| M7 — Streaming | Kafka (Redpanda), rejeu de la télémétrie SkyOps en temps réel, schémas Avro |
| M6 — Batch | Spark (DataFrames, SQL, fonctionnement interne) |
| M5 — Plateformes « agentiques » | Bruin, agents IA sur les pipelines (optionnel) |
| SQL | Niveaux 7 à 10 : types Postgres avancés, patterns experts, DDL/DML, performance |

## Suivi réel

Mis à jour à chaque `bilan` (voir aussi `PROGRESSION.md`).

| Bilan | Prévu | Réalisé | Heures déclarées | Décision |
|---|---|---|---|---|
| fin S2 (20 déc.) | M0 terminé, niveau 2 terminé | | | |
| décision du 16/12 | M0 interrompu après E05 ; M1 publié, démarrage anticipé | | | M0-E06 à E12 reportés (bash, tests Python, CI) : la CI et le projet `uv` sont repris dans M1-E03, E04 et E11 |
