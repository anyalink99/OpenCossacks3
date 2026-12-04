"""Select literal-pool tail gaps from a physical inventory of the installed tree.

Usage: python discover.py INVENTORY_DIR [--check]
A candidate is an unowned 1-3 byte CODE gap ending on a four-byte boundary, inside one opaque read of its
chunk, outside every active claim (excluded-reservations.json), whose following range is an installed
Pascal routine starting at the gap end and whose preceding bytes form one Delphi AnsiString literal object
[prev, gap) (literal.py, rule v3: FF FF FF FF, length, payload, NUL in the native image) that is source-owned
by one or more contiguous items, the first starting at prev, and that the routine immediately before the gap
reads at its payload start prev + 8 (link-proof patch admitted by rule.py: round-DLL distance or pinned-symbol
binding). The native bytes are compared with the rule only to report mismatches; mismatching gaps stay out.
Writes selection.json and recovery-targets.json (with --check: compares instead).
"""
import argparse
from bisect import bisect_right
import csv
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
import rule  # noqa: E402
import literal  # noqa: E402

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def dump(value):
    return (json.dumps(value, indent=1) + '\n').encode()


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes()
    return sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))


def main(directory, check):
    directory = Path(directory)
    ranges = list(csv.DictReader(open(directory / 'physical-ranges.csv', encoding='utf-8-sig')))
    owners = json.loads((directory / 'owners.json').read_bytes())
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    manifest = json.loads((ROOT / rule.MANIFEST).read_bytes())
    if any(c['source'].startswith('literal_pool_fill_6_31/') for c in manifest['chunks']):
        import physical
        manifest = physical.prior_manifest(lambda p: (ROOT / p).read_bytes(), manifest)
    table = rule.functions(manifest)
    starts = sorted(table)
    chunks = sorted(manifest['chunks'], key=lambda c: c['file_offset'])
    cstarts = [c['file_offset'] for c in chunks]
    reserved = sorted(tuple(r) for r in json.loads((HERE / 'excluded-reservations.json').read_bytes()))
    rstarts = [r[0] for r in reserved]
    cache, selection, mismatch = {}, [], 0
    for i in range(1, len(ranges) - 1):
        r = ranges[i]
        if r['section'] != 'CODE' or r['source_availability'] != 'no_accepted_pascal':
            continue
        a, b = int(r['file_start'], 16), int(r['file_end'], 16)
        va = int(r['va_start'], 16)
        if not 1 <= b - a <= 3 or (va + b - a) % 4:
            continue
        p, n = ranges[i - 1], ranges[i + 1]
        if n['source_availability'] != 'installed_pascal' or va + b - a not in table:
            continue
        if p['source_availability'] in ('no_accepted_pascal', 'installed_pascal'):
            continue
        found = literal.ansi_literal(exe, a)
        if found is None:
            continue
        start = found[0]
        prev = va - (a - start)
        j = i - 1
        while (ranges[j]['source_availability'] == 'source_owned_data' and ranges[j]['section'] == 'CODE'
               and int(ranges[j]['file_start'], 16) > start):
            j -= 1
        if (int(ranges[j]['file_start'], 16) != start or ranges[j]['source_availability'] != 'source_owned_data'
                or ranges[j]['section'] != 'CODE'):
            continue
        owner = owners[int(ranges[j]['owner_id'])]
        k = bisect_right(starts, va - 1) - 1
        if k < 0:
            continue
        body = starts[k]
        hit = None
        for row in table[body]:
            proof = row.get('link_proof') or {}
            for patch in proof.get('patches', ()):
                if patch.get('native_target') == prev + 8 and rule.patch_evidence([row], patch['offset'], prev, va):
                    hit = patch['offset']
                    break
            if hit is not None:
                break
        if hit is None:
            continue
        j = bisect_right(rstarts, va + b - a) - 1
        if any(x < va + b - a and va < y for x, y in reserved[max(0, j - 2):j + 1]):
            continue
        c = bisect_right(cstarts, a) - 1
        chunk = chunks[c]
        if not chunk['file_offset'] <= a < b <= chunk['file_offset'] + chunk['size']:
            continue
        if c not in cache:
            cache[c] = reads(chunk)
        if not any(x <= a and b <= y for x, y in cache[c]):
            continue
        if exe[a:b] != bytes(b - a):
            mismatch += b - a
            continue
        selection.append(dict(file_offset=a, va=va, size=b - a, body=body, patch_offset=hit, prev=prev,
                              prev_symbol=owner.get('symbol', ''), next=va + b - a))
    rule.gaps(selection, manifest)
    spans = []
    for s in selection:
        if spans and spans[-1][1] == s['va']:
            spans[-1][1] = s['va'] + s['size']
        else:
            spans.append([s['va'], s['va'] + s['size']])
    targets = (json.dumps(dict(targets=[dict(va=spans[0][0], ranges=spans)]), separators=(',', ':')) + '\n').encode()
    outputs = {HERE / 'selection.json': dump(selection), HERE / 'recovery-targets.json': targets}
    if check:
        for path, data in outputs.items():
            if path.read_bytes() != data:
                raise SystemExit('Different ' + path.name)
    else:
        for path, data in outputs.items():
            path.write_bytes(data)
    print(json.dumps(dict(gaps=len(selection), bytes=sum(s['size'] for s in selection), native_mismatch=mismatch,
                          readers=len({s['body'] for s in selection}))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
