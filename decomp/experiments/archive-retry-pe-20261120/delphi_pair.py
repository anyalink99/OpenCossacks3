"""Isolate the effect of naming a function result in an ordinary Delphi expression."""
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
from library_batch import map_entries
from address_link import load_pe, image_bytes
from capstone import Cs, CS_ARCH_X86, CS_MODE_32

FILES = ('bin/DCC32.EXE','bin/RLINK32.DLL','lib/SYSTEM.DCU','lib/SYSINIT.DCU')
PROGRAM = """program EvalPair;
{$O+}{$R-}{$Q-}
var Counter: Integer;
function NextValue: Integer;
begin
  Inc(Counter);
  Result := Counter;
end;
function Combine(A, B: Integer): Integer;
begin
  Result := A * 10 + B;
end;
function Probe(Limit: Integer): Integer;
@DECL@
begin
@BODY@
end;
procedure Finish;
begin
  if (Probe(7) <> 17) or (Counter <> 1) then Halt(1);
end;
begin
  Finish;
end.
"""
FORMS = {
    'direct': ('', '  Result := Combine(NextValue, Limit);'),
    'temporary': ('var Value: Integer;', '  Value := NextValue;\n  Result := Combine(Value, Limit);'),
}


def run(out, base):
    timings = {}
    with TemporaryDirectory(dir=out) as directory:
        root = Path(directory)
        pins = {}
        for name in FILES:
            path = root/name
            raw = subprocess.check_output(['git','show',base+':decomp/recovered/tools/Delphi7/'+name],cwd=ROOT)
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(raw)
            pins[name] = sha256(raw).hexdigest()
        flags = ['-B','-Q','-GD','-U../lib','EvalPair.dpr']
        env = {'SystemRoot':os.environ['SystemRoot'],'PATH':str(Path(os.environ['SystemRoot'])/'System32')}
        for form,(decl,body) in FORMS.items():
            work = root/form
            work.mkdir()
            src = PROGRAM.replace('@DECL@',decl).replace('@BODY@',body)
            (work/'EvalPair.dpr').write_bytes(src.encode())
            start = perf_counter()
            proc = subprocess.run([str(root/'bin/DCC32.EXE'),*flags],cwd=work,capture_output=True,env=env)
            seconds = perf_counter()-start
            if proc.returncode:
                raise ValueError(proc.stdout.decode('latin1')+proc.stderr.decode('latin1'))
            exe = work/'EvalPair.exe'
            subprocess.run([str(exe)],cwd=work,check=True,env=env,timeout=15)
            pe = load_pe(exe.read_bytes())
            rows = map_entries((work/'EvalPair.map').read_text(encoding='latin1'),pe)
            address, = {r['address'] for r in rows if r['symbol'].casefold()=='evalpair.probe'}
            bound = min(r['address'] for r in rows if r['segment']==1 and r['address']>address)
            instructions = []
            for instruction in Cs(CS_ARCH_X86,CS_MODE_32).disasm(
                    image_bytes(pe,address,bound-address),address):
                instructions.append(dict(offset=instruction.address-address, bytes=instruction.bytes.hex(),
                                         text=(instruction.mnemonic+' '+instruction.op_str).strip()))
                if instruction.mnemonic.startswith('ret'):
                    break
            if not instructions[-1]['text'].startswith('ret'):
                raise ValueError('No bounded return in Probe')
            timings[form] = dict(compile_seconds=seconds,sha256=sha256(src.encode()).hexdigest(),
                                 runtime_exit=0,instructions=instructions)
    a,b = (timings[f]['instructions'] for f in FORMS)
    difference = next((i for i,(left,right) in enumerate(zip(a,b)) if left!=right), None)
    result = dict(base=base, pinned_inputs=pins, flags=flags, forms=timings,
                  first_differing_instruction=difference, same_instructions=a==b)
    (out/'delphi.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print('Delphi pair', 'equal' if a==b else 'different', difference, flush=True)


if __name__ == '__main__':
    run(Path(sys.argv[1]),sys.argv[2])
