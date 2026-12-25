"""Write the editor ledger (recovery-editor/accepted.json) and transfer receipts from local proofs.

Inputs (local): .local/ed2/transfer_proofs.json and, if present, transfer_proofs_profiles.json.
Outputs (tracked; addresses and hashes only, no bytes of the retail images):
  recovery-editor/proofs/act1-transfer-v1.json   one compact receipt per editor body
  recovery-editor/accepted.json                   functions[] {va, ranges, size, route, game_va, game_proof_sources}

Route act1-transfer-v1: the Act 1 source of the game body (game_proof_sources) compiles to C,
Act 1 proved C -> game body G, and this receipt proves G -> editor body E (address operands
only differ, identities as recorded). Coverage is reported against the whole editor file.

    python tools/editor_ledger.py
"""
import collections
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
import sys  # noqa: E402
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
LEDGER = ROOT / 'recovery-editor/accepted.json'
RECEIPTS = ROOT / 'recovery-editor/proofs/act1-transfer-v1.json'
EVIDENCE = {'same_internal_instruction': 'i', 'pinned_symbol_binding': 'b'}


def compact(p):
    patches = []
    for x in p.get('patches', []):
        ev = EVIDENCE.get(x['evidence'], x['evidence'])
        patches.append([x['offset'], x['width'], f"{x['editor_target']:08X}", ev])
    row = {'game_va': f"{p['game_va']:08X}", 'size': p['size'], 'game_sha256': p['game_sha256'],
           'editor_sha256': p['editor_sha256']}
    if p.get('cfg_profile'):
        row['cfg_profile'] = p['cfg_profile']
        for k in ('import_dll', 'import_name', 'game_cell', 'editor_cell'):
            if k in p:
                row[k] = p[k]
    if patches:
        row['patches'] = patches
    extra = {k: v for k, v in p.items() if k not in row and k not in
             ('patches', 'game_va', 'editor_va', 'size', 'game_sha256', 'editor_sha256', 'cfg_profile',
              'import_dll', 'import_name', 'game_cell', 'editor_cell')}
    if extra:
        row['profile_evidence'] = extra
    return row


def subtract(pieces, taken):
    """Cut [va, va+size) pieces around already taken intervals (sorted list of (start, end))."""
    import bisect
    starts = [a for a, _ in taken]
    out = []
    for va, n, row in pieces:
        a, end = va, va + n
        i = max(bisect.bisect_right(starts, a) - 1, 0)
        while a < end:
            while i < len(taken) and taken[i][1] <= a:
                i += 1
            if i < len(taken) and taken[i][0] < end:
                if taken[i][0] > a:
                    out.append((a, taken[i][0] - a, row))
                a = max(a, taken[i][1])
            else:
                out.append((a, end - a, row))
                break
    return out


PINNED = ROOT / 'recovery-editor/pinned'
PIN_STATS = {'receipts_pinned': 0, 'receipts_stale': 0, 'receipts_without_sources': 0, 'files_pinned_new': 0,
             'stale': []}


def receipt_sources(d):
    """All source files a receipt was compiled from: {repo-relative path: sha256}."""
    out = {}
    c = d.get('carrier') if isinstance(d.get('carrier'), dict) else {}
    for k in ('sources', 'referenced_sources'):
        v = c.get(k)
        if isinstance(v, dict):
            out.update(v)
    v = d.get('sources')
    if isinstance(v, dict):
        out.update(v)
    elif isinstance(v, list):
        for x in v:
            if isinstance(x, dict) and x.get('path') and x.get('sha256'):
                out[x['path']] = x['sha256']
    outputs = ('.dcu', '.drc', '.dll', '.map', '.exe', '.obj', '.log')  # compiler outputs are not sources
    # the ledger itself is an input of rule-derived rows (glue), which are re-derived and checked on every run
    derived_inputs = ('recovery-editor/accepted.json',)
    return {str(k).replace('\\', '/'): str(v).lower() for k, v in out.items()
            if not str(k).lower().endswith(outputs) and str(k).replace('\\', '/') not in derived_inputs}


def in_repository(path, want):
    import editor_carrier_prove
    return editor_carrier_prove.in_repository(path, want)


