# Explication `<<<<<<<, =======, >>>>>>>`
Lors d'une résolution de conflit d'un pull request, Git montre les parties du code qui sont en conflit par `<<<<<<<, =======, >>>>>>>`. La première partie du code en conglit est entre `<<<<<<<` et se termine par `=======`, la deuxième partie du code est entre le `=======`  et `>>>>>>>`, ainsi le développeur peut facilement chosir quelle partie garder en éffaçant le contenue a l'intérieur des 'balises' déjà mentionnés.

# `git lg` autour du merge
chanchico@chanchico:~/sql-exercice$ git lg
*   d273fb6 (origin/module-00) Merge pull request #4 from Chanchico/revert-3-exp/conflit
|\  
| * 9fc7eb3 Revert "Exp/conflit"
|/  
*   268f3c7 (HEAD -> module-00) Merge pull request #3 from Chanchico/exp/conflit
|\  
| *   241a2a4 (origin/exp/conflit) Merge branch 'module-00' into exp/conflit
| |\  
| |/  
|/|   
* | d9b07aa fit(M0-E04): liste de drone 1 2 3 4 5, la vrai comme la consigne
* | acd6975 fit(M0-E04): liste de drone
: