"""Select class metadata fields that freshly compiled witnesses of accepted upstream layers reproduce.

Usage (repository root):
  python discover.py --inventory INVENTORY_DIR          # compile candidate witnesses, write the selection
  python discover.py --inventory INVENTORY_DIR --check  # recompute and require the committed selection

A candidate group is every accepted Pascal layer whose directory carries an upstream.json (official Delphi 7 ISO,
GLScene SVN, SynEdit, Tnt, Indy archives). Its ClassWitness.dpr uses the units of the layer's probe and references
every interface class whose name occurs in delphi_metadata.json. For each witness class laid out by a source module:
  - the native class with the same complete parent-name chain must be unique (delphi_metadata VMTs, self cell);
  - the native unit (RTTI unit, else the IDR method prefix), when known, must equal the witness module;
  - InstanceSize, class name and every non-pointer TypeInfo byte must equal the native record, in every group
    that compiles the class from source; otherwise the class is excluded as a whole (no gap fields are ever added);
  - every ancestor up to System must pass the same gate;
  - pointer fields need the same structural relation in both images and are bound to the native counterpart.
A field is selected only when all its bytes are unowned in the inventory and lie inside one opaque read of the
current mixed assembly. The greedy cover assigns each field to one group.
"""
import argparse
from collections import Counter, defaultdict
import csv
import json
import os
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT / 'decomp/recovered'
sys.path.insert(0, str(HERE))
import witness as W

SUFFIX = ('.pas', '.inc', '.res', '.obj', '.dfm')
DECL = re.compile(r'^\s*(\w+)\s*=\s*class\b(?!\s+of\b)(\s*\(([\w.,\s]*)\))?(?P<tail>[^\n]*)', re.I | re.M)
SYSTEM = {'TObject', 'TInterfacedObject', 'TAggregatedObject', 'TContainedObject'}
GROUP = {'instance_size': 'vmt_header:InstanceSize', 'class_name': 'class_name', 'ti': 'typeinfo_k7',
         'enum': 'typeinfo_k3', 'hdr': 'vmt_header:IntfTable'}


def rel(path):
    return Path(os.path.relpath(path, ROOT)).as_posix()


def strip(text):
    return re.sub(r'\{[^}]*\}|//[^\n]*|\(\*.*?\*\)', ' ', text, flags=re.S)


def candidate_groups(manifest):
    layers = {}
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        layers.setdefault(layer.get('source_directory', 'pascal'), layer)
    out = {}
    for up in sorted(REC.glob('*/upstream.json')):
        name = up.parent.name
        layer = layers.get(name)
        if not layer:
            continue
        probe = strip((up.parent / layer['entry_point']).read_text(encoding='latin1'))
        m = re.search(r'\buses\b(.*?);', probe, re.S | re.I)
        units = [re.split(r'\s+in\s+', u.strip(), flags=re.I)[0].strip() for u in m.group(1).split(',')] if m else []
        unit_dirs = [REC / d for d in layer.get('unit_directories', []) if d != name]
        dirs = [up.parent] + unit_dirs
        files = sorted(rel(f) for f in up.parent.iterdir() if f.is_file() and f.suffix.lower() in SUFFIX)
        udirs = {rel(d): sorted(rel(f) for f in d.iterdir() if f.is_file() and f.suffix.lower() in SUFFIX)
                 for d in unit_dirs}
        # declarations: .pas files whose sha256 an upstream.json of this layer (or of a unit directory) pins
        provenance, declared = {}, []
        for d in dirs:
            for q in [d, *d.parents]:
                if (q / 'upstream.json').exists():
                    hashes = set(re.findall(r'[0-9a-f]{64}', (q / 'upstream.json').read_text(encoding='utf-8')))
                    break
                if q == REC:
                    hashes = set()
                    break
            for f in sorted(d.iterdir()):
                if f.suffix.lower() == '.pas' and W.sha256(f.read_bytes()).hexdigest() in hashes:
                    declared.append(rel(f))
                    provenance[rel(f)] = rel(q / 'upstream.json')
        # GLScene archives: the game links renamed OSW* fork units, so these declarations are kept apart
        fork = any(re.search(r'"(?:url|repository)":\s*"[^"]*glscene', (ROOT / p).read_text(encoding='utf-8'), re.I)
                   for p in set(provenance.values()))
        out[name.replace('pascal-', '')] = dict(layer=rel(up.parent), units=units, dirs=dirs, files=files,
                                                 unit_dirs=udirs, library=layer['library_directory'],
                                                 declarations=declared, provenance=provenance,
                                                 fork_upstream=fork)
    return out


