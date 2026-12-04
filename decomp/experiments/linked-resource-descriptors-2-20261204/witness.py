"""Bind Delphi resource descriptors with duplicate texts by the declaration order of their unit (version 2 of
linked-resource-descriptors-20261128, wave 13 TINFO).

Version 1 bound a descriptor (TResStringRec: module cell, identifier) only when its string-table text was unique in
the game and the editor. Descriptors whose text occurs more than once (`OK` is SOKButton and SMsgDlgOK, `May` is
SShortMonthNameMay and SLongMonthNameMay) stayed unbound. Version 2 binds them through the unit's descriptor block:

1. Native blocks: maximal runs of descriptors at consecutive 8-byte cells in CODE whose module cell is relocated and
   holds the accepted module binding (version 1: HInstance cell 0x8FD668) and whose identifier names a string of the
   installed resource tables (decomp/recovered/source-editor-resources).
2. Candidate units: every `resourcestring` section of the pinned official Delphi 7 / 7.1 reference units and of the
   accepted Pascal layers (units.json lists the files with their SHA-256). A block belongs to a unit when its texts
   form a subsequence of the unit's resourcestring declarations in order (DCC32 smart-links the referenced
   resourcestrings of a unit in declaration order); exactly one unit name may align the whole block, and every
   descriptor of the block must have exactly one aligned declaration (exact count of alignments).
3. Compiled witness: the pinned DCC32 compiles a probe that references exactly the aligned names of each selected
   block; its descriptors must form one run whose texts, in address order, equal the native block's texts.

Only descriptors that version 1 could not bind are selected (their text is not unique). Selected bytes: module cell
(4) and identifier (4); relocation words stay with their owners.

    python witness.py --discover INVENTORY_DIR   # write selection.json / recovery-targets.json
    python witness.py                             # re-derive and require the committed selection
"""
import argparse
from collections import Counter
import csv
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

import physical as p

sys.path[:0] = [str(p.ROOT / "tools"), str(p.ROOT / "decomp/toolchain/c3")]
from address_link import string_resources  # noqa: E402
from recovery_pe_index import load_indexed_pe  # noqa: E402

delphi = p.load(p.HERE.parent / "detached-class-property-schema-20261127/delphi.py")
GAME_MODULE = 0x8FD668
SECTION = re.compile(r"^\s*resourcestring\b(.*?)(?=^\s*(?:const|type|var|threadvar|implementation|procedure|function|"
                     r"resourcestring|uses|begin|initialization|end\.)\b)", re.I | re.M | re.S)
DECL = re.compile(r"^\s*(\w+)\s*=\s*((?:'(?:[^']|'')*'|#\$?[0-9A-Fa-f]+|sLineBreak|\s|\+)+?)(?:\s+(?:deprecated|platform))?\s*;",
                  re.M)


def literal(expr):
    """Value of a Delphi string constant expression (quoted strings, #n / #$n, sLineBreak, '+'); None otherwise."""
    out, i, n = [], 0, len(expr)
    while i < n:
        c = expr[i]
        if c == "'":
            i += 1
            while True:
                if expr[i] == "'":
                    if i + 1 < n and expr[i + 1] == "'":
                        out.append("'")
                        i += 2
                        continue
                    i += 1
                    break
                out.append(expr[i])
                i += 1
        elif c == "#":
            m = re.match(r"#(\$[0-9A-Fa-f]+|\d+)", expr[i:])
            v = m.group(1)
            out.append(chr(int(v[1:], 16) if v[0] == "$" else int(v)))
            i += len(m.group(0))
        elif expr.startswith("sLineBreak", i):
            out.append("\r\n")
            i += 10
        elif c in " +\t\r\n":
            i += 1
        else:
            return None
    return "".join(out)


def unit_declarations(text):
    """[(name, value)] of the resourcestring sections of a unit, in declaration order."""
    text = text.replace("\r\n", "\n")
    # SynEdit: `resourcestring {$ELSE} const {$ENDIF}` - the const header is the alternative for compilers without
    # resourcestring (not Delphi 7); it does not end the section
    text = re.sub(r"\{\$ELSE\}\s*const\s*\{\$ENDIF\}", "{$ENDIF}", text, flags=re.I)
    out = []
    for section in SECTION.finditer(text):
        for m in DECL.finditer(section.group(1)):
            value = literal(m.group(2))
            if value is not None:
                out.append((m.group(1), value))
    return out