def pin_sources(srcs):
    """Content-addressed snapshot of exactly the source versions a receipt proved.

    A source counts when its current file has the recorded sha256 (a file that the repository does not hold is copied
    to recovery-editor/pinned/) or that version was pinned earlier. Returns the list of missing paths (empty = rebuildable)."""
    missing = []
    for path, want in srcs.items():
        blob = PINNED / want[:2] / (want + Path(path).suffix.lower())
        if blob.exists() or in_repository(path, want):
            continue
        f = ROOT / path
        try:
            data = f.read_bytes()
        except OSError:
            missing.append(path)
            continue
        if hashlib.sha256(data).hexdigest() != want:
            missing.append(path)
            continue
        blob.parent.mkdir(parents=True, exist_ok=True)
        blob.write_bytes(data)
        PIN_STATS['files_pinned_new'] += 1
    return missing


def transfer_literals(proofs, funcs, data):
    """AnsiString literals referenced by Act 1 transfer bodies: prove_body admitted each such operand only because
    the game and editor literals are byte-identical (evidence immortal_ansi_string_<sha of header+text+NUL>).
    Own the literal span (8-byte header + text + NUL) when its sha equals the evidence and it is not owned yet."""
    import struct
    import address_link as al
    import editor_transfer_prove as tp
    if 'e' not in tp.W:
        tp.init()
    E = tp.W['e']
    taken = sorted([(f['va'], f['va'] + f['size']) for f in funcs] + [(x['va'], x['va'] + x['size']) for x in data])
    seen, rows = set(), []
    for k, p in proofs.items():
        for x in p.get('patches', []):
            ev = x.get('evidence', '')
            if ev.startswith('readonly_literal_'):
                # read-only constant (Single/Double/Extended/set/...) admitted by content: the operand's literal bytes
                # are byte-identical in game and editor (evidence = sha256 of exactly those bytes)
                va, want = x['editor_target'], ev[len('readonly_literal_'):]
                if va in seen:
                    continue
                for n in (1, 2, 4, 8, 10, 16):
                    try:
                        if al.sha(al.image_bytes(E, va, n)) == want:
                            seen.add(va)
                            rows.append((va, n, {'route': 'act1-transfer-literal-v1', 'kind': 'readonly',
                                                 'proof_sources': [f'recovery-editor/proofs/act1-transfer-v1.json#{k}']}))
                            break
                    except al.LinkFailure:
                        break
                continue
            if not ev.startswith('immortal_ansi_string_'):
                continue
            va = x['editor_target'] - 8
            if va in seen:
                continue
            seen.add(va)
            try:
                n = struct.unpack('<I', al.image_bytes(E, va + 4, 4))[0] + 9
                if al.sha(al.image_bytes(E, va, n)) != ev[len('immortal_ansi_string_'):]:
                    continue
            except al.LinkFailure:
                continue
            rows.append((va, n, {'route': 'act1-transfer-literal-v1', 'kind': 'ansistring',
                                 'proof_sources': [f'recovery-editor/proofs/act1-transfer-v1.json#{k}']}))
    out, last = [], 0
    for va, n, row in subtract(sorted(rows, key=lambda r: r[0]), taken):
        if va < last:
            continue
        out.append(dict(va=va, size=n, **row))
        last = va + n
    return out


def scrub_paths(text):
    """Tracked receipt copies carry no machine-specific absolute paths (docs/PRIVACY.md): the checkout root becomes
    repo-relative, any other absolute Windows/home path is replaced by a placeholder."""
    import re
    root = ROOT.resolve().as_posix()
    for form in (root, root.replace('/', '\\\\'), root.replace('/', '\\')):
        for variant in (form, form[0].lower() + form[1:]):
            text = text.replace(variant + '/', '').replace(variant + '\\\\', '').replace(variant, '.')
    return re.sub(r'(?i)\b[a-z]:(?:\\\\|\\|/)(?:[^"\s]*)', '<abs-path>', text)


