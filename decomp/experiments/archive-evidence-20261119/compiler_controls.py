"""Compile two existing Delphi controls in isolation and measure their emitted operands."""
from pathlib import Path
import json
import os
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/'tools'))
from recovery_archive_evidence import ROOT, blob, image_bytes, load_pe, sha256
from recovery_storage import map_entries, relocation_types
from capstone import Cs, CS_ARCH_X86, CS_MODE_32

FIXTURES = {'SetLiteralPools':['LiteralMask','NamedMask','TypedMask'],
            'SetMembershipPools':['StoredMask','TrimmedLiteral','FullRangeDifference']}


def run():
    out = {}
    with TemporaryDirectory(dir=ROOT/'.local') as tmp:
        folder = Path(tmp)
        pins = {}
        for name in ('bin/DCC32.EXE','bin/RLINK32.DLL','lib/SYSTEM.DCU','lib/SYSINIT.DCU'):
            path = folder/name
            path.parent.mkdir(exist_ok=True)
            raw = blob('decomp/recovered/tools/Delphi7/'+name)
            path.write_bytes(raw)
            pins[name] = sha256(raw).hexdigest()
        for fixture,methods in FIXTURES.items():
            work = folder/fixture
            work.mkdir()
            src = fixture+'.dpr'
            raw = blob('decomp/tests/delphi/'+src)
            (work/src).write_bytes(raw)
            flags = ['-B','-Q','-GD','-U../lib',src]
            proc = subprocess.run([str(folder/'bin/DCC32.EXE'),*flags],cwd=work,capture_output=True,
                env={'SystemRoot':os.environ['SystemRoot'],'PATH':str(Path(os.environ['SystemRoot'])/'System32')})
            if proc.returncode:
                raise ValueError(proc.stdout.decode('latin1')+proc.stderr.decode('latin1'))
            pe = load_pe((work/(fixture+'.exe')).read_bytes())
            entries = map_entries((work/(fixture+'.map')).read_text(encoding='latin1'),pe)
            routines = {}
            for name in methods:
                starts = {r['address'] for r in entries if r['symbol'].split('.')[-1].casefold()==name.casefold()}
                start, = starts
                end = min(r['address'] for r in entries if r['segment']==1 and r['address']>start)
                code,targets = [],[]
                for ins in Cs(CS_ARCH_X86,CS_MODE_32).disasm(image_bytes(pe,start,end-start),start):
                    code.append(ins.mnemonic+' '+ins.op_str)
                    for offset in range(ins.size-3):
                        if relocation_types(pe).get(ins.address+offset)==3:
                            va = int.from_bytes(ins.bytes[offset:offset+4],'little')
                            section=pe.get_section_by_rva(va-pe.OPTIONAL_HEADER.ImageBase)
                            rel = va-pe.OPTIONAL_HEADER.ImageBase-section.VirtualAddress
                            length = max(0,min(10,section.SizeOfRawData-rel))
                            targets.append(dict(va=va,section=section.Name.rstrip(b'\0').decode(),
                                                site=ins.address,bytes=image_bytes(pe,va,length).hex() if length else None))
                    if ins.mnemonic.startswith('ret'):
                        break
                if not code or not code[-1].startswith('ret'):
                    raise ValueError('No bounded return in '+name)
                routines[name]=dict(instructions=code,relocated_targets=targets)
            out[fixture]=dict(source_sha256=sha256(raw).hexdigest(),flags=flags,routines=routines)
    return dict(compiler_inputs=pins,fixtures=out)


if __name__=='__main__':
    (HERE/'compiler.json').write_text(json.dumps(run(),indent=2)+'\n')
