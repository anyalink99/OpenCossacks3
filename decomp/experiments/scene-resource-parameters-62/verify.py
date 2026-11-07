"""Fresh scene_resource_parameters62 source proof, ownership, corrupt-input refusals and CPU."""
import sys, json, copy, argparse, subprocess, bisect
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('SceneResourceParameters62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sys.path.insert(0, str(EXP))
import build, fixture
from address_link import sha, decode, replay_link, image_bytes
ENC = lambda x: (json.dumps(x, indent=2, sort_keys=True, default=vars)+'\n').encode()


class Overlay:
    def __init__(self, pe, at, data): self.pe, self.at, self.data = pe, at, data
    def __getattr__(self, name): return getattr(self.pe, name)
    def get_data(self, rva, length=None):
        value = bytearray(self.pe.get_data(rva, length)); base = self.pe.OPTIONAL_HEADER.ImageBase+rva
        for i, b in enumerate(self.data):
            at = self.at+i-base
            if 0 <= at < len(value): value[at] = b
        return bytes(value)


def link_proof(q):
    keys = ['compiled_va', 'size', 'compiled_sha256', 'native_sha256', 'instruction_sizes',
            'patches', 'compiled_finally_handlers']
    value = dict(schema=1, native_va=q['va'], **{k:q[k] for k in keys})
    if q['bounds'] == 'dense-case':
        value.update(cfg_profile=build.d7_case_link.PROFILE, compiled_case_shape=q['graph'], native_case_shape=q['native_graph'])
    return value


def replay(code, q, pe, proof=None):
    fn = build.d7_case_link.replay if q['bounds'] == 'dense-case' else replay_link
    return fn(code, q['compiled_va'], pe, q['va'], proof or link_proof(q))


def ownership(rows, index):
    intervals = sorted((q['va'], q['va']+q['size']) for q in rows)
    def overlap(lo, hi): return any(max(lo, a) < min(hi, b) for a, b in intervals)
    for i, (a, b) in enumerate(intervals):
        assert a < b and (not i or intervals[i-1][1] <= a)
        for key, value in index['ranges'].items():
            if int(key) != a:
                assert not any(max(a, z['start']) < min(b, z['end']) for z in value['chunks']), 'Foreign index owner'
    manifest = json.loads((D/'recovered/project.json').read_bytes())
    for layer in [manifest['pascal']] + manifest.get('pascal_layers', []):
        if layer.get('module') == build.MODULE: continue
        for q in layer.get('functions', []): assert not overlap(q['va'], q['va']+q['size']), 'Existing installed body'
    for old in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
        if old['va'] in {q['va'] for q in rows}:
            assert 'decomp/experiments/scene-resource-parameters-62/proof.json' in old['proof_sources'], 'Previously accepted function'
            continue
        for a, b in old['ranges']: assert not overlap(a, b), 'Existing accepted interval'


def prepare(r, c, n, index, names):
    rows = r['functions']; ownership(rows, index)
    for q in rows:
        code, raw = bytes.fromhex(q['code']), bytes.fromhex(q['native'])
        assert len(code) == len(raw) == q['size'] and q['indexed_bytes'] > 0
        sizes = [z[1] for z in q['graph']['instructions']] if q['bounds'] == 'dense-case' else [z.size for z in decode(code, q['compiled_va'])]
        frames = q['graph'].get('frames', []) if q['bounds'] != 'dense-case' else [q['graph'].get('seh')] if q['graph'].get('seh') else []
        q.update(name=q['symbol'].split('.', 1)[1], map_symbol=q['symbol'], status='full_pascal_exact',
                 compiled_sha256=sha(code), native_sha256=sha(raw), instruction_sizes=sizes,
                 compiled_finally_handlers=[names['System.@HandleFinally']] if frames else [],
                 native_chunks=[dict(start=q['va'], end=q['va']+q['size'])])
        assert replay(code, q, c) == raw
    assert len(rows) == 11 and sum(q['indexed_bytes'] for q in rows) == 13847
    assert sum(q['size'] for q in rows) == 13975
    return rows


def negatives(c, n, rows, names, bindings, constants, index):
    checks = []
    def reject(label, call):
        try: call()
        except (ValueError, AssertionError, KeyError, StopIteration): checks.append(dict(case=label, rejected=True))
        else: raise AssertionError('Corrupt input accepted: '+label)
    specs = {q['va']:q for q in build.API}
    for q in rows:
        code = bytes.fromhex(q['code']); label = q['symbol']; at = q['compiled_va']
        reject('truncate_'+label, lambda q=q, code=code: replay(code[:-1], q, c))
        reject('opcode_'+label, lambda q=q, code=code: replay(bytes([code[0]^1])+code[1:], q, c))
        reject('MAP_cut_'+label, lambda q=q: build.bound(c, q['compiled_va'], q['compiled_va']+q['size']-1, specs[q['va']], names['System.@HandleFinally']))
        if q['patches']:
            bad = copy.deepcopy(link_proof(q)); bad['patches'][0]['native_field_hex'] = 'ff'*bad['patches'][0]['width']
            reject('wrong_binding_'+label, lambda q=q, code=code, bad=bad: replay(code, q, c, bad))
        if q['compiled_finally_handlers']:
            frame = q['graph']['frames'][0]
            reject('SEH_handler_relocation_'+label, lambda q=q, frame=frame: build.bound(Overlay(c, frame['registration']+4, b'\0'*4), q['compiled_va'], q['compiled_va']+q['size'], specs[q['va']], names['System.@HandleFinally']))
            reject('SEH_runtime_'+label, lambda q=q: build.bound(c, q['compiled_va'], q['compiled_va']+q['size'], specs[q['va']], 0))
    for constant in constants:
        q=next(q for q in rows if any(p['compiled_target']==constant['pointer_cell']and(p.get('dependency')or{}).get('va')==constant['compiled_va']for p in q['patches']))
        for case,at in ([('vector_last_byte',constant['payload']+constant['payload_size']-1)]if constant['kind']=='typed_vector'else[])+[('pointer_cell_last_byte',constant['pointer_cell']+3)]:
            corrupt=bytes([image_bytes(c,at,1)[0]^1])
            reject(case+'_'+constant['symbol'],lambda q=q,at=at,corrupt=corrupt:replay(bytes.fromhex(q['code']),q,Overlay(c,at,corrupt)))
        without=Overlay(c,constant['pointer_cell'],b'')
        without._c3_relocation_types={at:kind for at,kind in build.relocation_types(c).items()if at!=constant['pointer_cell']}
        reject('global_missing_HIGHLOW_'+constant['symbol'],lambda without=without:build.pin_globals(without,n,names))
        contract=next(row for row in build.read('global-abi.json')if row['symbol']==constant['symbol'])
        at=contract['native_cell'];corrupt=bytes([image_bytes(n,at,1)[0]^1])
        reject('global_native_identity_'+constant['symbol'],lambda at=at,corrupt=corrupt:build.pin_globals(c,Overlay(n,at,corrupt),names))
    plain = rows[0]
    reject('unregistered_FS', lambda: build.bound(Overlay(c, plain['compiled_va'], bytes.fromhex('64a100000000')), plain['compiled_va'], plain['compiled_va']+plain['size'], specs[plain['va']], names['System.@HandleFinally']))
    managed = next(q for q in rows if q['compiled_finally_handlers'])
    frame = managed['graph']['frames'][0]
    missing = Overlay(c, managed['compiled_va'], b'')
    missing._c3_relocation_types = {a:t for a,t in build.relocation_types(c).items() if a != frame['registration']+4}
    reject('missing_handler_HIGHLOW', lambda: build.bound(missing, managed['compiled_va'], managed['compiled_va']+managed['size'], specs[managed['va']], names['System.@HandleFinally']))
    native_row=rows[0]
    reject('native_owner_runtime',lambda:build.native_bounds.upper(n,native_row['va'],index,0))
    original_index=index
    bad_index=dict(original_index);bad_index['snapshot']=dict(original_index['snapshot'])
    bad_index['snapshot']['functions']=[dict(q,end=q['end']+65)if q['ea']==native_row['va']else q for q in original_index['snapshot']['functions']]
    reject('native_wrong_index_extent',lambda:build.native_bounds.upper(n,native_row['va'],bad_index,0x404d1c))
    native_frame=native_row['native_graph']['frames'][0]
    bad_native=Overlay(n,native_row['va'],b'');bad_native._c3_relocation_types={a:t for a,t in build.relocation_types(n).items()if a!=native_frame['registration']+4}
    reject('native_missing_handler_HIGHLOW',lambda:build.native_bounds.upper(bad_native,native_row['va'],original_index,0x404d1c))
    for name in ['build.py', 'verify.py', 'edit_demo.py']:
        value = subprocess.run([sys.executable, '-O', str(EXP/name)], capture_output=True, text=True, timeout=20)
        assert value.returncode != 0 and 'SceneResourceParameters62 requires enabled assertions' in value.stderr
        checks.append(dict(case='Python_O_'+name, rejected=True))
    return checks


def sources():
    return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes()) for p in sorted((D/'recovered'/build.UNIT).iterdir()) if p.suffix in ['.pas', '.dpr']}


