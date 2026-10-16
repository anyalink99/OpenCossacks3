"""Pinned native camera entry points and internal preset-manager evidence."""
import json
from pathlib import Path
import re
import sys

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from recovery_gate import preflight
from recovery_seh import finally_layout,native_finally_handlers


def main():
    native,index,_,pins=pilot.inputs()
    wrappers={int(a,16):n for n,a in re.findall(r'^// --- (\w+)\s+@([0-9a-f]+)',
              (ROOT.parent/'decompiled/camera/info.c').read_text(),re.M)}
    entries=dict(wrappers)
    entries.update({0x710270:'GetCameraInfoManager',0x710280:'GetCameraManager',
                    0x7a95e8:'CaptureCameraView',0x7a5d44:'StartCameraMovement',0x7a9ed8:'InitPreset'})
    # Enumerate the native manager implementation; its exact ownership comes
    # from the index, never from the names inferred from pseudocode.
    entries.update({int(a):'sub_%08X'%int(a) for a in index['ranges'] if 0x7aa000<=int(a)<0x7aa500})
    rows=[];lines=[]
    repairs=[]
    for va in (0x600508,0x7aa044):
        chunks=index['ranges'][str(va)]['chunks']
        upper=min(int(a) for a in index['ranges'] if int(a)>va)
        layout=finally_layout(native,pilot.image_bytes(native,va,upper-va),va,upper,native_finally_handlers(native))
        assert layout and layout['handler']==chunks[0]['end']
        assert not any(c['start']<layout['end'] and c['end']>chunks[0]['end']
                       for a,r in index['ranges'].items() if int(a)!=va for c in r['chunks'])
        repairs.append({'va':va,'old_end':chunks[0]['end'],'upper_bound':upper,'layout':layout})
        chunks[0]['end']=layout['end']
    for va,name in sorted(entries.items()):
        chunks=index['ranges'][str(va)]['chunks']
        assert len(chunks)==1 and chunks[0]['start']==va
        code=pilot.image_bytes(native,va,chunks[0]['end']-va)
        instructions=pilot.decode(code,va)
        calls=sorted({i.operands[0].imm for i in instructions if i.mnemonic=='call' and i.operands[0].type==2})
        rows.append({'va':va,'name':name,'wrapper':va in wrappers,'declared_bytes':len(code),
                     'native_sha256':pilot.sha(code),'direct_dependencies':calls,
                     'preflight':preflight(native,index,va)})
        lines+=['\n%08X %s (%d bytes)'%(va,name,len(code))]+[
            ('%08X  %-22s %s %s'%(i.address,i.bytes.hex(),i.mnemonic,i.op_str)).rstrip() for i in instructions]
    (OUT/'inventory.json').write_text(json.dumps({'pins':pins,'local_ownership_repairs':repairs,'functions':rows},indent=2)+'\n')
    (OUT/'native.asm.txt').write_text('\n'.join(lines)+'\n')
    print([(r['name'],r['declared_bytes'],r['preflight']['status']) for r in rows])


if __name__=='__main__':main()