def witness_source(group, native_names):
    refs = []
    for unit in group['units']:
        path = next((f for d in group['dirs'] for f in d.iterdir()
                     if f.suffix.lower() == '.pas' and f.stem.lower() == unit.lower()), None)
        if not path:
            continue
        text = strip(path.read_text(encoding='latin1'))
        head = text[:m.start()] if (m := re.search(r'^\s*implementation\b', text, re.I | re.M)) else text
        for d in DECL.finditer(head):
            if d.group(2) is None and d.group('tail').strip().startswith(';'):
                continue
            if d.group(1) in native_names:
                refs.append((unit, d.group(1)))
    if not refs:
        return None
    lines = ['library ClassWitness;', '{ Generated by discover.py: references accepted class declarations only. }',
             'uses ' + ', '.join(group['units']) + ';', 'var Refs: array[0..%d] of TClass;' % (len(refs) - 1),
             'procedure Keep;', 'begin']
    lines += ['  Refs[%d] := %s.%s;' % (i, u, c) for i, (u, c) in enumerate(refs)]
    lines += ['end;', 'exports Keep;', 'begin', 'end.']
    return ('\n'.join(lines) + '\n').encode('ascii')


def native_units(meta, idr_text):
    idr = defaultdict(set)
    for unit, cls in re.findall(r'^\s*0001:[0-9A-Fa-f]+\s+(\w+)\.(\w+)\.\w+_[0-9A-Fa-f]{8}\s*$', idr_text, re.M):
        idr[cls].add(unit.lower())
    out = {}
    for c in meta['classes']:
        units = {c['unit'].lower()} if c['unit'] else set(idr.get(c['name'], ()))
        out[c['vmt']] = units
    return out


def opaque_reads(manifest):
    reads = []
    for row in manifest['chunks']:
        text = (REC / row['source']).read_bytes()
        for start, size in re.findall(rb'^opaque 0x[0-9a-f]+, (0x[0-9a-f]+), (0x[0-9a-f]+)\r?$', text, re.M):
            reads.append((int(start, 16), int(start, 16) + int(size, 16)))
    return sorted(reads)


def compare(native, by_chain, nunits, image, group):
    """All field observations of one witness group: (key, cls, va, size, role, ok, binding)."""
    rows = []
    vmts, enums = W.classes_of(image), W.enums_of(image)
    for cls, wv in vmts.items():
        cands = by_chain.get(image.chain(wv), [])
        if len(cands) != 1:
            continue
        v = cands[0]
        mod = cls.split('.')[0].lower()
        fork = bool(nunits[v]) and mod not in nunits[v]

        def add(va, size, role, ok, binding=None):
            rows.append(dict(cls=cls, vmt=v, va=va, size=size, role=role, ok=bool(ok), binding=binding, fork=fork,
                             group=group))
        add(v - 40, 4, 'instance_size', native.raw(v - 40, 4) == image.raw(wv - 40, 4))
        ncn, wcn = native.u32(v - 44), image.u32(wv - 44)
        add(ncn, native.u8(ncn) + 1, 'class_name', native.raw(ncn, native.u8(ncn) + 1) == image.raw(wcn, image.u8(wcn) + 1))
        nti, wti = native.u32(v - 60), image.u32(wv - 60)
        if bool(nti) != bool(wti):
            add(v - 60, 4, 'ti.presence', False)
        elif nti:
            nf, wf = native.record(nti), image.record(wti)
            shape = [(r, n) for _, n, r in nf] == [(r, n) for _, n, r in wf]
            for (na, n, r), (wa, _, _) in zip(nf, wf):
                if r == 'class_type':
                    add(na, 4, 'ti.' + r, shape and native.u32(na) == v and image.u32(wa) == wv,
                        dict(target=v, item='VMT of ' + cls))
                elif r == 'parent_info':
                    nc, wc = native.u32(na), image.u32(wa)
                    np_, wp = native.parent(v), image.parent(wv)
                    ok = shape and nc and wc and na in native.reloc and native.u32(nc) == native.u32(np_ - 60) \
                        and image.u32(wc) == image.u32(wp - 60)
                    add(na, 4, 'ti.' + r, ok, dict(target=nc, item='TypeInfo cell of ' + native.sstr(native.u32(np_ - 44))))
                else:
                    add(na, n, 'ti.' + r, shape and native.raw(na, n) == image.raw(wa, n))
        nit, wit = native.u32(v - 72), image.u32(wv - 72)
        if nit and wit:
            cnt = native.u32(nit)
            ok = v - 72 in native.reloc and cnt == image.u32(wit) and cnt < 64 and all(
                native.raw(nit + 4 + 28 * i, 16) == image.raw(wit + 4 + 28 * i, 16)
                and native.u32(nit + 24 + 28 * i) == image.u32(wit + 24 + 28 * i) for i in range(cnt))
            add(v - 72, 4, 'hdr.IntfTable', ok, dict(target=nit, item='interface table of ' + cls))
    for key, wt in enums.items():
        name = key.split('.', 1)[1]
        nt = native.typeinfo_cells_cache.get((3, name), [])
        if len(nt) != 1:
            continue
        nt = nt[0]
        nf, wf = native.record(nt), image.record(wt)
        shape = [(r, n) for _, n, r in nf] == [(r, n) for _, n, r in wf]
        for (na, n, r), (wa, _, _) in zip(nf, wf):
            if r == 'base_type':
                ok = shape and na in native.reloc and native.u32(native.u32(na)) == nt and image.u32(image.u32(wa)) == wt
                rows.append(dict(cls=key, vmt=None, va=na, size=4, role='enum.' + r, ok=bool(ok), fork=False, group=group,
                                 binding=dict(target=native.u32(na), item='TypeInfo cell of ' + name)))
            else:
                rows.append(dict(cls=key, vmt=None, va=na, size=n, role='enum.' + r, ok=bool(shape and native.raw(na, n) == image.raw(wa, n)),
                                 fork=False, group=group, binding=None))
    return rows


