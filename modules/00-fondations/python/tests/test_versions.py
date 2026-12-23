import pytest

from skyops_tools import versions as sktv


@pytest.mark.parametrize(
    "value, expected",
    [
        ("0.1.2", (0, 1, 2)),
        ("10.20.30", (10, 20, 30)),
        ("0.0.1", (0, 0, 1)),
        ("0.0.0", (0, 0, 0)),
        ("01.2.3", (1, 2, 3)),
    ],
)
def test_parse_version_valid(value, expected):
    assert sktv.parse_version(value) == expected


@pytest.mark.parametrize(
    "value",
    [
        "10.20.b",
        "",
        "abc",
        "ab",
        "v1.2.3",
        "b.2.a",
        "1.2.6.7",
        "0,0,0",
        "1..2",
        ".1.2",
        "1.2.",
        " 1.2.3",
        "1.12",
    ],
)
def test_parse_version_not_valid(value):
    with pytest.raises(ValueError):
        sktv.parse_version(value)


@pytest.mark.parametrize(
    "versions, expected",  # expected = ascending order
    [
        # your example
        (
            ["1.2.3", "2.35.5", "1.21.10", "1.0.0", "3.1.4", "1.0.0"],
            ["1.0.0", "1.0.0", "1.2.3", "1.21.10", "2.35.5", "3.1.4"],
        ),
        # empty list and single item
        ([], []),
        (["1.0.0"], ["1.0.0"]),
        # numeric order, not text order
        (["1.10.0", "1.9.0", "1.2.0"], ["1.2.0", "1.9.0", "1.10.0"]),
        (["1.0.10", "1.0.9", "1.0.1"], ["1.0.1", "1.0.9", "1.0.10"]),
        (["10.0.0", "9.0.0", "2.0.0"], ["2.0.0", "9.0.0", "10.0.0"]),
        # already sorted and all equal
        (["1.0.0", "2.0.0", "3.0.0"], ["1.0.0", "2.0.0", "3.0.0"]),
        (["2.2.2", "2.2.2"], ["2.2.2", "2.2.2"]),
    ],
)
@pytest.mark.parametrize("descending", [False, True])
def test_sort_versions(versions, expected, descending):
    want = expected[::-1] if descending else expected
    assert sktv.sort_versions(versions, descending=descending) == want
