"""Where do the `mov eax, [C]; mov eax, [eax]; call eax` calls come from? Delphi's {$G+}.

    python decomp/experiments/imported-data-cells-20261123/probe.py [results.json]

1. Census of the native EXE: an imported-data cell is a DATA dword holding the address of a
   variable; code that reads a variable through it loads the cell (`mov r, [C]`) and then
   dereferences r. Counts cells, the instructions that load them, and the frozen-index
   routines that contain such loads.
2. Compile test with the repository's Delphi 7: unit AlVars declares a procedure variable and an
   Integer; unit User calls/reads them. Built three ways: compiler default, -$G-, and -$G- with
   {$G+} in User only. Gives no source credit.
"""
import bisect, json, re, shutil, struct, subprocess, sys, tempfile
from pathlib import Path
import capstone, pefile

ROOT = Path(__file__).resolve().parents[3]
DCC = ROOT / 'decomp/recovered/tools/Delphi7/bin/DCC32.EXE'
LIB = ROOT / 'decomp/recovered/tools/Delphi7/lib'
MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)


def census():
    pe = pefile.PE(str(ROOT / 'decomp/game/cossacks.exe'), fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase; img = pe.get_memory_mapped_image()
    sec = lambda va: (lambda s: s.Name.rstrip(b'\0').decode() if s else None)(pe.get_section_by_rva(va - base))
    code = [s for s in pe.sections if s.Name.startswith(b'CODE')][0]
    lo, hi = base + code.VirtualAddress, base + code.VirtualAddress + code.Misc_VirtualSize
    idx = json.loads((ROOT / 'decomp/reference/native_ranges.json').read_bytes())['ranges']
    spans = sorted((c['start'], c['end'], int(k)) for k, r in idx.items() for c in r['chunks'])
    starts = [s for s, _, _ in spans]
    loads, cells, routines, calls = 0, set(), {}, 0
    for s, e, owner in spans:
        ins = list(MD.disasm(img[s - base:e - base], s))
        for j, i in enumerate(ins[:-1]):
            m = re.fullmatch(r'(e[a-d]x|e[sd]i|ebp), dword ptr \[(0x[0-9a-f]+)\]', i.op_str) if i.mnemonic == 'mov' else None
            if not m:
                continue
            c = int(m[2], 16)
            if sec(c) != 'DATA':
                continue
            v = struct.unpack_from('<I', img, c - base)[0]
            if sec(v) not in ('BSS', 'DATA') or lo <= v < hi:
                continue
            nxt = ins[j + 1]
            if f'[{m[1]}]' not in nxt.op_str and not nxt.op_str.startswith(f'{m[1]}, dword ptr [{m[1]}'):
                continue
            loads += 1; cells.add(c); routines[owner] = idx[str(owner)]
            if j + 2 < len(ins) and ins[j + 2].mnemonic == 'call' and ins[j + 2].op_str == m[1]:
                calls += 1
    size = sum(c['end'] - c['start'] for r in routines.values() for c in r['chunks'])
    return dict(cells=len(cells), cell_loads=loads, cell_calls=calls, index_routines=len(routines), index_routine_bytes=size)


UNIT = 'unit AlVars;\ninterface\nvar alFoo: function(a, b, c, d: Integer): Integer; cdecl;\n    gInt: Integer;\nimplementation\nend.\n'
USER = ('unit User;\ninterface\nfunction CallOther(x: Integer): Integer;\nfunction ReadInt: Integer;\nimplementation\nuses AlVars;\n'
        'function CallOther(x: Integer): Integer; begin Result := alFoo(x, x, 1, 2); end;\n'
        'function ReadInt: Integer; begin Result := gInt; end;\nend.\n')
HOST = 'program HostP;\nuses User;\nbegin\n  CallOther(1); ReadInt;\nend.\n'


def compile_case(flags, directive):
    d = Path(tempfile.mkdtemp(prefix='gcell-', dir=ROOT / '.local'))
    try:
        (d / 'AlVars.pas').write_text(UNIT); (d / 'User.pas').write_text(directive + USER); (d / 'HostP.dpr').write_text(HOST)
        subprocess.run([str(DCC), '-Q', f'-U{LIB}', '-GD', *flags, 'HostP.dpr'], cwd=d, check=True, capture_output=True)
        pe = pefile.PE(str(d / 'HostP.exe')); b = pe.OPTIONAL_HEADER.ImageBase; img = pe.get_memory_mapped_image()
        text = (d / 'HostP.map').read_text(); out = {}
        for f in ('CallOther', 'ReadInt'):
            va = b + pe.sections[0].VirtualAddress + int(re.search(r'0001:([0-9A-F]{8})\s+' + f + r'\s*$', text, re.M)[1], 16)
            asm = []
            for i in MD.disasm(img[va - b:va - b + 48], va):
                asm.append(re.sub(r'0x[0-9a-f]{5,}', 'A', f'{i.mnemonic} {i.op_str}'.strip()))
                if i.mnemonic == 'ret':
                    break
            out[f] = ' ; '.join(asm)
        return out
    finally:
        shutil.rmtree(d, ignore_errors=True)


def main():
    res = dict(schema=1, source_credit=0, census=census(), compile={
        'default': compile_case([], ''),
        '-$G-': compile_case(['-$G-'], ''),
        '-$G- with {$G+} in User': compile_case(['-$G-'], '{$G+}\n')})
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name('results.json')
    out.write_text(json.dumps(res, indent=1) + '\n', newline='\n')
    print(json.dumps(res, indent=1))


if __name__ == '__main__':
    main()
