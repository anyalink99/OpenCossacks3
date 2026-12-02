"""Discovery prover: compile lifted units into one probe library and run the strict prove_body on each.

    python tools/d7_lifter/probe.py LIFTED.json            (run with the recovery venv Python)

Writes proved-<TAG><name> and errs-<TAG><name> into LIFT_OUT (default: current directory).
Env: OUTTAG, PRECHECK_ONLY=1 (compile check only), DBG=KEY,... (dump compiled/native disassembly).
     TOOLCHAIN=delphi71 compiles with the Delphi 7.1 Update set (toolchain71.py; default delphi70).
A pass here is discovery evidence only; source credit needs the packaged experiment's own
build.py/verify.py, a shared claim and the ledger (see README.md).

Rules wave of 2026-11-30 (owner-approved prover rules, each a new SHA-pinned module in decomp/toolchain/c3; the round
build gets the same branches from tools/d7_lifter/rules_wave.py). The accepted paths run first; a new rule is tried only
where they refuse for the reason that rule addresses (a rule that does not apply leaves the accepted refusal):
  bounds step (bound2):  the frame-aware walk refuses an instruction -> d7-frames-opcodes-v1, an fs: access it does not
                         know -> d7-basm-seh-bounds-v1; the BASM walk refuses a conditional external jump ->
                         d7-basm-condjump-bounds-v1, an opcode -> d7-basm-opcodes-v1, a segment -> d7-frames-opcodes-v1,
                         then d7-basm-seh-bounds-v1; outermost: unrelocated image-range immediates / loop* ->
                         d7-plain-imm-*-bounds-v1, alignment filler between BASM chunks -> d7-basm-align-pad-v1. Both
                         walks must use the same profile (a plain-imm walk may meet the accepted walk on the other side:
                         an image-range constant lies in one image's address range only);
  threadvars:            a body whose units declare a bound threadvar is proved by d7-threadvar-tls-v1 / -except-v1
                         first (the receipt carries the compiled offsets' witness), whatever this link set's offsets;
  after the accepted except and case profiles refuse: exception frames d7-except-opcodes-v1, d7-except-combo-v1,
                         -combo-jmp-v1; case tables d7-guarded-case-opcodes-v1; BASM jump tables / computed jumps
                         d7-basm-indirect-v1, then d7-basm-indirect-condjump-v1; inline data d7-basm-inline-data-v1,
                         then d7-basm-inline-data-loop-v1; threadvars in inline-data bodies d7-threadvar-tls-inline-data-v1;
  operand binders:       d7-data-refs-v1 last on every paired extent (reported as binding_profile/data_refs).

Rules wave 2 of 2026-11-30 (RULES2, owner-approved; same composition rule):
  binders after d7-data-refs-v1 on every paired extent (reported as rules2_bindings): TC<slot> class references in
                         esi/edi/ebp (d7-vmt-anyreg-v1), indexed displacements below a 1-based dep_ array
                         (d7-array-low-bound-v1), @InitWideStrings tables (d7-initwidestrings-v1), dep_ fields past the
                         256-byte span cap within the variable's MAP extent (d7-dep-span-extent-v1); typed dep_ spans
                         for the exception profiles, which take no spans parameter (d7-except-spans-v1);
  after the exception profiles refuse: pushad/popad/cpuid in an exception frame (d7-except-opcodes-v2);
  bounds step:           `cmc` in a frame-aware body the frames-opcodes walk refuses for it (d7-frames-cmc-v1);
  after the BASM indirect profiles refuse: indirect calls only with pushed in-body labels (d7-basm-indirect-call-v1),
                         dead code in jump-table bodies: NOP runs of any length, the dead end-RET after a trailing
                         table, unreachable code right after a computed jump (d7-basm-indirect-dead-v1); an in-body
                         computed store ladder `lea r,[r*2+L]; jmp r` (d7-basm-indirect-ladder-v1).

Rules wave 3 of 2026-11-30 (RULES3, owner-approved; same composition rule):
  after the exception profiles refuse: a try block ending in Break/Continue/Exit whose dead normal unlink has no jmp
                         before the handler thunk (d7-except-dead-unlink-v1);
  bounds step:           where the align-pad walk refuses unowned bytes, an unreachable statement right after a loop
                         back edge (d7-dead-statement-v1: its own proof and replay);
  unresolved image immediate: an in-body asm label used as an immediate (exception descriptor), walked as an entry
                         with its handler thunk's continuation (d7-basm-label-entry-v1);
  selected by the item (`profile`, never tried on a refusal): the assembler's dead end-RET after a BASM tail transfer
                         (d7-basm-dead-end-ret-v1; its build branch and installer replay: rules wave 4).

Rules wave 4 (RULES4, owner-approved; same composition rule):
  selected by the item (`profile`, never tried on a refusal): the assembler's dead end-RET after a final computed
                         `jmp reg` on the BASM indirect walk, no jump table (d7-basm-indirect-dead-end-ret-v1; IdWinSock2
                         stubs). The other RULES4 rules are packaging/build rules (d7-ret-tail-v1, index-split-v1, source
                         extension v1): the probe proves those bodies as before.

NEST (wave 8, candidate; same composition rule):
  binder on every paired extent of the exception profiles (except_prove, combo): the class cell of a typed handler table
                         (`on E: TC<cell> do`) binds to the native cell at the same body offset (d7-catch-class-v1,
                         decomp/toolchain/c3/d7_catch_class.py); the run's catch bindings are written to catch-<TAG><name>.
  Nested routines need no rule: dcc32 lists them without unit prefix, the MAP reader adds the owning unit, so an item's
  symbol is `Unit.Nested` (round 329 TextLineWidth, round 254 WrapSizeVert); a bare `Nested` symbol is a KeyError.

TOOLS (wave 10, 2026-12-02; same composition rule):
  a BASM body with bound threadvars that the accepted paths and the label-entry rule refuse: the RTL's exception
                         dispatchers (label entries with the @HandleFinally continuation, computed jumps into the
                         exception descriptor, procedure-variable calls, explicit FS and threadvar accesses), proved and
                         replayed by d7-rtl-except-handler-v1 (decomp/toolchain/c3/d7_rtl_except_handler.py).

TOOLS2 (wave 10, 2026-12-02; same composition rule):
  after every accepted exception profile refuses (EXCEPT_MODULES, then the rules-wave exception profiles): early finally
                         transitions together with the compiler's unreachable DoneExcept completion after a handler
                         that leaves with Break/Exit (d7-except-compiler-tail-dead-done-v1, XTDD_MODULES:
                         decomp/toolchain/c3/d7_except_tail_dead_done.py, the pinned v4 walk/link with the pinned
                         dead-tail admission, no new admission; proved by except_prove with the same binders).

PROG (wave 10, 2026-12-02): program carrier. Items with `program` (their `text` is the whole .dpr, `unit` = the program
                         name) are compiled as that real `program` (<name>.dpr -> <name>.exe) instead of the GameProbe
                         library; one program per run, every item of the run belongs to it. Its routines and its
                         `Finalization` are proved on the ordinary paths; the main block (`<Program>.<Program>`, the PE
                         entry point, item `profile` d7-program-block-v1, `native_finalization`) by d7_program_block
                         (terminal call @Halt0, InitTable operand, entry points; its own strict proof and replay, the
                         receipts in program-receipts-<TAG><name>). No result cache for program runs.
"""
import importlib.util,json,re,shutil,sys,tempfile,os
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2];D=ROOT/'decomp';E=D/'experiments';HERE=Path(os.environ.get('LIFT_OUT','.')).resolve()
spec=importlib.util.spec_from_file_location('_b65',E/'script-object-api-65/build.py');base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)
from graph_link import code_symbols as _code_symbols_slow
from graph_link import LinkFailure as _LinkFailure, map_entries as base_map_entries
import bisect as _bisect
_CS={}
def code_symbols(text,pe,unit,allow_methods=False):
    """graph_link.code_symbols with the MAP parsed once per (text, image): the same contributions,
    points and entry filter, grouped by unit (a batch of N units no longer scans the MAP N times)."""
    key=(id(text),id(pe))
    if key not in _CS:
        section=next(s_ for s_ in pe.sections if s_.Characteristics & 0x20)
        base=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress
        contrib={};points=set()
        for line in text.splitlines():
            mm=re.match(r'\s*0001:([0-9a-fA-F]{8})\s+(.*)',line)
            if not mm:continue
            off=int(mm[1],16);words=mm[2].split()
            if len(words)>1 and any(w.startswith('M=') for w in words):
                owner=next(w[2:] for w in words if w.startswith('M='))
                contrib.setdefault(owner.lower(),[]).append((base+off,base+off+int(words[0],16)))
            elif len(words)==1:points.add(base+off)
        rows={}
        for row in base_map_entries(text,pe):
            if row['segment']==1 and '.' in row['symbol']:
                rows.setdefault(row['symbol'].split('.',1)[0].lower(),[]).append(row)
        _CS.clear();_CS[key]=(contrib,sorted(points),rows)
    contrib,points,rows=_CS[key]
    cs=contrib.get(unit.lower(),[]);result={}
    pat=r'[A-Za-z_][A-Za-z_0-9]*(?:\.[A-Za-z_][A-Za-z_0-9]*)*' if allow_methods else r'[A-Za-z_][A-Za-z_0-9]*'
    for row in rows.get(unit.lower(),[]):
        name=row['symbol'][len(unit)+1:]
        if name.lower()==unit.lower() or not re.fullmatch(pat,name):continue
        address=row['address'];owners=[(lo,hi) for lo,hi in cs if lo<=address<hi]
        if len(owners)!=1 or address in result:raise _LinkFailure('ambiguous_compiled_body_ownership',name)
        j=_bisect.bisect_right(points,address)
        upper=min([owners[0][1]]+([points[j]] if j<len(points) and points[j]<owners[0][1] else []))
        result[address]={'name':name,'va':address,'upper_bound':upper}
    return result
SRCP=Path(sys.argv[1]).resolve();gen=json.loads(SRCP.read_bytes())
out=Path(tempfile.mkdtemp(prefix='g1-',dir=ROOT/'.local'));U='pascal-game-probe'
NL='\n'
import d7_tls_link as _tls
def _tls_decl(items):
    """{Unit.Var: native VA} of the items' bound threadvars (dep_ names or item binds on a threadvar): d7-threadvar-tls-v1."""
    d={}
    for g in items:
        for q,v in _tls.declared_threadvars({g['unit']:g['text'],**g.get('extra',{})},g.get('binds',{})).items():
            assert d.setdefault(q,v)==v,q
    return d
