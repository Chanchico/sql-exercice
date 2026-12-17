# REBASE

##  


## `merge` et `rebase`

`git rebase` et `git merge` permettent d'intégrer les modifications d'une branche dans une autre. Ce qui change réellement, c'est la manière dont elles le font.

## Explication du `rebase`

Un `rebase` récupère les nouveaux commits de la branche cible, puis rejoue par-dessus ceux de la branche courante. Ces derniers reçoivent de nouveaux identifiants. Dans les exemple ci-dessous la branche `feature` est la branch courrante.

Avant le rebase :

```mermaid
gitGraph
    commit id: "# abc"
    commit id: "# bcd"
    branch feature
    checkout feature
    commit id: "# hfg"
    commit id: "# jkl"
    checkout main
    commit id: "# hij"
    checkout feature
    commit id: "# bjd"
```

Après le rebase (les anciens commits sont en `REVERSE`) :

```mermaid
gitGraph
    commit id: "# abc"
    commit id: "# bcd"
    branch feature-avant
    checkout feature-avant
    commit id: "# hfg" type: REVERSE
    commit id: "# jkl" type: REVERSE
    commit id: "# bjd" type: REVERSE
    checkout main
    commit id: "# hij"
    branch feature
    checkout feature
    commit id: "# cde"
    commit id: "# def"
    commit id: "# efh"
```

## Explication du `merge`

Un `merge` intègre les commits de la branche cible dans la branche courante, en créant un commit de merge qui conserve l'historique des deux branches. Dans l'exemple ci-dessous la branche `feature` est la branch courrante.

```mermaid
gitGraph
    commit id: "# abc"
    commit id: "# bcd"
    branch feature
    checkout feature
    commit id: "# hfg"
    commit id: "# jkl"
    checkout main
    commit id: "# hij"
    checkout feature
    commit id: "# bjd"
    merge main
```

## En résumé

- `rebase` : produit un historique linéaire, mais réécrit les commits. À éviter sur une branche partagée.
- `merge` : conserve l'historique tel qu'il s'est déroulé, mais ajoute des commits de merge.

## Règle d'or du `rebase`

On ne rebase jamais des commits déjà poussés et partagés avec d'autres développeurs. Comme on l'a vu, un `rebase` crée de nouveaux commits avec de nouveaux identifiants et abandonne les anciens. Les autres développeurs, qui ont déjà récupéré les anciens commits, se retrouvent alors avec un historique incohérent ou des doublons dans leur base de travail.

Dans l'exemple suivant, un collègue a créé `another/feature` à partir de l'ancienne `feature`. Ensuite, `feature` est rebasée sur `main` : ses commits sont recréés (`# cde` et `# def` ont le même contenu que `# hfg` et `# jkl`, mais d'autres identifiants). Au moment de tout fusionner dans `main`, les deux versions des commits se retrouvent dans l'historique.

```mermaid
gitGraph
    commit id: "# abc"
    commit id: "# bcd"

    %% feature est publique, avant le rebase
    branch feature-avant
    checkout feature-avant
    commit id: "# hfg" type: REVERSE
    commit id: "# jkl" type: REVERSE

    %% le collègue part de l'ancienne feature
    branch another/feature
    checkout another/feature
    commit id: "# xyz"
    commit id: "# xaz"

    %% main avance pendant ce temps
    checkout main
    commit id: "# hij"

    %% rebase de feature sur main : nouveaux identifiants
    branch feature
    checkout feature
    commit id: "# cde"
    commit id: "# def"

    %% intégration finale
    checkout main
    merge feature
    merge another/feature tag: "doublons"
```

## Différence entre `--force` et `--force-with-lease`

`git push --force` remplace l'historique de la branche distante par celui de la branche locale, sans rien vérifier. Si quelqu'un a poussé des commits entre-temps, ils sont perdus.

`git push --force-with-lease` ne force le push que si la branche distante est toujours dans l'état du dépôt local connaît (la dernière référence `origin/<branche>` récupérée). Si quelqu'un a poussé entre-temps, le push est refusé : c'est un garde-fou. On privilégie donc toujours `--force-with-lease`
## `git reflog`

`git reflog` enregistre les déplacements de `HEAD` et des branches dans un dépôt Git **local** (il n'est jamais poussé). Il ne garde pas les commandes tapées, seulement les endroits où `HEAD` est passé. Les entrées expirent au bout d'environ 90 jours.

Dans l'exemple suivant (à lire de bas en haut), je passe de `module-00` à `main`, je fais par erreur un `checkout` de `main` vers `main`, puis je reviens sur `module-00` :

```txt
b05830f (HEAD -> module-00) HEAD@{0}: checkout: moving from main to module-00
0c5854d (origin/main, origin/HEAD, main) HEAD@{1}: checkout: moving from main to main
0c5854d (origin/main, origin/HEAD, main) HEAD@{2}: checkout: moving from module-00 to main
```

### Récupérer un commit perdu

Après un `rebase` ou un `reset --hard`, les anciens commits ne sont plus visibles dans `git log`, mais ils existent toujours tant que le reflog les référence. On retrouve leur identifiant avec `git reflog`, puis on les restaure :

```bash
git reflog
git reset --hard <id>          # replace la branche sur ce commit
git branch recuperation <id>   # ou : crée une branche dessus sans toucher à l'actuelle
```