def inputs():
    old = D/'experiments/scene-profiles-62/inputs-sha256.json'
    result = json.loads(old.read_bytes())
    for path, expected in result.items(): assert sha((D/path).read_bytes()) == expected, 'Historical input changed: '+path
    result[old.relative_to(D).as_posix()] = sha(old.read_bytes())
    for p in list(EXP.glob('*.py')) + [EXP/x for x in ['api.json', 'targets.json', 'scope.json', 'provenance.json', 'layouts.json', 'global-abi.json', 'schema-inputs.json', 'edit-demo.json']]:
        result[p.relative_to(D).as_posix()] = sha(p.read_bytes())
    return dict(sorted(result.items()))


def produce():
    r, c, n, index, names, bindings, out, cfg = build.run()
    prepare(r, c, n, index, names)
    r.update(schema=1, module=build.MODULE, accepted_count=len(r['functions']),
             indexed_bytes=sum(q['indexed_bytes'] for q in r['functions']),
             full_native_bytes=sum(q['size'] for q in r['functions']),
             outside_index_bytes=sum(q['outside_index_bytes'] for q in r['functions']), sources=sources(),
             negative_checks=negatives(c, n, r['functions'], names, bindings, r['constants'], index),
             fixture=fixture.run(out, cfg, build.base.carrier_compile.compile_carrier),
             source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes()) if (EXP/'edit-demo.json').exists() else None)
    return r, n


