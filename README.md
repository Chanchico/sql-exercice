# SQL Exercice — SkyOps 🛩️

Programme d'entraînement SQL progressif, du `SELECT` de base jusqu'aux requêtes de niveau expert,
sur une base PostgreSQL réaliste de **gestion de flottes de drones et d'objets connectés (IoT)**.

Le coach est Claude (voir `CLAUDE.md`) : il corrige, donne des indices, et ne fournit la solution
**que si tu la demandes explicitement**.

## Prérequis

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (ou Docker Engine + Compose)
- Git
- Sous Windows, lance les scripts `scripts/*.sh` depuis **Git Bash**

## Démarrage

```bash
git clone https://github.com/chanchico/sql-exercice.git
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
| pgAdmin 4 | <http://localhost:5050> | aucun ; le serveur **SkyOps (Docker)** est déjà déclaré (mot de passe `skyops` à la première connexion) |

Dans pgAdmin : déplie **Exercices SQL → SkyOps (Docker) → Databases → skyops**, puis
**clic droit → Query Tool** pour écrire tes requêtes.

En ligne de commande :

```bash
docker exec -it skyops-postgres psql -U skyops -d skyops
```

## Organisation du dépôt

```
CLAUDE.md                  règles du coach (en anglais)
PROGRESSION.md             ta progression et les appréciations
docs/
  COMMUNICATION.md         ⚠️ le protocole pour échanger avec Claude : à lire en premier
  GITHUB.md                le workflow Git imposé
  SCHEMA.md                la documentation de la base
exercices/
  niveau-01-bases/
    ENONCE.md              les questions du niveau
    reponses/q01.sql …     tes réponses (un fichier par question)
db/
  init/                    chargé automatiquement par Docker au premier démarrage
  generator/               script qui a servi à générer les données
scripts/                   réinitialiser / rejouer / régénérer
```

## Comment ça marche

1. Lis `docs/COMMUNICATION.md` et `docs/GITHUB.md`.
2. Crée la branche du niveau, puis lis `exercices/niveau-01-bases/ENONCE.md`.
3. Pour chaque question : écris `reponses/qNN.sql`, teste, commite, pousse, puis envoie `réponse: N1-QNN` à Claude.
4. Bloqué ? `indice: N1-QNN`. Vraiment bloqué ? `solution: N1-QNN`.
5. Niveau terminé : pull request vers `main`, puis `suivant`.

## La base, c'est Git

Tout ce qui compte est dans le dépôt : schéma, données, réponses. Les questions peuvent dépendre les unes des
autres (surtout aux niveaux avancés, quand tes requêtes modifieront la base). Pour retrouver l'état exact de la
base à la fin d'une question, sur n'importe quel PC :

| Besoin | Commande |
|---|---|
| Remettre la base à neuf | `./scripts/reinitialiser.sh` |
| Rejouer toutes mes réponses commitées | `./scripts/rejouer.sh` |
| Repartir de zéro et rejouer jusqu'à N2-Q05 incluse | `./scripts/rejouer.sh --reset N2-Q05` |
| Arrêter les conteneurs (les données sont conservées) | `docker compose down` |

⚠️ Une modification faite « à la main » dans pgAdmin et non commitée **sera perdue** au prochain
`reinitialiser.sh` ou sur un autre PC. C'est voulu : seul Git fait foi.

À chaque push, GitHub Actions rejoue toutes tes réponses sur une base neuve (onglet **Actions**) :
si c'est rouge, une de tes requêtes ne s'exécute pas.
