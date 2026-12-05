# Checklist avant chaque `réponse:`

Au niveau 1, la plupart des allers-retours venaient de détails, pas du SQL : une colonne oubliée, un critère
mal lu, un fichier mal nommé, une référence de commit fausse. Deux minutes de relecture avec cette liste
font gagner beaucoup de temps.

## 1. L'énoncé

- [ ] J'ai relu l'énoncé **en entier**, en entourant chaque critère (et / ou / sauf / y compris).
- [ ] SQL : mes colonnes sont **exactement** celles demandées, **dans l'ordre**, avec les **alias** demandés.
- [ ] SQL : le **tri** demandé est là (et un critère secondaire si des égalités sont possibles).
- [ ] Code : chaque **critère d'acceptation** de l'exercice est rempli (je les ai cochés un par un).

## 2. Le fichier

- [ ] Il est au **bon chemin**, avec le **bon nom** (`reponses/q03.sql`, pas `q3.sql` ni `q.03.sql`).
- [ ] SQL : l'en-tête est `-- N2-Q03 : <titre court>` (espace avant et après les deux-points).
- [ ] Pas de code commenté, de debug, de `SELECT *` d'exploration, de note personnelle.
- [ ] Les tables sont qualifiées par leur schéma (`ops.flights`).
- [ ] Je l'ai **exécuté une dernière fois** après ma dernière modification.

## 3. Git

- [ ] Je suis sur la **bonne branche** (`git status` la rappelle).
- [ ] `git diff --staged` ne contient que ce qui concerne cet exercice.
- [ ] Le message de commit suit la convention, avec la **bonne référence** :
      `feat(n2-q03): …` / `fix(n2-q03): …` / `feat(m0-e06): …`, relu pour l'orthographe.
- [ ] J'ai poussé (`git push`) et, si une CI existe, elle est **verte** sur GitHub.

## 4. Le message

- [ ] `réponse: N2-Q03 (1h15)` : la référence, et le temps passé entre parenthèses.
