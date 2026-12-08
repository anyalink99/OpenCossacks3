"""Initialized DATA globals from Pascal declarations, batch 2: re-derive, compile, compare, challenge, install.

python verify.py                 check the installed batch (default) or, before installation, --prove-only
python verify.py --install       first installation: asm chunks, manifest rows, proof.json
python verify.py --prove-only    all checks and the mixed-build challenge, nothing written
python verify.py --allow-changes --emit-asm DIR   edited unit -> fixed-layout chunks in DIR (no proof)

Checks: (1) ownership: every object is file-backed DATA, outside every installed chunk, Pascal body,
ledger range, source-data route and active reservation, and no referenced address lies inside it;
(2) evidence: the accepted readers / companion declaration / relocated cells of each object reproduce
the recorded type, extent and pointer targets (discover.decide, independent of any inventory);
(3) source: the unit declares exactly the selected objects with exactly those types; (4) fresh dcc32
compile of the unit: SizeOf, alignment fill, relocations, pointer cells = @symbol, and every object
equals the native bytes; (5) mixed build in a private project: all selected bytes inverted in the
template come back exactly, then one Pascal constant edit changes exactly its own bytes.
"""
import argparse
import collections
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import census  # noqa: E402
import compile as compiler  # noqa: E402
import discover  # noqa: E402
import emit  # noqa: E402
import generate  # noqa: E402

ROOT = census.ROOT
REC = ROOT / 'decomp/recovered'
MODULE = HERE.name
UNIT = 'decomp/recovered/source-initialized-data/InitializedGlobals34.pas'
EXP = f'decomp/experiments/{MODULE}/'
PREFIX = emit.PREFIX
EDIT_NAME = None  # chosen deterministically: the first Integer scalar with a nonzero value


def sha(data):
    return hashlib.sha256(data).hexdigest()


def src(path):
    """Repository file; C3_OVERLAY (scratch verification of a proposal tree) supplies files it contains."""
    overlay = os.environ.get('C3_OVERLAY')
    if overlay and (Path(overlay) / path).exists():
        return Path(overlay) / path
    return ROOT / path


def require(test, reason):
    if not test:
        raise ValueError(reason)


def jbytes(obj):
    return (json.dumps(obj, indent=1, sort_keys=True) + '\n').encode('ascii')


# ------------------------------------------------------------------ (1) ownership
def ownership(manifest, ledger, img, rows, reservations, own_installed):
    data = img.section('DATA')
    dlo, dhi = data['va'], data['va'] + data['rsize']
    fo0 = data['raw']
    taken = [None] * data['rsize']  # who already produces each DATA byte

    def mark(a, b, what):
        for i in range(max(a, fo0), min(b, fo0 + data['rsize'])):
            taken[i - fo0] = taken[i - fo0] or what
    for r in manifest['chunks']:
        if r not in own_installed:
            mark(r['file_offset'], r['file_offset'] + r['size'], r['source'])
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        for f in layer['functions']:
            mark(f['file_offset'], f['file_offset'] + f['size'], 'pascal ' + f['name'])
    for f in ledger['functions']:
        for a, b in f['ranges']:
            if img.foff(a) is not None:
                mark(img.foff(a), img.foff(a) + b - a, 'ledger %08X' % f['va'])
    for va, size, route in census.route_producers(manifest):
        mark(img.foff(va), img.foff(va) + size, route)
    refs, readers = census.references(img, manifest, ledger, dlo, dhi)
    cuts = set(refs) | set(readers)
    for r in rows:
        va, n = r['va'], r['size']
        require(dlo <= va and va + n <= dhi, r['name'] + ': outside file-backed DATA')
        who = {taken[va - dlo + k] for k in range(n)} - {None}
        require(not who, f'{r["name"]}: already produced by {sorted(who)[:3]}')
        require(not any(a < va + n and va < b for a, b in reservations), r['name'] + ': inside an active reservation')
        require(not any(c in cuts for c in range(va + 1, va + n)), f'{r["name"]}: a referenced address lies inside')
    return refs, readers


