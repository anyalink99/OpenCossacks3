"""Fresh archive-loader proofs, ownership, corrupt-input refusals and owned CPU."""
import sys, json, copy, argparse, subprocess, shutil
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('GroupProducer74 requires enabled assertions')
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
    assert q['bounds']=='ordinary'
    return dict(schema=1, native_va=q['va'], **{k:q[k] for k in keys})


def replay(code, q, pe, proof=None):
    assert q['bounds']=='ordinary'
    return replay_link(code, q['compiled_va'], pe, q['va'], proof or link_proof(q))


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
            assert 'decomp/experiments/group-producer-74/proof.json' in old['proof_sources'], 'Previously accepted function'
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
    assert len(rows) == 3 and sum(q['indexed_bytes'] for q in rows) == 922
    assert sum(q['size'] for q in rows) == 922
    return rows


def negatives(c,n,rows,names,bindings,constants,index):
    checks=[]
    def reject(label,call):
        try:call()
        except (ValueError,AssertionError,KeyError,StopIteration):checks.append(dict(case=label,rejected=True))
        else:raise AssertionError('Corrupt input accepted: '+label)
    for q in rows:
        code=bytes.fromhex(q['code']);label=q['symbol'];at=q['compiled_va'];raw=bytes.fromhex(q['native'])
        reject('truncate_'+label,lambda q=q,code=code:replay(code[:-1],q,c))
        reject('opcode_'+label,lambda q=q,code=code:replay(bytes([code[0]^1])+code[1:],q,c))
        reject('MAP_cut_'+label,lambda q=q:build.bound(c,q['compiled_va'],q['compiled_va']+q['size']-1,names['System.@HandleFinally']))
        for frame in q['graph']['frames']:
            registration=frame['registration']
            missing=Overlay(c,registration,b'');missing._c3_relocation_types={a:t for a,t in build.relocation_types(c).items()if a!=registration+4}
            reject('SEH_registration_HIGHLOW_'+label,lambda q=q,missing=missing:build.bound(missing,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally']))
            changed=Overlay(c,frame['handler'],b'\x90')
            reject('SEH_handler_opcode_'+label,lambda q=q,changed=changed:build.bound(changed,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally']))
            changed=Overlay(c,frame['unlink'],b'\x90')
            reject('SEH_unlink_opcode_'+label,lambda q=q,changed=changed:build.bound(changed,q['compiled_va'],q['compiled_va']+q['size'],names['System.@HandleFinally']))
        first=next((p for p in q['patches']if p['relative']and p['compiled_target']in bindings),None)
        if first:
            bad=dict(bindings);bad[first['compiled_target']]=first['native_target']+4
            reject('wrong_call_binding_'+label,lambda q=q,code=code,raw=raw,bad=bad:build.base.p.prove_body(code,q['compiled_va'],c,raw,q['va'],n,bad,finally_handlers=[0x404d1c]))
        for i,patch in enumerate(q['patches']):
            dep=patch.get('dependency')
            if dep and 'va'in dep:
                at=dep['va']+dep['size']-1;changed=bytes([image_bytes(c,at,1)[0]^1])
                reject('literal_payload_'+label+'_'+str(i),lambda q=q,code=code,at=at,changed=changed:replay(code,q,Overlay(c,at,changed)))
            if patch['kind']=='image_memory':
                missing=Overlay(c,q['compiled_va'],b'');missing._c3_relocation_types={a:t for a,t in build.relocation_types(c).items()if a!=q['compiled_va']+patch['offset']}
                reject('missing_source_HIGHLOW_'+label+'_'+str(i),lambda q=q,code=code,raw=raw,missing=missing:build.base.p.prove_body(code,q['compiled_va'],missing,raw,q['va'],n,bindings,finally_handlers=[0x404d1c]))
    for g in build.read('globals.json'):
        cell=g['native_cell'];reject('native_array_cell_identity_'+g['symbol'],lambda cell=cell:build.globals_proof(c,Overlay(n,cell,b'\0'*4),names,dict(bindings)))
        missing=Overlay(n,cell,b'');missing._c3_relocation_types={a:t for a,t in build.relocation_types(n).items()if a!=cell}
        reject('native_array_cell_HIGHLOW_'+g['symbol'],lambda missing=missing:build.globals_proof(c,missing,names,dict(bindings)))
        source=names[g['symbol']]
        cells=[a for a,t in build.relocation_types(c).items()if t==3 and int.from_bytes(image_bytes(c,a,4),'little')==source and not c.get_section_by_rva(a-c.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000]
        assert len(cells)==1
        reject('source_array_cell_identity_'+g['symbol'],lambda cell=cells[0]:build.globals_proof(Overlay(c,cell,b'\0'*4),n,names,dict(bindings)))
    plain=rows[0]
    cell=0x8fc414
    reject('native_clock_cell_identity',lambda:build.clock_proof(c,Overlay(n,cell,(0x8fa50c).to_bytes(4,'little')),names,bindings))
    missing=Overlay(n,cell,b'');missing._c3_relocation_types={a:t for a,t in build.relocation_types(n).items()if a!=cell}
    reject('native_clock_cell_HIGHLOW',lambda:build.clock_proof(c,missing,names,bindings))
    wrong=dict(bindings);wrong[names['GroupProducer74.ClockCell']]=cell+4
    reject('wrong_clock_cell_binding',lambda:build.clock_proof(c,n,names,wrong))
    for q in rows:
        for patch in q['patches']:
            if patch['compiled_target']==names['GroupProducer74.ClockCell']:
                missing=Overlay(c,q['compiled_va'],b'');missing._c3_relocation_types={a:t for a,t in build.relocation_types(c).items()if a!=q['compiled_va']+patch['offset']}
                reject('clock_operand_HIGHLOW_'+str(patch['offset']),lambda q=q,missing=missing:build.base.p.prove_body(bytes.fromhex(q['code']),q['compiled_va'],missing,bytes.fromhex(q['native']),q['va'],n,bindings,finally_handlers=[0x404d1c]))
    reject('unregistered_FS',lambda:build.bound(Overlay(c,plain['compiled_va'],bytes.fromhex('64a100000000')),plain['compiled_va'],plain['compiled_va']+plain['size'],names['System.@HandleFinally']))
    bad_index=copy.deepcopy(index);bad_index['ranges']['1']={'chunks':[{'start':plain['va'],'end':plain['va']+1}]}
    reject('foreign_index_owner',lambda:ownership(rows,bad_index))
    for name in ['build.py','verify.py','edit_demo.py']:
        value=subprocess.run([sys.executable,'-O',str(EXP/name)],capture_output=True,text=True,timeout=20)
        assert value.returncode!=0 and 'GroupProducer74 requires enabled assertions'in value.stderr
        checks.append(dict(case='Python_O_'+name,rejected=True))
    return checks


def sources():
    return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes()) for p in sorted((D/'recovered'/build.UNIT).iterdir()) if p.suffix in ['.pas', '.dpr']}


def predicate_negative(out,cfg,n,index):
    """A compiled semantic equivalent must still fail exact native comparison."""
    import tempfile
    folder=Path(tempfile.mkdtemp(prefix='c3-producer74-negative-'))
    try:
        shutil.copytree(out/build.UNIT,folder/build.UNIT,ignore=shutil.ignore_patterns('build'))
        source=folder/build.UNIT/'GroupProducer74.pas';text=source.read_text()
        old='TDistanceLane=record'
        new='TDistanceLane=packed record'
        assert text.count(old)==1;source.write_bytes(text.replace(old,new).encode())
        c=build.base.carrier_compile.compile_carrier(folder,cfg)
        maptext=(folder/build.UNIT/'build/Probe64.map').read_text()
        entries=build.base.b.b.b.map_entries(maptext,c);names={q['symbol']:q['address']for q in entries}
        symbols=build.code_symbols(maptext,c,'GroupProducer74',allow_methods=True)
        label='GroupProducer74.TGroupView.RebuildEnemies';va=build.read('targets.json')[label];at=names[label]
        code,cg=build.bound(c,at,symbols[at]['upper_bound'],names['System.@HandleFinally'])
        raw,ng=build.bound(n,va,next(q['end']for q in index['snapshot']['functions']if q['ea']==va),0x404d1c)
        assert len(code)==len(raw)==390 and not cg['frames']and not ng['frames']
        bindings={names[k]:v for k,v in build.read('targets.json').items()if k in names}
        try:build.base.p.prove_body(code,at,c,raw,va,n,bindings,finally_handlers=[0x404d1c])
        except ValueError as error:
            assert 'non_address_bytes_differ'in str(error),str(error)
        else:raise AssertionError('Packed local lane alignment mismatch incorrectly accepted')
        return dict(case='fresh_compiled_packed_lane_alignment_mismatch',rejected=True,bytes=390,reason='non_address_bytes_differ')
    finally:shutil.rmtree(folder)


def inputs():
    old = D/'experiments/render-settings-62/inputs-sha256.json'
    result = json.loads(old.read_bytes())
    for path, expected in result.items(): assert sha((D/path).read_bytes()) == expected, 'Historical input changed: '+path
    result[old.relative_to(D).as_posix()] = sha(old.read_bytes())
    for p in list(EXP.glob('*.py')) + [EXP/x for x in ['api.json', 'reused.json', 'targets.json', 'layouts.json', 'globals.json', 'units.json', 'class-refs.json', 'edit-demo.json']]:
        result[p.relative_to(D).as_posix()] = sha(p.read_bytes())
    for p in [D/'experiments/scene-profiles-62/mapped_fixture.py',D/'experiments/regex-62/bitset_finally.py',D/'experiments/render-settings-62/native_bounds.py',D/'toolchain/c3/camera_contract.py']:
        result[p.relative_to(D).as_posix()]=sha(p.read_bytes())
    return dict(sorted(result.items()))


def produce():
    r, c, n, index, names, bindings, out, cfg = build.run()
    try:
        prepare(r, c, n, index, names)
        extra_negative=predicate_negative(out,cfg,n,index)
        r.update(schema=1, module=build.MODULE, accepted_count=len(r['functions']),
                 indexed_bytes=sum(q['indexed_bytes'] for q in r['functions']),
                 full_native_bytes=sum(q['size'] for q in r['functions']),
                 outside_index_bytes=sum(q['outside_index_bytes'] for q in r['functions']), sources=sources(),
                 negative_checks=negatives(c, n, r['functions'], names, bindings, r['globals'], index)+[extra_negative],
                 fixture=fixture.run(out, cfg, build.base.carrier_compile.compile_carrier),
                 source_edit_demonstration=json.loads((EXP/'edit-demo.json').read_bytes()) if (EXP/'edit-demo.json').exists() else None)
        return r, n
    finally:
        shutil.rmtree(out)


def install(r, n, update=False):
    assert all(q['status']=='full_pascal_exact'for q in r['functions'])
    path = D/'recovered/project.json'; m = json.loads(path.read_bytes())
    functions = [dict(name=q['name'], map_symbol=q['map_symbol'], unit=q['map_symbol'].split('.')[0], va=q['va'], size=q['size'], indexed_bytes=q['indexed_bytes'],
                      file_offset=n.get_offset_from_rva(q['va']-n.OPTIONAL_HEADER.ImageBase), baseline_sha256=q['native_sha256'],
                      instructions=len(q['instruction_sizes']), link_proof=link_proof(q)) for q in r['functions']]
    expected = dict(copy.deepcopy(m['pascal']), module=build.MODULE, origin='recovered_pascal', compiler_profile=build.base.carrier_compile.PROFILE,
                    source_directory=build.UNIT, entry_point='Probe64.dpr', output_image='Probe64.dll', functions=functions,
                    sources=[dict(path=k, sha256=v) for k,v in sorted(r['sources'].items())])
    layers = [q for q in m['pascal_layers'] if q.get('module') == build.MODULE]
    if update:
        assert len(layers)<=1
        m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]
        m['pascal_layers'].append(expected); path.write_bytes((json.dumps(m, indent=2)+'\n').encode())
    else: assert layers == [json.loads(ENC(expected))]


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--draft', action='store_true'); ap.add_argument('--freeze', action='store_true'); ap.add_argument('--install', action='store_true'); a = ap.parse_args()
    if not (a.draft or a.freeze): assert json.loads((EXP/'inputs-sha256.json').read_bytes()) == inputs()
    r, n = produce()
    if a.draft:
        (ROOT/'.local/verified-producer74-draft.json').write_bytes(ENC(r))
        if a.install: install(r, n, True)
        return
    assert r['source_edit_demonstration'] is not None
    install(r, n)
    if a.freeze:
        assert not (EXP/'proof.json').exists(); (EXP/'proof.json').write_bytes(ENC(r)); (EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
    else: assert json.loads((EXP/'proof.json').read_bytes()) == json.loads(ENC(r))
    print(json.dumps(dict(functions=len(r['functions']), indexed_bytes=r['indexed_bytes'], negative_checks=len(r['negative_checks']), CPU=r['fixture']['checks'])), flush=True)


if __name__ == '__main__': main()