def write(items):
    shutil.rmtree(out/U,ignore_errors=True);(out/U).mkdir()
    if PROGRAM:
        # PROG: the carrier is the items' own program (one .dpr text) and its companion units
        (out/U/(PROGRAM+'.dpr')).write_text(items[0]['text'],encoding='latin-1')
        for g in items:
            for u_,t_ in g.get('extra',{}).items():(out/U/(u_+'.pas')).write_text(t_,encoding='latin-1')
        return
    for g in items:
        (out/U/(g['unit']+'.pas')).write_text(g['text'],encoding='latin-1')
        for u_,t_ in g.get('extra',{}).items():(out/U/(u_+'.pas')).write_text(t_,encoding='latin-1')
    keep=[f"  Keep[{i}] := @{g['unit']}.{g['keep'][1:]};" for i,g in enumerate(items)]
    # classes tested only by `is` keep their VMT (else the linker resolves the reference to PtrToNil)
    for g in items:
        for c_ in g.get('keep_classes',[]):keep.append(f"  Keep[{len(keep)}] := Pointer({g['unit']}.{c_});")
    # threadvar identities (d7-threadvar-tls-v1): TlsWitness<j>[0] := @Unit.Var for every bound threadvar; declaring
    # units not yet in the uses clause are appended at its end (already linked before the program, layout unchanged)
    _tu=[g['unit'] for g in items];_decl=_tls_decl(items);_wd,_wb=_tls.witness_source(sorted(_decl))
    for q in sorted(_decl):
        if q.rsplit('.',1)[0] not in _tu:_tu.append(q.rsplit('.',1)[0])
    (out/U/'GameProbe.dpr').write_text('library GameProbe;'+NL+'uses '+(','+NL).join(_tu)+';'+NL+f'var Keep: array[0..{len(keep)-1}] of Pointer;'+NL+(_wd+NL if _wd else '')+'begin'+NL+NL.join(keep)+NL+(_wb+NL if _wb else '')+'end.'+NL)
# PROG: a run whose items carry `program` compiles that program (all items one program, one .dpr text)
PROGRAM={g.get('program') for g in gen}
if len(PROGRAM)!=1 or (PROGRAM!={None} and len({g['text'] for g in gen})!=1):raise SystemExit('probe: program items must form a whole run of one program text')
PROGRAM=next(iter(PROGRAM))
if PROGRAM and any(g['unit']!=PROGRAM for g in gen):raise SystemExit('probe: the unit of a program item is the program')
n,index,m,pins=base.base.p.inputs();cfg=base.settings(m);cfg.update(source_directory=U,entry_point=(PROGRAM or 'GameProbe')+'.dpr',output_image=(PROGRAM+'.exe' if PROGRAM else 'GameProbe.dll'))
# TOOLCHAIN=delphi71: compile with the Delphi 7.1 Update set (tools/d7_lifter/toolchain71.py) instead of Delphi 7.0
TOOLCHAIN=os.environ.get('TOOLCHAIN','delphi70')
if TOOLCHAIN=='delphi71':
    sys.path.insert(0,str(ROOT/'tools/d7_lifter'));import toolchain71;cfg=toolchain71.delphi71(cfg)
elif TOOLCHAIN!='delphi70':raise SystemExit('TOOLCHAIN must be delphi70 or delphi71')
items=list(gen);dropped=[]
# Result cache: a unit's probe result is a function of its text, companions, bindings and this
# prover; keyed by their hash (PROBE_CACHE=0 disables). Discovery only, like everything here.
import hashlib
# bump when what the prover accepts changes (bindings, bounds, profiles), not for speed-ups
_PV='probe-cache-v28:tools2-20261202'
CACHE=ROOT/'.local/probe-cache-v1';CACHE.mkdir(parents=True,exist_ok=True)
def ckey(g):return hashlib.sha256(json.dumps(([_PV] if TOOLCHAIN=='delphi70' else [_PV,TOOLCHAIN])+[g['key'],g['size'],g['symbol'],g['text'],g.get('extra',{}),g.get('binds',{}),g.get('keep_classes',[])],sort_keys=True).encode()).hexdigest()
BYUNIT={g['unit']:g for g in items};CACHED=[]
if os.environ.get('PROBE_CACHE','1')=='1' and not PROGRAM:
    _fresh=[]
    for g in items:
        f=CACHE/(ckey(g)+'.json')
        if f.is_file():CACHED.append(json.loads(f.read_text()))
        else:_fresh.append(g)
    items=_fresh
print('cache hits',len(CACHED),'fresh',len(items),flush=True)
def store(r):
    g=BYUNIT.get(r['unit'])
    if g is None or r.get('error')=='library compile' or PROGRAM:return  # dropped with another unit: not its own result
    f=CACHE/(ckey(g)+'.json');t=f.with_suffix('.tmp%d'%os.getpid());t.write_text(json.dumps(r));os.replace(t,f)
def finish(res):
    for r in res:store(r)
    allr=res+CACHED
    ok=[r for r in allr if r['ok']];print('OK',len(ok),sum(r['size'] for r in ok),'of',len(gen))
    (HERE/('proved-'+os.environ.get('OUTTAG','')+SRCP.name)).write_text(json.dumps(dict(results=allr,dropped=dropped),indent=0))
    if globals().get('_CATCH'):
        # NEST: the catch-class bindings of this run (d7-catch-class-v1), for pack/review
        (HERE/('catch-'+os.environ.get('OUTTAG','')+SRCP.name)).write_text(json.dumps(dict(profile=_catch.PROFILE,cells={'%08X'%k:'%08X'%v for k,v in _CATCH.items()}),indent=0))
    if globals().get('_PROGRC'):(HERE/('program-receipts-'+os.environ.get('OUTTAG','')+SRCP.name)).write_text(json.dumps({'%08X'%k:v for k,v in _PROGRC.items()},indent=0))
    if globals().get('_RC'):(HERE/('tls-receipts-'+os.environ.get('OUTTAG','')+SRCP.name)).write_text(json.dumps({'%08X'%k:v for k,v in _RC.items()},indent=0,default=str))

ERRS=[];COMPILE_FAIL=[]
def precheck(items):
    """Compile every unit alone (fast DCU build) and drop the ones that do not compile."""
    import subprocess
    d=out/'pre';shutil.rmtree(d,ignore_errors=True);d.mkdir()
    ext='.dpr' if PROGRAM else '.pas'  # PROG: a program item compiles as its .dpr
    for g in items:
        (d/(g['unit']+ext)).write_text(g['text'],encoding='latin-1')
        for u_,t_ in g.get('extra',{}).items():(d/(u_+'.pas')).write_text(t_,encoding='latin-1')
    keep=[]
    for g in items:
        r=subprocess.run([cfg['compiler'],'-Q','-U'+cfg['library_directory'],'-N'+str(d),'-E'+str(d),'-$O+','-$R-','-$Q-','-$B-','-$C-',g['unit']+ext],cwd=d,capture_output=True,text=True,errors='replace')
        if r.returncode==0:keep.append(g)
        else:
            dropped.append(g['unit']);ERRS.append(next((l for l in r.stdout.splitlines() if 'Error' in l),'?'))
            COMPILE_FAIL.append(dict(va=int(g['key'],16),key=g['key'],unit=g['unit'],ok=False,error='compile: '+ERRS[-1][:160]))
    return keep
items=precheck(items)
print('precheck kept',len(items),'of',len(gen),flush=True)
(HERE/('errs-'+os.environ.get('OUTTAG','')+SRCP.name)).write_text(json.dumps(ERRS))
if os.environ.get('PRECHECK_ONLY'): sys.exit(0)
if not items:
    finish(COMPILE_FAIL);sys.exit(0)
import collections as _c
print(_c.Counter(re.sub(r'GB\w+\.pas\(\d+\) ','',e)[:70] for e in ERRS).most_common(8))
while True:
    write(items)
    try:cc=base.base.carrier_compile.compile_carrier(out,cfg);break
    except RuntimeError as e:
        bad=re.search(r"Could not compile used unit '(\w+)\.pas'",str(e)) or re.search(r"(GB[0-9A-F]{8})\.pas\(\d+\) Error",str(e))
        print('drop',bad.group(1),flush=True)
        if os.environ.get('SHOWERR') and len(dropped)<4: print([l for l in str(e).splitlines() if 'Error' in l][:3]);dropped.append(bad.group(1));items=[g for g in items if g['unit']!=bad.group(1)]
text=(out/U/('build/'+(PROGRAM or 'GameProbe')+'.map')).read_text();entries=base.base.b.b.b.map_entries(text,cc);names={}
for q in entries:names.setdefault(q['symbol'],q['address'])
_pub=dict((nm,int(off,16)) for off,nm in re.findall(r'^ 0001:([0-9A-F]{8})\s+(\S+)\s*$',text,re.M))
_cal=[(names[k]-v) for k,v in _pub.items() if k in names]
if _cal:
    _base=max(set(_cal),key=_cal.count)
    for k,v in _pub.items():names.setdefault(k,v+_base)
bind={names['System.@HandleFinally']:0x404d1c}
sys.path.insert(0,str(ROOT/'tools'))
from recovery_scan_inputs import names_and_bounds
# the frozen IDR map swaps the Initialize*/AddRef* record/array helpers and leaves _FinalizeArray unnamed: apply the
# checked RTL identity revision (tools/d7_lifter/rtl_identity.py)
import rtl_identity as _rtl
_ids=_rtl.apply(names_and_bounds()[0])
for q in entries:
    if q['segment']==1 and (q['symbol'].startswith('System.') or q['symbol'].startswith('@')):
        v=_ids.get(('system.'+q['symbol'] if q['symbol'].startswith('@') else q['symbol']).casefold(),set())
        if len(v)==1:bind.setdefault(q['address'],next(iter(v)))
for q in entries:
    mm=re.match(r'[\w.]+\.dep_([0-9A-F]{8})$',q['symbol'],re.I)
    if mm:bind[q['address']]=int(mm.group(1),16)
