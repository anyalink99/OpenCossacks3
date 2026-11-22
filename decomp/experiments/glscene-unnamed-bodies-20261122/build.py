"""Fresh Pascal/MAP/CFG/link proof for GLScene bodies whose native entries are anonymous.

The scanner deferred these because IDR names their native entry ``sub_XXXXXXXX`` or puts
it in an anonymous unit, so it had no independent name identity. Each case names the
installed source layer, the native VA and the compiled routine. The proof is the strict
one: fresh compile of that layer's pinned sources, MAP ownership, D7 frame-aware CFG
bounds on both sides, exact replay. Calls into routines that the native image only knows
as ``sub_`` entries are bound as declared native boundaries: the compiled callee must be a
MAP routine, the native target an indexed entry, and both guards below hold.

Guards against misattribution of look-alike bodies:
* every compiled routine proves at exactly one native VA in the batch;
* every declared compiled callee maps to one native target across the batch.
"""
import bisect, json, re, sys, tempfile
from pathlib import Path
if sys.flags.optimize:
    raise RuntimeError('Enabled assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(D / 'toolchain/c3'))
import pefile
from recovery_compile_group import base
from recovery_scan_inputs import names_and_bounds
from address_link import prove_body, replay_link, sha, decode, image_bytes, LinkFailure
import d7_frames_bounds as frames
import recovery_osw_bindings as osw
import recovery_carriers as carriers
FINALLY = 0x404D1C
ENC = lambda v: (json.dumps(v, indent=2, sort_keys=True) + '\n').encode()
read = lambda name: json.loads((EXP / name).read_bytes())


def link_proof(q):
    return dict(schema=1, native_va=q['va'], **{k: q[k] for k in ['compiled_va', 'size', 'compiled_sha256', 'native_sha256',
                                                                   'instruction_sizes', 'patches', 'compiled_finally_handlers']})


def identity(ids, va, routine):
    """'anonymous_unit' when IDR has the same routine (after the OSW fork's osw->gl rename) in a _unitNN,
    'unnamed_native' when it has only sub_ names."""
    names = {n for n, vas in ids.items() if va in vas}
    tail = routine.casefold()
    if any(n.casefold().startswith('_unit') and n.split('.', 1)[-1].casefold().replace('osw', 'gl') == tail for n in names):
        return 'anonymous_unit', sorted(names)
    if names and all(re.fullmatch(r'\w+\.sub_[0-9a-fA-F]{8}', n) for n in names):
        return 'unnamed_native', sorted(names)
    raise ValueError(f'{va:08X}: IDR names conflict with {routine}: {sorted(names)}')


def run():
    native = base.engine.load_image()
    ids, owners, _, _ = names_and_bounds()
    index = json.loads((D / 'reference/native_ranges.json').read_bytes())
    starts = sorted(c['start'] for o in index['ranges'].values() for c in o['chunks'])
    project = json.loads((D / 'recovered/project.json').read_bytes())
    cases = read('cases.json')
    archive = ROOT / '.local/glscene-unnamed'
    archive.mkdir(exist_ok=True)
    rows, layers, declared = [], {}, {}
    for directory in sorted({c['source_directory'] for c in cases}):
        mine = [c for c in cases if c['source_directory'] == directory]
        options = [(m, s) for m, s in carriers.recipes(project) if s['source_directory'] == directory]
        failures = []
        for module, settings in options:
            home = Path(tempfile.mkdtemp(prefix='w-', dir=archive))
            try:
                _, mp = carriers.compile_workspace(home / 'src', settings)
                pe = pefile.PE(str(mp.with_suffix('.dll')))
                entries = base.map_entries(mp.read_text(encoding='latin-1'), pe)
                code_syms = {}
                for e in entries:
                    if e['segment'] == 1:
                        code_syms.setdefault(e['address'], e['symbol'])
                tops = sorted(code_syms)
                known = dict(osw.renamed_name_bindings(entries, ids))
                known.update(osw.class_header_bindings(pe, native)[0])
                known.update(osw.installed_symbol_bindings(entries, pe, native, project)[0])
                known.update(base.engine.unique_bindings(entries, ids))
                handler = [a for a, s in code_syms.items() if s.casefold() == 'system.@handlefinally']
                assert len(handler) == 1
                known[handler[0]] = FINALLY
                spans = osw.data_window_spans(pe, entries, native, [e['address'] for e in entries if e['segment'] == 2])[0]
                found = []
                for case in mine:
                    ca, va = case['compiled_va'], case['va']
                    symbol = code_syms.get(ca)
                    if symbol is None or symbol.split('.', 1)[-1] != case['routine']:
                        raise ValueError(f'{ca:08X} is not {case["routine"]} in this build')
                    j = bisect.bisect_right(tops, ca)
                    code, _, cshape = frames.bounded(pe, ca, tops[j], (handler[0],))
                    chunks = index['ranges'][str(va)]['chunks']
                    last = max(c['end'] for c in chunks)
                    k = bisect.bisect_right(starts, last - 1)
                    raw, _, nshape = frames.bounded(native, va, starts[k] if k < len(starts) else last, (FINALLY,))
                    assert len(code) == len(raw) and va + len(raw) >= last, (hex(va), len(code), len(raw))
                    kind, names = identity(ids, va, case['routine'])
                    trial, calls = dict(known), {}
                    while True:
                        try:
                            patches = prove_body(code, ca, pe, raw, va, native, trial, spans=spans, finally_handlers=(FINALLY,))
                            break
                        except LinkFailure as error:
                            m = re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \((\w+)\)', str(error))
                            if not m or m[3] != 'relative_branch':
                                raise
                            a, b = int(m[1], 16), int(m[2], 16)
                            assert a not in trial and a in code_syms and str(b) in index['ranges'], str(error)
                            trial[a] = b
                            calls[code_syms[a]] = b
                    q = dict(va=va, name=case['routine'], map_symbol=symbol, compiled_va=ca, size=len(code),
                             indexed_bytes=sum(max(0, min(va + len(raw), c['end']) - max(va, c['start'])) for c in chunks),
                             code=code.hex(), native=raw.hex(), patches=patches, status='full_pascal_exact',
                             compiled_sha256=sha(code), native_sha256=sha(raw), instruction_sizes=[i.size for i in decode(code, ca)],
                             compiled_finally_handlers=[handler[0]], native_identity=kind, native_names=names,
                             declared_boundaries={k: v for k, v in sorted(calls.items())}, source_directory=directory,
                             layer_module=module, native_chunks=chunks, compiled_shape=cshape, native_shape=nshape)
                    q['outside_index_bytes'] = q['size'] - q['indexed_bytes']
                    assert replay_link(code, ca, pe, va, link_proof(q)) == raw
                    found.append(q)
                rows += found
                layers[directory] = (module, settings)
                print('LAYER', directory, module, len(found), flush=True)
                break
            except Exception as error:
                failures.append(f'{module}: {error!r}'[:300])
        else:
            raise ValueError(f'No recipe of {directory} proves its cases: {failures}')
    # Guards against look-alike misattribution.
    seen = {}
    for q in rows:
        key = (q['source_directory'], q['compiled_va'])
        assert key not in seen, f'{q["map_symbol"]} proves at two native VAs'
        seen[key] = q['va']
        for callee, target in q['declared_boundaries'].items():
            assert declared.setdefault((q['source_directory'], callee), target) == target, f'conflicting boundary {callee}'
    boundaries = [dict(source_directory=s, symbol=c, native_va=v, prefix_sha256=sha(image_bytes(native, v, 16)),
                       source_credit=0, body_installed=False) for (s, c), v in sorted(declared.items())]
    report = dict(schema=1, functions=rows, native_boundaries=boundaries, finally_runtime=FINALLY,
                  layers={k: v[0] for k, v in sorted(layers.items())})
    return report, native, layers


if __name__ == '__main__':
    report, _, _ = run()
    print(json.dumps(dict(matched=len(report['functions']), bytes=sum(q['size'] for q in report['functions']),
                          indexed=sum(q['indexed_bytes'] for q in report['functions']))))
