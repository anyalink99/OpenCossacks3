# -*- coding: utf-8 -*-
"""Scan decompiled/*.c for untyped field-access patterns and rank by frequency.

Output: derived/field_offsets.md — distribution of offsets seen in raw
`*(type *)(<expr> + 0xNN)` casts (i.e., places Ghidra hasn't propagated
a struct type to). Each one is a candidate for either:

  - adding a field to an existing /Cossacks/ struct (if we know the class
    of the receiver), or
  - tightening a function signature so the receiver type propagates.

After every "type N more fields → rerun apply_all → rerun this" cycle,
the top offsets should drop. The decline measures actual progress.

Plain CPython; no Ghidra.
"""
from __future__ import annotations

import re
from collections import Counter, defaultdict
from pathlib import Path

REPO = Path(r"C:\projects\other\cossacks-deep")
DECOMPILED = REPO / "decompiled"
OUT_MD = REPO / "derived" / "field_offsets.md"

# Match  *(<typename> [*]+)(<expr> + 0xNN)
# typename: int, uint, char, byte, float, double, short, code, longlong,
# undefined, undefined1/2/4/8 — anything with no other special punctuation.
# We deliberately skip pure (* + N)() form which is vtable-call territory
# (covered separately in DetectVtableCalls.py).
FIELD_RE = re.compile(
    r"\*\(([A-Za-z][A-Za-z0-9_]*(?:\s+\*)+)\s*\)"   # cast like "int *" or "undefined4 *"
    r"\([^()]*?\+\s*(0x[0-9a-fA-F]+)\)"
)

# Skip files in _anonymous/ — these are bodies of unidentified functions
# whose receivers are by-definition untyped; counting their offsets just
# inflates the histogram without giving us actionable type hints. The
# value of this analysis is on NAMED bodies (where typing the receiver
# would actually clean up something we read).
SKIP_DIRS = {"_anonymous", "_scratch"}


def main() -> None:
    counts: Counter[tuple[str, str]] = Counter()  # (type_cast, offset_hex) → count
    offset_only: Counter[str] = Counter()         # offset_hex → count
    per_bucket: dict[str, Counter[str]] = defaultdict(Counter)  # bucket → offset → count

    files_scanned = 0
    for c_file in DECOMPILED.rglob("*.c"):
        rel = c_file.relative_to(DECOMPILED)
        top = rel.parts[0] if rel.parts else ""
        if top in SKIP_DIRS:
            continue
        files_scanned += 1
        try:
            text = c_file.read_text(encoding="utf-8", errors="replace")
        except Exception:
            continue
        bucket = top if "/" not in str(rel) else str(rel.parent).replace("\\", "/")
        for m in FIELD_RE.finditer(text):
            cast = re.sub(r"\s+", "", m.group(1))   # collapse whitespace in "int *"
            offset = m.group(2).lower()
            counts[(cast, offset)] += 1
            offset_only[offset] += 1
            per_bucket[bucket][offset] += 1

    total = sum(counts.values())

    lines: list[str] = []
    lines.append("# Field-offset frequency map (raw casts in named decompilations)")
    lines.append("")
    lines.append(
        "Сгенерировано `tooling/DetectFieldOffsets.py`. **Не редактировать.** "
        "Считает `*(type *)(<expr> + 0xNN)` паттерны в `decompiled/*.c` "
        "(только бакеты именованных функций; `_anonymous/`/`_scratch/` "
        "пропущены — там тип ресивера неизвестен по определению, шумит без пользы)."
    )
    lines.append("")
    lines.append(f"- **Files scanned:** {files_scanned} (bucketed)")
    lines.append(f"- **Total raw field accesses:** {total}")
    lines.append(f"- **Distinct (type, offset) pairs:** {len(counts)}")
    lines.append(f"- **Distinct offsets:** {len(offset_only)}")
    lines.append("")
    lines.append(
        "Каждая строка — кандидат либо на добавление field в "
        "`tooling/TypeStructs.py` (если знаем класс ресивера), либо "
        "на ужесточение сигнатуры (тогда тип ресивера распространится "
        "Ghidra-декомпилятором сам). Цель — снижать total от прохода к проходу."
    )
    lines.append("")

    lines.append("## Топ-50 (type, offset)-пар")
    lines.append("")
    lines.append("| Cast | Offset | Count | % of total |")
    lines.append("|---|---|---:|---:|")
    for (cast, offset), n in counts.most_common(50):
        pct = 100.0 * n / total if total else 0.0
        lines.append(f"| `{cast}` | `{offset}` | {n} | {pct:.2f}% |")
    lines.append("")

    lines.append("## Топ-30 offsets (агрегировано по типам каста)")
    lines.append("")
    lines.append("| Offset | Total count | Top type-cast |")
    lines.append("|---|---:|---|")
    for offset, n in offset_only.most_common(30):
        top_cast = max(
            ((cast, c) for (cast, off), c in counts.items() if off == offset),
            key=lambda kv: kv[1],
            default=("?", 0),
        )
        lines.append(f"| `+{offset}` | {n} | `{top_cast[0]}` ({top_cast[1]}) |")
    lines.append("")

    lines.append("## Концентрация по бакетам (топ-20 бакетов по сумме доступов)")
    lines.append("")
    lines.append("| Bucket | Total accesses | Top-3 offsets |")
    lines.append("|---|---:|---|")
    bucket_totals = sorted(
        ((b, sum(c.values())) for b, c in per_bucket.items()),
        key=lambda kv: -kv[1],
    )
    for bucket, btot in bucket_totals[:20]:
        top3 = ", ".join(
            f"`+{off}` ({n})" for off, n in per_bucket[bucket].most_common(3)
        )
        lines.append(f"| `{bucket}` | {btot} | {top3} |")

    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_MD}")
    print(f"  files scanned: {files_scanned}")
    print(f"  total raw field accesses: {total}")
    print(f"  distinct (type, offset) pairs: {len(counts)}")
    print(f"  distinct offsets: {len(offset_only)}")


if __name__ == "__main__":
    main()
