# Explication `<<<<<<<, =======, >>>>>>>`
Lors d'une résolution de conflit d'un pull request, Git montre les parties du code qui sont en conflit par `<<<<<<<, =======, >>>>>>>`. La première partie du code en conglit est entre `<<<<<<<` et se termine par `=======`, c'est le code de la branch courrante, la deuxième partie, donc le code entrant, est entre le `=======`  et `>>>>>>>`, ainsi le développeur peut facilement chosir quelle partie garder en éffaçant le contenue a l'intérieur des 'balises' déjà mentionnés, il doit aussi supprimer les balises.

# `git lg` autour du merge
```text
chanchico@chanchico:~/sql-exercice$ git lg
* 1ae9b75 (HEAD -> module-00, origin/module-00) fit(M0-E04): l3 status changé
| * 4511d45 (origin/exp/conflit, exp/conflit) fit(M0-E04): liste de drone 1 2 3 4 5, la vrai comme la consigne, prouter
|/  
* e1b2d07 fit(M0-E04): liste de drone 1 2 3 4 5, la vrai comme la consigne
* e01cfbd docs(progression): M0-E04 incorrect
* fb76f83 feat(m0-e04): explication de résolution d'un conflit dans Git
*   d273fb6 Merge pull request #4 from Chanchico/revert-3-exp/conflit
|\  
| * 9fc7eb3 Revert "Exp/conflit"
|/  
*   268f3c7 Merge pull request #3 from Chanchico/exp/conflit
|\  
```
# Explication choix
J'ai choisi le code de la branch `Module-00` parce que le status est référencé dans la base de données.