# an overloaded stock routine (several MAP entries under one name, e.g. SysUtils.Format) binds only to the one compiled
# overload whose instruction stream matches the native routine (tools/d7_lifter/overloads.py), as the round build does
import overloads as _ovl
_many={}
for q in entries:_many.setdefault(q['symbol'],set()).add(q['address'])
TLSDECL=_tls_decl(items)
for g in items:
    for s,v in g.get('binds',{}).items():
        if s in TLSDECL:continue  # a threadvar: bound through the TLS witness below (d7-threadvar-tls-v1)
        if len(_many.get(s,()))>1:
            a=_ovl.pick(cc,n,entries,sorted(_many[s]),v)
            assert a is not None,('overload not resolved by body',s)
            assert bind.setdefault(a,v)==v,s
        else:
            assert bind.setdefault(names[s],v)==v,s
_TLS={}
if TLSDECL:
    # SysInit.@GetTls is the native 00407D4C (IDR identity and bytes), and each bound threadvar's compiled TLS offset
    # comes from its carrier witness (d7_tls_link)
    _gt=names[_tls.GETTLS_SYMBOL];_tls.gettls_identity(cc,_gt,n,_ids)
    assert bind.setdefault(_gt,_tls.GETTLS_NATIVE)==_tls.GETTLS_NATIVE
    _TLS=_tls.bind_threadvars(cc,text,n,TLSDECL,[_gt])
    print('tls',{hex(k):(v['symbol'],hex(v['native_offset'])) for k,v in _TLS.items()},flush=True)
import d7_frames_bounds_v3 as frames  # v3: constructor flag test within the first 64 bytes
# interior fields of dep_ globals: typed-symbol spans for the prover (tools/d7_lifter/dep_spans.py)
from dep_spans import dep_spans as _dep_spans
SPANS=_dep_spans(entries)
import d7_literal_objects as _lobj
import d7_typeinfo_objects_v3 as _tiobj  # v3: class, interface and method-pointer kinds, nesting depth 12
# compiler data the MAP does not name (TypeInfo v4 incl. TC<slot> classes, stock class refs, post-body pool '' / GUID,
# local typed constants, resource-string import tables): d7-data-refs-v1, the last binder on every paired extent
import d7_data_refs as _dref
_DLAYOUT=_dref.Layout(text,cc);_DREF={}
def dref_bindings(at,code,va,raw,unit):
    if len(code)==len(raw):
        _DREF.setdefault(va,{}).update(_dref.bindings(cc,at,code,n,va,raw,bind,_DLAYOUT,unit))
        rules2_bindings(at,code,va,raw)
# rules wave 2 (RULES2): binders after d7-data-refs-v1 on every paired extent, each recorded with its profile
import d7_vmt_anyreg as _vany, d7_array_low_bound as _alow, d7_initwidestrings as _iws, d7_except_spans as _xspans
import d7_dep_span_extent as _sext
_ALOW_EXTENTS=_alow.extents(entries);_R2={}
def rules2_bindings(at,code,va,raw):
    if len(code)!=len(raw):return
    rec=_R2.setdefault(va,{})
    for k,v in _vany.bindings(cc,at,code,n,va,raw,bind).items():rec[k]=dict(native_va=v[0],kind='class_ref_'+v[1],profile=_vany.PROFILE)
    for k,v in _alow.bindings(cc,at,code,n,va,raw,bind,_ALOW_EXTENTS).items():rec[k]=dict(native_va=v['native_va'],kind=v['kind'],profile=_alow.PROFILE)
    for k,v in _iws.bindings(cc,at,code,n,va,raw,bind,names.get(_iws.SYMBOL)).items():rec[k]=dict(native_va=v['native_va'],kind=v['kind'],profile=_iws.PROFILE)
    for k,v in _sext.bindings(cc,at,code,n,va,raw,bind,_ALOW_EXTENTS).items():rec[k]=dict(native_va=v['native_va'],kind=v['kind'],profile=_sext.PROFILE)
def except_spans(at,code,va,raw):
    # rules wave 2: typed dep_ spans for the exception profiles, which take no spans parameter (d7-except-spans-v1)
    for k,v in _xspans.bindings(cc,at,code,n,va,raw,bind,SPANS).items():_R2.setdefault(va,{})[k]=dict(native_va=v['native_va'],kind=v['kind'],profile=_xspans.PROFILE)

from address_link import image_bytes as _ib, relocation_types as _rt
_NREL=None
def counter_binding(cc,at,code,n,va,raw,bind,symbol):
    """Unit Finalization bodies: bind the compiled unit init counter (inc dword ptr [X]) to the
    native counter in the same instruction, when the native target lies outside code sections."""
    _u,_,_n=symbol.rpartition('.')
    if not (_n=='Finalization' or _u==_n):return
    from address_link import decode as _dec
    ci=_dec(code,at);ni=_dec(raw,va)
    for a,b in zip(ci,ni):
        if a.mnemonic==b.mnemonic and a.mnemonic in ('inc','sub') and a.op_str.startswith('dword ptr [0x') and b.op_str.startswith('dword ptr [0x'):
            ct=int(re.search(r'\[(0x[0-9a-f]+)\]',a.op_str)[1],16);nt=int(re.search(r'\[(0x[0-9a-f]+)\]',b.op_str)[1],16)
            sec=n.get_section_by_rva(nt-n.OPTIONAL_HEADER.ImageBase)
            if sec is not None and not sec.Characteristics&0x20000000:
                bind.setdefault(ct,nt)
            return

def literal_bindings(cc,at,code,n,va,raw,bind):
    """Bind compiled AnsiString literal operands to the native literal at the same field, after
    checking both literal records (refcount -1, length, characters, #0) byte for byte."""
    global _NREL
    if _NREL is None:_NREL=set(_rt(n))
    crel=set(_rt(cc))
    for off in range(len(raw)-3):
        if va+off not in _NREL or at+off not in crel:continue
        nt=int.from_bytes(raw[off:off+4],'little');ct=int.from_bytes(code[off:off+4],'little')
        try:
            if int.from_bytes(_ib(n,nt-8,4),'little')!=0xffffffff:continue
            ln=int.from_bytes(_ib(n,nt-4,4),'little')
            if not 0<ln<4096:continue
            if _ib(n,nt-8,ln+9)!=_ib(cc,ct-8,ln+9):continue
        except Exception:continue
        bind.setdefault(ct,nt)
def pchar_bindings(cc,at,code,n,va,raw,bind):
    """PChar literals after the body: a compiled operand binds to the native operand at the same field when both
    targets lie at the same distance past their body end (under 4096 bytes) and both NUL-terminated strings, terminator
    included, are identical (the round rule add_pchar_rule does the same)."""
    global _NREL
    if _NREL is None:_NREL=set(_rt(n))
    crel=set(_rt(cc))
    for off in range(len(raw)-3):
        if va+off not in _NREL or at+off not in crel:continue
        nt=int.from_bytes(raw[off:off+4],'little');ct=int.from_bytes(code[off:off+4],'little')
        dn,dc=nt-(va+len(raw)),ct-(at+len(code))
        if not(0<=dn<4096 and dn==dc):continue
        try:nb,cb=_ib(n,nt,256),_ib(cc,ct,256)
        except Exception:continue
        e=nb.find(bytes(1))
        if e<=0 or nb[:e+1]!=cb[:e+1]:continue
        bind.setdefault(ct,nt)
def cell_bindings(cc,at,code,n,va,raw,bind):
    """Imported-data cells ({$G+}): bind a compiled cell operand to the native cell operand at the
    same offset, after checking that both are relocated DATA dwords whose relocated values are
    the addresses of a variable pair already bound from the MAP (compiled dep_V -> native V)."""
    global _NREL
    if _NREL is None:_NREL=set(_rt(n))
    crel=set(_rt(cc))
    sec=lambda pe_,a:(lambda s:s.Name.rstrip(bytes(1)) if s else None)(pe_.get_section_by_rva(a-pe_.OPTIONAL_HEADER.ImageBase))
    for off in range(len(raw)-3):
        if va+off not in _NREL or at+off not in crel:continue
        nt=int.from_bytes(raw[off:off+4],'little');ct=int.from_bytes(code[off:off+4],'little')
        if sec(n,nt)!=b'DATA' or sec(cc,ct)!=b'DATA' or nt not in _NREL or ct not in crel:continue
        try:nv=int.from_bytes(_ib(n,nt,4),'little');cv=int.from_bytes(_ib(cc,ct,4),'little')
        except Exception:continue
        if cv in bind and bind[cv]==nv and sec(n,nv) in (b'DATA',b'BSS'):
            assert bind.setdefault(ct,nt)==nt,('cell bound twice',hex(ct))
def float_bindings(cc,at,code,n,va,raw,bind):
    """Float constants: bind the memory operand of a compiled x87 instruction to the native operand
    of the same instruction when both lie in a code section and hold the same 4/8/10 bytes."""
    from address_link import decode as _dec
    W={'dword':4,'qword':8,'tbyte':10,'xword':10}
    for a,b in zip(_dec(code,at),_dec(raw,va)):
        if a.mnemonic!=b.mnemonic or not a.mnemonic.startswith('f'):continue
        ma=re.fullmatch(r'(dword|qword|tbyte|xword) ptr \[(0x[0-9a-f]+)\]',a.op_str);mb=re.fullmatch(r'(dword|qword|tbyte|xword) ptr \[(0x[0-9a-f]+)\]',b.op_str)
        if not ma or not mb or ma[1]!=mb[1]:continue
        ct,nt=int(ma[2],16),int(mb[2],16);w=W[ma[1]]
        cs=cc.get_section_by_rva(ct-cc.OPTIONAL_HEADER.ImageBase);ns=n.get_section_by_rva(nt-n.OPTIONAL_HEADER.ImageBase)
        if cs is None or ns is None or not cs.Characteristics&0x20000000 or not ns.Characteristics&0x20000000:continue
        try:
            if _ib(cc,ct,w)!=_ib(n,nt,w):continue
        except Exception:continue
        bind.setdefault(ct,nt)
