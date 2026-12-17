# Mon environnement local  
- Système d'exploitation: Windows 11
- RAM : 24 GB
- WSL installé. Avec une machine Debian. J'utilise Debian.
- Sortie de `git --version`, `docker --version`, `docker compose version`, `uv --version`,
  `uv run --python 3.12 python --version`.
```text
chanchico@chanchico:/mnt/c/Users/chanc/Desktop/sql-exercice$  git --version
git version 2.47.3
chanchico@chanchico:/mnt/c/Users/chanc/Desktop/sql-exercice$ docker --version
Docker version 29.8.2, build 7fc2dff
chanchico@chanchico:/mnt/c/Users/chanc/Desktop/sql-exercice$ docker compose version
Docker Compose version v5.6.0
chanchico@chanchico:/mnt/c/Users/chanc/Desktop/sql-exercice$ uv --version
uv 0.13.9 (x86_64-unknown-linux-gnu)
chanchico@chanchico:/mnt/c/Users/chanc/Desktop/sql-exercice$ uv run --python 3.12 python --version
Python 3.12.16
chanchico@chanchico:/mnt/c/Users/chanc/Desktop/sql-exercice$ 
```
Projet dans `~/…`
```text
chanchico@chanchico:~/sql-exercice$ ls
CLAUDE.md  db  docker-compose.yml  docs  exercices  modules  pgadmin  PROGRESSION.md  README.md  scripts
```

# Configuration Git
Résultat commande `git config --global --list`
```text
chanchico@chanchico:~/sql-exercice$ git config --global --list
user.email=j***@***rsi@Xemail.end
user.name=*** ***si
core.autocrlf=input
core.editor=code --wait
pull.rebase=true
alias.lg=log --oneline --graph --all --decorate
init.defaultbranch=main
```
Résultat commande `git lg`
```text
chanchico@chanchico:~/sql-exercice$ git lg
* 702f39e (HEAD -> module-00, origin/module-00) docs(progression): M0-E01 validé
* 2e7dc2c refactor(M0-E01): projet cloné dans ~/..
* ddc8790 docs(progression): M0-E01 correct, à améliorer
* fb3791c feat(m0-e01):  environnement setup
| * 872cb07 (origin/niveau-02) docs(progression): N2-Q06 ✅
| * ed96259 refarctor(n2-q06): ajout tabulation
| * ee695e7 feat(n2-q06): organisations de plus de 15 (inclu) pilotes
```
# Protection main
main protégée le 07/12

# M0-E05

Historique est linéaire `git lg`:

```txt
chanchico@chanchico:~/sql-exercice$ git lg
* b05830f (HEAD -> module-00) docs(m1): publie l'énoncé du module 1 et reporte M0-E06 à E12
* 4778106 (origin/module-00) docs(m0-e05): ajoute la fiche sur le rebase.
* 18afcbe docs(m0): précise ENVIRONNEMENT.md
* 9196072 docs(progression): solution M0-E04 demandée
* 74f6405 docs(progression): indice M0-E04 1/3
* 4ba93fe docs(m0-e04): avertit que git pull en rebase aplatit un merge local
* 745e729 docs(progression): M0-E04 toujours incorrect (3e essai)
* 68d51c6 fix(M0-E04): correction

```