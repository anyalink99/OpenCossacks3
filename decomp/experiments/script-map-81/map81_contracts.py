"""Native registrations and real-source layout tests; no new code analyzer."""
import bisect,copy,json,re,subprocess
from pathlib import Path
import build
from address_link import image_bytes,relocation_types,decode

# This original declaration contains an unmatched trailing ')'. It is
# preserved byte-for-byte in the native registry, never rewritten or installed.
MALFORMED={
0x6aef28:'function GetCurrentAIRegionHandle: Integer)'}

def parse(text,va=None):
    text=' '.join(text.split())
    if va in MALFORMED:
        assert text==MALFORMED[va];text=text[:-1]
    # The existing independent parser compares ABI categories. Char is one byte;
    # Pointer is Win32 Cardinal-sized. Their source names remain unchanged.
    text=re.sub(r'\b(?:AnsiChar|Char)\b','Byte',text,flags=re.I)
    text=re.sub(r'\bPointer\b','Cardinal',text,flags=re.I)
    return build.oracle.declaration_abi(text)

def abi(n,index,rows,api=None):
    api=build.read('api.json')if api is None else api;api=[q for q in api if q['symbol'].startswith('ScriptMap81.')];wanted={q['va']for q in api};registered={};proofs=[]
    starts=sorted(map(int,index['ranges']));native_callbacks={h['symbol']:h['native_va']for h in build.base.HANDLERS}
    for reg in build.base.REGISTRY:
        selected=[r for r in reg['records']if r['native_callback']in wanted]
        if not selected:continue
        upper=starts[bisect.bisect_right(starts,reg['va'])]
        raw,graph=build.base.registry_bounds.bounded(n,reg['va'],upper,reg['records'],native_callbacks,reg['chain'])
        proofs.append(dict(registrar=reg['symbol'],va=reg['va'],size=len(raw),selected=len(selected)))
        for row in selected:registered.setdefault(row['native_callback'],[]).append(row['declaration'])
    for reg in json.loads((build.D/'experiments/script-gameplay-59/registrations.json').read_bytes()):
        selected=[r for r in reg['operations']if r.get('target')in wanted and r['kind']=='function']
        if not selected:continue
        trace=build.oracle.trace(n,reg);proofs.append(dict(registrar=reg['name'],va=reg['va'],trace_sha256=trace['trace_sha256'],selected=len(selected)))
        for row in selected:registered.setdefault(row['target'],[]).append(row['declaration'])
    byva={q['va']:q for q in rows};checked=[]
    for q in api:
        va=q['va'];assert q['declarations']and set(q['declarations'])<=set(registered[va]),q['symbol']
        expected=parse(q['declarations'][0],va)
        for text in q['declarations'][1:]:assert parse(text,va)==expected
        prototype=re.sub(r';\s*stdcall\s*;\s*$','',q['prototype'],flags=re.I)
        assert parse(prototype)==expected,q['symbol']
        source=(build.D/'recovered'/build.UNIT/'ScriptMap81.pas').read_text()
        name=q['symbol'].split('.')[1]
        headers=re.findall(r'\b(?:function|procedure)\s+'+re.escape(name)+r'\s*(?:\([^)]*\))?\s*(?::\s*\w+)?;\s*stdcall\s*;',source,re.I)
        assert len(headers)==2,q['symbol']
        for header in headers:assert parse(re.sub(r';\s*stdcall\s*;\s*$','',header,flags=re.I))==expected,q['symbol']
        params,result=expected;cleanup=4*(len(params)+(result=='AnsiString'))
        returns={int(i.op_str,0)if i.op_str else 0 for i in decode(bytes.fromhex(byva[va]['native']),va)if i.mnemonic=='ret'}
        assert cleanup in returns and returns<={0,cleanup},(q['symbol'],cleanup,returns)
        checked.append(dict(va=va,parameters=params,result=result,stdcall_stack_bytes=cleanup,malformed_original_literal=va in MALFORMED))
    native_methods=[dict(va=q['va'],symbol=q['symbol'],prototype=q['prototype'],scope='Real pinned Delphi source and complete native/MAP/CFG/HIGHLOW byte proof; register ABI, not a registered stdcall callback')for q in build.read('api.json')if q['symbol'].startswith('ScriptMapNative81.')];assert len(native_methods)+len(checked)==build.COUNT
    return dict(checked=checked,native_methods=native_methods,registrars=proofs,scope='Exact original registry grammar/literals/callback identities; independent existing grouped-declaration parser and native RET cleanup. Opaque retained VM/interpreter internals are not recovered here.')

def layouts(out,cfg):
    tests=build.read('layout-contracts.json');lines=[]
    for i,q in enumerate(tests):
        expr=q['expression']
        lines.append('Check(('+expr+')='+str(q['expected'])+','+str(i)+');')
    program='''program Map81LayoutChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses SysUtils,ScriptMapTypes81,ScriptMapNative81,ScriptMapGlobals81,ScriptMap81;
type TAlignVector3=record Prefix:Byte;Value:TMapVector3 end;PAlignVector3=^TAlignVector3;
 TAlignVector4=record Prefix:Byte;Value:TMapVector4 end;PAlignVector4=^TAlignVector4;
type PPaint=^TMapTerrainPaint;
var Checks:Integer;
procedure Check(Value:Boolean;Id:Integer);begin Inc(Checks);if not Value then begin WriteLn('Layout assertion ',Id);Halt(1);end;end;
begin
'''+ '\n'.join(lines)+'''\nWriteLn('{"checks":',Checks,',"real_D7_source":true,"native_objects_allocated":false}');end.\n'''
    (out/build.UNIT/'Map81LayoutChecks.dpr').write_bytes(program.encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Map81LayoutChecks.dpr',output_image='Map81LayoutChecks.exe')
    build.base.carrier_compile.compile_carrier(out,settings)
    result=subprocess.run([str(out/build.UNIT/'build/Map81LayoutChecks.exe')],cwd=out/build.UNIT,capture_output=True,text=True,timeout=30)
    assert result.returncode==0,(result.stdout,result.stderr);proof=json.loads(result.stdout);assert proof['checks']==len(tests)
    return dict(proof,scope='Real-source record widths/alignment, borrowed field offsets, retained-global array widths and class prefix sizes. No source borrowed view is allocated/copied/freed as a native owning object.')