def install(r, n, update=False):
    path = D/'recovered/project.json'; m = json.loads(path.read_bytes())
    functions = [dict(name=q['name'], map_symbol=q['map_symbol'], unit=q['map_symbol'].split('.')[0], va=q['va'], size=q['size'], indexed_bytes=q['indexed_bytes'],
                      file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase), baseline_sha256=q['native_sha256'],
                      instructions=len(q['instruction_sizes']), link_proof=link_proof(q)) for q in r['functions']]
    expected = dict(copy.deepcopy(m['pascal']), module=build.MODULE, origin='recovered_pascal', compiler_profile=build.base.carrier_compile.PROFILE,
                    source_directory=build.UNIT, entry_point='SceneResourceParametersProbe.dpr', output_image='SceneResourceParametersProbe.dll', functions=functions,
                    sources=[dict(path=k, sha256=v) for k,v in sorted(r['sources'].items())])
    layers = [q for q in m['pascal_layers'] if q.get('module') == build.MODULE]
    if update:
        assert not layers, 'The new layer is installed only once'
        m['pascal_layers'].append(expected); path.write_bytes((json.dumps(m, indent=2)+'\n').encode())
    else: assert layers == [json.loads(ENC(expected))]


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--draft', action='store_true'); ap.add_argument('--freeze', action='store_true'); ap.add_argument('--install', action='store_true'); a = ap.parse_args()
    if not (a.draft or a.freeze): assert json.loads((EXP/'inputs-sha256.json').read_bytes()) == inputs()
    r, n = produce()
    if a.draft:
        (ROOT/'.local/verified-scene_resource_parameters62-draft.json').write_bytes(ENC(r))
        if a.install: install(r, n, True)
        return
    assert r['source_edit_demonstration'] is not None
    install(r, n)
    if a.freeze:
        assert not (EXP/'proof.json').exists(); (EXP/'proof.json').write_bytes(ENC(r)); (EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
    else: assert json.loads((EXP/'proof.json').read_bytes()) == json.loads(ENC(r))
    print(json.dumps(dict(functions=len(r['functions']), indexed_bytes=r['indexed_bytes'], negative_checks=len(r['negative_checks']), CPU=r['fixture']['checks'])), flush=True)


if __name__ == '__main__': main()
