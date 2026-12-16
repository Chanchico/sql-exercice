# Module 1 — Docker & Terraform (Google Cloud)

**Semaines 3 et 4** (≈ 22 h). Tu empaquètes un script d'ingestion dans une image Docker, tu le lances avec
Docker Compose, puis tu décris l'infrastructure Google Cloud du futur data lake et de l'entrepôt avec Terraform.

> **Module 0 sauté (décision du 16/12)** : M0-E06 à M0-E12 sont reportés. Pour que ce module tienne debout,
> il reprend l'essentiel de ce qui manquait : un petit projet Python avec `uv` et `ruff` (E03, E04) et une
> **première CI** (E11). Tant que la CI n'existe pas (avant M1-E11), je corrige sans CI verte ; **à partir de
> M1-E11, la règle « CI verte obligatoire » s'applique** à tous les exercices de code.

**Objectifs**
- Comprendre images, conteneurs, volumes, réseaux ; écrire un `Dockerfile` propre (multi-étapes, utilisateur non root).
- Orchestrer plusieurs conteneurs avec Docker Compose.
- Activer Google Cloud **sans mauvaise surprise de facture** (alerte de budget d'abord).
- Décrire une infrastructure avec Terraform (bucket GCS, dataset BigQuery), la détruire et la recréer à l'identique.
- Faire vérifier tout cela par une CI GitHub Actions.

## Coût

| Ressource | Coût attendu |
|---|---|
| Compte Google Cloud (essai gratuit : 300 $ pendant 90 jours) | 0 € tant que tu ne passes pas au compte payant |
| Bucket GCS (vide ou quelques Ko), dataset BigQuery vide | ≈ 0 € (quelques centimes au plus) |
| Docker, Terraform, GitHub Actions (dépôt public) | 0 € |

Une carte bancaire est demandée à l'inscription. **Une alerte de budget ne bloque pas les dépenses : elle prévient
seulement.** Détruis les ressources (`terraform destroy`) à la fin de chaque séance qui en a créé.
Aucune clé de compte de service ne doit exister ni, a fortiori, être commitée.

## Consignes

- Branche `module-01`, créée depuis un `main` à jour (**fais d'abord fusionner la PR de `module-00`**, même
  incomplète : ce que tu as validé est dans l'historique). Tous les livrables vont dans
  `modules/01-docker-terraform/`, sauf le workflow (`.github/workflows/`).
- Commits petits et ciblés : `feat(m1-e04): …`, `ci(m1-e11): …`, `docs(m1-e02): …`. Référence **en minuscules**,
  orthographe relue.
- Arborescence attendue :
  ```
  modules/01-docker-terraform/
  ├── DOCKER.md  GCP.md  TERRAFORM.md
  ├── ingest/          # projet Python + Dockerfile
  ├── docker/          # fichiers Compose du module
  └── terraform/
  ```
- Avant chaque `réponse: M1-ENN (temps)`, passe `docs/CHECKLIST.md` et coche les critères d'acceptation.
- Ton `docker-compose.yml` racine ne doit **pas** être modifié par ce module (tout passe par des fichiers
  dans `modules/01-docker-terraform/docker/`).
- Dans le conteneur PostgreSQL du dépôt, la base écoute sur `5432` **dans le réseau Docker**, mais sur
  `POSTGRES_PORT` (lu dans ton `.env`, peut être différent de 5432) **sur ta machine**.

---

### M1-E01 — Images, conteneurs, volumes, réseaux (≈ 1 h 30)

Explore Docker avec ton conteneur `skyops-postgres` et des conteneurs jetables, puis réponds dans
`modules/01-docker-terraform/DOCKER.md`, en collant la commande utilisée et sa sortie utile pour chaque point :

1. Combien de conteneurs, d'images, de volumes et de réseaux as-tu ? Quel réseau Compose a créé pour SkyOps, et
   quel est son nom ?
2. Lance `docker run --rm alpine:3.20 cat /etc/os-release` : explique chaque option et ce qui se passe quand
   l'image n'est pas encore présente.
3. Montre, avec `docker exec` ou `docker inspect`, l'adresse IP de `skyops-postgres` dans le réseau et le volume
   qui contient ses données. Que devient la base après `docker compose down` ? Après `docker compose down -v` ?
4. Depuis un conteneur jetable `postgres:16` placé sur le réseau SkyOps, interroge la base **sans publier de
   port** et **sans passer par `localhost`** : affiche le nombre de lignes de `fleet.drones` (420).
5. En deux phrases chacune : différence image / conteneur, volume nommé / bind mount.

Critères d'acceptation
- [ ] Les cinq points sont traités avec commandes et sorties dans des blocs de code.
- [ ] Le point 4 affiche bien `420` et n'utilise ni `localhost` ni `-p`.
- [ ] Aucun mot de passe en dehors de ceux déjà présents dans `.env.example`.

### M1-E02 — Google Cloud et alerte de budget (≈ 1 h)

Active ton essai gratuit **maintenant** (c'est la semaine 3 du plan : les 90 jours doivent couvrir le projet
final). Puis :
1. Crée un projet GCP dédié (ID unique, par exemple `skyops-<un suffixe à toi>`).
2. Dans **Facturation → Budgets et alertes**, crée un budget de **20 €** par mois, limité à ce projet, avec des
   alertes à 50 %, 90 % et 100 %, envoyées à ton email.
3. Authentifie la CLI : `gcloud auth login`, `gcloud config set project …`.

Livrable : `modules/01-docker-terraform/GCP.md` (le dépôt est **public**) avec :
- l'**ID du projet** (pas le numéro de compte de facturation, pas ton email) ;
- la sortie de `gcloud config list` (retire ton email) et de `gcloud billing budgets list --billing-account=<ID>`
  **en masquant l'ID du compte de facturation** ;
- trois lignes : pourquoi un budget ne coupe pas la facturation, et ce que tu ferais si l'alerte à 90 % arrivait.

Critères d'acceptation
- [ ] Un budget avec les trois seuils existe et est limité au projet.
- [ ] `GCP.md` ne contient ni email, ni numéro de compte de facturation, ni clé, ni jeton.

### M1-E03 — Un projet Python `skyops-ingest` (≈ 1 h 30)

Dans `modules/01-docker-terraform/ingest/`, crée un projet Python **empaqueté** avec `uv` :
- nom `skyops-ingest`, paquet `skyops_ingest`, disposition `src/`, Python ≥ 3.12 ;
- dépendance : `psycopg[binary]` ; dépendances de développement : `pytest`, `ruff` ;
- `uv.lock` commité, `.venv/` et `__pycache__/` ignorés par Git ;
- ruff configuré dans `pyproject.toml` (longueur de ligne 100, règles `E`, `F`, `I`, `B`, `UP`).

Critères d'acceptation
- [ ] Depuis `ingest/` : `uv sync`, puis `uv run python -c "import skyops_ingest"` fonctionnent.
- [ ] `uv run ruff check` et `uv run ruff format --check` passent.
- [ ] Ni `.venv/` ni `__pycache__/` ne sont commités.

### M1-E04 — Le script d'ingestion (≈ 3 h 30)

Écris `src/skyops_ingest/__main__.py` (et les modules que tu juges utiles), utilisable ainsi :

```
uv run python -m skyops_ingest --jeu flights --jour 2026-04-13 --sortie ./out
uv run python -m skyops_ingest --jeu drones --sortie ./out
```

| `--jeu` | Fichier produit dans `--sortie` | Contenu |
|---|---|---|
| `flights` | `flights_AAAA-MM-JJ.csv` | vols **décollés ce jour-là, heure de Paris** ; colonnes `flight_id,drone_id,takeoff_at,landing_at,status` ; triés par `takeoff_at` puis `flight_id` |
| `drones` | `drones.csv` | toute la flotte ; colonnes `drone_id,serial_number,model_id,base_id,status` ; triée par `drone_id` |

Format : CSV avec en-tête, séparateur `,`, valeurs `NULL` = champ vide, dates/heures en **ISO 8601 UTC avec
décalage** (ex. `2026-04-12T22:20:00+00:00`). Le dossier `--sortie` est créé s'il n'existe pas.

Critères d'acceptation
- [ ] Connexion configurée **uniquement** par les variables d'environnement PostgreSQL standard (`PGHOST`,
      `PGPORT`, `PGUSER`, `PGPASSWORD`, `PGDATABASE`) ; aucun mot de passe dans le code. Un fichier
      `ingest/.env.example` documente ces variables (sans valeur secrète autre que celles du dépôt).
- [ ] Requête **paramétrée** : la date n'est jamais insérée dans le SQL par concaténation ou f-string.
- [ ] `--jeu flights --jour 2026-04-13` → **20 lignes** de données (+ l'en-tête) ; un seul vol a un `landing_at` vide.
- [ ] `--jeu drones` → **420 lignes** de données (+ l'en-tête).
- [ ] `--jeu flights` sans `--jour`, `--jour` avec `--jeu drones`, ou une date invalide (`13/04/2026`) : message
      clair et code de sortie `2`.
- [ ] Base injoignable : message clair sur la sortie d'erreur (pas de trace Python brute), code de sortie `1`.
- [ ] Le nombre de lignes écrites est affiché sur la sortie d'erreur via le module `logging`.
- [ ] Au moins **4 tests** `pytest` **sans base de données** (par exemple le calcul du nom de fichier, la
      validation des arguments, le formatage d'une date) ; `uv run pytest`, `ruff check` et `ruff format --check`
      passent.
- [ ] `out/` et les CSV produits ne sont pas commités.

> Ta base écoute sur `POSTGRES_PORT` (voir `.env`) depuis ta machine : pense à `PGPORT`.

### M1-E05 — Un Dockerfile propre (≈ 2 h 30)

Écris `ingest/Dockerfile` et `ingest/.dockerignore` pour construire l'image `skyops-ingest:dev`.

Exigences : image de base officielle `python:3.12-slim`, **build en deux étapes** (dépendances installées avec
`uv` dans une première étape, copiées dans l'image finale qui ne contient pas `uv`), exécution par un
**utilisateur non root**, `ENTRYPOINT` sur `python -m skyops_ingest` (les arguments `--jeu …` se passent donc après
le nom de l'image), les fichiers CSV écrits dans `/data`.

Teste sur le réseau Compose de SkyOps, sans publier de port, avec un dossier de ta machine monté sur `/data`.

Critères d'acceptation
- [ ] `docker build -t skyops-ingest:dev ingest/` réussit ; un second build sans changement utilise le cache
      pour l'installation des dépendances (modifier uniquement un fichier de `src/` ne réinstalle pas les
      dépendances : montre-le dans `DOCKER.md` avec la sortie du build).
- [ ] `docker run --rm skyops-ingest:dev id` indique un utilisateur autre que `uid=0`.
- [ ] L'image finale pèse **moins de 300 Mo** et ne contient ni `uv`, ni `.git`, ni `tests/` (justifie dans
      `DOCKER.md` avec `docker images` et une commande de vérification).
- [ ] `docker run … skyops-ingest:dev --jeu flights --jour 2026-04-13 --sortie /data` produit sur ta machine
      un fichier de **20 lignes** (+ en-tête) **lisible par ton utilisateur**.
- [ ] `.dockerignore` exclut au minimum `.venv`, `.git`, `__pycache__`, `out`.
- [ ] Une section « Dockerfile » dans `DOCKER.md` explique l'ordre des instructions (pourquoi `COPY` des
      dépendances avant `COPY src`) et pourquoi ne pas tourner en root.

> Si tu reçois `Permission denied` en écrivant dans le dossier monté, demande-toi **qui possède** ce dossier
> et **sous quelle identité** tourne le processus dans le conteneur.

### M1-E06 — Docker Compose pour l'ingestion (≈ 2 h)

Crée `docker/compose.ingest.yml`, un fichier **de surcharge** qui s'ajoute à ton `docker-compose.yml` racine
(sans le modifier) et définit un service `ingest` :
- construit à partir de `ingest/Dockerfile` ;
- démarre **seulement** quand PostgreSQL est **sain** (healthcheck) ;
- configuré par variables d'environnement lues depuis `.env` (`POSTGRES_USER`, …), jamais en dur, avec
  `PGHOST=postgres` et le port **interne** ;
- écrit dans `modules/01-docker-terraform/ingest/out/` sur ta machine ;
- n'est **pas** lancé par un simple `docker compose up` (utilise un *profile*).

Commande cible, depuis la racine du dépôt :
```
docker compose -f docker-compose.yml -f modules/01-docker-terraform/docker/compose.ingest.yml \
  run --rm ingest --jeu flights --jour 2026-04-13 --sortie /data
```

Critères d'acceptation
- [ ] La commande ci-dessus produit un CSV de 20 lignes (+ en-tête), même si PostgreSQL vient d'être arrêté
      puis relancé juste avant (`docker compose stop postgres`, puis la commande).
- [ ] `docker compose up -d` (sans profile) ne démarre **pas** `ingest`.
- [ ] Aucun mot de passe écrit dans le fichier Compose du module.
- [ ] `docker compose -f … -f … config` s'exécute sans erreur (c'est aussi ce que vérifiera la CI) ; ajoute la
      commande utilisée dans `DOCKER.md`.
- [ ] `DOCKER.md` explique : par rapport à quel fichier les chemins relatifs (`build`, `volumes`) sont résolus
      quand on cumule plusieurs `-f`, et comment tu l'as vérifié.

### M1-E07 — Terraform : installation, authentification, provider (≈ 2 h)

1. Installe Terraform (≥ 1.9) dans WSL en suivant [la documentation officielle](https://developer.hashicorp.com/terraform/install).
2. Authentifie-toi **sans clé de compte de service** : `gcloud auth application-default login`
   (« Application Default Credentials »). Active les API `storage.googleapis.com` et `bigquery.googleapis.com`
   dans ton projet (CLI ou console).
3. Dans `terraform/`, écris `versions.tf` (version de Terraform et du provider `hashicorp/google` figées
   avec une contrainte raisonnable), `variables.tf` (`project_id`, `region` par défaut `europe-west1`),
   `provider.tf`. Les valeurs propres à toi vont dans `terraform.tfvars` (**ignoré par Git**) ;
   commite un `terraform.tfvars.example`.
4. `.gitignore` adapté (`.terraform/`, `*.tfstate*`, `*.tfvars` sauf l'exemple, `crash.log`) ; le
   `.terraform.lock.hcl` est **commité**.

Dans `TERRAFORM.md` : la sortie de `terraform version`, de `terraform init` (résumé) et de `terraform validate`,
et trois lignes sur la différence entre identifiants **utilisateur** (ADC), **compte de service** et **clé de
compte de service** — et pourquoi on évite la dernière.

Critères d'acceptation
- [ ] `terraform init`, `terraform validate` et `terraform fmt -check` passent depuis `terraform/`.
- [ ] `terraform.tfvars`, l'état et `.terraform/` ne sont pas dans Git ; `.terraform.lock.hcl` l'est.
- [ ] Aucun fichier `*.json` de clé dans le dépôt ; `TERRAFORM.md` répond à la question des trois types d'identifiants.

### M1-E08 — Le bucket du data lake (≈ 2 h)

Dans `terraform/storage.tf`, décris un bucket GCS pour le futur data lake :
- nom **globalement unique**, construit à partir de `var.project_id` (pas de nom en dur) ;
- localisation `var.region` ;
- accès uniforme au niveau du bucket **activé** et **prévention de l'accès public imposée** ;
- une règle de cycle de vie qui **supprime** les objets de plus de 30 jours ;
- étiquette (`labels`) `projet = "skyops"` ;
- `force_destroy` activé (c'est un bac à sable : `terraform destroy` doit marcher même s'il contient des fichiers).

Cycle à suivre : `terraform plan` (lis-le **entièrement**) → `terraform apply` → vérifie avec `gcloud storage buckets
describe gs://…` → copie ton `skyops_ingest` CSV du 13/04 dans le bucket avec `gcloud storage cp` → relance
`terraform plan` (doit afficher **aucun changement**).

Dans `TERRAFORM.md`, colle le résumé du premier `plan` (nombre de ressources à créer), la vérification `gcloud`, et le
second `plan` sans changement.

Critères d'acceptation
- [ ] `terraform validate` et `terraform fmt -check` passent.
- [ ] Le second `terraform plan` affiche « No changes ».
- [ ] La description du bucket (`gcloud`) montre l'accès uniforme, la prévention de l'accès public, la région et la règle de cycle de vie.
- [ ] Le nom du bucket n'est écrit nulle part en dur dans les `.tf`.

### M1-E09 — Le dataset BigQuery (≈ 1 h 30)

Dans `terraform/bigquery.tf`, décris un dataset BigQuery `skyops_raw` : même localisation que le bucket,
description, étiquette `projet = "skyops"`, et la possibilité de le détruire même s'il contient des tables
(bac à sable).

Puis `plan` / `apply`, et vérifie avec `bq ls` (ou la console) que le dataset existe.

Dans `TERRAFORM.md`, explique en quelques lignes : pourquoi le bucket et le dataset doivent être dans la **même
région** pour les futures tables externes (M3), et ce qu'est une « location » BigQuery.

Critères d'acceptation
- [ ] `terraform plan` après l'`apply` : « No changes ».
- [ ] Le dataset s'appelle `skyops_raw` et sa location est identique à celle du bucket.
- [ ] L'explication sur la région est dans `TERRAFORM.md`.

### M1-E10 — Reproductibilité : variables, sorties, destroy / apply (≈ 1 h 30)

1. Ajoute `outputs.tf` : le nom du bucket, l'identifiant du dataset.
2. Introduis des `locals` pour que les étiquettes communes ne soient écrites qu'une seule fois.
3. `terraform destroy` : vérifie avec `gcloud` et `bq` que tout a disparu. Puis `terraform apply` : tout revient
   à l'identique. **Fais ce cycle une fois, dans cet ordre**, et note ce qui a changé ou non (l'état, l'heure de
   création, le contenu du bucket).
4. Termine ta séance par un `terraform destroy` (règle du programme) et note-le dans `TERRAFORM.md`.

Critères d'acceptation
- [ ] `terraform output` affiche les deux sorties après `apply`.
- [ ] Les étiquettes communes sont définies une seule fois (`locals`) et utilisées par les deux ressources.
- [ ] `TERRAFORM.md` documente le cycle destroy → apply (avec les sorties de commande) et ce qui diffère après la recréation.
- [ ] À la fin, rien ne reste en vie dans le projet (vérifié par `gcloud storage buckets list` et `bq ls`).

### M1-E11 — Première CI du module (≈ 3 h)

Crée `.github/workflows/docker-terraform.yml`, déclenché sur `push` et `pull_request` qui touchent
`modules/01-docker-terraform/**` ou le workflow lui-même, avec trois jobs :
- `python` : `astral-sh/setup-uv`, puis `ruff check`, `ruff format --check`, `pytest` depuis `ingest/` ;
- `docker` : construit l'image (`docker build`), vérifie que le conteneur ne tourne pas en root, et valide la
  configuration Compose (`docker compose -f … -f … config`) ;
- `terraform` : `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`
  (aucun identifiant GCP ne doit être nécessaire).

Ajoute ensuite les trois jobs aux vérifications obligatoires de `main` (comme `rejouer` en M0-E03) et un badge
du workflow en tête de `modules/01-docker-terraform/DOCKER.md`.

Critères d'acceptation
- [ ] Le workflow est **vert** sur `module-01`.
- [ ] Un commit qui casse volontairement un test **puis** un autre qui formate mal un `.tf` rendent respectivement
      `python` et `terraform` rouges (sur une branche `exp/ci-rouge` ; donne les liens des runs dans ton message
      `réponse:`, puis supprime la branche).
- [ ] Les trois jobs sont exigés par la protection de `main`.
- [ ] Aucun secret ni identifiant GCP n'est utilisé par ce workflow.

### M1-E12 (défi) — `terraform plan` dans la CI, sans clé (≈ 4 h)

Fais afficher un `terraform plan` dans la CI sur les pull requests, **sans clé de compte de service** : utilise
la **fédération d'identité de charge de travail** (Workload Identity Federation) entre GitHub Actions et Google
Cloud.

- Décris dans Terraform (dans un dossier séparé `terraform-bootstrap/`) le pool d'identité, le fournisseur OIDC
  GitHub, et un compte de service **en lecture seule** (rôles `roles/viewer` au minimum nécessaire) que seul **ton
  dépôt** peut emprunter.
- Ajoute un job `plan` à ton workflow (action `google-github-actions/auth`), qui n'a **pas** `contents: write`
  et ne s'exécute pas sur les PR venant de forks.
- Les valeurs non secrètes (ID du projet, fournisseur, compte de service) sont des **variables** de dépôt
  GitHub, pas des secrets en clair dans le code.

Critères d'acceptation
- [ ] Le job `plan` est vert sur une PR et affiche le plan dans le log (ressources créées ou « No changes »
      selon l'état de ton projet à ce moment-là).
- [ ] Aucune clé JSON n'existe ni dans le dépôt, ni dans les secrets GitHub.
- [ ] La condition d'attribut du fournisseur limite l'accès à **ton dépôt uniquement** (explique-le dans `TERRAFORM.md`).
- [ ] Le compte de service n'a pas de droit d'écriture.

### M1-E13 (bonus) — Envoyer le CSV vers GCS depuis le conteneur (≈ 2 h)

Ajoute à `skyops_ingest` une option `--destination gs://bucket/préfixe/` (dépendance `google-cloud-storage`)
qui envoie le fichier produit dans le bucket, en s'authentifiant avec les identifiants applicatifs de ta
machine **montés en lecture seule** dans le conteneur (jamais copiés dans l'image ni dans Git).

Critères d'acceptation
- [ ] `docker compose … run --rm ingest --jeu drones --sortie /data --destination gs://…/raw/drones/` envoie le fichier.
- [ ] Aucun identifiant n'est dans l'image (`docker history`, `docker run --rm … ls`) ni dans le dépôt.
- [ ] Le comportement sans `--destination` est inchangé, et tes tests restent sans accès au réseau.
- [ ] Tu détruis le bucket en fin de séance.
