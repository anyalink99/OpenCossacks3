"""Version 2 (typed-constant-literal-tail-2-20261208): version 1's selection with the preceding / following kinds of
kinds.py version 2 (kinds.preceding_ok checks the native literal of each preceding kind; a `vmt` follower must start
at the gap end and pass kinds.vmt_start). Chunk prefix typed_constant_literal_tail_2_33/.

Version 1 text:
Select the zero-tail gaps after typed-constant literal blocks from a physical inventory of the installed tree.

Usage: python discover.py INVENTORY_DIR [--check]
A candidate is an unowned 1-3 byte CODE gap ending on a four-byte boundary, inside one opaque read of its chunk,
outside every active claim (excluded-reservations.json), whose preceding range is the terminator of a typed-constant
AnsiString literal (kinds.preceding) closing a native AnsiString object at the gap start (kinds.literal_end), and
whose following range is an installed Pascal procedure starting at the gap end (kinds.following). rule.py re-derives
each gap from the manifest. The native bytes are compared with zero only to report mismatches; mismatching gaps stay
out. Writes selection.json and recovery-targets.json (with --check: compares instead).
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
import kinds  # noqa: E402
import rule  # noqa: E402

OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', re.M)


def dump(value):
    return (json.dumps(value, indent=1) + '\n').encode()


def reads(chunk):
    text = (ROOT / 'decomp/recovered' / chunk['source']).read_bytes()
    return sorted((int(m.group(2), 16), int(m.group(2), 16) + int(m.group(3), 16)) for m in OPAQUE.finditer(text))


def main(directory, check):
    directory = Path(directory)
    with open(directory / 'physical-ranges.csv', encoding='utf-8-sig') as f:
        ranges = list(csv.DictReader(f))
    owners = json.loads((directory / 'owners.json').read_bytes())
    exe = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
    sections = kinds.sections(exe)
    code = [x for x in json.loads((ROOT / rule.MANIFEST).read_bytes())['sections'] if x['name'] == 'CODE'][0]
    va_of = lambda off: off + code['va'] - code['raw_offset']  # noqa: E731 (CODE offsets only)
    manifest = json.loads((ROOT / rule.MANIFEST).read_bytes())
    if any(c['source'].startswith('typed_constant_literal_tail_2_33/') for c in manifest['chunks']):
        import physical
        manifest = physical.prior_manifest(lambda p: (ROOT / p).read_bytes(), manifest)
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
        before, after = owners[int(p['owner_id'])], owners[int(n['owner_id'])]
        pkind, nkind = kinds.preceding(before), kinds.following(after)
        if p['source_availability'] != 'source_owned_data' or pkind is None or int(p['file_end'], 16) != a:
            continue
        if not kinds.preceding_ok(pkind, before, exe, int(p['file_start'], 16), a, sections, va_of):
            continue
        if nkind is None or int(n['file_start'], 16) != b:
            continue
        if nkind == 'procedure' and n['source_availability'] != 'installed_pascal':
            continue
        if nkind == 'vmt' and (n['source_availability'] != 'source_owned_data'
                               or not kinds.vmt_start(exe, b, va + b - a, after.get('symbol'))):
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
        selection.append(dict(file_offset=a, va=va, size=b - a, prev_kind=pkind, prev_symbol=before['symbol'],
                              next_kind=nkind, next_name=after.get('name') or after.get('symbol', ''), next=va + b - a))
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
    print(json.dumps(dict(gaps=len(selection), bytes=sum(s['size'] for s in selection), native_mismatch=mismatch)))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('inventory')
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    main(a.inventory, a.check)