def vmt_bindings(cc,at,code,n,va,raw,bind):
    """`X is T`: bind a compiled VMT self-pointer operand to the native one of the same instruction.
    Both addresses must lie in a code section and hold their own address + 76 (vmtSelfPtr), and
    the compiled class must be named TC<native slot> (its ShortString name at VMT - 44)."""
    from address_link import decode as _dec
    import struct as _s
    for a,b in zip(_dec(code,at),_dec(raw,va)):
        if a.mnemonic!=b.mnemonic or a.mnemonic!='mov':continue
        ma=re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]',a.op_str);mb=re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]',b.op_str)
        if not ma or not mb or ma[1]!=mb[1]:continue
        ct,nt=int(ma[2],16),int(mb[2],16)
        try:
            cs=cc.get_section_by_rva(ct-cc.OPTIONAL_HEADER.ImageBase);ns=n.get_section_by_rva(nt-n.OPTIONAL_HEADER.ImageBase)
            if cs is None or ns is None or not cs.Characteristics&0x20000000 or not ns.Characteristics&0x20000000:continue
            if _s.unpack('<I',_ib(cc,ct,4))[0]!=ct+76 or _s.unpack('<I',_ib(n,nt,4))[0]!=nt+76:continue
            np_=_s.unpack('<I',_ib(cc,ct+76-44,4))[0];nm=_ib(cc,np_,1+_ib(cc,np_,1)[0])[1:]
        except Exception:continue
        if nm!=('TC%08X'%nt).encode():continue
        assert bind.setdefault(ct,nt)==nt,('vmt bound twice',hex(ct))
