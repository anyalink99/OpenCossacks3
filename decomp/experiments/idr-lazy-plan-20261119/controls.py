"""Archive controls for strict/fallback IDR, retained menu calls and lazy constructor proofs."""
from contextlib import ExitStack,redirect_stdout
from hashlib import sha256
import io
import json
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from unittest.mock import patch

from measure import HERE,ROOT,bench,implementation,prior,snapshot
from recovery_supplemental_idr import GitMapReader,SupplementalMaps

shared = bench.shared
MENU = (('fast-vcl-129/native-identities.map','de140d95209f6c22926d232dea8d8aa9ac95851fb6a73785ce9dcfb02b8a8d19'),
        ('terra-vcl-20261116-c/native-idr-evidence.map','f2daeadfba6f0e14b9c603408a42297545c4c14f147fdeca0e740369a4eb3e06'))


def verdict(fn):
    try:
        return dict(value=fn())
    except (ValueError,KeyError,AssertionError) as exc:
        return dict(error=type(exc).__name__,message=str(exc))


def idr_controls(pre,queue,c,tmp):
    path = pre.EXP/MENU[0][0]
    raw = path.read_bytes()
    changed = tmp/'same-length.map'
    changed.write_bytes(raw[:-1]+bytes([raw[-1]^1]))
    stamp = path.stat()
    os.utime(changed,ns=(stamp.st_atime_ns,stamp.st_mtime_ns))
    assert changed.stat().st_size==stamp.st_size and changed.stat().st_mtime_ns==stamp.st_mtime_ns
    store = SupplementalMaps(c.idr)
    strict = store.lookup(pre.EXP,MENU)
    pins = pre.read(pre.EXP/'vcl-dialog-flags-main-instance-20261119/inputs-sha256.json')
    all_maps = [(n,pins['experiments/'+n]) for n in queue.MAPS]
    expected = store.lookup(pre.EXP,all_maps,git_fallback=True)
    read = Path.read_bytes
    with patch.object(Path,'read_bytes',lambda p:read(changed if p==path else p)):
        refusal = verdict(lambda:store.lookup(pre.EXP,MENU))
        assert refusal.get('message')=='Supplemental IDR changed'
        # Actual git show is used and verified even if the same pin was warmed locally.
        fallback = store.lookup(pre.EXP,all_maps,git_fallback=True)
        assert dict(fallback)==dict(expected)
        with patch.object(subprocess,'check_output',return_value=b'wrong Git bytes'):
            bad_git = verdict(lambda:store.lookup(pre.EXP,all_maps,git_fallback=True))
            assert bad_git.get('message')=='Unverified IDR '+MENU[0][0]
    assert dict(store.lookup(pre.EXP,MENU))==dict(strict)
    fixture = tmp/'case.map'
    fixture.write_bytes(b'0001:001 Foo_00000010\n0001:002 fOO_00000011\n0001:003 FOO_00000010\n')
    digest = sha256(fixture.read_bytes()).hexdigest()
    test = SupplementalMaps({'foo':{9},'untouched':{8}})
    merged = test.lookup(tmp,[(fixture.name,digest)])
    assert dict(merged)=={'foo':{9,16,17},'untouched':{8}}
    assert verdict(lambda:merged['absent'])['error']=='KeyError'
    assert test.lookup(tmp,[(fixture.name,digest)],git_fallback=True)['absent']==set()
    assert test.base=={'foo':{9},'untouched':{8}}
    with ExitStack() as resources:
        git = GitMapReader(ROOT,resources)
        assert git(path)==raw
        assert 'error' in verdict(lambda:git(path.parent/'not-in-this-commit.map'))
        assert 'error' in verdict(lambda:git(path.parent))
        assert git(path)==raw  # a rejected tree response must leave the next blob frame intact
    return dict(strict=refusal,git_refusal=bad_git,fallback_names=len(expected),menu_names=len(strict),
                duplicate_case_owners=sorted(merged['foo']),base_preserved=True)


def flip(image,va,mask=1):
    from recovery_pe_index import load_indexed_pe
    raw = bytearray(image.__data__)
    raw[image.get_offset_from_rva(va-image.OPTIONAL_HEADER.ImageBase)] ^= mask
    return load_indexed_pe(bytes(raw))


