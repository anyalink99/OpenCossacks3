"""Compare two OC3_REPLAY_AUDIT traces without accepting truncated runs."""

import argparse
import csv
import re
import sys
from pathlib import Path


FIELDS = ("package", "objects", "seed", "units", "orders", "static_facing")


def read_trace(path: Path, expected: int) -> list[dict[str, str]]:
    with path.open(encoding="ascii", newline="") as stream:
        reader = csv.DictReader(stream, strict=True)
        if reader.fieldnames != list(FIELDS):
            raise ValueError(f"{path} has an unexpected header")
        rows = []
        for n, row in enumerate(reader, 1):
            if None in row or not all(row.values()) or row["package"] != str(n):
                raise ValueError(f"{path} missing or invalid package {n}")
            if int(row["objects"]) < 1:
                raise ValueError(f"{path} has no objects at package {n}")
            int(row["seed"])
            for key in FIELDS[3:]:
                if not re.fullmatch(r"[0-9A-Fa-f]{16}", row[key]):
                    raise ValueError(f"{path} invalid {key} at package {n}")
            rows.append(row)
    if not rows or len(rows) != expected:
        raise ValueError(f"{path} contains {len(rows)} packages, expected {expected}")
    return rows


def compare(left: Path, right: Path, expected: int) -> int:
    if left.samefile(right):
        raise ValueError("two different traces are required")
    a, b = read_trace(left, expected), read_trace(right, expected)
    different = set()
    for x, y in zip(a, b):
        for field in FIELDS[1:]:
            if field not in different and x[field] != y[field]:
                print(f"First difference in {field} at package {x['package']} "
                      f"({x[field]} vs {y[field]})")
                different.add(field)
    if different - {"static_facing"}:
        return 1
    print(f"Matched {expected} packages for object counts, seeds, units and orders")
    if different:
        print("Static headings differ. Full traces are not identical.")
        return 3
    print("Static headings also match")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path)
    parser.add_argument("candidate", type=Path)
    parser.add_argument("--packages", type=int, required=True)
    args = parser.parse_args()
    try:
        return compare(args.reference, args.candidate, args.packages)
    except (OSError, ValueError, csv.Error) as exc:
        print(exc, file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