# ------------------------------------------------------------------ (2) evidence
def evidence(manifest, ledger, img, rows, refs, readers, uses, b1, code, bound):
    comp = discover.companions(manifest, ledger)
    sin = discover.slot_inputs(manifest, ledger, img)
    acc = {f['va'] for f in ledger['functions']}
    names = {r['va']: r['name'] for r in rows}
    counts = collections.Counter()
    for r in rows:
        va, n = r['va'], r['size']
        raw = img.read(va, n)
        cells = [dict(at=c, target=img.u32(c)) for c in range(va, va + n - 3) if c in img.relocs]
        rd = readers.get(va, [])
        o = dict(va=va, end=va + n, size=n, raw=raw, cells=cells, readers=rd,
                 owner='accepted_reader' if rd else ('native_reader_only' if refs.get(va) else 'unreferenced'))
        ty, tsrc, evid, decl, reason = discover.decide(o, comp, discover.slot_of(o, img, sin),
                                                       discover.pointee_of(o, img, sin[0], comp))
        require(ty is not None, f'{r["name"]}: no type evidence ({reason})')
        require((ty.text, tsrc, ty.size, ty.scalars()) == (r['type'], r['type_source'], r['type_size'], r['layout']),
                f'{r["name"]}: evidence gives {tsrc} {ty.text}, recorded {r["type_source"]} {r["type"]}')
        require(discover.fits(ty, o) == r['fill'], r['name'] + ': extent/fill differs')
        require(decl is None and r['companion'] is None or decl is not None and r['companion'] is not None
                and (decl[0], decl[1], decl[2]) == (r['companion']['unit'], r['companion']['identifier'],
                                                    r['companion']['source']), r['name'] + ': companion differs')
        require([(c['at'], c['target']) for c in cells] == [(c['at'], c['target']) for c in r['cells']],
                r['name'] + ': relocated cells differ')
        for c in r['cells']:
            t = c['target']
            if re.fullmatch(r'G[0-9A-F]{8}', c['symbol']):
                require(names.get(t) == c['symbol'] and c['ref'] == '@' + c['symbol'], 'In-unit pointer target')
                counts['in_unit'] += 4
            elif c['symbol'].startswith(discover.BATCH1_UNIT + '.'):
                ident = c['symbol'].split('.')[1]
                require(b1.get(t) == ident and uses.get(discover.BATCH1_UNIT) == discover.BATCH1_SOURCE
                        and c['ref'] == '@' + c['symbol'], 'Batch-1 pointer target not bound: ' + c['symbol'])
                counts['batch1_DATA'] += 4
            elif t in code and c['symbol'] == '%s.%s' % code[t][:2] and uses.get(code[t][0]) == code[t][2]                     and not any(e[0] == code[t][0] for e in comp.get(t, ())):
                # the entry of an accepted installed routine, bound by its layer's function row
                require(c['ref'] == '@' + c['symbol'], 'Pointer operator differs for ' + c['symbol'])
                counts['code_entry'] += 4
            elif t in bound and c['symbol'] == '%s.%s' % bound[t][:2] and uses.get(bound[t][0]) == bound[t][2] \
                    and not any(e[0] == bound[t][0] for e in comp.get(t, ())):
                # a variable bound by name in an accepted installed layer's bindings.json
                op = '@@' if discover.procedural(bound[t]) else '@'
                require(c['ref'] == op + c['symbol'], 'Pointer operator differs for ' + c['symbol'])
                counts['bound_' + (img.secname(t) or '?')] += 4
            else:
                unit, ident = c['symbol'].split('.')
                # the same unit name may be bound by several accepted layers: the pinned file decides
                entry = [e for e in comp.get(t, ()) if (e[0], e[1], e[2]) == (unit, ident, uses.get(unit))]
                require(len(entry) >= 1, 'Companion pointer target not bound by an accepted layer: ' + c['symbol'])
                op = '@@' if discover.procedural(entry[0]) else '@'
                require(c['ref'] == op + c['symbol'], 'Pointer operator differs for ' + c['symbol'])
                counts['companion_' + (img.secname(t) or '?')] += 4
        counts['readers_in_ledger'] += sum(1 for x in rd if x['body'] in acc)
    return comp, counts


# ------------------------------------------------------------------ (3) source declarations
def declarations(unit_text, selection):
    text = unit_text.decode('latin1')
    body = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', '', text, flags=re.S)
    found = re.findall(r'(?m)^\s*(G[0-9A-F]{8})\s*:\s*(.+?)\s*=', body)
    want = [(r['name'], generate.type_text(r)) for r in selection['rows']]
    require([(n, t.strip()) for n, t in found] == want, 'Unit declarations differ from the selection (names/types)')
    m = re.search(r'(?is)\binterface\b\s*uses\s+([^;]*);', body)
    used = sorted(u.strip() for u in m[1].split(',')) if m else []
    require(used == sorted(selection['uses']), 'Unit uses clause differs from the pinned companion units')