def alignments(texts, decls):
    """For each position of `texts`, the declaration indices used by some complete in-order alignment, and the
    number of complete alignments (exact dynamic programming)."""
    n, m = len(texts), len(decls)
    fwd = [[0] * m for _ in range(n)]  # alignments of texts[:i+1] ending at j
    for i in range(n):
        acc = 1 if i == 0 else 0
        for j in range(m):
            if i > 0 and j > 0:
                acc += fwd[i - 1][j - 1]
            fwd[i][j] = acc if decls[j][1] == texts[i] and (i == 0 or j > 0) else 0
    bwd = [[0] * m for _ in range(n)]  # alignments of texts[i:] starting at j
    for i in range(n - 1, -1, -1):
        acc = 1 if i == n - 1 else 0
        for j in range(m - 1, -1, -1):
            if i < n - 1 and j < m - 1:
                acc += bwd[i + 1][j + 1]
            bwd[i][j] = acc if decls[j][1] == texts[i] else 0
    total = sum(fwd[n - 1])
    used = [{j for j in range(m) if fwd[i][j] and bwd[i][j]} for i in range(n)]
    return total, used


def resource_text(index, ident, cache):
    if ident not in cache:
        found = string_resources(index, ident) or {}
        cache[ident] = next(iter(found.values())) if len(set(found.values())) == 1 and found else None
    return cache[ident]


def blocks(image, index, texts):
    """Maximal runs of native descriptors (relocated module cell = GAME_MODULE, identifier with an installed text)."""
    cache, sites = {}, set()
    for site in image.reloc:
        if image.lo <= site <= image.hi - 8 and site % 4 == 0 and image.u32(site) == GAME_MODULE \
                and site + 4 not in image.reloc:
            ident = image.u32(site + 4)
            if 0 < ident <= 65535 and texts.get(ident) is not None \
                    and resource_text(index, ident, cache) == texts[ident]:
                sites.add(site)
    out = []
    for site in sorted(sites):
        if site - 8 in sites:
            continue
        run = [site]
        while run[-1] + 8 in sites:
            run.append(run[-1] + 8)
        out.append([(s, image.u32(s + 4), texts[image.u32(s + 4)]) for s in run])
    return out


def candidates(reader):
    units = json.loads(reader(p.EXP + "units.json"))
    out = []
    for path, digest in sorted(units.items()):
        data = reader(path)
        p.require(hashlib.sha256(data).hexdigest() == digest, "Changed resource unit: " + path)
        decls = unit_declarations(data.decode("latin1"))
        if decls:
            out.append((Path(path).stem, path, decls))
    return out


def bind(reader, image):
    """[(site, ident, text, unit, name, path)] for every descriptor of a uniquely aligned block."""
    texts = p.declarations(reader)
    index = load_indexed_pe(image.data)
    units = candidates(reader)
    out, refused = [], Counter()
    for block in blocks(image, index, texts):
        seq = [t for _, _, t in block]
        hits = []
        for unit, path, decls in units:
            total, used = alignments(seq, decls)
            if total:
                hits.append((unit, path, decls, total, used))
        names = {h[0].lower() for h in hits}
        if len(names) != 1:
            refused["no unit" if not names else "several units"] += 1
            continue
        resolved = {tuple(tuple(sorted(h[2][j][0] for j in u)) for u in h[4]) for h in hits}
        if len(resolved) != 1:
            refused["copies disagree"] += 1
            continue
        unit, path, decls, total, used = hits[0]
        for (site, ident, text), u in zip(block, used):
            if len(u) == 1:
                out.append((site, ident, text, unit, decls[next(iter(u))][0], path))
            else:
                refused["ambiguous position"] += 1
    return out, refused