def typeinfo_bindings(cc,at,code,n,va,raw,bind):
    """TypeInfo(AnsiString) cells: bind `mov r, [cell]` pairs whose cells lie in a code section, hold
    their own address + 4 and precede the record 0Ah, 06h 'String' (as round 41's build.py)."""
    from address_link import decode as _dec
    for a,b in zip(_dec(code,at),_dec(raw,va)):
        if a.mnemonic!='mov' or b.mnemonic!='mov':continue
        ma=re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]',a.op_str);mb=re.fullmatch(r'(e[a-d]x), dword ptr \[(0x[0-9a-f]+)\]',b.op_str)
        if not ma or not mb or ma[1]!=mb[1]:continue
        ct,nt=int(ma[2],16),int(mb[2],16)
        try:
            ok=all(pe.get_section_by_rva(x-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x20000000 and int.from_bytes(_ib(pe,x,4),'little')==x+4 and _ib(pe,x+4,8)==bytes([10,6])+b'String' for pe,x in ((cc,ct),(n,nt)))
        except Exception:continue
        if ok:assert bind.setdefault(ct,nt)==nt,('typeinfo bound twice',hex(ct))
def tconst_bindings(cc,at,code,n,va,raw,bind):
    """Typed constants: bind the memory operand of a compiled non-x87 instruction to the native operand
    of the same instruction when the native constant lies in a code section, the compiled one in an
    initialized section of the probe image, and both hold the same bytes (operand width)."""
    from address_link import decode as _dec
    W={'dword':4,'word':2,'byte':1}
    for a,b in zip(_dec(code,at),_dec(raw,va)):
        if a.mnemonic!=b.mnemonic or a.mnemonic.startswith('f'):continue
        ma=re.search(r'(dword|word|byte) ptr \[(0x[0-9a-f]+)\]',a.op_str);mb=re.search(r'(dword|word|byte) ptr \[(0x[0-9a-f]+)\]',b.op_str)
        if not ma or not mb or ma[1]!=mb[1] or a.op_str.replace(ma[2],'A')!=b.op_str.replace(mb[2],'A'):continue
        ct,nt=int(ma[2],16),int(mb[2],16);w=W[ma[1]]
        if ct in bind:continue
        ns=n.get_section_by_rva(nt-n.OPTIONAL_HEADER.ImageBase);cs=cc.get_section_by_rva(ct-cc.OPTIONAL_HEADER.ImageBase)
        if ns is None or cs is None or not ns.Characteristics&0x20000000 or cs.Characteristics&0x80:continue  # native in code; compiled initialized
        try:
            if _ib(cc,ct,w)!=_ib(n,nt,w):continue
        except Exception:continue
        bind[ct]=nt
import d7_large_bounds as _large
import d7_cmc_bounds as _cmc
import d7_btr_bounds as _btr
import d7_near_finally_link as _near
import d7_import_thunk_link as _thunk
_NEAR=set()
def _bound2_core(pe,at,up,h):
    try:return base.bound(pe,at,up,h)[0]
    except Exception as e:
        # bodies over the frozen walk's resource limits (8 KB / 4096 instructions), or with a movsb record-copy tail:
        # the same frozen proof under d7-large-body-bounds-v1
        # a finally block whose handler thunk jumps back with a near jmp (cleanup > 127 bytes back): d7-near-finally-v1
        if any(k in str(e) for k in _near.ERRORS):
            try:r=_near.bounded(pe,at,up,h)[0]
            except Exception as en:
                if 'frame' not in str(en):raise
                r=_near.bounded_frames(pe,at,up,(h,))[0]  # several finally frames
            _NEAR.add(at);return r
        if any(k in str(e) for k in _large.ERRORS):
            try:return _large.bounded(pe,at,up,h)[0]
            except Exception as e2:
                # `cmc` (Boolean->ByteBool compare): the same bounds with cmc admitted, d7-large-body-cmc-bounds-v1
                if any(k in str(e2) for k in _cmc.ERRORS):
                    try:return _cmc.bounded(pe,at,up,h)[0]
                    except Exception as e4:
                        # `btr` (Exclude on a set): d7-large-body-btr-bounds-v1
                        if not any(k in str(e4) for k in _btr.ERRORS):raise
                        return _btr.bounded(pe,at,up,h)[0]
                if 'frame' not in str(e2):raise
                e=e2  # several finally frames: the frame-aware walks below
        # calls through a relocated absolute procedure variable (`call dword ptr [abs]`): the frame-aware walk admits them
        if 'unreachable' not in str(e) and 'segment' not in str(e) and 'seh' not in str(e).lower() and 'frame' not in str(e) and 'indirect_jump_or_call' not in str(e) and 'unique_unlink' not in str(e):raise
        try:return frames.bounded(pe,at,up,(h,))[0]
        except Exception as e3:
            # several finally frames, one with a near back jmp in its handler thunk: d7-near-finally-v1
            if not any(k in str(e3) for k in _near.FRAMES_ERRORS):raise
            r=_near.bounded_frames(pe,at,up,(h,))[0];_NEAR.add(at);return r
import d7_basm_bounds as _basm
import d7_basm_condjump_bounds as _condj
import d7_basm_seh_bounds as _seh
import d7_opcodes_bounds as _opb, d7_opcodes_frames as _opf
import d7_frames_cmc as _fcmc  # rules wave 2
import d7_plain_imm_bounds as _pi, d7_plain_imm_align_pad as _pad
import d7_dead_statement as _dead  # rules wave 3
# rules wave 2026-11-30: the new bounds profile a walk used, per image and body start ({(id(pe), at): profile}); the
# proof step requires the same one on both sides (the round build asserts nprofile == cprofile)
_BP={}
def _bound2_basm(pe,at,up,h):
    # BASM bodies (source since 2026-11-28): the assembler instruction set, string instructions and tail jumps, when
    # every Pascal bounds profile refuses the body for one of those reasons (d7-basm-bounds-v1)
    try:return _bound2_core(pe,at,up,h)
    except Exception as e:
        # bt/bts/btr, movsb/movsw, int3, fnclex, SSE logic in a frame-aware body: d7-frames-opcodes-v1 (d7_opcodes)
        if 'graph_instruction_not_supported' in str(e):
            try:r=_opf.bounded(pe,at,up,(h,))[0];_BP[(id(pe),at)]=_opf.PROFILE;return r
            except Exception as eo:
                # rules wave 2: `cmc` in a frame-aware body (d7-frames-cmc-v1); else the frames-opcodes refusal
                if not any(k in str(eo) for k in _fcmc.ERRORS):raise
                try:r=_fcmc.bounded(pe,at,up,(h,))[0]
                except Exception:raise eo
                _BP[(id(pe),at)]=_fcmc.PROFILE;return r
        # explicit fs: SEH-chain/TIB accesses of BASM bodies refused by the frame-aware walk (unrecognized_segment_reference):
        # d7-basm-seh-bounds-v1; not this rule: the refusal stays the frame walk's own
        if 'unrecognized_segment' in str(e):
            try:r=_seh.bounded(pe,at,up,h)[0]
            except Exception:raise e
            _BP[(id(pe),at)]=_seh.PROFILE;return r
        if not any(k in str(e) for k in ('opcode','external_jump','unregistered_segment')):raise
        try:return _basm.bounded(pe,at,up,h)[0]
        except Exception as e2:
            # a BASM conditional jump into another routine's entry (JE _LStrAsg, JL TBits.Error): d7-basm-condjump-bounds-v1
            if any(k in str(e2) for k in _condj.ERRORS):
                r=_condj.bounded(pe,at,up,h)[0];_BP[(id(pe),at)]=_condj.PROFILE;return r
            # int3 (asm int 3 end) and the other d7_opcodes instructions in an ordinary body: d7-basm-opcodes-v1
            if 'opcode' in str(e2):
                r=_opb.bounded(pe,at,up,h)[0];_BP[(id(pe),at)]=_opb.PROFILE;return r
            if not any(k in str(e2) for k in ('unregistered_segment',)+_seh.ERRORS):raise
            # a segment the BASM walk does not register: a record copy ending in movsb/movsw in a constructor or finally
            # frame (d7-frames-opcodes-v1), else explicit fs: SEH-chain/TIB accesses of a BASM body (d7-basm-seh-bounds-v1)
            try:
                r=_opf.bounded(pe,at,up,(h,))[0];_BP[(id(pe),at)]=_opf.PROFILE;return r
            except Exception as e3:
                try:r=_seh.bounded(pe,at,up,h)[0]
                except Exception:raise e3
                _BP[(id(pe),at)]=_seh.PROFILE;return r
def bound2(pe,at,up,h):
    # plain constants inside the image address range and loop* as a branch (d7-plain-imm-*-bounds-v1), alignment
    # padding between BASM code chunks (d7-basm-align-pad-v1), when the walks above refuse the body for that reason;
    # not these rules: the refusal stays the walks' own
    try:return _bound2_basm(pe,at,up,h)
    except Exception as e:
        if any(k in str(e) for k in _pi.ERRORS):
            try:code,prof,_=_pi.bounded_any(pe,at,up,h)
            except Exception:raise e
            _BP[(id(pe),at)]=prof;return code
        if any(k in str(e) for k in _pad.ERRORS):
            try:code,_=_pad.bounded(pe,at,up,h)
            except Exception:
                # rules wave 3: an unreachable statement right after a loop back edge (d7-dead-statement-v1)
                try:code,_=_dead.bounded(pe,at,up,h)
                except Exception:raise e
                _BP[(id(pe),at)]=_dead.PROFILE;return code
            _BP[(id(pe),at)]=_pad.PROFILE;return code
        # rules wave 2: the `cmc` walk refusing a call through a procedure variable (`call dword ptr [abs]`, which only the
        # frame-aware walk admits): the frame-aware walk with `cmc` (d7-frames-cmc-v1), for a body that has a cmc
        if 'indirect_jump_or_call' in str(e):
            try:
                code=_fcmc.bounded(pe,at,up,(h,))[0]
                from address_link import decode as _d
                assert any(bytes(i.bytes)==_fcmc.CMC for i in _d(code,at))
            except Exception:raise e
            _BP[(id(pe),at)]=_fcmc.PROFILE;return code
        raise
NATIVE_RT={'finally':0x404D1C,'any':0x404A68,'typed':0x404B94,'done':0x404DD0,'raise':0x404D7C,'exit_finally':0x404E00}
RT_NAMES={'finally':'System.@HandleFinally','any':'System.@HandleAnyException','typed':'System.@HandleOnException','done':'System.@DoneExcept','raise':'System.@RaiseAgain','exit_finally':'System.@TryFinallyExit'}
_XSIZE={}
def _shape_diff(L,code,at,raw,va,crt):
    """DBGSHAPE=1: the differences between the compiled and native walks of one exception profile (edges, instruction
    sizes, frame states) at one extent pair, as byte offsets from the body start. Diagnostics only."""
    try:
        lb,ls,_,_=L.bounded(cc,at,at+len(code),crt);rb,rs,_,_=L.bounded(n,va,va+len(raw),NATIVE_RT)
    except Exception as e:
        print('   SHAPE',hex(va),len(code),len(raw),'walk',repr(e)[:120]);return
    out={}
    for k in set(ls)|set(rs):
        a,b=ls.get(k),rs.get(k)
        if a==b:continue
        if isinstance(a,list) and isinstance(b,list):
            sa={json.dumps(x) for x in a};sb={json.dumps(x) for x in b};out[k]=(sorted(sa-sb)[:6],sorted(sb-sa)[:6])
        else:out[k]=(str(a)[:80],str(b)[:80])
    print('   SHAPE',hex(va),len(code),len(raw),'extent_ok',lb==code and rb==raw,out)
# NEST (wave 8, d7-catch-class-v1): the class cell of a typed handler table (`on E: TC<cell> do`) binds to the
# native cell at the same body offset (d7_catch_class: both VMT self-pointer cells, TC naming, native exception class)
import d7_catch_class as _catch
import d7_except_cfg as _xcfg1, d7_except_cfg_v2 as _xcfg2, d7_except_cfg_v3 as _xcfg3
_CATCH={}
def catch_bindings(at,code,va,raw,crt,nrt):
    for k,v in _catch.bindings(cc,at,len(code),n,va,len(raw),bind,(_xcfg3,_xcfg2,_xcfg1),(crt,nrt)).items():_CATCH[k]=v
EXCEPT_MODULES=('d7_except_link','d7_except_link_v2','d7_except_link_v3','d7_except_link_v4','d7_except_procvar_link','d7_except_dead_tail_link')
def except_prove(g,at,va,up,modules=EXCEPT_MODULES):
    """Discovery: prove a body with try/except frames by the accepted d7_except_link profiles."""
    import importlib
    crt={k:names[v] for k,v in RT_NAMES.items() if v in names}
    for k,v in crt.items():bind.setdefault(v,NATIVE_RT[k])
    for m in modules:
        L=importlib.import_module(m)
        try:
            sy=code_symbols(text,cc,g['unit'],allow_methods=True);cend=sy[at]['upper_bound'] if at in sy else at+(up-va)
            cups={cend,at+(up-va)}
            if m=='d7_opcodes_except':
                # the compiled body's own closed walk may end before the MAP bound (alignment padding): its length too
                try:cups.add(at+len(L.bounded(cc,at,cend,crt)[0]))
                except Exception:pass
            for cup in sorted(cups):
                # the native extent: the index row's end, or the compiled body's length when the profile's own closed
                # walk ends the native body there (the row's tail then belongs to whatever follows)
                for nlen in sorted({up-va,cup-at}):
                    try:
                        code=_ib(cc,at,cup-at);raw=_ib(n,va,nlen)
                        # paired extents of equal length get the ordinary operand bindings (literals, cells, VMTs, ...)
                        if len(code)==len(raw):literal_bindings(cc,at,code,n,va,raw,bind);pchar_bindings(cc,at,code,n,va,raw,bind);cell_bindings(cc,at,code,n,va,raw,bind);float_bindings(cc,at,code,n,va,raw,bind);vmt_bindings(cc,at,code,n,va,raw,bind);typeinfo_bindings(cc,at,code,n,va,raw,bind);tconst_bindings(cc,at,code,n,va,raw,bind);dref_bindings(at,code,va,raw,g['unit']);except_spans(at,code,va,raw);counter_binding(cc,at,code,n,va,raw,bind,g['symbol']);catch_bindings(at,code,va,raw,crt,NATIVE_RT)
                        if os.environ.get('DBGSHAPE') and m==os.environ.get('DBGSHAPE_MODULE','d7_except_dead_tail_link'):_shape_diff(L,code,at,raw,va,crt)
                        rc=L.prove(code,at,cc,raw,va,n,bind,compiled_runtimes=crt,native_runtimes=NATIVE_RT)
                        L.replay(code,at,cc,va,rc);_XSIZE[va]=nlen;return L.PROFILE
                    except Exception as ee:
                        if os.environ.get('DBGEX'):print('  ',m,hex(cup-at),hex(nlen),repr(ee)[:160])
        except Exception as ee:
            if os.environ.get('DBGEX'):print('  import',m,repr(ee)[:160])
    return None
def except_rules_prove(g,at,va,up):
    """Rules wave: exception frames the accepted except and case profiles refuse. d7_opcodes_except
    (d7-except-opcodes-v1: the dead-tail profile with bt/bts/btr, fnclex, movsw, int3, SSE logic), then the combo
    constructs (d7-except-combo-v1, -combo-jmp-v1)."""
    return (except_prove(g,at,va,up,('d7_opcodes_except',)) or combo_prove(g,at,va,up) or except_prove(g,at,va,up,('d7_except_opcodes_v2',))
            # rules wave 3 (RULES3): the dead normal unlink of a try block ending in Break/Continue/Exit
            or except_prove(g,at,va,up,('d7_except_dead_unlink',))
            # TOOLS2 (wave 10): early finally transitions with the dead DoneExcept completion, after every accepted
            # exception profile (d7-except-compiler-tail-dead-done-v1)
            or except_prove(g,at,va,up,XTDD_MODULES))
# TOOLS2 (wave 10): the exception link modules tried only after every accepted exception profile refuses
XTDD_MODULES=('d7_except_tail_dead_done',)
# d7-except-combo-v1 (d7_except_combo): the runtime maps gain the pinned RaiseExcept / ClassCreate / AfterConstruction
# identities, and the native extent may also be the profile's own closed compiled walk when the bytes past the index
# row belong to no other index row (true extent > row); d7-except-combo-jmp-v1 also admits the dead jmp after a jmp
COMBO_RT={'raise_except':('System.@RaiseExcept',0x404D54),'class_create':('System.@ClassCreate',0x4048EC),
          'after_construction':('System.@AfterConstruction',0x404944)}
def combo_prove(g,at,va,up):
    import d7_except_combo, d7_except_combo_jmp
    for L in (d7_except_combo, d7_except_combo_jmp):
        prof=_combo_try(L,g,at,va,up)
        if prof:return prof
    return None
def _view(b,shape):
    # binding passes decode instructions: a view with the bytes outside the walked instructions (table cells, inline data,
    # padding) as nops; the proofs run on the real bytes and compare every byte
    keep=bytearray(len(b))
    for o,s in shape['instructions']:keep[o:o+s]=b'\x01'*s
    return bytes(x if keep[i] else 0x90 for i,x in enumerate(b))
def _bind_views(at,vc,va,vr,unit):
    # the full binder set of the case/inline-data/indirect/combo paths, d7-data-refs-v1 last
    for f in (literal_bindings,pchar_bindings,cell_bindings,float_bindings,vmt_bindings,typeinfo_bindings,tconst_bindings):f(cc,at,vc,n,va,vr,bind)
    _lobj.bindings(cc,at,vc,n,va,vr,bind,_NREL);_tiobj.bindings(cc,at,vc,n,va,vr,bind,_NREL);dref_bindings(at,vc,va,vr,unit)
def _combo_try(L,g,at,va,up):
    crt={k:names[v] for k,v in RT_NAMES.items() if v in names};nrt=dict(NATIVE_RT)
    for k,(s,v) in COMBO_RT.items():
        if s in names:crt[k]=names[s];nrt[k]=v
    for k,v in crt.items():bind.setdefault(v,nrt[k])
    sy=code_symbols(text,cc,g['unit'],allow_methods=True);cend=sy[at]['upper_bound'] if at in sy else at+(up-va)
    owned=[(x['start'],x['end']) for k_,r_ in index['ranges'].items() if int(k_)!=va for x in r_['chunks']]
    lens={up-va,cend-at}
    try:lens.add(len(L.bounded(cc,at,cend,crt)[0]))
    except Exception as ee:
        if os.environ.get('DBGEX'):print('  combo walk',g['key'],repr(ee)[:160])
    for nlen in sorted(lens):
        if nlen>up-va and any(x<va+nlen and va<y for x,y in owned):continue  # the tail past the row is another row's
        try:
            code=_ib(cc,at,nlen);raw=_ib(n,va,nlen)
            vc=_view(code,L.bounded(cc,at,at+nlen,crt)[1]);vr=_view(raw,L.bounded(n,va,va+nlen,nrt)[1])
            _bind_views(at,vc,va,vr,g['unit'])
            except_spans(at,vc,va,vr)  # rules wave 2 (d7-except-spans-v1)
            catch_bindings(at,code,va,raw,crt,nrt)  # NEST (d7-catch-class-v1)
            rc=L.prove(code,at,cc,raw,va,n,bind,compiled_runtimes=crt,native_runtimes=nrt)
            assert L.replay(code,at,cc,va,rc)==raw
            _XSIZE[va]=nlen;return L.PROFILE
        except Exception as ee:
            if os.environ.get('DBGEX'):print('  combo',L.PROFILE,g['key'],hex(nlen),repr(ee)[:200])
    return None
def case_prove(g,at,va,up):
    """Discovery: a body with a guarded dense case table (jmp [reg*4 + table] with the table after the code) by the
    accepted d7_case_link profile (d7-guarded-dense-case-v1). Extents come from the profile's own CFG walk."""
    import d7_case_link as C
    sy=code_symbols(text,cc,g['unit'],allow_methods=True)
    cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    try:raw,_,_,_=C.bounded(n,va,up,[0x404d1c])
    except Exception as e:
        # two-level tables (byte index table, then the jump table) or bts/btr (Include/Exclude) in a case body:
        # d7-guarded-two-level-case-v1 (d7_case_link with those admitted, beside copies and cmc)
        # (also the dead `jmp` past a case without else right after the table: case_unowned_gap, v2 of the profile)
        if 'case_table_location_or_relocation' in str(e) or 'bts' in str(e) or 'btr' in str(e) or 'case_unowned_gap' in str(e) or 'case_unregistered_segment' in str(e):
            import d7_case_byte_link_v2 as C
            try:return _case_finish(C,g,at,va,up,cu,C.bounded(n,va,up,[0x404d1c])[0])
            except Exception as e2:
                # a case table inside the body of a finally frame: d7-guarded-case-finally-v1 (table-aware frame discovery)
                if 'case_unregistered_segment' not in str(e2):raise
                import d7_case_finally_link as C
                return _case_finish(C,g,at,va,up,cu,C.bounded(n,va,up,[0x404d1c])[0])
        # inline record copies (movsd/rep movsd/movsb) in a case body: the same accepted profile admitting those copies
        if 'case_opcode' not in str(e) and 'case_unregistered_segment' not in str(e):raise
        import d7_case_record_copy as C
        try:raw,_,_,_=C.bounded(n,va,up,[0x404d1c])
        except Exception as e2:
            # `cmc` (Boolean->ByteBool) in a case body: the record-copy profile with cmc admitted
            if 'case_opcode' not in str(e2):raise
            import d7_case_cmc as C
            raw,_,_,_=C.bounded(n,va,up,[0x404d1c])
    try:return _case_finish(C,g,at,va,up,cu,raw)
    except Exception as e3:
        # the native table bytes may decode as instructions under the first profile while the compiled body's frame
        # needs the table-aware one: retry two-level v2 and the case-finally profile on both sides
        if 'case_unregistered_segment' not in str(e3) and 'case_table_location_or_relocation' not in str(e3):raise
        import d7_case_byte_link_v2 as C2, d7_case_finally_link as C3
        for CX in (C2,C3):
            try:return _case_finish(CX,g,at,va,up,cu,CX.bounded(n,va,up,[0x404d1c])[0])
            except Exception as e4:
                if CX is C3:raise
def _case_finish(C,g,at,va,up,cu,raw):
    code,cshape,_,_=C.bounded(cc,at,cu,[k for k,v in bind.items() if v==0x404d1c])
    if len(code)==len(raw):
        # the binding passes decode instructions: give them views with table cells and gaps as nops, as the round
        # build's case rule does (the proof below runs on the real bytes and compares every table cell)
        keep=bytearray(len(code))
        for o,s in cshape['instructions']:keep[o:o+s]=b'\x01'*s
        vc=bytes(x if keep[i] else 0x90 for i,x in enumerate(code));vr=bytes(x if keep[i] else 0x90 for i,x in enumerate(raw))
        for f in (literal_bindings,cell_bindings,float_bindings,vmt_bindings,typeinfo_bindings,tconst_bindings):f(cc,at,vc,n,va,vr,bind)
        _lobj.bindings(cc,at,vc,n,va,vr,bind,_NREL);_tiobj.bindings(cc,at,vc,n,va,vr,bind,_NREL);dref_bindings(at,vc,va,vr,g['unit'])
    C.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
    return C.PROFILE
import d7_opcodes_case as _opc
def opcodes_case_prove(g,at,va,up):
    """Discovery: bt/movsw/rep movsb/fnclex/int3/SSE logic in a case body, also with the table inside a finally frame:
    d7-guarded-case-opcodes-v1 (d7_opcodes_case); the native extent may run past the index row to the compiled body's
    MAP length (the walk itself ends the body)."""
    sy=code_symbols(text,cc,g['unit'],allow_methods=True);cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    for nup in sorted({up,va+(cu-at)}):
        try:
            raw=_opc.bounded(n,va,nup,[0x404d1c])[0]
            prof=_case_finish(_opc,g,at,va,nup,cu,raw);_XSIZE[va]=len(raw);return prof
        except Exception as ec:
            if os.environ.get('DBGEX'):print('  opcodes case',hex(nup-va),repr(ec)[:200])
    return None
import d7_basm_indirect_link as _bind, d7_basm_indirect_condjump as _bindc
import d7_basm_indirect_call as _bcall, d7_basm_indirect_dead as _bdead, d7_basm_indirect_ladder as _bladder  # rules wave 2
def basm_indirect_prove(g,at,va,up,BI):
    """Discovery: a hand-written BASM body with an asm jump table or computed jumps/calls that leave the routine by
    d7-basm-indirect-v1 (d7_basm_indirect_link), or with conditional jumps into other routines as well
    (d7-basm-indirect-condjump-v1). Extents come from the profile's own CFG walk on both images; the receipt is replayed
    on the compiled body."""
    from address_link import sha as _sha
    sy=code_symbols(text,cc,g['unit'],allow_methods=True)
    cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    # rules wave 2 (d7-basm-indirect-ladder-v1): the compiled walk ends where the native extent ends, so a ladder whose
    # @@Done RET is natively a separate body has its end label at the same distance in both images
    if BI is _bladder:cu=min(cu,at+(up-va))
    raw,nshape,_,_=BI.bounded(n,va,up,[0x404d1c])
    chandlers=[k for k,v in bind.items() if v==0x404d1c]
    code,cshape,cins,_=BI.bounded(cc,at,cu,chandlers)
    if len(code)==len(raw):_bind_views(at,_view(code,cshape),va,_view(raw,nshape),g['unit'])
    patches,cs,_=BI.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
    used=[h for h in chandlers if any(i.mnemonic in ('jmp','call') and i.op_str==hex(h) for i in cins)]
    receipt=dict(schema=1,cfg_profile=BI.PROFILE,compiled_va=at,native_va=va,size=len(code),compiled_sha256=_sha(code),
                 native_sha256=_sha(raw),compiled_finally_handlers=used,compiled_case_shape=cs,patches=patches)
    assert BI.replay(code,at,cc,va,json.loads(json.dumps(receipt)))==raw
    _XSIZE[va]=len(raw)
    return BI.PROFILE
import d7_basm_condjump_data as _idata, d7_basm_inline_data_loop as _idloop
def data_prove(g,at,va,up,D):
    """Discovery: a BASM body whose unreached bytes are inline data, by d7-basm-inline-data-v1 (own walk, proof and
    replay), or with loop* branches as well (d7-basm-inline-data-loop-v1). The native extent is the index row / item
    extent; the compiled one its MAP extent."""
    sy=code_symbols(text,cc,g['unit'],allow_methods=True)
    cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    raw,ns=D.bounded(n,va,up,0x404d1c)
    code,cs=D.bounded(cc,at,cu,names['System.@HandleFinally'])
    if len(code)==len(raw):_bind_views(at,_view(code,cs),va,_view(raw,ns),g['unit'])
    rc=D.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
    assert D.replay(code,at,cc,va,json.loads(json.dumps(rc)))==raw
    _XSIZE[va]=len(raw);_RECEIPT[va]=rc
    return D.PROFILE
_RECEIPT={}
def tls_prove(g,at,va,up,code,raw):
    """Discovery: a body with threadvar accesses (d7-threadvar-tls-v1 / d7-threadvar-tls-except-v1)."""
    if not _TLS:return None
    if code is not None and raw is not None and len(code)==len(raw):
        try:
            rc=_tls.prove(code,at,cc,raw,va,n,bind,_TLS,spans=SPANS,finally_handlers=[0x404d1c])
            assert _tls.replay(code,at,cc,va,rc)==raw
            _XSIZE[va]=len(raw);_RC[va]=rc;return rc['cfg_profile']
        except Exception as e:
            if os.environ.get('DBGEX'):print('  tls',repr(e)[:200])
    crt={k:names[v] for k,v in RT_NAMES.items() if v in names}
    for k,v in crt.items():bind.setdefault(v,NATIVE_RT[k])
    sy=code_symbols(text,cc,g['unit'],allow_methods=True);cend=sy[at]['upper_bound'] if at in sy else at+(up-va)
    for cup in sorted({cend,at+(up-va)}):
        for nlen in sorted({up-va,cup-at}):
            try:
                code=_ib(cc,at,cup-at);raw=_ib(n,va,nlen)
                if len(code)==len(raw):literal_bindings(cc,at,code,n,va,raw,bind);pchar_bindings(cc,at,code,n,va,raw,bind);cell_bindings(cc,at,code,n,va,raw,bind);float_bindings(cc,at,code,n,va,raw,bind);vmt_bindings(cc,at,code,n,va,raw,bind);typeinfo_bindings(cc,at,code,n,va,raw,bind);tconst_bindings(cc,at,code,n,va,raw,bind);dref_bindings(at,code,va,raw,g['unit'])
                rc=_tls.prove_except(code,at,cc,raw,va,n,bind,_TLS,compiled_runtimes=crt,native_runtimes=NATIVE_RT)
                assert _tls.replay(code,at,cc,va,rc)==raw
                _XSIZE[va]=nlen;_RC[va]=rc;return rc['cfg_profile']
            except Exception as ee:
                if os.environ.get('DBGEX'):print('  tls-except',hex(cup-at),hex(nlen),repr(ee)[:200])
    return None
_RC={}
import d7_basm_label_entry as _label  # rules wave 3
import d7_basm_dead_end_ret as _deadret  # rules wave 3 (selected by the item's profile)
import d7_basm_indirect_dead_end_ret as _bderet  # rules wave 4 (selected by the item's profile)
import d7_rtl_except_handler as _rtlx  # TOOLS (wave 10)
def label_prove(g,at,va,up):
    """Rules wave 3 (d7-basm-label-entry-v1): a BASM body with an in-body asm label used as an immediate (its exception
    descriptor), walked with the label as an entry and its handler thunk's continuation; the native extent is the item
    extent, the walk ends the body on both sides."""
    sy=code_symbols(text,cc,g['unit'],allow_methods=True)
    cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    hc=names['System.@HandleFinally']
    raw,_=_label.bounded(n,va,up,0x404d1c,_label.EXCEPT_RUNTIMES)
    code,_=_label.bounded(cc,at,cu,hc,_label.compiled_except_handlers(bind))
    if len(code)==len(raw):_bind_views(at,code,va,raw,g['unit'])
    p=_label.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c],source=g['text'],
                   routine=g['symbol'][len(g['unit'])+1:],compiled_finally=hc)
    rc=dict(cfg_profile=_label.PROFILE,compiled_except_handlers=_label.compiled_except_handlers(bind,code,at),**_proof(code,at,raw,va,p))
    assert _label.replay(code,at,cc,va,json.loads(json.dumps(rc)))==raw
    _XSIZE[va]=len(raw)
    return _label.PROFILE