def main(inventory, check, include_fork=False):
    manifest = json.loads((REC / 'project.json').read_bytes())
    if any(r['source'].startswith('class_metadata_witness_30/') for r in manifest['chunks']):
        import physical  # installed: discover against the peeled predecessor manifest
        manifest = physical.prior_manifest(physical.producer.read, manifest)
    native = W.Image((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    W.require(W.sha256(native.data).hexdigest() == manifest['original_sha256'], 'Wrong game image')
    native.typeinfo_cells_cache = native.typeinfo_cells()
    meta = json.loads((ROOT / 'decomp/reference/delphi_metadata.json').read_bytes())
    byvmt = {c['vmt']: c for c in meta['classes'] if native.u32(c['vmt'] - 76) == c['vmt']}
    by_chain = defaultdict(list)
    for v in byvmt:
        by_chain[native.chain(v)].append(v)
    nunits = native_units(meta, (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1'))
    names = {c['name'] for c in meta['classes']}
    groups = candidate_groups(manifest)
    spec = dict(compiler='decomp/recovered/tools/Delphi7/bin/DCC32.EXE', library='decomp/recovered/tools/Delphi7/lib',
                groups={})
    rows, sources = [], {}
    for name, g in groups.items():
        dpr = witness_source(g, names)
        if not dpr:
            continue
        sources[name] = dpr
        if g['fork_upstream'] and not include_fork:
            continue  # GLScene: the game links renamed OSW* fork units, not these declarations
        spec['groups'][name] = dict(layer=g['layer'], files=g['files'], unit_dirs=g['unit_dirs'],
                                    declarations=g['declarations'], provenance=g['provenance'],
                                    dpr='witness/%s.dpr' % name)
        reader = lambda p: sources[name] if p == W.EXP + spec['groups'][name]['dpr'] else (ROOT / p).read_bytes()
        try:
            image = W.compile_group(reader, spec, name)
        except ValueError as error:
            print('skip', name, str(error)[:200], file=sys.stderr)
            del spec['groups'][name], sources[name]
            continue
        rows += compare(native, by_chain, nunits, image, name)
    if os.environ.get('CW30_DUMP'):
        Path(os.environ['CW30_DUMP']).write_text(json.dumps(rows))
    # mask of unowned file bytes and the opaque reads that may take a field
    free = bytearray(len(native.data))
    with (Path(inventory) / 'physical-ranges.csv').open(encoding='utf-8-sig') as stream:
        for r in csv.DictReader(stream):
            if r['source_availability'] == 'no_accepted_pascal':
                a, b = int(r['file_start'], 16), int(r['file_end'], 16)
                free[a:b] = b'\1' * (b - a)
    reads = opaque_reads(manifest)
    import bisect
    starts = [a for a, _ in reads]

    def placeable(off, size):
        i = bisect.bisect_right(starts, off) - 1
        return i >= 0 and off + size <= reads[i][1] and all(free[off:off + size])
    # gates
    obs = defaultdict(set)
    for r in rows:
        obs[(r['va'], r['role'])].add((r['ok'], json.dumps(r['binding'], sort_keys=True)))
    bad = set()
    for r in rows:
        if r['vmt'] and r['binding'] is None and (not r['ok'] or len(obs[(r['va'], r['role'])]) > 1):
            bad.add(r['vmt'])
    good = {r['vmt'] for r in rows if r['vmt'] and not r['fork']} - bad - {r['vmt'] for r in rows if r['fork']}

    def ancestry(v):
        p = byvmt[v]['parent']
        while p and byvmt[p]['name'] not in SYSTEM:
            if p not in good:
                return False
            p = byvmt[p]['parent']
        return True
    witnessed = {r['vmt'] for r in rows if r['vmt']}
    forks = {r['vmt'] for r in rows if r['fork']}
    before = good
    good = {v for v in good if ancestry(v)}
    classes_seen = dict(witnessed=len(witnessed), mismatch=len(bad), native_unit_differs=len(forks - bad),
                        ancestor_not_witnessed=len(before - good), accepted=len(good))
    bad_enum = {r['cls'] for r in rows if r['role'].startswith('enum.') and (not r['ok'] or len(obs[(r['va'], r['role'])]) > 1)}
    fields = {}
    for r in rows:
        if r['vmt'] and r['vmt'] not in good:
            continue
        if not r['vmt'] and r['cls'] in bad_enum:
            continue
        if not r['ok'] or len(obs[(r['va'], r['role'])]) > 1:
            continue
        off = native.off(r['va'])
        if not placeable(off, r['size']):
            continue
        fields.setdefault((off, r['size'], r['role'], r['cls']), []).append(r)
    cover = defaultdict(set)
    for k, rs in fields.items():
        for r in rs:
            cover[r['group']].add(k)
    order, left = [], set(fields)
    while left:
        best = max(sorted(cover), key=lambda g: len(cover[g] & left))
        if not cover[best] & left:
            break
        order.append(best)
        left -= cover[best]
    selection, bindings, counts = [], {}, Counter()
    for k, rs in sorted(fields.items()):
        r = min((r for r in rs if r['group'] in order), key=lambda r: order.index(r['group']))
        selection.append([k[0], k[1], k[2], k[3], r['group']])
        if r['binding']:
            bindings[str(k[0])] = r['binding']
        counts[GROUP[k[2].split('.')[0]] if not k[2].startswith('hdr.') else GROUP['hdr']] += k[1]
    spec['groups'] = {g: spec['groups'][g] for g in order}
    ranges = []
    for off, size, *_ in selection:
        va = off + native.delta
        if ranges and ranges[-1][1] == va:
            ranges[-1][1] = va + size
        else:
            ranges.append([va, va + size])
    outputs = {'groups.json': spec, 'selection.json': selection, 'bindings.json': bindings,
               'recovery-targets.json': {'targets': [{'va': ranges[0][0], 'ranges': ranges}]}}
    summary = dict(bytes=sum(counts.values()), parts=dict(counts), fields=len(selection),
                   classes=len({r[3] for r in selection if not r[2].startswith('enum.')}),
                   enums=len({r[3] for r in selection if r[2].startswith('enum.')}), groups=order,
                   witness_classes=classes_seen)
    for name, value in outputs.items():
        data = (json.dumps(value, indent=1, sort_keys=True) + '\n').encode()
        if check:
            W.require((HERE / name).read_bytes() == data, 'Changed witness selection: ' + name)
        else:
            (HERE / name).write_bytes(data)
    for g in order:
        path = HERE / spec['groups'][g]['dpr']
        if check:
            W.require(path.read_bytes() == sources[g], 'Changed witness source ' + g)
        else:
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(sources[g])
    print(json.dumps(summary))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--inventory', type=Path, required=True)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--include-fork-upstream', action='store_true', help='measure GLScene-declared classes too')
    args = parser.parse_args()
    main(args.inventory, args.check, args.include_fork_upstream)