def witnesses(mode,base):
    pre,family,queue = implementation(mode,base)
    from recovery_pe_index import load_indexed_pe
    c = pre.Carrier(shared.CARRIER,shared.RECEIPT)
    bodies = pre.bodies_of(shared.read(shared.ARCHIVE)['families'])
    wanted = {(b['compiled'],b['native']) for r in bodies for b in r['bindings']}
    e = family.FamilyEvidence(c)
    base_pairs,prepared,plan = c.plan(bodies,e)
    early = dict(base=sorted(base_pairs.items()),prepared=sorted(prepared.items()),providers=e.results)
    w = queue.Witnesses(c)
    providers = {name:list(w.get(name)) for name in queue.JOBS}
    def lazy(row):
        args = (c,row,e.code)
        if mode=='both': args += (e.class_cell,e.constructor_rows)
        return family.lazy_storage(*args)
    rows = {r['symbol']:lazy(r) for r in bodies}
    body = next(r for r in bodies if r['symbol']=='Controls.RegisterDockSite')
    bindings = rows[body['symbol']]
    (slot,_va,_),(cell,ncell,_),(ctor,nctor,_) = bindings
    dll,native = c.images
    ca, = c.mapped[1,body['symbol'].casefold()]
    ins = pre.v.decode(pre.v.image_bytes(dll,ca,body['size']),ca)
    call, = [i for i in ins if i.bytes[:1]==b'\xe8' and i.operands[0].imm==ctor]
    load, = [i for i in ins if i.bytes[:1]==b'\xa1' and int.from_bytes(i.bytes[1:],'little')==cell]
    vmt = pre.v.scene.pointer(dll,cell)
    native_vmt = pre.v.scene.pointer(native,ncell)
    cases = {}
    def try_image(name,image):
        with patch.object(c,'images',(image,native)):
            result = verdict(lambda:lazy(body))
        assert result=={'value':[]},(name,result)
        cases[name]=result
    try_image('constructor_target',flip(dll,call.address+1))
    try_image('VMT_self',flip(dll,vmt-76))
    try_image('class_size',flip(dll,vmt-40))
    copy = load_indexed_pe(bytes(dll.__data__))
    assert copy._c3_relocation_types[load.address+1]==3
    copy._c3_relocation_types[load.address+1]=0
    try_image('HIGHLOW',copy)
    name, = [n for n in e.code[ctor] if n.endswith('.create') and c.mapped[1,n]=={ctor}]
    with patch.dict(c.idr,{name:{nctor,nctor+1}}):
        cases['ambiguous_ctor']=verdict(lambda:lazy(body))
    assert cases['ambiguous_ctor']=={'value':[]}
    # The selected constructor may have an independent IDR identity. Ensure that a
    # historical declaration, when present, is still checked on every warm lookup.
    historical = dict(kind='historical_explicit_ABI',symbol=name,va=nctor,file='test-declaration')
    with patch.object(c,'frozen',dict(c.frozen,native_boundaries=[historical])):
        fresh = family.FamilyEvidence(c)
        def abi_trial():
            args=(c,body,fresh.code)
            if mode=='both': args+=(fresh.class_cell,fresh.constructor_rows)
            return family.lazy_storage(*args)
        with patch.object(pre.v,'verify_historical',return_value=None) as verified:
            assert abi_trial()==bindings and verified.call_count==1
        with patch.object(pre.v,'verify_historical',side_effect=ValueError('Changed test ABI declaration')):
            cases['historical_refused']=verdict(abi_trial)
            assert cases['historical_refused'].get('message')=='Changed test ABI declaration'
    # Warm the decoder, replace just its on-disk metadata snapshot, then restore.
    meta_path = pre.v.D/'reference/delphi_metadata.json'
    meta = json.loads(meta_path.read_bytes())
    owner, = [r for r in meta['classes'] if r['vmt']==native_vmt]
    meta['classes'].append(owner)
    changed_meta = json.dumps(meta).encode()
    read = Path.read_bytes
    with patch.object(Path,'read_bytes',lambda p:changed_meta if p==meta_path else read(p)):
        cases['duplicate_owner']=verdict(lambda:lazy(body))
        assert cases['duplicate_owner']=={'value':[]}
    assert lazy(body)==bindings
    menu = e.menu_dependencies()
    for symbol,offset in [('Menus.TMenuItem.GetParentMenu',0),('Windows.HiWord',0),('Menus.TMenu.FindItem',0x13)]:
        addr, = c.mapped[1,symbol.casefold()]
        with patch.object(c,'images',(flip(dll,addr+offset),native)):
            result = verdict(e.menu_dependencies)
        assert 'error' in result,(symbol,result)
        cases[symbol]=result
    assert e.menu_dependencies()==menu
    sites={}
    for row in bodies:
        facts=rows[row['symbol']]
        if not facts: continue
        key=row['symbol'].casefold()
        positions=[]
        for image,(start,),target in zip(c.images,(c.mapped[1,key],c.idr[key]),facts[2][:2]):
            code=pre.v.decode(pre.v.image_bytes(image,start,row['size']),start)
            hits=[i.address for i in code if i.bytes[:1]==b'\xe8' and i.operands[0].imm==target]
            assert hits
            positions.append(hits)
        sites[row['symbol']]=positions
    return dict(early=early,providers=providers,lazy=rows,menu=menu,cases=cases,sites=sites)