def probe(rows, paths):
    """Compile the referenced names of each unit with the pinned DCC32; return per unit the text lists of the compiled
    descriptor runs (consecutive 8-byte descriptors with one module cell), in address order."""
    compiler = p.ROOT / "decomp/recovered/tools/Delphi7"
    result = {}
    for unit in sorted({r[3] for r in rows}):
        names = [r[4] for r in rows if r[3] == unit]
        with tempfile.TemporaryDirectory(prefix="resrec32-") as temp:
            work = Path(temp)
            src = paths[unit]
            if not src.startswith("decomp/reference/"):
                (work / Path(src).name).write_bytes(p.read(src))
            lines = ["program ResourceOrder;", "{$APPTYPE CONSOLE}", "uses " + unit + ";", "var Retained: Pointer;",
                     "procedure Keep(P: Pointer);", "begin Retained := P end;", "begin"]
            lines += ["  Keep(@%s.%s);" % (unit, n) for n in names]
            lines += ["end."]
            (work / "ResourceOrder.dpr").write_bytes(("\r\n".join(lines) + "\r\n").encode("ascii"))
            run = subprocess.run([str(compiler / "bin/DCC32.EXE"), "-B", "-Q", "-U" + str(compiler / "lib"),
                                  "ResourceOrder.dpr"], cwd=work, capture_output=True, creationflags=0x08000000)
            p.require(run.returncode == 0, run.stdout.decode("latin1")[-600:])
            image = delphi.DelphiImage((work / "ResourceOrder.exe").read_bytes())
        index = load_indexed_pe(image.data)
        cache = {}
        cells = []
        for site in image.reloc:
            if image.lo <= site <= image.hi - 8 and site % 4 == 0 and site + 4 not in image.reloc:
                ident = image.u32(site + 4)
                if 0 < ident <= 65535 and resource_text(index, ident, cache) is not None:
                    cells.append(site)
        runs = []
        for s in sorted(cells):
            if runs and runs[-1][-1] + 8 == s and image.u32(s) == image.u32(runs[-1][-1]):
                runs[-1].append(s)
            else:
                runs.append([s])
        result[unit] = [[resource_text(index, image.u32(s + 4), cache) for s in r] for r in runs]
    return result


def main(directory):
    game = delphi.DelphiImage(p.read("decomp/game/cossacks.exe"))
    rows, refused = bind(p.read, game)
    v1 = json.loads(p.read("decomp/experiments/linked-resource-descriptors-20261128/selection.json"))
    p.require(v1["module"] == GAME_MODULE, "Changed module binding")
    bound_v1 = {r[1] for r in v1["records"]}
    texts = Counter(t for _, _, t, *_ in rows)
    selected = [r for r in rows if r[0] not in bound_v1]
    if directory:
        free = bytearray(len(game.data))
        for row in csv.DictReader((directory / "physical-ranges.csv").open(encoding="utf8")):
            if row["source_availability"] == "no_accepted_pascal":
                a, b = (int(row[k], 16) for k in ("file_start", "file_end"))
                free[a:b] = b"\1" * (b - a)
        selected = [r for r in selected if all(free[r[0] - game.delta:r[0] - game.delta + 8])]
        records = [dict(site=s, identifier=i, text=t, unit=u, name=n, source=path) for s, i, t, u, n, path in selected]
        (p.HERE / "selection.json").write_bytes((json.dumps(dict(module=GAME_MODULE, records=records), indent=1) + "\n").encode())
        ranges = []
        for r in records:
            if ranges and ranges[-1][1] == r["site"]:
                ranges[-1][1] = r["site"] + 8
            else:
                ranges.append([r["site"], r["site"] + 8])
        (p.HERE / "recovery-targets.json").write_bytes((json.dumps(dict(targets=[dict(va=ranges[0][0], ranges=ranges)]))
                                                         + "\n").encode())
    data = json.loads(p.read(p.EXP + "selection.json"))
    p.require(data["module"] == GAME_MODULE, "Changed module")
    current = {s: (s, i, t, u, n, path) for s, i, t, u, n, path in rows}
    for r in data["records"]:
        p.require(current.get(r["site"]) == (r["site"], r["identifier"], r["text"], r["unit"], r["name"], r["source"])
                  and r["site"] not in bound_v1, "Resource binding changed: %#x" % r["site"])
    # compiled witness: the whole native block of every selected descriptor, as aligned names
    chosen = {r["site"] for r in data["records"]}
    blocks_ = []
    for s, i, t, u, n, path in rows:
        if blocks_ and blocks_[-1][-1][0] + 8 == s and blocks_[-1][-1][3] == u:
            blocks_[-1].append((s, i, t, u, n, path))
        else:
            blocks_.append([(s, i, t, u, n, path)])
    checked = 0
    for block in blocks_:
        if not chosen & {b[0] for b in block}:
            continue
        compiled = probe(block, {block[0][3]: block[0][5]})
        p.require([b[2] for b in block] in compiled[block[0][3]], "Compiled descriptor order differs: %#x" % block[0][0])
        checked += 1
    print(json.dumps(dict(records=len(data["records"]), bytes=8 * len(data["records"]), blocks_compiled=checked,
                          refused=dict(refused), duplicate_texts=sum(1 for t, c in texts.items() if c > 1))), flush=True)


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("--discover", type=Path)
    main(cli.parse_args().discover)