# ------------------------------------------------------------------ (5) mixed build challenge
def mixed(manifest, template, chunks, native_sha, workdir, allow):
    work = Path(workdir)
    if work.exists():
        shutil.rmtree(work)
    work.mkdir(parents=True)
    (work / 'opaque.bin').write_bytes(template)
    for row, asm, _ in chunks:
        (work / row['source']).parent.mkdir(parents=True, exist_ok=True)
        (work / row['source']).write_bytes(asm)
    cfg = dict(manifest, chunks=[r for r, _, _ in chunks], pascal=None, pascal_layers=[],
               opaque_sha256=sha(template), original_sha256=native_sha)
    (work / 'project.json').write_bytes(json.dumps(cfg).encode())
    cmd = [sys.executable, '-B', str(ROOT / 'decomp/decomp.py'), 'mixed', 'build', '--project', str(work),
           '--nasm', str(REC / 'tools/nasm.exe'), '--workers', '2']
    if os.environ.get('C3_MIXED_RUNNER'):  # scratch runs only: a wrapper that does not refresh the shared checkout
        cmd[2] = os.environ['C3_MIXED_RUNNER']
    if allow:
        cmd.append('--allow-changes')
    proc = subprocess.run(cmd, capture_output=True)
    require(proc.returncode == 0, (proc.stdout + proc.stderr)[-2000:].decode(errors='replace'))
    return (work / 'build/cossacks.exe').read_bytes()


def challenge(manifest, opaque, chunks, edited, edit_row, native_sha):
    mask = bytearray(len(opaque))
    for row, _, _ in chunks:
        mask[row['file_offset']:row['file_offset'] + row['size']] = b'\1' * row['size']
    template = bytearray(opaque)
    for i, f in enumerate(mask):
        if f:
            template[i] ^= 0xFF
    with tempfile.TemporaryDirectory(dir=os.environ.get('C3_TMP') or ROOT / '.local', prefix='initglob2-mixed-') as tmp:
        restored = mixed(manifest, bytes(template), chunks, native_sha, Path(tmp) / 'p', True)
        require(restored == opaque, 'Inverted selected bytes were not all restored exactly')
        changed = mixed(manifest, bytes(template), edited, native_sha, Path(tmp) / 'e', True)
    delta = [i for i in range(len(opaque)) if changed[i] != opaque[i]]
    lo = edit_row['va'] - manifest_section_va(manifest) + manifest_section_raw(manifest)
    require(delta and all(lo <= i < lo + edit_row['size'] for i in delta), 'Pascal edit changed other bytes')
    return dict(inverted_bytes=sum(mask), restored_whole_file_sha256=sha(restored), template_sha256=sha(opaque),
                edit=dict(object=edit_row['name'], changed_file_offsets=delta,
                          before=opaque[delta[0]:delta[-1] + 1].hex(), after=changed[delta[0]:delta[-1] + 1].hex()))


def manifest_section_va(manifest):
    return [s for s in manifest['sections'] if s['name'] == 'DATA'][0]['va']


def manifest_section_raw(manifest):
    return [s for s in manifest['sections'] if s['name'] == 'DATA'][0]['raw_offset']


