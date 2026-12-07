"""Names of version-1 resource descriptors by unit declaration order (linked-resource-descriptors-3-20261208).

Version 3 of the resource descriptor family (wave 14 POOL17, COORDINATOR 2026-12-08). It owns no byte and installs no
chunk: it publishes names. Version 1 (linked-resource-descriptors-20261128) owns the descriptors whose text is unique
as `Resource N module`, without the declaring unit and identifier. Version 2 (linked-resource-descriptors-2-20261204)
proves, for whole native descriptor blocks, the unit and declaration of every descriptor (unique alignment of the
block's texts with the unit's resourcestring declarations, plus a compiled-order witness), but selects only the
descriptors version 1 left unbound.

Version 3 runs version 2's pinned `bind` unchanged on the game image and keeps the rows whose descriptor version 1
owns; for every block holding such a row it runs version 2's pinned compiled-order probe (the pinned DCC32 compiles the
aligned names of the block; its descriptor texts must contain the native block in address order). When that probe
does not compile (the names are declared in the unit's implementation section, invisible to a program), version 3
compiles the unit probe instead: a program `uses <Unit>;` with the unit's pinned source and nothing else, whose
descriptor runs must contain the native block as one whole run (the same exact-run test; the unit's own code links
the descriptors). A block that passes neither probe is left out whole (reported). The result is names.json: site, identifier, text,
unit, name, source for each kept descriptor. compiled-pool-pointers-4-20261208 uses it to name repeated-text
descriptors that version 1 owns (Q-MAP-2 rank pairing); no owner symbol changes.

    python names.py            # write names.json
    python names.py --check    # re-derive (bindings and probes) and require names.json
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V2 = HERE.parent / 'linked-resource-descriptors-2-20261204'
CRLF = chr(13) + chr(10)
V1_SELECTION = 'decomp/experiments/linked-resource-descriptors-20261128/selection.json'
sys.path.insert(0, str(V2))
import physical as p  # noqa: E402  (version 2's, by its own directory)
import witness as w  # noqa: E402


def require(test, message):
    if not test:
        raise ValueError(message)


def pins():
    own = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    for path, digest in own.items():
        require(hashlib.sha256((ROOT / path).read_bytes()).hexdigest() == digest, 'Changed pinned input: ' + path)
    p.producer.pins(p.read)  # version 2's own pins (units.json files are re-hashed by w.candidates)


def probe_unit(unit, path):
    """Version 3: descriptor runs (texts, address order) of a program that only uses the unit (pinned DCC32)."""
    import subprocess
    import tempfile
    compiler = p.ROOT / 'decomp/recovered/tools/Delphi7'
    with tempfile.TemporaryDirectory(prefix='resrec33-') as temp:
        work = Path(temp)
        if not path.startswith('decomp/reference/'):
            (work / Path(path).name).write_bytes(p.read(path))
        lines = ['program ResourceOrder;', '{$APPTYPE CONSOLE}', 'uses ' + unit + ';', 'begin', 'end.']
        (work / 'ResourceOrder.dpr').write_bytes((CRLF.join(lines) + CRLF).encode('ascii'))
        run = subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-U' + str(compiler / 'lib'),
                              'ResourceOrder.dpr'], cwd=work, capture_output=True, creationflags=0x08000000)
        require(run.returncode == 0, run.stdout.decode('latin1')[-600:])
        image = w.delphi.DelphiImage((work / 'ResourceOrder.exe').read_bytes())
    index = w.load_indexed_pe(image.data)
    cache, cells = {}, []
    for site in image.reloc:
        if image.lo <= site <= image.hi - 8 and site % 4 == 0 and site + 4 not in image.reloc:
            ident = image.u32(site + 4)
            if 0 < ident <= 65535 and w.resource_text(index, ident, cache) is not None:
                cells.append(site)
    runs = []
    for site in sorted(cells):
        if runs and runs[-1][-1] + 8 == site and image.u32(site) == image.u32(runs[-1][-1]):
            runs[-1].append(site)
        else:
            runs.append([site])
    return [[w.resource_text(index, image.u32(x + 4), cache) for x in r] for r in runs]


def blocks_of(rows):
    out = []
    for row in rows:
        if out and out[-1][-1][0] + 8 == row[0] and out[-1][-1][3] == row[3]:
            out[-1].append(row)
        else:
            out.append([row])
    return out


def derive(probe=None, unit_probe=None):
    probe = probe or w.probe
    unit_probe = unit_probe or probe_unit
    game = w.delphi.DelphiImage(p.read('decomp/game/cossacks.exe'))
    rows, refused = w.bind(p.read, game)
    v1 = json.loads(p.read(V1_SELECTION))
    require(v1['module'] == w.GAME_MODULE, 'Changed module binding')
    bound_v1 = {r[1] for r in v1['records']}
    records, left = [], []
    for block in blocks_of(rows):
        mine = [b for b in block if b[0] in bound_v1]
        if not mine:
            continue
        texts, form = [b[2] for b in block], 'names'
        try:
            ok = texts in probe(block, {block[0][3]: block[0][5]})[block[0][3]]
        except ValueError:  # the names probe does not compile: the unit probe (version 3)
            form = 'unit'
            try:
                ok = texts in unit_probe(block[0][3], block[0][5])
            except ValueError:
                ok = False
        if not ok:
            left.append(['%08X' % block[0][0], block[0][3], len(mine)])
            continue
        records += [dict(site=s, identifier=i, text=t, unit=u, name=n, source=path, probe=form)
                    for s, i, t, u, n, path in mine]
    return dict(module=w.GAME_MODULE, records=records, left_out_blocks=left, refused_blocks=dict(refused))


def main(check):
    pins()
    data = derive()
    blob = (json.dumps(data, indent=1) + '\n').encode()
    if check:
        require((HERE / 'names.json').read_bytes() == blob, 'Different names.json')
    else:
        (HERE / 'names.json').write_bytes(blob)
    print(json.dumps(dict(names=len(data['records']), units=len({r['unit'] for r in data['records']}),
                          left_out_blocks=len(data['left_out_blocks']))))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--check', action='store_true')
    main(ap.parse_args().check)
