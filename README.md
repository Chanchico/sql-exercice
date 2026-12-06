# Data Engineering Lab — SkyOps 🛩️

Programme d'entraînement au **data engineering** sur 3 mois (15 h par semaine), inspiré du
[Data Engineering Zoomcamp](https://github.com/DataTalksClub/data-engineering-zoomcamp) de DataTalksClub, rendu
plus pratique : tout est construit soi-même autour d'un univers réaliste de **flottes de drones et d'objets
connectés (IoT)**, avec Git, la CI/CD et Docker à chaque étape. Le SQL est travaillé en parallèle, du `SELECT`
de base jusqu'au niveau expert.

Le coach est Claude (voir `CLAUDE.md`) : il conçoit les exercices, corrige, donne des indices, et ne fournit la
solution **que si tu la demandes explicitement**.

## Le parcours

| Phase 1 (13 semaines) | Phase 2 (à ton rythme) |
|---|---|
| M0 Fondations : Git avancé, bash, Python, CI | M8 Kubernetes |
| M1 Docker & Terraform (Google Cloud) | M7 Streaming (Kafka) |
| M2 Orchestration (Kestra, data lake) | M6 Spark |
| M3 Entrepôt de données (BigQuery) | M5 Bruin (optionnel) |
| M4 Analytics engineering (dbt, CI dbt) | SQL niveaux 7 à 10 |
| Projet final (OpenSky Network) + SQL niveaux 2 à 6 | |

Le calendrier détaillé est dans `docs/PLANNING.md`, ta progression dans `PROGRESSION.md`.

## Prérequis

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (ou Docker Engine + Compose), Git, [uv](https://docs.astral.sh/uv/)
- Sous Windows : tout se fait dans **WSL 2** (Ubuntu), dépôt cloné dans WSL
- Un compte Google Cloud (à activer en semaine 3 seulement)

## Démarrage

```bash
git clone https://github.com/Chanchico/sql-exercice.git
```

```bash
cd sql-exercice
```

```bash
docker compose up -d
```

Au **premier** démarrage, PostgreSQL crée le schéma (`db/init/01_schema.sql`) puis insère toutes les données
(`db/init/02_data.sql.gz`, environ 900 000 lignes) : compte une trentaine de secondes. Les données sont figées
dans ce fichier : la base est **strictement identique sur tous les PC**.

| Service | Accès | Identifiants |
|---|---|---|
| PostgreSQL 16 | `localhost:5432`, base `skyops` | utilisateur `skyops`, mot de passe `skyops` |

pgAdmin est désactivé dans `docker-compose.yml` (décommente le service pour le réactiver). En ligne de commande :

```bash
docker exec -it skyops-postgres psql -U skyops -d skyops
```

## Organisation du dépôt

```
CLAUDE.md                  règles du coach (en anglais)
PROGRESSION.md             ta progression, les appréciations, le journal
docs/
  COMMUNICATION.md         ⚠️ le protocole pour échanger avec Claude : à lire en premier
  CHECKLIST.md             à passer avant chaque réponse
  GITHUB.md                le workflow Git imposé
  PLANNING.md              le calendrier et les bilans
  SCHEMA.md                la documentation de la base SkyOps
modules/
  00-fondations/
    ENONCE.md              les exercices du module (M0-E01…)
    …                      tes livrables (chemins donnés dans chaque exercice)
exercices/
  niveau-01-bases/         SQL : ENONCE.md + reponses/qNN.sql
  niveau-02-agregats/
db/
  init/                    chargé automatiquement par Docker au premier démarrage
  generator/               script qui a servi à générer les données
scripts/                   réinitialiser / rejouer / régénérer
```

## Comment ça marche

1. Lis `docs/COMMUNICATION.md`, `docs/GITHUB.md` et `docs/CHECKLIST.md`.
2. Deux parcours en parallèle, chacun sur sa branche : `module-00` (data engineering) et `niveau-02` (SQL).
3. Pour chaque exercice : tu écris, tu testes, tu commites, tu pousses, puis tu envoies
   `réponse: M0-E06 (temps passé)` à Claude.
4. Bloqué ? `indice: M0-E06`. Vraiment bloqué ? `solution: M0-E06`.
5. Module ou niveau terminé : pull request vers `main`, puis `suivant: module` ou `suivant: sql`.
6. Toutes les deux semaines : `bilan`. Si tu avances plus vite que prévu, on approfondit.

## La base, c'est Git

Tout ce qui compte est dans le dépôt : schéma, données, réponses, code, infrastructure. Pour retrouver l'état
exact de la base à la fin d'une question SQL, sur n'importe quel PC :

| Besoin | Commande |
|---|---|
| Remettre la base à neuf | `./scripts/reinitialiser.sh` |
| Rejouer toutes mes réponses SQL commitées | `./scripts/rejouer.sh` |
| Repartir de zéro et rejouer jusqu'à N2-Q05 incluse | `./scripts/rejouer.sh --reset N2-Q05` |
| Arrêter les conteneurs (les données sont conservées) | `docker compose down` |

⚠️ Une modification faite « à la main » et non commitée **sera perdue** au prochain `reinitialiser.sh` ou sur un
autre PC. C'est voulu : seul Git fait foi.