def edit_unit(unit_text, rows):
    """Demonstration edit: the first Integer scalar with a nonzero value gets value + 1; without one (batch 29: every
    object is a pointer), the first Pointer scalar whose single cell names another object of this unit is redirected
    to the next object of this unit with a different address (challenge: exactly that cell's bytes change); batch 31:
    before that, the first Single/Double scalar with a decimal literal gets value + 1; batch 32: before the pointer
    scalar, the first pointer array whose first two cells differ swaps them; batch 33: after the Integer variant, the
    first Cardinal scalar gets value + 1; batch 34: then the first Byte/Word scalar gets value + 1."""
    row = next((r for r in rows if r['type'] == 'Integer' and r['kind'] == 'scalar' and r['value'] not in ('0',)
                and not r['cells'] and re.fullmatch(r'-?\d+', r['value']) and int(r['value']) < 2 ** 31 - 1), None)
    if row is None:  # batch 33: the first Cardinal scalar with a decimal literal below High(Cardinal) gets value + 1
        row = next((r for r in rows if r['type'] == 'Cardinal' and r['kind'] == 'scalar' and not r['cells']
                    and re.fullmatch(r'\d+', r['value']) and int(r['value']) < 2 ** 32 - 1), None)
        if row is not None:
            text = unit_text.decode('latin1')
            old = f'  {row["name"]}: Cardinal = {row["value"]};'
            require(text.count(old) == 1, 'Edit target not unique')
            return text.replace(old, f'  {row["name"]}: Cardinal = {int(row["value"]) + 1};').encode('latin1'), row, None
    if row is None:  # batch 34: the first Byte/Word scalar with a decimal literal below its maximum gets value + 1
        top = {'Byte': 255, 'Word': 65535}
        row = next((r for r in rows if r['type'] in top and r['kind'] == 'scalar' and not r['cells']
                    and re.fullmatch(r'\d+', r['value']) and int(r['value']) < top[r['type']]), None)
        if row is not None:
            text = unit_text.decode('latin1')
            old = f'  {row["name"]}: {row["type"]} = {row["value"]};'
            require(text.count(old) == 1, 'Edit target not unique')
            new = f'  {row["name"]}: {row["type"]} = {int(row["value"]) + 1};'
            return text.replace(old, new).encode('latin1'), row, None
    if row is None:  # batch 31: the first Single/Double scalar with a decimal literal gets value + 1
        row = next((r for r in rows if r['type'] in ('Single', 'Double') and r['kind'] == 'scalar' and not r['cells']
                    and re.fullmatch(r'-?\d+\.\d+', r['value'])), None)
        if row is not None:
            text = unit_text.decode('latin1')
            old = f'  {row["name"]}: {row["type"]} = {row["value"]};'
            require(text.count(old) == 1, 'Edit target not unique')
            new = f'  {row["name"]}: {row["type"]} = {float(row["value"]) + 1!r};'
            return text.replace(old, new).encode('latin1'), row, None
    if row is None:  # batch 32: the first pointer array with two different first cells swaps them
        row = next((r for r in rows if r['kind'] == 'array' and len(r['cells']) >= 2 and r['cells'][0]['at'] == r['va']
                    and r['cells'][1]['at'] == r['va'] + 4 and r['cells'][0]['target'] != r['cells'][1]['target']), None)
        if row is not None:
            a, b = row['cells'][0], row['cells'][1]
            text = unit_text.decode('latin1')
            flat = re.sub(r'\s+', ' ', text)
            require(flat.count(row['name'] + ':') == 1 and row['value'].startswith('(%s, %s' % (a['ref'], b['ref'])),
                    'Edit target not unique')
            start = text.index(row['name'] + ':')
            at = text.index('(' + a['ref'], start)
            m = re.match(r'\(' + re.escape(a['ref']) + r'(\s*,\s*)' + re.escape(b['ref']), text[at:])
            require(m is not None, 'Unexpected pointer array text')
            new = '(' + b['ref'] + m[1] + a['ref']
            text = text[:at] + new + text[at + m.end():]
            swap = {a['at']: {k: b[k] for k in ('symbol', 'ref', 'target')},
                    b['at']: {k: a[k] for k in ('symbol', 'ref', 'target')}}
            return text.encode('latin1'), row, swap
    if row is None:
        names = {r['name']: r['va'] for r in rows}
        row = next(r for r in rows if r['type'] == 'Pointer' and r['kind'] == 'scalar' and len(r['cells']) == 1
                   and r['cells'][0].get('symbol') in names and r['value'] == '@' + r['cells'][0]['symbol'])
        old_ref = row['cells'][0]['symbol']
        target = next(n for n, va in sorted(names.items(), key=lambda x: x[1])
                      if va > names[old_ref] and n != row['name'])
        text = unit_text.decode('latin1')
        old = f'  {row["name"]}: Pointer = @{old_ref};'
        require(text.count(old) == 1, 'Edit target not unique')
        cell = row['cells'][0]
        return text.replace(old, f'  {row["name"]}: Pointer = @{target};').encode('latin1'), row,             {cell['at']: dict(symbol=target, ref='@' + target, target=names[target])}
    text = unit_text.decode('latin1')
    old = f'  {row["name"]}: Integer = {row["value"]};'
    require(text.count(old) == 1, 'Edit target not unique')
    new = f'  {row["name"]}: Integer = {int(row["value"]) + 1};'
    return text.replace(old, new).encode('latin1'), row, None