def isolation(mode,base):
    pre,family,queue = implementation(mode,base)
    menu = family.FamilyEvidence.menu_dependencies
    path = pre.EXP/MENU[0][0]
    read = Path.read_bytes
    def rejected(e):
        with patch.object(Path,'read_bytes',lambda p:b'bad local menu map' if p==path else read(p)):
            return menu(e)
    from recovery import main
    stream = io.StringIO()
    with patch.object(family.FamilyEvidence,'menu_dependencies',rejected),redirect_stdout(stream):
        assert main(shared.command([]))==2
    r = prior['normalized'](json.loads(stream.getvalue()))
    assert {'provider':'retained_menu_calls','error':'Supplemental IDR changed'} in r['unresolved_providers']
    expected=bench.references()[1]
    proofs = r['queue']['attempts']
    assert all(expected[a['symbol']]==a['proof_sha256'] for a in proofs)
    return dict(plan=prior['sha'](r),accepted=len(proofs),gaps=r['unresolved_providers'],
                waiting=len(r['queue']['remaining']),ineligible=len(r['ineligible']))


def late_git(base):
    pre,_,queue=implementation('both',base)
    from recovery import main
    path=pre.EXP/MENU[0][0]
    get,read,head=queue.Witnesses.get,Path.read_bytes,GitMapReader.__call__
    outputs=[]
    for corrupt_blob in (False,True):
        def late(w,job):
            if job!='version':
                yield from get(w,job)
                return
            def blob(reader,p):
                return b'wrong bytes' if corrupt_blob and p==path else head(reader,p)
            with patch.object(Path,'read_bytes',lambda p:b'changed between providers' if p==path else read(p)), \
                    patch.object(GitMapReader,'__call__',blob):
                yield from get(w,job)
        stream=io.StringIO()
        with patch.object(queue.Witnesses,'get',late),redirect_stdout(stream):
            assert main(shared.command([]))==2
        r=prior['normalized'](json.loads(stream.getvalue()))
        wanted=bench.references()[1]
        assert all(a['proof_sha256']==wanted[a['symbol']] for a in r['queue']['attempts'])
        errors={e['provider']:e['error'] for e in r['queue']['providers'] if 'error' in e}
        if corrupt_blob: assert errors=={'version':'Unverified IDR '+MENU[0][0]}
        else: assert prior['sha'](r)==json.loads((HERE.parent/'controls-proof-files-20261119/controls.json').read_bytes())['cli']['queue']['plan_sha256']
        outputs.append(dict(matches=len(r['queue']['attempts']),errors=errors,plan_sha256=prior['sha'](r)))
    return outputs


def main():
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp=Path(directory)
        snapshot(tmp)
        a,b = (witnesses(mode,tmp) for mode in ('base','both'))
        assert a==b
        isolated = [isolation(mode,tmp) for mode in ('base','both')]
        assert isolated[0]==isolated[1]
        pre,_,q=implementation('both',tmp)
        c=pre.Carrier(shared.CARRIER,shared.RECEIPT)
        checks=idr_controls(pre,q,c,tmp)
        return dict(idr=checks,cases=b['cases'],menu=b['menu'],isolation=isolated[0],late_git=late_git(tmp),
                    constructor_call_sites=b['sites'],
                    early_sha256=prior['sha'](b['early']),prepared=len(b['early']['prepared']),
                    providers={k:dict(rows=len(v),sha256=prior['sha'](v)) for k,v in b['providers'].items()},
                    constructors={k:v for k,v in b['lazy'].items() if v},candidates=len(b['lazy']))


if __name__=='__main__':
    (HERE/'controls.json').write_text(json.dumps(main(),indent=2)+'\n',encoding='utf-8')