def rtlx_prove(g,at,va,up):
    """TOOLS (wave 10, d7-rtl-except-handler-v1): the RTL's BASM exception dispatchers; the walk ends the body on both
    sides, the TLS displacements are bound through the carrier witness inside the profile's proof."""
    sy=code_symbols(text,cc,g['unit'],allow_methods=True)
    cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    hc=names['System.@HandleFinally']
    raw,_=_rtlx.bounded(n,va,up,0x404d1c,_rtlx.EXCEPT_RUNTIMES)
    code,_=_rtlx.bounded(cc,at,cu,hc,_rtlx.compiled_except_handlers(bind))
    if len(code)==len(raw):_bind_views(at,code,va,raw,g['unit'])
    rc=_rtlx.prove(code,at,cc,raw,va,n,bind,_TLS,spans=SPANS,source=g['text'],routine=g['symbol'][len(g['unit'])+1:],
                   compiled_finally=hc)
    assert _rtlx.replay(code,at,cc,va,json.loads(json.dumps(rc)))==raw
    _XSIZE[va]=len(raw);_RC[va]=rc
    return _rtlx.PROFILE
def _tls_item(g):
    # the item's own units declare a bound threadvar (dep_ name or item bind)
    return bool(_tls.declared_threadvars({g['unit']:g['text'],**g.get('extra',{})},g.get('binds',{})))