# ------------------------------------------------------------------ main
def verify(install=False, prove_only=False, allow=False, emit_dir=None, proof_out=None):
    manifest, ledger = census.load_inputs()
    img = census.Image(ROOT / 'decomp/game/cossacks.exe')
    native = img.blob
    opaque = (REC / 'opaque.bin').read_bytes()
    require(sha(native) == manifest['original_sha256'] and sha(opaque) == manifest['opaque_sha256'],
            'Wrong executable or opaque.bin')
    selection = json.loads((HERE / 'selection.json').read_bytes())
    rows = selection['rows']
    reservations = [tuple(x) for x in json.loads((HERE / 'excluded-reservations.json').read_bytes())]
    installed = [r for r in manifest['chunks'] if r['source'].startswith(PREFIX)]
    refs, readers = ownership(manifest, ledger, img, rows, reservations, installed)
    b1, b1_support = discover.batch1(manifest, ledger)
    code = discover.code_entries(manifest, ledger)
    bound = discover.bound_symbols(manifest, ledger)
    comp, counts = evidence(manifest, ledger, img, rows, refs, readers, selection['uses'], b1, code, bound)
    unit_text = src(UNIT).read_bytes()
    declarations(unit_text, selection)
    out, record = compiler.compile_unit(ROOT, unit_text, selection)
    compiler.check_bindings(ROOT, rows, comp, selection['uses'], b1, code, bound)
    compiled = {o['name']: o['bytes'] for o in out}
    differ = [r['name'] for r in rows if compiled[r['name']] != img.read(r['va'], r['size'])]
    data = img.section('DATA')
    chunks = emit.chunks(rows, compiled, data)
    if allow:
        print(json.dumps(dict(changed_objects=differ), indent=1))
        if emit_dir:
            emit_dir.mkdir(parents=True, exist_ok=False)
            for row, asm, _ in chunks:
                (emit_dir / Path(row['source']).name).write_bytes(asm)
            (emit_dir / 'chunks.json').write_bytes(jbytes([r for r, _, _ in chunks]))
        return
    require(not differ, 'Compiled objects differ from the native image: ' + ', '.join(differ[:10]))
    edited_text, edit_row, retarget = edit_unit(unit_text, rows)
    eselection = selection
    if retarget:  # batches 29/32: the edited compile is checked against the changed cells (new symbol, native VA)
        eselection = json.loads(json.dumps(selection))
        for cell in next(r for r in eselection['rows'] if r['name'] == edit_row['name'])['cells']:
            cell.update(retarget.get(cell['at'], {}))
    eout, _ = compiler.compile_unit(ROOT, edited_text, eselection)
    ecompiled = {o['name']: o['bytes'] for o in eout}
    require([n for n in compiled if compiled[n] != ecompiled[n]] == [edit_row['name']], 'Edit changed other objects')
    edited = emit.chunks(eselection['rows'], ecompiled, data)
    test = challenge(manifest, opaque, chunks, edited, edit_row, manifest['original_sha256'])
    by_type = collections.Counter()
    for r in rows:
        by_type[r['type_source'] + ':' + (r['type'] if r['kind'] == 'scalar' else r['kind'])] += r['size']
    inputs = {UNIT, *(f'decomp/recovered/{s}' for s in selection.get('support', selection['uses']).values())}
    inputs |= {EXP + p.name for p in HERE.glob('*.py')}
    inputs |= {EXP + n for n in ('selection.json', 'remaining.json', 'excluded-reservations.json', 'recovery-targets.json')}
    inputs |= {'decomp/recovered/source-data.json', 'decomp/experiments/fixed-map-bindings-127/setdown_data.py',
               'decomp/recovered/tools/Delphi7/bin/DCC32.EXE', 'decomp/recovered/tools/nasm.exe',
               'decomp/recovered/tools/Delphi7/lib/SYSTEM.DCU', 'decomp/recovered/tools/Delphi7/lib/SYSINIT.DCU'}
    for r in rows:
        if r['type_source'] == 'pointee':  # batch 34: the declarations of the pointer cells are evidence
            for e in r['readers']:
                entry = tuple(e['companion'].split('.')) + (e['source'], e['experiment'])
                name = discover.companion_file(entry)
                inputs.add(f"decomp/experiments/{e['experiment']}/{name}")
                inputs.add(f"decomp/recovered/{e['source']}")
                if name == 'native-bindings.json':
                    inputs.add(f"decomp/experiments/{e['experiment']}/proof.json")
        if r['companion']:
            c0 = r['companion']
            name = discover.companion_file((c0['unit'], c0['identifier'], c0['source'], c0['experiment']))
            inputs.add(f"decomp/experiments/{c0['experiment']}/{name}")
            if name == 'native-bindings.json':  # batch 33: the accepted proof records the binding
                inputs.add(f"decomp/experiments/{c0['experiment']}/proof.json")
        for c in r['cells']:
            if c['symbol'].startswith(discover.BATCH1_UNIT + '.'):
                inputs.add(f'decomp/experiments/{discover.BATCH1}/proof.json')
            elif c['target'] in bound and c['symbol'] == '%s.%s' % bound[c['target']][:2]:
                inputs.add(f"decomp/experiments/{bound[c['target']][3]}/bindings.json")
                inputs.add(f"decomp/experiments/{bound[c['target']][3]}/proof.json")
            elif c['target'] in code and c['symbol'] == '%s.%s' % code[c['target']][:2]:
                # the layer manifest that places the routine at its VA
                layer = [p for p in (REC / 'project-manifest/layers').glob('*-' + code[c['target']][3] + '.json')]
                require(len(layer) == 1, 'Layer manifest of ' + c['symbol'])
                inputs.add('decomp/recovered/project-manifest/layers/' + layer[0].name)
            elif '.' in c['symbol']:
                e = [x for x in comp[c['target']] if (x[0], x[1]) == tuple(c['symbol'].split('.'))
                     and x[2] == selection['uses'][x[0]]][0]
                inputs.add(f'decomp/experiments/{e[3]}/{discover.companion_file(e)}')
    proof = dict(module=MODULE, image_sha256=sha(native), opaque_sha256=sha(opaque), unit=UNIT,
                 physical_bytes=sum(r['size'] for r in rows), objects=len(rows),
                 bytes_by_type=dict(sorted(by_type.items())), pointer_cells=dict(counts),
                 compiler=record, objects_list=[dict(va=r['va'], size=r['size'], name=r['name'], type=r['type'],
                                                    type_source=r['type_source']) for r in rows],
                 intervals=[r for r, _, _ in chunks], mixed_test=test,
                 inputs={p: sha(src(p).read_bytes()) for p in sorted(inputs)})
    report = HERE / 'proof.json'
    if install:
        require(not installed and not report.exists(), 'Initialized globals batch 2 already installed')
        sys.path.insert(0, str(ROOT / 'tools'))
        from project_manifest import canonical, pack
        for row, asm, _ in chunks:
            require(not (REC / row['source']).exists(), 'Existing assembly file ' + row['source'])
            (REC / row['source']).parent.mkdir(parents=True, exist_ok=True)
            (REC / row['source']).write_bytes(asm)
        manifest['chunks'].extend(r for r, _, _ in chunks)
        (REC / 'project.json').write_bytes(canonical(manifest))
        pack(REC)
        report.write_bytes(jbytes(proof))
    elif not prove_only:
        require(installed == proof['intervals'], 'Installed chunk rows differ')
        for row, asm, _ in chunks:
            require((REC / row['source']).read_bytes() == asm, 'Installed assembly differs ' + row['source'])
        frozen = json.loads(report.read_bytes())
        require(frozen == json.loads(jbytes(proof)), 'Frozen proof differs')
    if prove_only and proof_out:
        proof_out.write_bytes(jbytes(proof))  # preview of the proof --install would freeze (scratch use)
    summary = {k: v for k, v in proof.items() if k not in ('inputs', 'objects_list', 'intervals')}
    summary['mixed_test'] = dict(test, edit=dict(test['edit'], changed_file_offsets=len(test['edit']['changed_file_offsets'])))
    print(json.dumps(summary, indent=1))
    return proof, chunks


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    g = ap.add_mutually_exclusive_group()
    g.add_argument('--install', action='store_true')
    g.add_argument('--prove-only', action='store_true')
    g.add_argument('--allow-changes', action='store_true')
    ap.add_argument('--emit-asm', type=Path)
    ap.add_argument('--proof-out', type=Path, help='with --prove-only: write the proof preview here')
    a = ap.parse_args()
    require(not a.emit_asm or a.allow_changes, '--emit-asm needs --allow-changes')
    verify(a.install, a.prove_only, a.allow_changes, a.emit_asm, a.proof_out)
