"""Generate port/compat/FModDyn.pas: the game's dynamically loaded FMOD 3.x header (native unnamed unit _Unit169,
0x0056AE1C..0x0056D6E8; original file classes\\oswbase\\fmod\\fmoddyn.pas). Source: the recovered header and
loader decomp/recovered/pascal-audio-loader/fmod.pas. Adjusted for FPC win32/win64 and annotated with the native
export cells (stores of FMOD_Load 0x0056AF28).

    python tools/port/gen_fmoddyn.py
"""
import re
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'decomp/recovered/pascal-audio-loader/fmod.pas'
OUT = ROOT / 'port/compat/FModDyn.pas'
EXE = ROOT / 'decomp/game-g/cossacks.exe'


def stores(va, size):
    pe = pefile.PE(str(EXE), fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    res = []
    for i in md.disasm(pe.get_data(va - base, size), va):
        m = re.match(r'dword ptr \[(0x[0-9a-f]+)\], eax', i.op_str)
        if i.mnemonic == 'mov' and m:
            res.append(int(m.group(1), 16))
    return res


GETADDRESS = '''function GetAddress(Handle: TFMODModuleHandle; FuncName: PChar): Pointer;  { 0x0056AE1C }
begin
  Result := GetProcAddress(Handle, FuncName);
  Assert(Result <> nil, 'Failed to find ' + FuncName + ' in ' + FMOD_DLL);
end;

function FMOD_Loaded: Boolean;  { 0x0056D69C }
begin
  Result := FMODHandle <> INVALID_MODULEHANDLE_VALUE;
end;
'''


def main():
    s = SRC.read_text(encoding='latin-1')
    names = re.findall(r"^\s*(\w+)\s*:=\s*GetAddress\(FMODHandle,\s*'([^']+)'\);", s, re.M)
    cells = stores(0x0056AF28, 3893)
    assert len(cells) == len(names) == 226, (len(cells), len(names))
    cell = {n: c for (n, _), c in zip(names, cells)}
    # header
    s = s.replace('unit FMod;', 'unit FModDyn;\n{$I oc3.inc}', 1)
    s = re.sub(r'\{\$IFDEF FPC\}\s*\{\$MODE DELPHI\}\s*\{\$PACKRECORDS C\}\s*\{\$ENDIF\}', '{$PACKRECORDS C}', s)
    s = s.replace('{$IFDEF WIN32}', '{$IFDEF MSWINDOWS}')
    s = s.replace('{$ASSERTIONS ON}', '{$ASSERTIONS ON}\n\n{ Native export cells of each entry point are noted in a comment after each declaration. }')
    # Delphi-only default parameter
    s = s.replace('function FMOD_Load(LibName: PChar {$ifndef FPC}= nil{$endif}): Boolean;',
                  'function FMOD_Load(LibName: PChar = nil): Boolean;')
    s = s.replace('function FMOD_Load(LibName: PChar = nil): Boolean;\nprocedure FMOD_Unload;',
                  'function FMOD_Load(LibName: PChar = nil): Boolean;  { 0x0056AF28 }\nprocedure FMOD_Unload;'
                  '  { 0x0056D680 }\nfunction FMOD_Loaded: Boolean;  { 0x0056D69C }', 1)
    # the implementation's FMOD_Load header must match the interface without the default value
    impl = s.index('\nimplementation')
    s = s[:impl] + s[impl:].replace('function FMOD_Load(LibName: PChar = nil): Boolean;',
                                    'function FMOD_Load(LibName: PChar): Boolean;')
    # GetAddress with the native assertion, plus FMOD_Loaded
    s = re.sub(r'function GetAddress\(Handle: TFMODModuleHandle; FuncName: PChar\): Pointer;\s*begin.*?\nend;\n',
               lambda m: GETADDRESS, s, count=1, flags=re.S)
    # local Set8087CW for FPC: the RTL has it
    s = re.sub(r'\{\$ifdef FPC\} //FPC do not have this function.*?\{\$endif\}\n', '', s, flags=re.S)
    # cell comments on the var declarations (the declaration ends at the first ';' after the calling convention)
    def ann(m):
        n = m.group(1)
        if n not in cell:
            return m.group(0)
        return m.group(0) + f'  {{ 0x{cell[n]:08X} }}'
    head = s[:s.index('\nimplementation')]
    tail = s[s.index('\nimplementation'):]
    head = re.sub(r'^  (\w+)\s*:\s*(?:function|procedure)\b.*?\{\$ENDIF\};', ann, head, flags=re.M | re.S)
    # opaque Pointer exports
    head = re.sub(r'^  (\w+)\s*:\s*Pointer;', ann, head, flags=re.M)
    m = re.search(r'^var ([\w,]+):Pointer;[^\n]*', head, re.M)
    if m:
        cl = ', '.join(f'{n} 0x{cell[n]:08X}' for n in m.group(1).split(',') if n in cell)
        head = head[:m.end()] + f'\n{{ cells: {cl} }}' + head[m.end():]
    s = head + tail
    s = s.replace('\r\n', '\n')
    OUT.write_text(s, encoding='utf-8')
    print('entries', len(names), 'annotated', s.count('{ 0x009') + s.count('{ 0x008'))


if __name__ == '__main__':
    main()
