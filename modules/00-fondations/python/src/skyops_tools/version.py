"""
Validation et tri de numéros de version au format "majeur.mineur.patch".

La fonction principale est sort_versions() : elle valide chaque version,
la convertit en tuple d'entiers, trie avec un quicksort, puis renvoie
les versions sous forme de chaînes, en ordre croissant ou décroissant.

Exemple :
    sort_versions(["1.21.10", "1.2.3"])  ->  ["1.2.3", "1.21.10"]

Lève ValueError si une version n'est pas valide.
"""


def parse_version(version: str):
    """
    Valide une version "majeur.mineur.patch" et la convertit en tuple d'entiers.

    Exemple : "1.21.10" -> (1, 21, 10)
    Lève ValueError si la chaîne n'est pas valide.
    """
    # Découpe la chaîne à chaque point : "1.2.3" -> ("1", "2", "3")
    version_tuple = tuple(version.split("."))
    # La version est refusée dès qu'une des conditions est vraie
    if (
        not is_only_contain_point_or_digit(version)  # caractère interdit ou chaîne vide
        or not is_tuple_len_three(version_tuple)  # pas exactement 3 parties
        or has_leading_zero(version_tuple)  # zéro en tête, ex. "01"
        or is_zero_version(version_tuple) > 0  # version "0.0.0"
    ):
        raise ValueError("la chaine n'est pas de forme entier.entier.entier")

    # Conversion en entiers pour comparer numériquement (10 > 9)
    return tuple(map(int, version_tuple))


def is_only_contain_point_or_digit(s):
    """Vrai si la chaîne est non vide et ne contient que des chiffres et des points."""
    return len(s) > 0 and all(c.isdigit() or c == "." for c in s)


def is_tuple_len_three(the_tuple: tuple):
    """Vrai si le tuple a exactement 3 éléments."""
    return len(the_tuple) == 3


def has_leading_zero(the_tuple):
    """Vrai si une partie de plus d'un caractère commence par "0"."""
    # "0" seul est autorisé, "01" ne l'est pas
    return any(len(e) > 1 and e.startswith("0") for e in the_tuple)


def is_zero_version(the_tuple):
    """Vrai si toutes les parties valent 0."""
    return all(int(e) == 0 for e in the_tuple)


def sort_versions(versions: list[str], descending: bool = False) -> list[str]:
    """
    Trie une liste de versions, en ordre croissant par défaut.

    descending=True donne l'ordre décroissant.
    Lève ValueError si une des versions n'est pas valide.
    """
    # Étape 1 : valider et convertir chaque version en tuple d'entiers
    tlp_version_list = []
    for v in versions:
        parsed_version = parse_version(v)
        tlp_version_list.append(parsed_version)
    # Étape 2 : trier, puis reconvertir chaque tuple en chaîne "a.b.c"
    # Pour l'ordre décroissant, [::-1] inverse la liste triée
    return (
        [".".join(map(str, v)) for v in quicksort_versions(tlp_version_list)]
        if not descending
        else [".".join(map(str, v)) for v in quicksort_versions(tlp_version_list)][::-1]
    )


def compare_versions(v1: tuple, v2: tuple) -> bool:
    """ "
    Compare les version et indique le résultat par rapport à v1
    """
    # Renvoie "higher", "inferior" ou "equal" (une chaîne, pas un booléen)
    # Comparaison partie par partie : majeur, puis mineur, puis patch
    for i in range(3):
        if v1[i] > v2[i]:
            return "higher"
        elif v1[i] == v2[i]:
            continue  # égalité : on passe à la partie suivante
        else:
            return "inferior"
    # Les 3 parties sont identiques
    return "equal"


def quicksort_versions(versions):
    """Tri rapide (quicksort) récursif d'une liste de tuples de version."""
    # Cas d'arrêt : une liste de 0 ou 1 élément est déjà triée
    if len(versions) <= 1:
        return versions

    # Le pivot est l'élément du milieu
    pivot = versions[len(versions) // 2]
    left = []  # versions inférieures au pivot
    middle = []  # versions égales au pivot (dont le pivot)
    right = []  # versions supérieures au pivot

    # Répartition des versions autour du pivot
    for v in versions:
        comparison = compare_versions(v, pivot)
        if comparison == "inferior":
            left.append(v)
        elif comparison == "equal":
            middle.append(v)
        else:
            right.append(v)
    # On trie les deux côtés, puis on assemble le tout
    return quicksort_versions(left) + middle + quicksort_versions(right)