def carrier_pieces(funcs, data, receipts_sha):
    """Fresh-compiled Pascal carriers proved against editor.exe (.local/ed2/carrier_proofs/**.json).

    Receipts are copied to recovery-editor/proofs/carrier/. Precedence: Act 1 transfer bodies, then carrier
    bodies, then carrier unit blocks / data (cut around bodies)."""
    src = ROOT / '.local/ed2/carrier_proofs'
    dst = ROOT / 'recovery-editor/proofs/carrier'
    if not src.exists():
        return [], []
    import shutil
    if dst.exists():
        shutil.rmtree(dst)
    bodies, blocks = [], []
    vpath = ROOT / '.local/ed2/verified_rows.json'
    verified = json.loads(vpath.read_text(encoding='utf-8')) if vpath.exists() else {}
    for path in sorted(src.rglob('*.json')):
        rel = path.relative_to(src).as_posix()
        try:
            d = json.loads(path.read_text(encoding='utf-8'))
        except (ValueError, UnicodeError, OSError):  # unreadable or removed by an agent mid-run
            continue
        if d.get('profile') == 'stock-d70' or rel == 'stock-d70.json' or path.name.startswith('_unproved'):
            continue
        srcs = receipt_sources(d)
        if not srcs:
            PIN_STATS['receipts_without_sources'] += 1
            continue
        missing = pin_sources(srcs)
        if missing:
            PIN_STATS['receipts_stale'] += 1
            PIN_STATS['stale'].append([rel, missing[:3]])
            continue
        PIN_STATS['receipts_pinned'] += 1
        text = scrub_paths(json.dumps(d, separators=(',', ':'), sort_keys=True)) + '\n'
        out = dst / rel
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(text, encoding='utf-8', newline='\n')
        key = 'recovery-editor/proofs/carrier/' + rel
        receipts_sha[key] = hashlib.sha256(text.encode()).hexdigest()
        c_replay = d.get('route') == 'c-omf-replay-editor-bases-v1'  # no DLL: rows re-checked by the verifier
        for j, f in enumerate(d.get('functions') if isinstance(d.get('functions'), list) else []):
            if not isinstance(f, dict):
                continue
            if c_replay and verified.get(f'{rel}#functions#{j}', {}).get('result') != 'pass':
                continue
            lpv = f.get('link_proof') if isinstance(f.get('link_proof'), dict) else {}
            eva = f.get('editor_va') or lpv.get('native_va')
            if f.get('status', 'proved') != 'proved' or not eva or not f.get('size'):
                continue
            va = eva if isinstance(eva, int) else int(str(eva), 16)
            bodies.append((va, f['size'], {'route': 'editor-carrier-v1', 'name': f.get('symbol') or f.get('name'),
                                           'proof_sources': [key]}))
            # literals proved by content inside the body proof (address_link dependency records)
            lp = f.get('link_proof') if isinstance(f.get('link_proof'), dict) else {}
            for x in lp.get('patches') or []:
                dep = x.get('dependency') if isinstance(x, dict) else None
                if not isinstance(dep, dict) or 'size' not in dep or not x.get('native_target'):
                    continue
                ev = str(x.get('evidence', ''))
                if ev.startswith('immortal_ansi_string'):
                    lva = x['native_target'] - 8
                elif ev.startswith('readonly_literal'):
                    lva = x['native_target']
                else:
                    continue
                blocks.append((lva, dep['size'], {'route': 'editor-literal-v1', 'kind': ev.split('_')[0],
                                                  'proof_sources': [key]}))
        for unit, u in (d.get('unit_code') or {}).items():
            b = (u.get('block') if isinstance(u, dict) else None) or {}
            if isinstance(b, dict) and b.get('status') == 'proved' and 'editor_start' in b:
                blocks.append((b['editor_start'], b['size'], {'route': 'editor-carrier-block-v1', 'unit': unit,
                                                              'proof_sources': [key]}))
        for i, x in enumerate((d.get('c_data_sections') or []) if c_replay else []):
            # C-layer _DATA re-derived by the OMF replay in tools/editor_verify_receipts.py
            if isinstance(x, dict) and verified.get(f'{rel}#c_data_sections#{i}', {}).get('result') == 'pass':
                blocks.append((int(str(x['editor_va']), 16), x['size'], {'route': 'editor-c-replay-data-v1',
                                                                         'kind': x.get('kind'), 'proof_sources': [key]}))
        for i, x in enumerate(d.get('data') if isinstance(d.get('data'), list) else []):
            if not isinstance(x, dict):
                continue
            # data rows count only after tools/editor_verify_receipts.py re-checked them against the build
            if verified.get(f'{rel}#{i}', {}).get('result') != 'pass':
                continue
            if x.get('status', 'proved') == 'proved' and x.get('editor_va') and x.get('size'):
                va = x['editor_va'] if isinstance(x['editor_va'], int) else int(str(x['editor_va']), 16)
                blocks.append((va, x['size'], {'route': 'editor-carrier-data-v1', 'kind': x.get('kind'),
                                               'proof_sources': [key]}))
    # carrier bodies must not overlap transfer bodies (whole body or nothing)
    tb = sorted((f['va'], f['va'] + f['size']) for f in funcs)
    seen, cf = set(), []
    for va, n, row in sorted(bodies, key=lambda b: b[0]):
        if va in seen or subtract([(va, n, row)], tb) != [(va, n, row)]:
            continue
        if cf and va < cf[-1]['va'] + cf[-1]['size']:
            continue
        seen.add(va)
        cf.append(dict(va=va, ranges=[[va, va + n]], size=n, **row))
    # subtract() needs disjoint intervals. An Act 1 data span that holds a carrier function is cut around it by main();
    # the carrier's own rows (which name their pointers to that function) then come before the rest of the span.
    own = sorted((f['va'], f['va'] + f['size']) for f in cf)
    split = {x['va'] for x in data if subtract([(x['va'], x['size'], None)], own) != [(x['va'], x['size'], None)]}
    taken = sorted([(f['va'], f['va'] + f['size']) for f in funcs] + own +
                   [(x['va'], x['va'] + x['size']) for x in data if x['va'] not in split])
    # rule-derived glue comes last: a compiled row that holds the same fill bytes proves them itself
    glue = 'recovery-editor/proofs/carrier/glue/'
    blocks = sorted(blocks, key=lambda b: (b[2]['proof_sources'][0].startswith(glue), b[0]))
    # each block is cut around everything taken so far, including the pieces of earlier blocks (a unit block and
    # the metadata rows that start at the same VMT must not shadow each other's later bytes)
    import bisect
    cd = []
    for blk in blocks:
        for va, n, row in subtract([blk], taken):
            cd.append(dict(va=va, size=n, **row))
            bisect.insort(taken, (va, va + n))
    return cf, cd


