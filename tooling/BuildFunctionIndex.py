# -*- coding: utf-8 -*-
"""Generate a browsable markdown function index from the JSON exports.

Reads:
  derived/named_functions.json    (produced by ExportDWSFunctions.py)
  derived/function_categories.json (produced by CategoriseNamedFunctions.py)

Writes:
  derived/functions.md   (overview + per-bucket tables)

Runs as plain CPython 3 — no Ghidra needed, fast (<1 s). Re-run any time
the JSON exports change.
"""
from __future__ import annotations

import json
from collections import defaultdict
from pathlib import Path

REPO = Path(r"C:\projects\other\cossacks-deep")
NAMED_JSON = REPO / "derived" / "named_functions.json"
CATEGORIES_JSON = REPO / "derived" / "function_categories.json"
OUT_MD = REPO / "derived" / "functions.md"


def short(s: str | None, limit: int = 120) -> str:
    if not s:
        return ""
    s = s.replace("\n", " ").replace("\r", " ").strip()
    if len(s) > limit:
        s = s[: limit - 1].rstrip() + "…"
    # escape pipe so it doesn't break markdown tables
    return s.replace("|", "\\|")


def main() -> None:
    named = json.loads(NAMED_JSON.read_text(encoding="utf-8"))
    cats = json.loads(CATEGORIES_JSON.read_text(encoding="utf-8"))

    # category lookup: name → bucket
    bucket_of = {f["name"]: f"{f['top']}/{f['sub']}".rstrip("/")
                 for f in cats["functions"]}

    # Bucket records
    by_bucket: dict[str, list[dict]] = defaultdict(list)
    for f in named["functions"]:
        bucket = bucket_of.get(f["name"], "_uncategorised")
        by_bucket[bucket].append(f)

    lines: list[str] = []
    lines.append("# Function index")
    lines.append("")
    lines.append("Сгенерировано из `derived/named_functions.json` + "
                 "`derived/function_categories.json` скриптом "
                 "`tooling/BuildFunctionIndex.py`. **Не редактировать вручную.**")
    lines.append("")
    lines.append(f"- **Всего функций в exe:** {named['total_functions']}")
    lines.append(f"- **Названо:** {named['named_functions']}")
    lines.append(f"- **Анонимных (`FUN_xxxxxxxx`):** {named['anonymous_functions']}")
    lines.append(f"- **Покрытие именами:** "
                 f"{100.0 * named['named_functions'] / named['total_functions']:.1f}%")
    lines.append("")
    lines.append("## Содержание (по бакетам)")
    lines.append("")

    sorted_buckets = sorted(by_bucket.items(), key=lambda x: (-len(x[1]), x[0]))
    for bucket, funcs in sorted_buckets:
        anchor = bucket.replace("/", "")
        lines.append(f"- [`{bucket}`](#{anchor}) — {len(funcs)} функций")
    lines.append("")

    for bucket, funcs in sorted_buckets:
        anchor = bucket.replace("/", "")
        lines.append(f"## `{bucket}` <a id='{anchor}'></a>")
        lines.append("")
        lines.append("| Имя | Addr | Размер | Callers | Callees | Описание |")
        lines.append("|---|---|---:|---:|---:|---|")
        funcs_sorted = sorted(funcs, key=lambda f: -f.get("n_callers", 0))
        for f in funcs_sorted:
            plate = short(f.get("plate"))
            lines.append(
                f"| `{f['name']}` | `{f['addr']}` | "
                f"{f['body_size']} | {f.get('n_callers', 0)} | "
                f"{f.get('n_callees', 0)} | {plate} |"
            )
        lines.append("")

    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_MD} ({len(lines)} lines, "
          f"{len(by_bucket)} buckets, "
          f"{sum(len(v) for v in by_bucket.values())} functions)")


if __name__ == "__main__":
    main()
