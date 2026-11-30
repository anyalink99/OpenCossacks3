"""Discovery prover: compile lifted units into one probe library and run the strict prove_body on each.

    python tools/d7_lifter/probe.py LIFTED.json            (run with the recovery venv Python)

Writes proved-<TAG><name> and errs-<TAG><name> into LIFT_OUT (default: current directory).
Env: OUTTAG, PRECHECK_ONLY=1 (compile check only), DBG=KEY,... (dump compiled/native disassembly).
     TOOLCHAIN=delphi71 compiles with the Delphi 7.1 Update set (toolchain71.py; default delphi70).
A pass here is discovery evidence only; source credit needs the packaged experiment's own
build.py/verify.py, a shared claim and the ledger (see README.md).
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
def write(items):
    shutil.rmtree(out/U,ignore_errors=True);(out/U).mkdir()
    for g in items:
        (out/U/(g['unit']+'.pas')).write_text(g['text'],encoding='latin-1')
        for u_,t_ in g.get('extra',{}).items():(out/U/(u_+'.pas')).write_text(t_,encoding='latin-1')
    keep=[f"  Keep[{i}] := @{g['unit']}.{g['keep'][1:]};" for i,g in enumerate(items)]
    # classes tested only by `is` keep their VMT (else the linker resolves the reference to PtrToNil)
    for g in items:
        for c_ in g.get('keep_classes',[]):keep.append(f"  Keep[{len(keep)}] := Pointer({g['unit']}.{c_});")
    (out/U/'GameProbe.dpr').write_text('library GameProbe;'+NL+'uses '+(','+NL).join(g['unit'] for g in items)+';'+NL+f'var Keep: array[0..{len(keep)-1}] of Pointer;'+NL+'begin'+NL+NL.join(keep)+NL+'end.'+NL)
n,index,m,pins=base.base.p.inputs();cfg=base.settings(m);cfg.update(source_directory=U,entry_point='GameProbe.dpr',output_image='GameProbe.dll')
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
_PV='probe-cache-v21:pchar'
CACHE=ROOT/'.local/probe-cache-v1';CACHE.mkdir(parents=True,exist_ok=True)
def ckey(g):return hashlib.sha256(json.dumps(([_PV] if TOOLCHAIN=='delphi70' else [_PV,TOOLCHAIN])+[g['key'],g['size'],g['symbol'],g['text'],g.get('extra',{}),g.get('binds',{}),g.get('keep_classes',[])],sort_keys=True).encode()).hexdigest()
BYUNIT={g['unit']:g for g in items};CACHED=[]
if os.environ.get('PROBE_CACHE','1')=='1':
    _fresh=[]
    for g in items:
        f=CACHE/(ckey(g)+'.json')
        if f.is_file():CACHED.append(json.loads(f.read_text()))
        else:_fresh.append(g)
    items=_fresh
print('cache hits',len(CACHED),'fresh',len(items),flush=True)
def store(r):
    g=BYUNIT.get(r['unit'])
    if g is None or r.get('error')=='library compile':return  # dropped with another unit: not its own result
    f=CACHE/(ckey(g)+'.json');t=f.with_suffix('.tmp%d'%os.getpid());t.write_text(json.dumps(r));os.replace(t,f)
def finish(res):
    for r in res:store(r)
    allr=res+CACHED
    ok=[r for r in allr if r['ok']];print('OK',len(ok),sum(r['size'] for r in ok),'of',len(gen))
    (HERE/('proved-'+os.environ.get('OUTTAG','')+SRCP.name)).write_text(json.dumps(dict(results=allr,dropped=dropped),indent=0))

ERRS=[];COMPILE_FAIL=[]
def precheck(items):
    """Compile every unit alone (fast DCU build) and drop the ones that do not compile."""
    import subprocess
    d=out/'pre';shutil.rmtree(d,ignore_errors=True);d.mkdir()
    for g in items:
        (d/(g['unit']+'.pas')).write_text(g['text'],encoding='latin-1')
        for u_,t_ in g.get('extra',{}).items():(d/(u_+'.pas')).write_text(t_,encoding='latin-1')
    keep=[]
    for g in items:
        r=subprocess.run([cfg['compiler'],'-Q','-U'+cfg['library_directory'],'-N'+str(d),'-$O+','-$R-','-$Q-','-$B-','-$C-',g['unit']+'.pas'],cwd=d,capture_output=True,text=True,errors='replace')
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
text=(out/U/'build/GameProbe.map').read_text();entries=base.base.b.b.b.map_entries(text,cc);names={}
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
for g in items:
    for s,v in g.get('binds',{}).items():
        if len(_many.get(s,()))>1:
            a=_ovl.pick(cc,n,entries,sorted(_many[s]),v)
            assert a is not None,('overload not resolved by body',s)
            assert bind.setdefault(a,v)==v,s
        else:
            assert bind.setdefault(names[s],v)==v,s
import d7_frames_bounds_v3 as frames  # v3: constructor flag test within the first 64 bytes
# interior fields of dep_ globals: typed-symbol spans for the prover (tools/d7_lifter/dep_spans.py)
from dep_spans import dep_spans as _dep_spans
SPANS=_dep_spans(entries)
import d7_literal_objects as _lobj
import d7_typeinfo_objects_v3 as _tiobj  # v3: class, interface and method-pointer kinds, nesting depth 12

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
def bound2(pe,at,up,h):
    # BASM bodies (source since 2026-11-28): the assembler instruction set, string instructions and tail jumps, when
    # every Pascal bounds profile refuses the body for one of those reasons (d7-basm-bounds-v1)
    try:return _bound2_core(pe,at,up,h)
    except Exception as e:
        if not any(k in str(e) for k in ('opcode','external_jump','unregistered_segment')):raise
        return _basm.bounded(pe,at,up,h)[0]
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
def except_prove(g,at,va,up):
    """Discovery: prove a body with try/except frames by the accepted d7_except_link profiles."""
    import importlib
    crt={k:names[v] for k,v in RT_NAMES.items() if v in names}
    for k,v in crt.items():bind.setdefault(v,NATIVE_RT[k])
    for m in ('d7_except_link','d7_except_link_v2','d7_except_link_v3','d7_except_link_v4','d7_except_procvar_link','d7_except_dead_tail_link'):
        L=importlib.import_module(m)
        try:
            sy=code_symbols(text,cc,g['unit'],allow_methods=True);cend=sy[at]['upper_bound'] if at in sy else at+(up-va)
            for cup in sorted({cend,at+(up-va)}):
                # the native extent: the index row's end, or the compiled body's length when the profile's own closed
                # walk ends the native body there (the row's tail then belongs to whatever follows)
                for nlen in sorted({up-va,cup-at}):
                    try:
                        code=_ib(cc,at,cup-at);raw=_ib(n,va,nlen)
                        # paired extents of equal length get the ordinary operand bindings (literals, cells, VMTs, ...)
                        if len(code)==len(raw):literal_bindings(cc,at,code,n,va,raw,bind);pchar_bindings(cc,at,code,n,va,raw,bind);cell_bindings(cc,at,code,n,va,raw,bind);float_bindings(cc,at,code,n,va,raw,bind);vmt_bindings(cc,at,code,n,va,raw,bind);typeinfo_bindings(cc,at,code,n,va,raw,bind);tconst_bindings(cc,at,code,n,va,raw,bind)
                        if os.environ.get('DBGSHAPE') and m==os.environ.get('DBGSHAPE_MODULE','d7_except_dead_tail_link'):_shape_diff(L,code,at,raw,va,crt)
                        rc=L.prove(code,at,cc,raw,va,n,bind,compiled_runtimes=crt,native_runtimes=NATIVE_RT)
                        L.replay(code,at,cc,va,rc);_XSIZE[va]=nlen;return L.PROFILE
                    except Exception as ee:
                        if os.environ.get('DBGEX'):print('  ',m,hex(cup-at),hex(nlen),repr(ee)[:160])
        except Exception as ee:
            if os.environ.get('DBGEX'):print('  import',m,repr(ee)[:160])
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
        _lobj.bindings(cc,at,vc,n,va,vr,bind,_NREL);_tiobj.bindings(cc,at,vc,n,va,vr,bind,_NREL)
    C.prove(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
    return C.PROFILE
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
res=[]
for g in items:
    va=int(g['key'],16);at=names[g['symbol']];r=dict(va=va,key=g['key'],unit=g['unit'])
    if g.get('profile')==_thunk.PROFILE:
        # an `external` routine thunk jmp [IAT cell]: d7-import-thunk-v1 (same import in both images' directories)
        try:
            code=_ib(cc,at,6);raw=_ib(n,va,6);rc=_thunk.prove(code,at,cc,raw,va,n)
            assert _thunk.replay(code,at,cc,va,rc)==raw
            r.update(ok=True,size=6,profile=_thunk.PROFILE)
        except Exception as e:r.update(ok=False,error=repr(e)[:200])
        res.append(r);continue
    try:
        sy=code_symbols(text,cc,g['unit'],allow_methods=True)
        ch=index['ranges'].get(str(va),{}).get('chunks');up=max([q['end'] for q in ch]+[va+g['size']]) if ch else va+g['size']
        raw=bound2(n,va,up,0x404d1c);code=bound2(cc,at,sy[at]['upper_bound'] if at in sy else at+g['size'],names['System.@HandleFinally'])
        if len(code)==len(raw):literal_bindings(cc,at,code,n,va,raw,bind);pchar_bindings(cc,at,code,n,va,raw,bind);counter_binding(cc,at,code,n,va,raw,bind,g['symbol']);cell_bindings(cc,at,code,n,va,raw,bind);float_bindings(cc,at,code,n,va,raw,bind);vmt_bindings(cc,at,code,n,va,raw,bind);typeinfo_bindings(cc,at,code,n,va,raw,bind);tconst_bindings(cc,at,code,n,va,raw,bind);_lobj.bindings(cc,at,code,n,va,raw,bind,_NREL);_tiobj.bindings(cc,at,code,n,va,raw,bind,_NREL)
        try:
            if va in _NEAR:
                p=_near.prove_body(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
                r.update(ok=True,size=len(raw),profile=_near.PROFILE)
            else:
                p=base.base.p.prove_body(code,at,cc,raw,va,n,bind,spans=SPANS,finally_handlers=[0x404d1c])
                r.update(ok=True,size=len(raw))
        except Exception as e0:
            # try/except frames: the accepted exception link profiles (strict, with their own replay)
            if 'regex62' not in str(e0) and 'frames_' not in str(e0) and 'size' not in str(e0):raise
            prof=except_prove(g,at,va,up)
            if not prof:raise
            r.update(ok=True,size=_XSIZE.get(va,up-va),profile=prof)
    except Exception as e:
        prof=except_prove(g,at,va,up) if ('regex62' in str(e) or 'frames_' in str(e) or 'graph_indirect_control_flow' in str(e)) else None
        if not prof and ('indirect_jump_or_call' in str(e) or 'graph_indirect_control_flow' in str(e)):
            try:prof=case_prove(g,at,va,up)
            except Exception as ec:
                if os.environ.get('DBGEX'):print('  case',repr(ec)[:200])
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
import collections;print(collections.Counter(r.get('error','')[:60] for r in res if not r['ok']).most_common(8))
_dropres=[dict(va=int(BYUNIT[u]['key'],16),key=BYUNIT[u]['key'],unit=u,ok=False,error='library compile') for u in dropped if u in BYUNIT and u not in {c['unit'] for c in COMPILE_FAIL}]
finish(res+COMPILE_FAIL+_dropres)
