# -*- coding: utf-8 -*-
"""Scan decompiled/*.c for vtable-call patterns and rank by frequency.

Output: derived/vtable_calls.md — table of offsets ranked by occurrence
count, with sample call sites. Helps spot virtual methods we haven't
documented yet in findings/vtables.md.

Runs as plain CPython — no Ghidra needed. Re-run after DecompileAll.
"""
from __future__ import annotations

import re
from collections import Counter, defaultdict
from pathlib import Path

REPO = Path(r"C:\projects\other\cossacks-deep")
DECOMPILED = REPO / "decompiled"
OUT_MD = REPO / "derived" / "vtable_calls.md"

# Match Ghidra's typical indirect-call rendering for a vtable slot:
#   (**(code **)(*<var> + 0x30))(...)
#   (**(code **)(*<expr> + 0xa4))(...)
# The capture groups give us the offset hex.
VTBL_RE = re.compile(
    r"\(\*\*\(code \*\*\)\(\*[A-Za-z_][\w.\->\[\] ]*?\s*\+\s*(0x[0-9a-fA-F]+)\)\)\("
)
# Also catch the negative-offset form for standard Delphi VMT methods
# like Destroy at vmt[-0xc]: `(**(code **)(*X + -0xc))(`
VTBL_NEG_RE = re.compile(
    r"\(\*\*\(code \*\*\)\(\*[A-Za-z_][\w.\->\[\] ]*?\s*\+\s*-(0x[0-9a-fA-F]+)\)\)\("
)


def main() -> None:
    counts: Counter[str] = Counter()
    samples: dict[str, list[tuple[Path, int, str]]] = defaultdict(list)
    files_scanned = 0
    for c_file in DECOMPILED.rglob("*.c"):
        files_scanned += 1
        try:
            text = c_file.read_text(encoding="utf-8", errors="replace")
        except Exception:
            continue
        for lineno, line in enumerate(text.splitlines(), 1):
            for m in VTBL_RE.finditer(line):
                offset_hex = m.group(1).lower()
                key = f"+{offset_hex}"
                counts[key] += 1
                if len(samples[key]) < 5:
                    samples[key].append((c_file, lineno, line.strip()))
            for m in VTBL_NEG_RE.finditer(line):
                offset_hex = m.group(1).lower()
                key = f"-{offset_hex}"
                counts[key] += 1
                if len(samples[key]) < 5:
                    samples[key].append((c_file, lineno, line.strip()))

    # Output
    lines: list[str] = []
    lines.append("# Vtable-call frequency map")
    lines.append("")
    lines.append(
        "Сгенерировано `tooling/DetectVtableCalls.py`. **Не редактировать**. "
        "Для каждого offset'а из паттерна "
        "`(**(code **)(*X + 0xNN))(...)` показано сколько раз он встречается "
        "в `decompiled/*.c` (включая анонимные). Высокочастотные слоты, "
        "которых ещё нет в `findings/vtables.md` — кандидаты на следующую "
        "именование (по сути это виртуальные методы базовых классов, и мы "
        "не можем понять что они значат пока не назовём их per-class)."
    )
    lines.append("")
    lines.append(f"- **Files scanned:** {files_scanned}")
    lines.append(f"- **Distinct offsets:** {len(counts)}")
    lines.append(f"- **Total vtable calls:** {sum(counts.values())}")
    lines.append("")
    lines.append("## Top offsets")
    lines.append("")
    lines.append("| Offset | Occurrences | Sample call |")
    lines.append("|---|---:|---|")
    for key, n in counts.most_common(40):
        sample_text = ""
        if samples[key]:
            f, lineno, snippet = samples[key][0]
            rel = f.relative_to(REPO).as_posix()
            snippet_short = snippet if len(snippet) <= 100 else snippet[:97] + "..."
            sample_text = f"`{rel}:{lineno}` — `{snippet_short.replace('|', r'\|')}`"
        lines.append(f"| `vmt[{key}]` | {n} | {sample_text} |")
    lines.append("")
    lines.append("## Full distribution")
    lines.append("")
    lines.append("| Offset | Occurrences |")
    lines.append("|---|---:|")
    for key, n in sorted(counts.items(), key=lambda kv: -kv[1]):
        lines.append(f"| `vmt[{key}]` | {n} |")

    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_MD}")
    print(f"  files scanned: {files_scanned}")
    print(f"  distinct offsets: {len(counts)}")
    print(f"  total vtable calls: {sum(counts.values())}")


if __name__ == "__main__":
    main()
