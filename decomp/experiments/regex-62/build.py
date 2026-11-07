"""Fresh production Pascal/MAP/full CFG/SEH/relocation proof for regex62."""
import sys, json, copy, shutil, tempfile, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Regex62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sp = importlib.util.spec_from_file_location('_regex62_base58', D/'experiments/script-api-58/build.py')
base = importlib.util.module_from_spec(sp); sp.loader.exec_module(base)
sys.path.insert(0, str(EXP))
import bitset_finally, d7_case_link
from address_link import image_bytes, sha, decode, relocation_types
from graph_link import code_symbols
from rtl_catalog import canonical
UNIT = 'pascal-regex'; MODULE = 'regex-62'
read = lambda name: json.loads((EXP/name).read_bytes())
API = read('api.json'); TARGETS = read('targets.json')
RTL = {'System.@HandleFinally': 0x404d1c, 'System.@GetMem': 0x402e7c,
       'System.@FreeMem': 0x402eac, 'System.@LStrFromChar': 0x4055e8,
       'System.@LStrFromPChar': 0x4055f8, 'System.@LStrToPChar': 0x4058c0,
       'System.@LStrAddRef': 0x4058b0, 'System.@SetSub': 0x403f88,
       'SysUtils.StrPCopy': 0x40d728}


def settings(m):
    cfg = copy.deepcopy(m['pascal'])
    for key in ['compiler', 'library_directory']:
        cfg[key] = str((D/'recovered'/cfg[key]).resolve())
    for key in ['libraries', 'compiler_support']:
        for row in cfg.get(key, []): row['path'] = str((D/'recovered'/row['path']).resolve())
    cfg.update(compiler_profile=base.carrier_compile.PROFILE, source_directory=UNIT,
               entry_point='RegexProbe.dpr', output_image='RegexProbe.dll')
    return cfg


def bound(pe, at, upper, spec, finally_handler):
    if spec['bounds'] == 'dense-case':
        code, shape, _, _ = d7_case_link.bounded(pe, at, upper, [finally_handler])
        return code, shape
    return bitset_finally.bounded(pe, at, upper, finally_handler)