import d7_tls_inline_data as _tlsd
def tls_data_prove(g,at,va,up):
    """Discovery: a BASM body with inline data and threadvar accesses (_WriteSpaces): d7-threadvar-tls-inline-data-v1,
    the inline-data walk and proof on the body with its TLS displacements bound."""
    if not _TLS:return None
    sy=code_symbols(text,cc,g['unit'],allow_methods=True)
    cu=sy[at]['upper_bound'] if at in sy else at+(up-va)
    raw,ns=_tlsd.bounded(n,va,up,0x404d1c)
    code,cs=_tlsd.bounded(cc,at,cu,names['System.@HandleFinally'])
    if len(code)==len(raw):_bind_views(at,_view(code,cs),va,_view(raw,ns),g['unit'])
    rc=_tlsd.prove(code,at,cc,raw,va,n,bind,_TLS,spans=SPANS,finally_handlers=[0x404d1c])
    assert _tlsd.replay(code,at,cc,va,json.loads(json.dumps(rc)))==raw
    _XSIZE[va]=len(raw);_RC[va]=rc
    return rc['cfg_profile']
def _proof(code,at,raw,va,patches):
    # the ordinary link proof a round build records (game-template-bodies link_proof), for the replay check
    from address_link import decode as _d,sha as _s
    return dict(schema=1,native_va=va,compiled_va=at,size=len(code),compiled_sha256=_s(code),native_sha256=_s(raw),instruction_sizes=[i.size for i in _d(code,at)],patches=patches,compiled_finally_handlers=[k for k,v in bind.items() if v==0x404d1c])
def mdiff(code,at,raw,va):
    """First difference between compiled and native instructions (addresses masked), for the
    mismatch classifier (classify.py)."""
    from address_link import decode as _dec
    nm=lambda i:re.sub(r'0x[0-9a-f]{5,}','A',f'{i.mnemonic} {i.op_str}')
    C=[nm(i) for i in _dec(code,at)];N=[nm(i) for i in _dec(raw,va)]
    pc=lambda L:sum(1 for x in L[:9] if x in ('push ebx','push esi','push edi'))
    k=next((j for j,(a,b) in enumerate(zip(C,N)) if a!=b),min(len(C),len(N)))
    return dict(clen=len(C),nlen=len(N),dpush=pc(C)-pc(N),at=k,c=C[k] if k<len(C) else '',n=N[k] if k<len(N) else '',cpro=C[:12],npro=N[:12])
import os
DBG=set(os.environ.get('DBG','').split(','))
# PROG: program blocks (d7-program-block-v1) and the frozen IDR identity of the native program Finalization
import d7_program_block as _prog
_PROGRC={}
def _nfin(program):
    from recovery_scan_inputs import names_and_bounds as _nb
    return set(_nb()[0].get((program+'.Finalization').casefold(),set()))
