# Protocole de communication

Pour que l'on se comprenne sans ambiguïté, **chaque message commence par une commande**.
Un message qui ne respecte pas le protocole ne sera pas traité : je te rappellerai simplement le bon format.

## Références

| Parcours | Format | Exemple |
|---|---|---|
| SQL | `N<niveau>-Q<numéro>` | `N2-Q03` = niveau 2, question 3 |
| Data engineering | `M<module>-E<numéro>` | `M0-E06` = module 0, exercice 6 |
| Projet final | `P-E<numéro>` | `P-E02` |

Dans le niveau ou le module en cours, `Q3`, `E3` ou `question trois` sont acceptés : je te répondrai avec la
référence officielle pour que tu prennes l'habitude.

## Les commandes

| Tu écris | Ça veut dire | Ce que je fais |
|---|---|---|
| `question: <ta question>` | Une question libre (SQL, Python, Git, Docker, cloud…) | Je réponds **uniquement** à la question, sans tenir compte de l'exercice en cours et sans t'aider dessus. |
| `réponse: N2-Q03 (1h15)` | « Mon travail est commité et poussé » + le temps passé | Je vérifie Git et la CI, j'exécute, je donne un verdict et je mets à jour `PROGRESSION.md`. |
| `indice: M0-E06` | Je bloque | Un indice de plus à chaque demande (3 maximum) : 1 = la piste, 2 = les notions/outils, 3 = un squelette incomplet. |
| `solution: N2-Q03` | Je veux la solution | La solution complète expliquée, avec les variantes et les pièges. C'est noté dans ta progression. |
| `progression` | Où j'en suis ? | Résumé de `PROGRESSION.md`, comparé au planning. |
| `suivant: sql` / `suivant: module` | Niveau ou module suivant | Seulement si tout (hors bonus) est validé ou a sa solution. |
| `bilan` | Point toutes les deux semaines | Je compare ton avancement réel au planning et j'adapte la suite. |
| `projet: <texte>` | Changer le programme, le planning ou l'organisation | On en discute et j'applique une fois que tu as validé. |
| `bug: <description>` | Erreur dans un énoncé, les données ou les outils | Je vérifie et je corrige le dépôt. |

Les accents et les majuscules ne comptent pas (`reponse:` marche aussi).
Avant chaque `réponse:`, passe la **checklist** : `docs/CHECKLIST.md`.

## Mes réponses

Je commence toujours par un en-tête, pour que l'on sache de quoi on parle :

```
[RÉPONSE N2-Q03] ✅ Validé
[RÉPONSE M0-E06] 🟡 Correct, à améliorer
[RÉPONSE M0-E08] ❌ Incorrect
[INDICE M0-E06 — 2/3]
[SOLUTION N2-Q03]
[QUESTION]   [PROGRESSION]   [BILAN S2]   [PROJET]
[PROTOCOLE]   ← ton message ne respecte pas le format
```

### Les verdicts

- ✅ **Validé** : correct et solide.
- 🟡 **Correct, à améliorer** : ça marche, mais lisibilité, robustesse, sécurité ou performance perfectibles
  (compte comme validé).
- ❌ **Incorrect** : résultat faux, erreur, CI rouge, critère d'acceptation non rempli, ou juste « par chance ».
  Je t'explique le symptôme et la notion en jeu, **jamais la correction**.

## Les règles que je m'impose

1. Je ne donne **jamais** de solution sans `solution:`, même partielle, même si tu insistes.
2. Une `question:` reçoit une réponse sur la question, rien d'autre.
3. Je ne corrige que ce qui est **commité et poussé** sur GitHub, avec une CI verte quand elle existe
   (voir `docs/GITHUB.md`).
4. Je suis honnête dans les appréciations et dans les bilans : le but, c'est que tu progresses vraiment.

## Exemples

```
question: quelle est la différence entre WHERE et HAVING ?
réponse: N2-Q04 (40 min)
réponse: M0-E06 (2h)
indice: E5
solution: question deux        → compris comme solution: N2-Q02 si tu es au niveau 2
suivant: module
bilan
projet: je voudrais décaler Terraform après Kestra
bug: la question N2-Q08 parle d'une colonne qui n'existe pas
```
