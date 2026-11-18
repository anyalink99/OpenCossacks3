"""Replay the original 14 ActionFamily probe targets from inventoried DLLs without Delphi."""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import subprocess
import sys

from call_bindings import requests, resolve
from run import ROOT, D, digest, read, require

EXP = D/'experiments/action-family-20261118'
LOCAL = ROOT/'.local/action-family-milestone'
SHAS = '0123456789abcdef'


def checked(path,expected):
    data = path.read_bytes()
    require(hashlib.sha256(data).hexdigest()==expected,'Digest mismatch: '+str(path))
    return data


def historical(head,path):
    return subprocess.check_output(['git','cat-file','blob',head+':'+path],cwd=ROOT)


def helper():
    sys.path.insert(0,str(EXP))
    spec = importlib.util.spec_from_file_location('action_verify',EXP/'verify.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    require(module.inputs()==read(EXP/'inputs-sha256.json'),'Action verifier inputs changed')
    return module


def replay_carrier(v,folder,record,targets,ledger,reports,native,index,oracle,pilot):
    build = v.build
    from address_link import LinkFailure
    files = {p:checked(folder/p,entry['sha256']) for p,entry in record['files'].items()}
    paths = {p:s for p,s in record['files'].items() if p.endswith(('.pas','.dpr'))}
    sources = {p:s['sha256'] for p,s in paths.items()}
    require(all(sources.get(p)==h for p,h in build.sources().items()),'Archived compiled sources differ')
    dll = build.UNIT+'/build/ActionFamily.dll'
    map_file = build.UNIT+'/build/ActionFamily.map'
    compiled = build.b.base.p.load_pe(files[dll])
    text = files[map_file].decode('cp1252')
    entries = build.b.base.b.b.b.map_entries(text,compiled)
    names = {e['symbol']:e['address'] for e in entries}
    bounds = build.code_symbols(text,compiled,'Classes',allow_methods=True)
    terminals,_ = build.b.terminals(compiled,native,names)
    fin = names['System.@HandleFinally']
    def bounded(pe,at,upper,profile,is_native):
        if profile=='constructor':
            ctor = (0x4048ec,0x404944) if is_native else (names['System.@ClassCreate'],names['System.@AfterConstruction'])
            return build.b.ctor.constructor_body(pe,at,upper,ctor)
        return build.b.prior.managed.bounded(pe,at,upper,0x404d1c if is_native else fin)
    graphs, bodies = {}, {}
    for _,method,va,upper,profile in targets:
        symbol = 'Classes.'+method
        at = names[symbol]
        require({e['address'] for e in entries if e['symbol']==symbol}=={at},'Ambiguous caller '+symbol)
        code,cg = bounded(compiled,at,bounds[at]['upper_bound'],profile,False)
        raw,ng = bounded(native,va,upper,profile,True)
        graphs[symbol]=cg,ng
        bodies[symbol]=at,code,va,raw

    def link(at,code,va,raw,bindings):
        patches=build.prove_body(code,at,compiled,raw,va,native,bindings,finally_handlers=(0x404d1c,))
        proof=dict(schema=1,compiled_va=at,native_va=va,size=len(raw),patches=patches,
                   compiled_sha256=build.sha(code),native_sha256=build.sha(raw),
                   instruction_sizes=[i.size for i in build.decode(code,at)],compiled_finally_handlers=[fin])
        require(build.replay_link(code,at,compiled,va,proof)==raw,'Full replay differs')
        return patches

    def callee(at,row,bindings):
        unit=row['symbol'].partition('.')[0]
        cb=build.code_symbols(text,compiled,unit,allow_methods=True).get(at)
        chunks=index['ranges'].get(str(row['va']),{}).get('chunks',[])
        if not cb or row.get('profile')!='ordinary' or len(chunks)!=1 or chunks[0]['start']!=row['va']:
            return False
        try:
            code,_=bounded(compiled,at,cb['upper_bound'],'ordinary',False)
            raw,_=bounded(native,row['va'],chunks[0]['end'],'ordinary',True)
            if raw.hex()!=row['native']:
                return False
            link(at,code,row['va'],raw,bindings)
        except (ValueError,AssertionError):
            return False
        return True
    deps=requests(bodies,compiled,native)
    additions,decisions=resolve(deps,entries,terminals,ledger,reports,sources,
                                lambda va,size:build.image_bytes(native,va,size),callee,source_units=('classes.pas',))
    def attempt(known):
        bindings = dict(terminals)
        bindings.update(known)
        passed,refused={},{}
        for symbol,(at,code,va,raw) in bodies.items():
            try:
                patches=link(at,code,va,raw,bindings)
            except LinkFailure as exc:
                refused[symbol]=str(exc)
                continue
            cg,ng=graphs[symbol]
            passed[symbol]=dict(symbol=symbol,compiled_va=at,va=va,code=code.hex(),native=raw.hex(),
                                size=len(raw),graph=cg,native_graph=ng,patches=patches)
            # The historical harness only made an intra-carrier entry available after strict replay.
            require(at not in bindings or bindings[at]==va,'Conflicting caller entry')
            bindings[at]=va
        return passed,refused
    # Control reproduces the original Classes-only binding scope; the extra
    # replayed-callee route is applied to precisely the same saved DLL/MAP.
    same_source={r['compiled']:r['native'] for r in decisions if r.get('basis')=='same_unit_source_unique_map'}
    old,blocked=attempt(same_source)
    new,open_calls=attempt(additions)
    # The two later reports grade results only. No witness above is derived from either.
    def compare(rows,reference):
        expected={r['symbol']:r for r in reference['functions']}
        for symbol,computed in rows.items():
            require(all(expected[symbol][k]==value for k,value in computed.items()),'Frozen body mismatch: '+symbol)
    compare(old,pilot)
    require(set(old)=={r['symbol'] for r in pilot['functions']} and
            blocked=={r['symbol']:r['error'] for r in pilot['deferred']},'Historical outcome differs')
    compare(new,oracle)
    # The original ABI/layout and ownership contracts need all 15 installed rows.
    # Retain the three other frozen rows only for this independent post-replay check.
    audit=json.loads(json.dumps(oracle))
    audit['layout']=json.loads(files['inspection.json'])
    for row in audit['functions']:
        if row['symbol'] in new:
            row.update(new[row['symbol']])
    v.source_audit(audit['functions'])
    v.contracts(audit,compiled,native,names,index)
    v.install(audit,native,False)
    require(json.loads(build.ENC(audit))==oracle,'Frozen ABI/layout/ownership audit differs')
    return dict(archive=record['archive'],dll=record['files'][dll]['sha256'],map=record['files'][map_file]['sha256'],
                sources=sources,call_pairs=decisions,before=dict(passed=len(old),bytes=sum(r['size'] for r in old.values()),refused=blocked),
                after=dict(passed=len(new),bytes=sum(r['size'] for r in new.values()),refused=open_calls),
                newly_passing=sorted(new.keys()-old.keys()),compiler_launches=0)


def study(archives):
    result_commit='91e37f2d'
    for name in ('journal.jsonl','artifact-inventory.json'):
        path=EXP/name
        # These are Git text files. Windows checkouts may expand LF to CRLF.
        blob=historical(result_commit,path.relative_to(ROOT).as_posix())
        require(path.read_bytes().replace(b'\r\n',b'\n')==blob.replace(b'\r\n',b'\n'),
                'Changed archived milestone input: '+name)
    journal=[json.loads(line) for line in (EXP/'journal.jsonl').read_bytes().splitlines()]
    head=journal[0]['environment']['start_head']
    require(len(head)==40 and all(c in SHAS for c in head),'Expected full historical commit')
    ledger_raw=historical(head,'recovery/accepted.json')
    require(hashlib.sha256(ledger_raw).hexdigest()==journal[0]['ledger_sha256'],'Historical ledger differs')
    ledger=json.loads(ledger_raw)
    reports={p:json.loads(historical(head,p)) for p in [
        'decomp/experiments/fast-classes-103/proof.json','decomp/experiments/fast-sysutils-106/proof.json']}
    def guard(event,details):
        if event in ('subprocess.Popen','os.system','os.spawn','os.posix_spawn'):
            raise RuntimeError('Child process forbidden during archived replay')
    sys.addaudithook(guard)
    v=helper()
    b=v.build
    native=b.b.base.p.load_pe(checked(D/'game/cossacks.exe',ledger['binary_sha256']))
    index=json.loads(checked(D/'reference/native_ranges.json',ledger['index_sha256']))
    inventory=read(EXP/'artifact-inventory.json')
    _,second,third,fourth,acceptance=inventory
    claim=read(LOCAL/'claim.json')
    initials={r['va']:r['ranges'] for r in claim['targets']}
    targets=[t for t in b.TARGETS if t[2] in initials]
    require(len(targets)==len(initials)==14 and all(initials[t[2]]==[[t[2],t[3]]] for t in targets),'Original workload differs')
    pilot=json.loads(checked(archives/third['archive']/'proof.json',third['files']['proof.json']['sha256']))
    results=[replay_carrier(v,archives/r['archive'],r,targets,ledger,reports,native,index,read(EXP/'proof.json'),pilot)
             for r in (second,third)]
    require(results[0]['sources']==results[1]['sources'],'Carrier inputs changed between probes')
    runs=[r for r in journal if r['event']=='run-start' and r['kind']=='proof']
    ends={r['id']:r for r in journal if r['event']=='run-end'}
    require(ends[runs[1]['id']]['exit_code']==1 and ends[runs[2]['id']]['exit_code']==0 and
            runs[1]['command_sha256']==runs[2]['command_sha256'],'Probe sequence differs')
    delphi_logs=[p for r in (second,third) for p in r['files'] if p.endswith('/compiler.log')]
    require(len(delphi_logs)==2 and all(b'Borland Delphi' in checked(archives/r['archive']/p,r['files'][p]['sha256'])
            for r,p in zip((second,third),delphi_logs)),'Missing compiler execution')
    scope_extension=read(LOCAL/'notification-claim.json')
    require(ends[runs[2]['id']]['utc']<scope_extension['created_at']<runs[3]['utc'] and
            [r['va'] for r in scope_extension['targets']]==[0x42e490],'Notification claim chronology differs')
    raw_log=(LOCAL/'probe-03.log').read_text()
    observed=json.loads(raw_log.splitlines()[0])
    require(observed['matched']==len(pilot['functions']) and observed['bytes']==sum(r['size'] for r in pilot['functions'])
            and observed['deferred']==pilot['deferred'] and claim['id'] in raw_log,'Third probe log differs')
    first=inventory[0]
    dpr=b.UNIT+'/ActionFamily.dpr'
    require(first['files'][dpr]!=second['files'][dpr],'Expected changed build input in second probe')
    return dict(selection_commit=head,ledger_sha256=journal[0]['ledger_sha256'],archives=results,
                avoidable_compiler_runs=[dict(run_id=runs[2]['id'],probe=3,earlier_archive=second['archive'],
                                              later_archive=third['archive'],journal_start=runs[2]['seq'],
                                              journal_end=ends[runs[2]['id']]['seq'])],
                initial_exploratory_compilations=4,source_credit=0,journal_sha256=digest(EXP/'journal.jsonl'),
                inventory_sha256=digest(EXP/'artifact-inventory.json'),probe_log_sha256=digest(LOCAL/'probe-03.log'),
                new_scope_claim=scope_extension['id'],
                excluded=['1: initial build','2: changed DPR','4: new FreeNotification proof scope',
                          'acceptance and checkpoint executions'])


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives',type=Path,default=LOCAL)
    parser.add_argument('--output',type=Path)
    args=parser.parse_args()
    result=study(args.archives)
    if args.output:
        args.output.write_bytes((json.dumps(result,indent=2)+'\n').encode())
    print(json.dumps([dict(archive=a['archive'],before=a['before'],after=a['after']) for a in result['archives']]))