res=[]
for g in items:
    # NEST: an item symbol the MAP lacks (e.g. a nested routine named without its unit: dcc32 lists `Inner`, the MAP
    # reader makes it `Unit.Inner`) or names at several code addresses (the round build drops ambiguous names) fails as
    # this item, not the whole run
    if g['symbol'] not in names or len(_many.get(g['symbol'],()))>1:
        res.append(dict(va=int(g['key'],16),key=g['key'],unit=g['unit'],ok=False,error=('ambiguous_symbol: ' if g['symbol'] in names else 'symbol_not_in_map: ')+g['symbol']));continue
    va=int(g['key'],16);at=names[g['symbol']];r=dict(va=va,key=g['key'],unit=g['unit']);code=raw=None;_BP.clear()
    if g.get('profile')==_prog.PROFILE:
        # PROG: the program block (d7-program-block-v1): entry points, terminal @Halt0, InitTable operand
        try:
            P=_prog.map_program(text,PROGRAM,cc);_nf=int(g['native_finalization'],16)
            assert at==P['main'],('program entry',hex(at),hex(P['main']))
            # the native Finalization is the frozen IDR identity <program>.Finalization
            assert _nfin(PROGRAM)=={_nf},('native finalization',PROGRAM,_nfin(PROGRAM))
            raw=_prog.bounded(n,va,va+g['size'],_prog.HALT0,{0x404d1c})
            code=_prog.bounded(cc,at,P['contribution'][1],names['System.@Halt0'],{names['System.@HandleFinally']})
            if len(code)==len(raw):literal_bindings(cc,at,code,n,va,raw,bind);pchar_bindings(cc,at,code,n,va,raw,bind);cell_bindings(cc,at,code,n,va,raw,bind);float_bindings(cc,at,code,n,va,raw,bind);vmt_bindings(cc,at,code,n,va,raw,bind);typeinfo_bindings(cc,at,code,n,va,raw,bind);tconst_bindings(cc,at,code,n,va,raw,bind);_lobj.bindings(cc,at,code,n,va,raw,bind,_NREL);_tiobj.bindings(cc,at,code,n,va,raw,bind,_NREL);dref_bindings(at,code,va,raw,g['unit'])
            _tp=_prog.tail_pchar_bindings(cc,at,code,n,va,raw,bind)
            rc=_prog.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c],compiled_halt0=names['System.@Halt0'],compiled_initexe=names['SysInit.@InitExe'],compiled_finalization=P['finalization'],native_finalization=_nf)
            _pp=json.loads(json.dumps(dict(cfg_profile=_prog.PROFILE,**_proof(code,at,raw,va,rc['patches']),program=dict(rc['program'],tail_pchar={'%08X'%k:'%08X'%v for k,v in _tp.items()}))))
            assert _prog.replay(code,at,cc,va,_pp)==raw
            _PROGRC[va]=_pp
            r.update(ok=True,size=len(raw),profile=_prog.PROFILE)
        except Exception as e:
            r.update(ok=False,error=repr(e)[:200])
            try:r['diff']=mdiff(code,at,raw,va)
            except Exception:pass
        res.append(r);continue
    if g.get('profile')==_thunk.PROFILE:
        # an `external` routine thunk jmp [IAT cell]: d7-import-thunk-v1 (same import in both images' directories)
        try:
            code=_ib(cc,at,6);raw=_ib(n,va,6);rc=_thunk.prove(code,at,cc,raw,va,n)
            assert _thunk.replay(code,at,cc,va,rc)==raw
            r.update(ok=True,size=6,profile=_thunk.PROFILE)
        except Exception as e:r.update(ok=False,error=repr(e)[:200])
        res.append(r);continue
    if g.get('profile')==_deadret.PROFILE:
        # rules wave 3, selected by the item: the assembler's dead end-RET after a BASM tail transfer
        # (d7-basm-dead-end-ret-v1); the native extent is the item's, the walk owns the RET as its last byte
        try:
            sy=code_symbols(text,cc,g['unit'],allow_methods=True)
            raw,_=_deadret.bounded(n,va,va+g['size'],0x404d1c)
            code,_=_deadret.bounded(cc,at,sy[at]['upper_bound'] if at in sy else at+g['size'],names['System.@HandleFinally'])
            if len(code)==len(raw):_bind_views(at,code,va,raw,g['unit'])
            p=_deadret.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
            assert _deadret.replay(code,at,cc,va,json.loads(json.dumps(dict(cfg_profile=_deadret.PROFILE,**_proof(code,at,raw,va,p)))))==raw
            r.update(ok=True,size=len(raw),profile=_deadret.PROFILE)
        except Exception as e:r.update(ok=False,error=repr(e)[:200])
        res.append(r);continue
    if g.get('profile')==_bderet.PROFILE:
        # rules wave 4, selected by the item: the dead end-RET after a final computed jmp on the BASM indirect walk
        # (d7-basm-indirect-dead-end-ret-v1); the native extent is the item's, the walk owns the RET as its last byte
        try:
            prof=basm_indirect_prove(g,at,va,va+g['size'],_bderet)
            r.update(ok=True,size=_XSIZE[va],profile=prof)
        except Exception as e:r.update(ok=False,error=repr(e)[:200])
        res.append(r);continue
    try:
        sy=code_symbols(text,cc,g['unit'],allow_methods=True)
        ch=index['ranges'].get(str(va),{}).get('chunks');up=max([q['end'] for q in ch]+[va+g['size']]) if ch else va+g['size']
        raw=bound2(n,va,up,0x404d1c);code=bound2(cc,at,sy[at]['upper_bound'] if at in sy else at+g['size'],names['System.@HandleFinally'])
        if len(code)==len(raw):literal_bindings(cc,at,code,n,va,raw,bind);pchar_bindings(cc,at,code,n,va,raw,bind);counter_binding(cc,at,code,n,va,raw,bind,g['symbol']);cell_bindings(cc,at,code,n,va,raw,bind);float_bindings(cc,at,code,n,va,raw,bind);vmt_bindings(cc,at,code,n,va,raw,bind);typeinfo_bindings(cc,at,code,n,va,raw,bind);tconst_bindings(cc,at,code,n,va,raw,bind);_lobj.bindings(cc,at,code,n,va,raw,bind,_NREL);_tiobj.bindings(cc,at,code,n,va,raw,bind,_NREL);dref_bindings(at,code,va,raw,g['unit'])
        # the bounds profile of the rules wave each walk used (None: an accepted walk); both sides must agree, except
        # that an image-range plain immediate is one only in the image whose address range holds it (the native image
        # is larger than the probe library): a plain-imm walk on one side and the accepted walk on the other, with the
        # rule's pair check over both ranges (the round build checks that the accepted walk is the same family)
        nb,cb=_BP.get((id(n),va)),_BP.get((id(cc),at))
        if (nb or cb) and nb!=cb and not (None in (nb,cb) and (nb or cb) in _pi.PROFILES):
            raise _LinkFailure('rules_bounds_profile_differs','%s %s'%(nb,cb))
        nb=nb or cb
        # a body that accesses a bound threadvar: the TLS profile, whose receipt carries the compiled offsets' witness,
        # whether or not this link set happens to give the native offsets (d7-threadvar-tls-v1)
        tprof=tls_prove(g,at,va,up,code,raw) if _TLS and _tls_item(g) else None
        try:
            if tprof:
                r.update(ok=True,size=_XSIZE.get(va,len(raw)),profile=tprof)
            elif nb==_pad.PROFILE:
                # alignment filler between BASM code chunks: the rule's own proof (asm routine, same padding) and replay
                p=_pad.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c],source=g['text'],routine=g['symbol'].split('.',1)[1])
                assert _pad.replay(code,at,cc,va,dict(cfg_profile=_pad.PROFILE,**_proof(code,at,raw,va,p)))==raw
                r.update(ok=True,size=len(raw),profile=nb)
            elif nb==_dead.PROFILE:
                # rules wave 3: dead statements after a loop back edge, the rule's own proof and replay
                p=_dead.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
                assert _dead.replay(code,at,cc,va,dict(cfg_profile=_dead.PROFILE,**_proof(code,at,raw,va,p)))==raw
                r.update(ok=True,size=len(raw),profile=nb)
            elif nb in _pi.PROFILES:
                # plain image-range immediates / loop*: the rule's pair checks, then the strict prove_body
                p=_pi.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
                assert _pi.replay(code,at,cc,va,_proof(code,at,raw,va,p))==raw
                r.update(ok=True,size=len(raw),profile=nb)
            elif nb==_seh.PROFILE:
                # BASM fs: accesses: the rule's own checks (asm routine, same FS instructions) then the strict prove_body
                try:
                    p=_seh.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c],source=g['text'],routine=g['symbol'][len(g['unit'])+1:])
                    r.update(ok=True,size=len(raw),profile=_seh.PROFILE)
                except Exception as es:
                    # not this rule (e.g. a Pascal try/except body whose frame the walk left to the exception profiles)
                    prof=except_prove(g,at,va,up) or except_rules_prove(g,at,va,up)
                    if not prof:raise
                    r.update(ok=True,size=_XSIZE.get(va,up-va),profile=prof)
            elif va in _NEAR:
                p=_near.prove_body(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
                r.update(ok=True,size=len(raw),profile=_near.PROFILE)
            else:
                p=base.base.p.prove_body(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
                r.update(ok=True,size=len(raw))
                # a bounds-only profile of the rules wave (condjump, basm/frames opcodes): ordinary row, reported for pack
                if nb:r.update(profile=nb)
        except Exception as e0:
            # try/except frames: the accepted exception link profiles (strict, with their own replay)
            if 'regex62' not in str(e0) and 'frames_' not in str(e0) and 'size' not in str(e0):raise
            prof=except_prove(g,at,va,up)
            if not prof:raise
            r.update(ok=True,size=_XSIZE.get(va,up-va),profile=prof)
    except Exception as e:
        # a body that accesses a bound threadvar: the TLS profiles first (as on the main path)
        prof=tls_prove(g,at,va,up,code,raw) if _TLS and _tls_item(g) else None
        if not prof and ('regex62' in str(e) or 'frames_' in str(e) or 'graph_indirect_control_flow' in str(e)):prof=except_prove(g,at,va,up)
        if not prof and ('indirect_jump_or_call' in str(e) or 'graph_indirect_control_flow' in str(e)):
            try:prof=case_prove(g,at,va,up)
            except Exception as ec:
                if os.environ.get('DBGEX'):print('  case',repr(ec)[:200])
        # rules wave 2026-11-30, each where the accepted profiles refuse for the reason it addresses
        if not prof and any(k in str(e) for k in ('regex62','frames_','graph_indirect_control_flow','size')):
            prof=except_rules_prove(g,at,va,up)
        if not prof and ('regex62' in str(e) or 'frames_' in str(e) or 'graph_' in str(e) or 'indirect' in str(e)):
            prof=opcodes_case_prove(g,at,va,up)
        # hand-written BASM with an asm jump table or computed jumps/calls leaving the routine (d7-basm-indirect-v1), also
        # with conditional jumps into other routines (d7-basm-indirect-condjump-v1)
        if not prof and any(k in str(e) for k in ('indirect_jump_or_call','graph_indirect_control_flow','indirect_jump_requires_table_proof')):
            # rules wave 2: indirect calls only with pushed in-body labels (d7-basm-indirect-call-v1); jump tables with NOP
            # runs of any length, the dead end-RET after a trailing table and unreachable code right after a computed jump
            # (d7-basm-indirect-dead-v1); an in-body computed store ladder (d7-basm-indirect-ladder-v1)
            for BI in (_bind,_bindc,_bcall,_bdead,_bladder):
                try:prof=basm_indirect_prove(g,at,va,up,BI);break
                except Exception as eb:
                    if os.environ.get('DBGEX'):print('  basm-indirect',BI.PROFILE,repr(eb)[:200])
        # BASM bodies with inline data (DB/DW/DD tables, alignment nops, code-pointer vectors): d7-basm-inline-data-v1,
        # also with loop* branches (d7-basm-inline-data-loop-v1)
        if not prof and any(k in str(e) for k in _idata.ERRORS):
            for D_ in (_idata,_idloop):
                try:prof=data_prove(g,at,va,up,D_);break
                except Exception as ed:
                    if os.environ.get('DBGEX'):print('  data',D_.PROFILE,repr(ed)[:200])
        # threadvar accesses: d7-threadvar-tls-v1 / -except-v1, and with inline data d7-threadvar-tls-inline-data-v1
        if not prof:prof=tls_prove(g,at,va,up,code,raw)
        if not prof and _TLS and any(k in str(e) for k in _idata.ERRORS):
            try:prof=tls_data_prove(g,at,va,up)
            except Exception as et:
                if os.environ.get('DBGEX'):print('  tls-data',repr(et)[:200])
        # rules wave 3: an in-body asm label used as an immediate (d7-basm-label-entry-v1)
        if not prof and any(k in str(e) for k in _label.ERRORS):
            try:prof=label_prove(g,at,va,up)
            except Exception as el:
                if os.environ.get('DBGEX'):print('  label-entry',repr(el)[:200])
        # TOOLS (wave 10): the RTL's BASM exception dispatchers with threadvars (d7-rtl-except-handler-v1)
        if not prof and _TLS and _tls_item(g) and any(k in str(e) for k in ('regex62','graph_','indirect','unresolved_address_identity')):
            try:prof=rtlx_prove(g,at,va,up)
            except Exception as ex:
                if os.environ.get('DBGEX'):print('  rtl-except',repr(ex)[:200])
        if prof:
            r.update(ok=True,size=_XSIZE.get(va,up-va),profile=prof);res.append(r);continue
        r.update(ok=False,error=repr(e)[:200])
        try:r['diff']=mdiff(code,at,raw,va)
        except Exception:pass
        if g['key'] in DBG or 'ALL' in DBG:
            from address_link import image_bytes,decode
            try:
                cb=image_bytes(cc,at,sy[at]['upper_bound']-at);nb=image_bytes(n,va,up-va)
                print('==',g['key'],repr(e)[:60]);print(' C:',' ; '.join(f'{i.mnemonic} {i.op_str}' for i in decode(cb,at)));print(' N:',' ; '.join(f'{i.mnemonic} {i.op_str}' for i in decode(nb,va)))
            except Exception as e2:print('dbg',e2)
    res.append(r)
for r in res:
    # d7-data-refs-v1 bindings of the proved bodies (binding profile, recorded per binding by the round build)
    if r.get('ok') and _DREF.get(r['va']):
        r['binding_profile']=_dref.PROFILE;r['data_refs']=[dict(compiled_va=k,native_va=v['native_va'],kind=v['kind']) for k,v in sorted(_DREF[r['va']].items())]
    # rules wave 2 binders (only where one bound an operand of the body)
    if r.get('ok') and _R2.get(r['va']):
        r['rules2_bindings']=[dict(compiled_va=k,**v) for k,v in sorted(_R2[r['va']].items())]
import collections;print(collections.Counter(r.get('error','')[:60] for r in res if not r['ok']).most_common(8))
_dropres=[dict(va=int(BYUNIT[u]['key'],16),key=BYUNIT[u]['key'],unit=u,ok=False,error='library compile') for u in dropped if u in BYUNIT and u not in {c['unit'] for c in COMPILE_FAIL}]
finish(res+COMPILE_FAIL+_dropres)
