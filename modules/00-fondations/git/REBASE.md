# `merge` et `rebase`

`git rebase` et `git merge` permettent d'intégrer les modifications d'une branche dans une autre. Ce qui change réellement, c'est la manière dont elles le font.

## Explication du `rebase`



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