def run():
    n, index, m, pins = base.p.inputs(); cfg = settings(m)
    out = Path(tempfile.mkdtemp(prefix='c3-regex62-'))
    shutil.copytree(D/'recovered'/UNIT, out/UNIT, ignore=shutil.ignore_patterns('build', '__pycache__'))
    c = base.carrier_compile.compile_carrier(out, cfg)
    text = (out/UNIT/'build/RegexProbe.map').read_text()
    entries = base.b.b.b.map_entries(text, c); names = {}
    for row in entries: names.setdefault(row['symbol'], row['address'])
    symbols = code_symbols(text, c, 'RegExpr', allow_methods=True)
    catalog = json.loads((D/'reference/library_matches.json').read_bytes())
    cn = {canonical(k): v for k, v in names.items()}
    bindings = {cn[canonical(row['symbol'])]: int(row['address'], 16)
                for row in catalog['matches'] + catalog['identities'] if canonical(row['symbol']) in cn}
    bindings.update({names[k]: v for k, v in {**TARGETS, **RTL}.items() if k in names})
    meta = dict(symbol='RegExpr.META', compiled_va=names['RegExpr.META'], native_va=0x8f4c68,
                size=13, role='Typed constant array[0..12] of ANSI Char')
    meta['hex'] = image_bytes(c, meta['compiled_va'], meta['size']).hex()
    assert bytes.fromhex(meta['hex']) == image_bytes(n, meta['native_va'], meta['size']) == b'^$.[()|?+*\\{\0'
    bindings[meta['compiled_va']] = meta['native_va']; constants = [meta]
    native_starts = sorted({q['ea'] for q in index['snapshot']['functions']} | set(TARGETS.values()))
    rows = []
    for spec in API:
        label, va = spec['symbol'], spec['va']; at = names[label]
        upper = min(q for q in native_starts if q > va)
        raw, ng = bound(n, va, upper, spec, 0x404d1c)
        code, graph = bound(c, at, symbols[at]['upper_bound'], spec, names['System.@HandleFinally'])
        spans = []
        set_size = 32 if label in ['RegExpr.TRegExpr.IsProgrammOk', 'RegExpr.EmitRange',
                                   'RegExpr.EmitRangeC', 'RegExpr.TRegExpr.CompileRegExpr'] else 16 if label == 'RegExpr.TRegExpr.ParseAtom' else 0
        if set_size:
            ca, na = (at+len(code)+3)&~3, (va+len(raw)+3)&~3
            value = image_bytes(c, ca, set_size)
            assert value == image_bytes(n, na, set_size)
            assert not any(ca <= a < ca+set_size for a in relocation_types(c))
            assert not any(na <= a < na+set_size for a in relocation_types(n))
            spans.append(dict(rebuilt=ca, native=na, size=set_size))
            constants.append(dict(symbol=label+'.CharacterSet', compiled_va=ca, native_va=na,
                                  size=set_size, hex=value.hex(), role='Complete immutable ANSI character bit set'))
        checker = d7_case_link.prove if spec['bounds'] == 'dense-case' else base.p.prove_body
        proof = checker(code, at, c, raw, va, n, bindings, spans=spans, finally_handlers=[0x404d1c])
        if spec['bounds'] == 'dense-case': patches, graph, ng = proof
        else: patches = proof
        # Pin complete typed constants, including the full variable-index bit
        # set. A 32-bit BT operand alone does not prove a four-byte footprint.
        for patch in patches:
            owner = next((q for q in constants if q['compiled_va'] <= patch['compiled_target'] < q['compiled_va']+q['size']), None)
            if owner and not patch['relative']:
                patch['dependency'] = dict(va=owner['compiled_va'], size=owner['size'], sha256=sha(bytes.fromhex(owner['hex'])))
        if label == 'RegExpr.TRegExpr.ParseAtom':
            ins = decode(code, at); table = spans[0]['rebuilt']
            accesses = [i for i, q in enumerate(ins) if q.mnemonic == 'bt' and any(o.type == 3 and o.mem.disp == table for o in q.operands)]
            assert len(accesses) == 1
            k = accesses[0]; assert ins[k-1].mnemonic == 'and' and ins[k-1].op_str == 'eax, 0x7f'
            assert not any(q.mnemonic.startswith('j') and q.operands[0].type == 2 and q.operands[0].imm == ins[k].address for q in ins)
        chunks = index['ranges'][str(va)]['chunks']
        indexed = sum(max(0, min(va+len(raw), q['end'])-max(va, q['start'])) for q in chunks)
        rows.append(dict(symbol=label, va=va, compiled_va=at, size=len(code), indexed_bytes=indexed,
                         outside_index_bytes=len(raw)-indexed, code=code.hex(), native=raw.hex(),
                         graph=graph, native_graph=ng, patches=patches, status='MATCH', bounds=spec['bounds']))
    classes = []
    for label, native_vmt, size in [('TRegExpr', 0x4aace4, 336), ('ERegExpr', 0x4aad64, 20)]:
        cv, = base.meta.vmts(c, label)
        assert int.from_bytes(image_bytes(c, cv-40, 4), 'little') == int.from_bytes(image_bytes(n, native_vmt-40, 4), 'little') == size
        classes.append(dict(name=label, compiled_vmt=cv, native_vmt=native_vmt, instance_size=size,
                            source_VMT_installed=False, native_owning_lifetime_verified=False))
    boundary = [dict(symbol=k, native_va=v, prefix_sha256=sha(image_bytes(n, v, 16)),
                     body_installed=False, source_credit=0) for k, v in sorted({**TARGETS, **RTL}.items())
                if k in names and v not in {q['va'] for q in rows}]
    print('regex62', len(rows), 'indexed', sum(q['indexed_bytes'] for q in rows), 'full', sum(q['size'] for q in rows), flush=True)
    return dict(functions=rows, constants=constants, classes=classes, native_boundaries=boundary,
                pins={k:v for k,v in pins.items() if k != 'manifest_sha256'}), c, n, index, names, bindings, out, cfg


if __name__ == '__main__':
    r, *_ = run()
    (ROOT/'.local/regex62-draft.json').write_text(json.dumps(r, indent=2, default=vars)+'\n')