def main():
    proofs = {}
    for name in ('transfer_proofs.json', 'transfer_proofs_profiles.json', 'transfer_proofs_residual.json'):
        path = ROOT / '.local/ed2' / name
        if path.exists():
            proofs.update(json.loads(path.read_text(encoding='utf-8'))['proofs'])
    game = {f['va']: f['proof_sources'] for f in
            json.loads((ROOT / 'recovery/accepted.json').read_text(encoding='utf-8'))['functions']}
    receipts = {k: compact(v) for k, v in sorted(proofs.items())}
    spans = sorted((int(k, 16), int(k, 16) + v['size']) for k, v in receipts.items())
    overlap = [(hex(a[0]), hex(b[0])) for a, b in zip(spans, spans[1:]) if b[0] < a[1]]
    if overlap:
        raise SystemExit(f'overlapping editor bodies: {overlap[:5]}')
    RECEIPTS.parent.mkdir(parents=True, exist_ok=True)
    body = json.dumps(dict(schema=1, route='act1-transfer-v1',
                           prover='decomp/toolchain/c3/address_link.prove_body (game body -> editor body)',
                           game_sha256='60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178',
                           editor_sha256='6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228',
                           receipts=receipts), separators=(',', ':')) + '\n'
    RECEIPTS.write_text(body, encoding='utf-8', newline='\n')
    receipts_sha = hashlib.sha256(body.encode()).hexdigest()
    led = json.loads(LEDGER.read_text(encoding='utf-8'))
    funcs = [f for f in led['functions'] if f.get('route') not in ('act1-transfer-v1', 'editor-carrier-v1')]
    for k, r in receipts.items():
        va = int(k, 16)
        gva = int(r['game_va'], 16)
        funcs.append({'va': va, 'ranges': [[va, va + r['size']]], 'size': r['size'], 'route': 'act1-transfer-v1',
                      'game_va': gva, 'game_proof_sources': game.get(gva, []),
                      'proof_sources': [f'recovery-editor/proofs/act1-transfer-v1.json#{k}']})
    funcs.sort(key=lambda f: f['va'])
    data_path = ROOT / '.local/ed2/data_transfer.json'
    data = []
    receipts_sha = {'recovery-editor/proofs/act1-transfer-v1.json': receipts_sha}
    if data_path.exists():
        import address_link as al
        import editor_transfer_prove as tp
        tp.init()
        spans = json.loads(data_path.read_text(encoding='utf-8'))['spans']
        # bodies proved later (special profiles) take precedence: cut data spans around them
        import bisect
        owned_bodies = sorted((f["va"], f["va"] + f["size"]) for f in funcs)
        starts = [b[0] for b in owned_bodies]
        cut = []
        for e, n, g in spans:
            a, end = e, e + n
            i = max(bisect.bisect_right(starts, a) - 1, 0)
            while a < end:
                while i < len(owned_bodies) and owned_bodies[i][1] <= a:
                    i += 1
                if i < len(owned_bodies) and owned_bodies[i][0] < end:
                    if owned_bodies[i][0] > a:
                        cut.append([a, owned_bodies[i][0] - a, g + (a - e)])
                    a = max(a, owned_bodies[i][1])
                else:
                    cut.append([a, end - a, g + (a - e)])
                    break
        spans = cut
        rows = [[f'{e:08X}', n, f'{g:08X}', al.sha(al.image_bytes(tp.W['e'], e, n))] for e, n, g in spans]
        dbody = json.dumps(dict(schema=1, route='act1-data-transfer-v1',
                                prover='tools/editor_data_transfer.py (equal bytes except HIGHLOW pointers; '
                                       'every pointer maps through the transfer map or a one-to-one binding)',
                                columns=['editor_va', 'size', 'game_va', 'editor_sha256'], spans=rows),
                           separators=(',', ':')) + '\n'
        dpath = RECEIPTS.parent / 'act1-data-transfer-v1.json'
        dpath.write_text(dbody, encoding='utf-8', newline='\n')
        receipts_sha[str(dpath.relative_to(ROOT)).replace('\\', '/')] = hashlib.sha256(dbody.encode()).hexdigest()
        data = [{'va': e, 'size': n, 'route': 'act1-data-transfer-v1', 'game_va': g} for e, n, g in spans]
        fs = sorted([(f['va'], f['va'] + f['size']) for f in funcs] + [(d['va'], d['va'] + d['size']) for d in data])
        clash = [(hex(a[0]), hex(b[0])) for a, b in zip(fs, fs[1:]) if b[0] < a[1]]
        if clash:
            raise SystemExit(f'data spans overlap bodies: {clash[:5]}')
    carrier_funcs, carrier_data = carrier_pieces(funcs, data, receipts_sha)
    # an Act 1 data-transfer span (game bytes between transferred bodies) may hold an editor function that a carrier
    # proved as code: the body proof wins, the span is cut around it and around the carrier rows next to it
    cft = sorted((f['va'], f['va'] + f['size']) for f in carrier_funcs + carrier_data)
    cut = []
    for x in data:
        for va, n, _ in subtract([(x['va'], x['size'], None)], cft):
            y = dict(x, va=va, size=n)
            if 'game_va' in x:
                y['game_va'] = x['game_va'] + (va - x['va'])
            cut.append(y)
    data = cut
    carrier_data += transfer_literals(proofs, funcs + carrier_funcs, data + carrier_data)
    funcs = sorted(funcs + carrier_funcs, key=lambda f: f['va'])
    data = sorted(data + carrier_data, key=lambda d: d['va'])
    # PE-structure items (DATA items, directories, padding: tools/editor_pe_sections.py) are counted as regions; any
    # data row over the same bytes is cut around them so that no byte is counted twice
    sp = ROOT / '.local/ed2/sections.json'
    if sp.exists():
        pe_iv = sorted((int(str(r['editor_va']), 16), int(str(r['editor_va']), 16) + r['size'])
                       for r in json.loads(sp.read_text(encoding='utf-8'))['regions']
                       if r['route'] != 'editor-reloc-from-sites-v1')
        cut = []
        for x in data:
            for va, n, _ in subtract([(x['va'], x['size'], None)], pe_iv):
                y = dict(x, va=va, size=n)
                if 'game_va' in x:
                    y['game_va'] = x['game_va'] + (va - x['va'])
                cut.append(y)
        data = cut
    # every glue row must follow from this ledger, not only from the one before it
    import editor_glue
    lost = editor_glue.underivable({'functions': funcs, 'data': data})
    data = [x for x in data if (x.get('kind'), x['va']) not in lost]
    owned_code = sum(f['size'] for f in funcs)
    owned_data = sum(d['size'] for d in data)
    regions = json.loads((ROOT / 'recovery-editor/regions.json').read_text(encoding='utf-8'))['regions']
    pending = []
    sec_path = ROOT / '.local/ed2/sections.json'
    if sec_path.exists():
        sec = json.loads(sec_path.read_text(encoding='utf-8'))
        # .reloc gate (tools/editor_reloc_derive.py): accepted only when the site set is a consequence of the owned
        # pieces' proofs (every editor site derived, none extra), the table rendered from the derived sites equals
        # the verified rendering, and that rendering is byte-exact
        try:
            import editor_reloc_derive
            reloc_ok, reloc_why, reloc_summary = editor_reloc_derive.gate(
                funcs, data, sec['regions'], [r['name'] for r in regions])
        except Exception as e:  # noqa: BLE001  (missing inputs: stays pending)
            reloc_ok, reloc_why, reloc_summary = False, f'relocation derivation unavailable: {e}'[:200], None
        rows = []
        for r in sec['regions']:
            row = {k: r[k] for k in ('name', 'editor_va', 'file_offset', 'size', 'route', 'sha256')}
            if r['route'] == 'editor-reloc-from-sites-v1':
                if reloc_summary:
                    row['derivation'] = reloc_summary
                if not reloc_ok:
                    row['pending'] = reloc_why
                    pending.append(row)
            elif (r.get('detail') or {}).get('residual'):
                row['pending'] = f"{r['detail']['residual']} relocation sites still pinned from the native table"
                pending.append(row)
            rows.append(row)
        sbody = json.dumps(dict(schema=1, route='pe-sections-v1', build='tools/editor_pe_sections.py verify',
                                sources='recovery-editor/sections/', regions=rows), separators=(',', ':')) + '\n'
        spath = RECEIPTS.parent / 'pe-sections-v1.json'
        spath.write_text(sbody, encoding='utf-8', newline='\n')
        receipts_sha['recovery-editor/proofs/pe-sections-v1.json'] = hashlib.sha256(sbody.encode()).hexdigest()
        groups = collections.defaultdict(int)
        for row in rows:
            if 'pending' not in row:
                groups['pe:' + row['route']] += row['size']
        regions = regions + [{'name': k, 'size': v} for k, v in sorted(groups.items())]
    owned_regions = sum(r['size'] for r in regions)
    owned = owned_code + owned_data + owned_regions
    led.update(functions=funcs, data=data, receipts_sha256=receipts_sha,
               coverage={'functions': len(funcs), 'function_bytes': owned_code, 'data_spans': len(data),
                         'data_bytes': owned_data, 'regions': {r['name']: r['size'] for r in regions},
                         'pending': [{'name': r['name'], 'size': r['size'], 'why': r['pending']} for r in pending],
                         'carrier_sources': {k: v for k, v in PIN_STATS.items() if k != 'stale'},
                         'bytes': owned, 'denominator': led['denominator'],
                         'percent': round(100 * owned / led['denominator'], 4)})
    LEDGER.write_text(json.dumps(led, indent=1) + '\n', encoding='utf-8', newline='\n')
    print(json.dumps(led['coverage'], indent=1), f'receipts {len(body) / 1e6:.1f} MB')
    (ROOT / '.local/ed2/stale_receipts.json').write_text(json.dumps(PIN_STATS['stale'], indent=1), encoding='utf-8')


if __name__ == '__main__':
    import sys
    if len(sys.argv) > 1:
        # no options: any argument (e.g. --help) only prints this, so a probe never rewrites the tracked ledger
        print('usage: python tools/editor_ledger.py   (rebuilds recovery-editor/accepted.json and proofs/; no options)')
        sys.exit(0 if sys.argv[1] in ('-h', '--help') else 2)
    main()
