# Travailler proprement avec Git et GitHub

Le dépôt GitHub est **la seule source de vérité** : tes réponses, ta progression et l'état de la base
se reconstruisent à partir de lui, sur n'importe quel PC. Ce qui n'est pas commité et poussé n'existe pas,
et je ne le corrigerai pas.

## Règles

1. **On ne commite jamais sur `main`.** `main` ne reçoit que des pull requests de niveaux terminés.
2. **Une branche par niveau** : `niveau-01`, `niveau-02`, … créée depuis un `main` à jour.
3. **Un fichier par question** : `exercices/niveau-01-bases/reponses/q03.sql` (numéro sur deux chiffres).
4. **Un commit par question**, poussé tout de suite. Si je réponds ❌, tu corriges avec un **nouveau** commit
   (pas de `--amend` ni de `push --force` sur ce qui est déjà poussé).
5. **Messages de commit normalisés** (format « Conventional Commits ») :

   | Préfixe | Quand | Exemple |
   |---|---|---|
   | `feat(n1-q03):` | première réponse à une question | `feat(n1-q03): liste des pays des bases sans doublon` |
   | `fix(n1-q03):` | correction après un ❌ ou 🟡 | `fix(n1-q03): gestion des surnoms NULL` |
   | `docs(...):` | documentation, notes | `docs(notes): fiche sur les jointures` |
   | `chore(...):` | outillage, config | `chore(docker): change le port de pgAdmin` |

   Le message dit **ce que fait** la requête, pas « réponse q3 » ni « update ».
6. **Fin de niveau** : pull request `niveau-XX → main`, je la relis, tu merges quand le niveau est validé.
7. On ne commite **jamais** le fichier `.env` (il est dans `.gitignore`).

## Le cycle d'une question

```bash
git switch niveau-01
```

```bash
git pull
```

Écris ta requête dans `exercices/niveau-01-bases/reponses/q03.sql`, en commençant par un en-tête :

```sql
-- N1-Q03 : les 5 modèles les plus chers
SELECT ...;
```

Teste-la (pgAdmin ou `psql`), puis :

```bash
git add exercices/niveau-01-bases/reponses/q03.sql
```

```bash
git commit -m "feat(n1-q03): les 5 modèles de drones les plus chers"
```

```bash
git push
```

Enfin, envoie-moi `réponse: N1-Q03`.

## Commencer un niveau

```bash
git switch main
```

```bash
git pull
```

```bash
git switch -c niveau-01
```

```bash
git push -u origin niveau-01
```

## Terminer un niveau

Sur GitHub : **Pull requests → New pull request**, base `main` ← compare `niveau-01`.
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
