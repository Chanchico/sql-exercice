"""
Validation et tri de numéros de version au format "majeur.mineur.patch".

sort_versions() trie des versions selon leur valeur numérique, en ordre
croissant ou décroissant, et conserve les chaînes d'origine.

Exemple :
    sort_versions(["1.21.10", "1.2.3"])  ->  ["1.2.3", "1.21.10"]

Lève ValueError si une version n'est pas valide.
"""

import string


def parse_version(version: str) -> tuple[int, int, int]:
    """
    Valide une version et la convertit en tuple d'entiers.

    Les zéros en tête et "0.0.0" sont acceptés.
    Exemple : "1.21.10" -> (1, 21, 10)
    Lève ValueError si la chaîne n'est pas valide.
    """
    version_tuple = tuple(version.split("."))
    if (
        not is_only_contain_point_or_digit(version)  # caractère interdit ou chaîne vide
        or not is_tuple_len_three(version_tuple)  # pas exactement 3 parties
        or "" in version_tuple  # partie vide, ex. "1..2"
    ):
        raise ValueError("la chaine n'est pas de forme entier.entier.entier")

    # Des entiers se comparent numériquement : 10 > 9
    return tuple(map(int, version_tuple))


def is_only_contain_point_or_digit(s):
    """Vrai si s est non vide et ne contient que des points et des chiffres ASCII."""
    return len(s) > 0 and all(c in string.digits or c == "." for c in s)


def is_tuple_len_three(the_tuple: tuple):
    """Vrai si le tuple a exactement 3 éléments."""
    return len(the_tuple) == 3


def sort_versions(versions: list[str], descending: bool = False) -> list[str]:
    """
    Renvoie une nouvelle liste de versions triées, sans modifier l'originale.

    descending=True donne l'ordre décroissant.
    Lève ValueError si une des versions n'est pas valide.
    """
    # parse_version sert de clé de tri : elle valide et compare chaque version
    return sorted(versions, key=parse_version, reverse=descending)
