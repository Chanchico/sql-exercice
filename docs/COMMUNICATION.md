# Protocole de communication

Pour que l'on se comprenne sans ambiguïté, **chaque message commence par une commande**.
Un message qui ne respecte pas le protocole ne sera pas traité : je te rappellerai simplement le bon format.

## Référence d'une question

`N<niveau>-Q<numéro>` → par exemple `N1-Q03` = niveau 1, question 3.
Dans le niveau en cours, `question 3`, `Q3` ou `question trois` sont acceptés : je te répondrai avec la référence
officielle (`N1-Q03`) pour que tu prennes l'habitude.

## Les commandes

| Tu écris | Ça veut dire | Ce que je fais |
|---|---|---|
| `question: <ta question>` | Une question libre (SQL, PostgreSQL, Git, Docker…) | Je réponds **uniquement** à la question, sans tenir compte de l'exercice en cours et sans t'aider dessus. |
| `réponse: N1-Q03` | « Ma réponse est commitée et poussée » | Je vérifie Git, j'exécute ta requête, je donne un verdict et je mets à jour `PROGRESSION.md`. |
| `indice: N1-Q03` | Je bloque | Un indice de plus à chaque demande (3 maximum) : 1 = la piste, 2 = les notions/fonctions, 3 = un squelette incomplet. |
| `solution: N1-Q03` | Je veux la solution | La solution complète expliquée, avec les variantes et les pièges. C'est noté dans ta progression. |
| `progression` | Où j'en suis ? | Résumé de `PROGRESSION.md`. |
| `suivant` | Niveau suivant | Seulement si toutes les questions (hors bonus) du niveau sont validées ou ont leur solution. |
| `bug: <description>` | Erreur dans un énoncé, les données ou les outils | Je vérifie et je corrige le dépôt. |

Les accents et les majuscules ne comptent pas (`reponse:` marche aussi).

## Mes réponses

Je commence toujours par un en-tête, pour que l'on sache de quoi on parle :

```
[RÉPONSE N1-Q03] ✅ Validé
[RÉPONSE N1-Q04] 🟡 Correct, à améliorer
[RÉPONSE N1-Q05] ❌ Incorrect
[INDICE N1-Q05 — 2/3]
[SOLUTION N1-Q05]
[QUESTION]
[PROGRESSION]
[PROTOCOLE]   ← ton message ne respecte pas le format
```

### Les verdicts

- ✅ **Validé** : résultat juste et requête solide.
- 🟡 **Correct, à améliorer** : résultat juste, mais lisibilité, robustesse ou performance perfectibles (compte comme validé).
- ❌ **Incorrect** : résultat faux, erreur, ou juste « par chance » sur ces données (NULL ignorés, fuseau horaire…).
  Je t'explique le symptôme et la notion en jeu, **jamais la requête corrigée**.

## Les règles que je m'impose

1. Je ne donne **jamais** de solution sans `solution:`, même partielle, même si tu insistes.
2. Une `question:` reçoit une réponse sur la question, rien d'autre.
3. Je ne corrige que ce qui est **commité et poussé** sur GitHub (voir `docs/GITHUB.md`).
4. Je suis honnête dans les appréciations : le but, c'est que tu progresses jusqu'au niveau expert.

## Exemples

```
question: quelle est la différence entre WHERE et HAVING ?
réponse: N1-Q04
indice: Q5
solution: question deux        → compris comme solution: N1-Q02
progression
suivant
bug: la question N1-Q08 parle d'une colonne duration qui n'existe pas
```
