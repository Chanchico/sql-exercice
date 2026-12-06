# Niveau 2 — Agrégats, `GROUP BY`, `HAVING`

**Notions** : `COUNT(*)` / `COUNT(colonne)` / `COUNT(DISTINCT …)`, `SUM`, `AVG`, `MIN`, `MAX`, `ROUND`,
`GROUP BY` (une ou plusieurs colonnes), `HAVING`, `FILTER (WHERE …)`, `date_trunc`, `extract`,
agrégats et `NULL`, division entière.

**Contraintes du niveau** : une seule table par requête (pas de jointure), pas de sous-requête.

## Consignes

- Branche `niveau-02`, une réponse = un fichier `reponses/qNN.sql`, en-tête `-- N2-QNN : <titre court>`.
- Respecte **exactement** les colonnes demandées, leur **ordre**, leurs **alias** et le **tri**.
- Les dates s'entendent en **heure de Paris**.
- Avant chaque `réponse:`, passe la checklist : `docs/CHECKLIST.md`. Indique le temps passé : `réponse: N2-Q03 (45 min)`.

---

### N2-Q01 — Combien de vols ?
Sur une seule ligne : le nombre total de vols, et le nombre de vols qui ont atterri.

Colonnes : `nb_vols`, `nb_atterris`.

### N2-Q02 — La flotte par statut
Le nombre de drones pour chaque statut, du statut le plus fréquent au moins fréquent.

Colonnes : `status`, `nb_drones`.

### N2-Q03 — Les catégories de modèles
Pour chaque catégorie de modèle : le nombre de modèles, l'autonomie moyenne **arrondie à 1 décimale**,
l'autonomie minimale et l'autonomie maximale. Tri par catégorie.

Colonnes : `category`, `nb_modeles`, `autonomie_moy`, `autonomie_min`, `autonomie_max`.

### N2-Q04 — Le prix moyen
Sur une seule ligne : le prix moyen des modèles **dont le prix est connu** (arrondi à 2 décimales), et le nombre
de modèles **sans prix**. Demande-toi ce que fait `AVG` des valeurs `NULL`.

Colonnes : `prix_moyen`, `nb_sans_prix`.

### N2-Q05 — L'activité mois par mois
Le nombre de vols par mois de décollage, pour l'année **2025**, dans l'ordre chronologique.
Le mois est affiché comme une **date** (le premier jour du mois, ex. `2025-01-01`).

Colonnes : `mois`, `nb_vols`.

### N2-Q06 — Les grandes équipes
Les organisations (identifiant seulement) qui comptent **au moins 15 pilotes**.
Tri du plus grand nombre de pilotes au plus petit, puis par identifiant.

Colonnes : `organization_id`, `nb_pilotes`.

### N2-Q07 — Les drones qui volent le plus
Les **10** drones qui ont parcouru la plus grande distance totale lors des vols qui ont décollé en **2026**,
avec leur nombre de vols sur la même période. Tri par distance décroissante, puis par `drone_id`.

Colonnes : `drone_id`, `distance_totale_km`, `nb_vols`.

### N2-Q08 — Les missions par type
Pour chaque type de mission : le nombre de missions, le budget total, le budget moyen **arrondi à l'euro**,
et le **pourcentage de missions annulées** arrondi à 1 décimale (ex. `8.5`). Tri par type de mission.

Colonnes : `mission_type`, `nb_missions`, `budget_total`, `budget_moyen`, `pct_annulees`.

### N2-Q09 — Ce qui coûte cher
Pour chaque couple (catégorie, sévérité) d'incident : le nombre d'incidents et le total des dégâts.
Ne garde que les couples dont le total des dégâts **dépasse 10 000 €**.
Tri par total des dégâts décroissant, puis par catégorie, puis par sévérité.

Colonnes : `category`, `severity`, `nb_incidents`, `degats_total`.

### N2-Q10 — La réactivité face aux alertes
Pour chaque niveau d'alerte : le nombre d'alertes, le nombre d'alertes **jamais acquittées**, et le délai moyen
d'acquittement en **minutes**, arrondi à l'unité (calculé sur les alertes acquittées). Tri par niveau.

Colonnes : `level`, `nb_alertes`, `nb_non_acquittees`, `delai_moyen_min`.

### N2-Q11 (défi) — La semaine type
Pour chaque jour de la semaine (**1 = lundi … 7 = dimanche**) : le nombre de vols et la durée moyenne,
en minutes et arrondie à 1 décimale, des **vols terminés normalement** (`completed`) uniquement.
Le nombre de vols, lui, compte **tous** les vols. Tri par jour.

Colonnes : `jour`, `nb_vols`, `duree_moy_min`.

### N2-Q12 (bonus) — Qui vole, chaque mois ?
Pour chaque mois du **premier semestre 2026** : le nombre de vols, le nombre de **drones différents** qui ont volé
et le nombre de **pilotes différents** qui ont piloté. Le mois est affiché comme une date. Tri chronologique.

Colonnes : `mois`, `nb_vols`, `nb_drones`, `nb_pilotes`.
