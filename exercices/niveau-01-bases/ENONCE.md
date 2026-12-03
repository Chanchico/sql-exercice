# Niveau 1 — Les bases du `SELECT`

**Notions** : `SELECT`, alias (`AS`), `WHERE`, `AND` / `OR` / `NOT`, `ORDER BY`, `LIMIT`, `DISTINCT`,
`IS NULL`, `LIKE`, `IN`, `BETWEEN`, expressions calculées, `CASE`.

**Contraintes du niveau** : une seule table par requête (pas de jointure), pas de `GROUP BY`.

## Consignes

- Une réponse = un fichier `reponses/qNN.sql` (ex. `reponses/q03.sql`), commençant par l'en-tête
  `-- N1-Q03 : <titre court>` et terminé par `;`.
- Respecte **exactement** les colonnes demandées, leur **ordre**, leurs **alias** et le **tri** :
  c'est ce qui permet de comparer les résultats.
- Un commit par question, puis `git push`, puis `réponse: N1-QNN` (voir `docs/GITHUB.md` et `docs/COMMUNICATION.md`).
- La documentation des tables est dans `docs/SCHEMA.md`. Explorer les données avant d'écrire la requête
  finale fait partie du travail.

---

### N1-Q01 — Les constructeurs
Liste tous les constructeurs avec leur nom, leur pays et leur année de création,
du plus ancien au plus récent.

Colonnes : `name`, `country_code`, `founded_year`.

### N1-Q02 — Les longues distances
Les modèles de catégorie **voilure fixe** ou **VTOL**, du plus endurant au moins endurant.

Colonnes : `name`, `category`, `max_flight_time_min`.

### N1-Q03 — Le haut de gamme
Les **5** modèles les plus chers.

Colonnes : `name`, `price_eur`.

### N1-Q04 — Les pays d'implantation
La liste des pays dans lesquels se trouve au moins une base, **sans doublon**, par ordre alphabétique.

Colonne : `country_code`.

### N1-Q05 — Les bases historiques
Les bases **toujours ouvertes** qui ont ouvert **avant le 1er janvier 2019**, de la plus ancienne à la plus récente.

Colonnes : `name`, `city`, `opened_on`.

### N1-Q06 — Recherche de pilotes
Les pilotes dont le nom de famille commence par **B** ou par **D** et qui ont une licence **A2** ou **A3**.
Tri par nom puis par prénom.

Colonnes : `first_name`, `last_name`, `license_level`.

### N1-Q07 — Rapport charge / poids
Les modèles qui pèsent **entre 1 et 10 kg (bornes incluses)** et peuvent emporter une charge utile.
Ajoute une colonne calculée `ratio_charge_poids` = charge utile maximale ÷ poids, **arrondie à 2 décimales**.
Tri du ratio le plus élevé au plus faible.

Colonnes : `name`, `weight_kg`, `max_payload_kg`, `ratio_charge_poids`.

### N1-Q08 — Une journée d'exploitation
Tous les vols qui ont **décollé le 13 avril 2026** (heure de Paris), dans l'ordre chronologique du décollage.
Ajoute la durée du vol dans une colonne `duree`. Les vols sans atterrissage doivent apparaître.

Colonnes : `flight_id`, `drone_id`, `takeoff_at`, `landing_at`, `duree`.

### N1-Q09 — Missions mal renseignées
Les missions de **priorité 1** pour lesquelles **ni le client ni le budget** ne sont renseignés. Tri par code.

Colonnes : `code`, `mission_type`, `status`.

### N1-Q10 — Les acquisitions de 2025
Les drones **acquis en 2025**, du plus récent au plus ancien (à date égale : par numéro de série).
Ajoute une colonne `etat` qui traduit le statut en français :
`active` → `En service`, `maintenance` → `En maintenance`, `retired` → `Retiré`, `lost` → `Perdu`.

Colonnes : `serial_number`, `acquired_on`, `status`, `etat`.

### N1-Q11 (défi) — Tout sauf Faucon 3
Tous les drones dont le surnom est **différent de `Faucon 3`**, y compris ceux qui **n'ont pas de surnom**.
Tri par `drone_id`. Vérifie ton nombre de lignes de façon critique : un piège classique se cache ici.

Colonnes : `drone_id`, `serial_number`, `nickname`.

### N1-Q12 (bonus) — La bonne version
Les versions du firmware du modèle **Matrice 300 RTK**, de la plus récente à la plus ancienne
**selon le numéro de version** (pas selon la date de publication). `1.12.0` est plus récent que `1.9.0` !
Tu peux trouver le `model_id` du modèle avec une première requête, puis l'écrire en dur dans ta réponse.

Colonnes : `version`, `released_at`.
