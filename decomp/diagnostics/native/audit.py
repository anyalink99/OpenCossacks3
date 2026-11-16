"""Static audit of the compiled fault callback and its direct dependencies."""
import json
import argparse
import hashlib
from pathlib import Path
import re

import capstone
import pefile

HERE=Path(__file__).resolve().parent
OUT=HERE.parents[2]/'.local/diagnostics-native'


def audit():
    image=pefile.PE(str(OUT/'c3diagnostics.dll'))
    rows=[]
    for line in (OUT/'c3diagnostics.map').read_text().splitlines():
        m=re.match(r'\s+[0-9a-fA-F]{4}:[0-9a-fA-F]{8}\s+(\S+)\s+([0-9a-fA-F]{8})\s+f',line)
        if m:rows.append((int(m[2],16),m[1]))
    rows.sort(); names=dict(rows)
    imports={q.address:q.name.decode() for d in image.DIRECTORY_ENTRY_IMPORT for q in d.imports if q.name}
    md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32);md.detail=True
    results=[]
    # MSVC may inline read(); both direct and outlined forms retain the same API set.
    for prefix,allowed in [('?on_fault@@',{'GetLastError','GetCurrentThreadId','VirtualQuery','SetLastError','read','ReadProcessMemory','GetCurrentProcess'}),
                           ('?read@@',{'ReadProcessMemory','GetCurrentProcess'})]:
        matches=[a for a,n in rows if n.startswith(prefix)]
        if not matches:
            assert prefix=='?read@@' and not any(c['target']=='read' for f in results for c in f['calls'])
            continue  # Fully inlined: its APIs were checked inside the callback.
        assert len(matches)==1
        start=matches[0];upper=next(a for a,n in rows if a>start)
        instructions=list(md.disasm(image.get_data(start-image.OPTIONAL_HEADER.ImageBase,upper-start),start))
        calls=[]
        for ins in instructions:
            if not ins.group(capstone.CS_GRP_CALL):continue
            op=ins.operands[0]
            if op.type==capstone.x86.X86_OP_IMM:
                name=names.get(op.imm,'UNKNOWN')
                if name.startswith('?read@@'):name='read'
            else:
                assert op.type==capstone.x86.X86_OP_MEM and not op.mem.base and not op.mem.index
                name=imports.get(op.mem.disp,'UNKNOWN')
            assert name in allowed,(prefix,name)
            calls.append(dict(va=ins.address,target=name))
        returns=[n for n,i in enumerate(instructions) if i.mnemonic=='ret']
        assert returns
        if prefix=='?on_fault@@':
            # Every emitted exit restores state and returns CONTINUE_SEARCH (0).
            for ret in returns:
                tail=instructions[ret-7:ret]
                zero=next(n for n,i in enumerate(tail) if i.mnemonic=='xor' and i.op_str=='eax, eax')
                assert all(i.mnemonic in ('pop','add') and not i.op_str.startswith('eax') for i in tail[zero+1:])
                assert instructions[ret].op_str=='4'
        results.append(dict(symbol=names[start],start=start,upper=upper,calls=calls,returns=len(returns)))
    report=dict(native_execution=False,scope='compiled direct-call allowlist and callback return path; not a runtime ABI/behavior proof',functions=results,
                dll_sha256=hashlib.sha256((OUT/'c3diagnostics.dll').read_bytes()).hexdigest(),
                map_sha256=hashlib.sha256((OUT/'c3diagnostics.map').read_bytes()).hexdigest(),
                checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    (OUT/'callback-audit.json').write_bytes((json.dumps(report,indent=2)+'\n').encode('utf-8'))
    print(json.dumps(report))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build-dir',type=Path,default=OUT/'no-steam')
    args=parser.parse_args();OUT=args.build_dir.resolve();audit()
