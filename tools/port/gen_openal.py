"""Generate port/compat/OpenAL.pas: the game's dynamically loaded OpenAL header (native unnamed unit _Unit172,
0x0056E2AC..0x0056F524). Entry-point names and their native data cells come from the recovered loader
(decomp/recovered/pascal-game-template-bodies-OpenALDispatch-20261125) paired with the stores of the native
LoadOpenAL (0x0056E2D4); signatures, types and constants from FPC's packages/openal headers.

    python tools/port/gen_openal.py
"""
import re
import struct
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[2]
FPCAL = ROOT / '.local/fpc64/fpc/3.2.2/source/packages/openal/src'
REC = ROOT / 'decomp/recovered/pascal-game-template-bodies-OpenALDispatch-20261125/OpenALDispatch.pas'
OUT = ROOT / 'port/compat/OpenAL.pas'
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


def clean(s):
    s = re.sub(r'\{\$IFDEF DYNLINK\}openallib\{\$ENDIF\}', '', s)
    s = re.sub(r'\(\*.*?\*\)', '', s, flags=re.S)
    s = re.sub(r'\{[^$][^}]*\}', '', s, flags=re.S)
    s = re.sub(r'//[^\n]*', '', s)
    return s


EFX_OBJ = [('Effect', 'Effects', 'Effect'), ('Filter', 'Filters', 'Filter'),
           ('AuxiliaryEffectSlot', 'AuxiliaryEffectSlots', 'AuxiliaryEffectSlot')]


def ext_entries():
    """(cell, name, declaration, resolver) of the extension loader 0x0056EE64, in its order."""
    e = [(0x009035D8, 'EAXSet', 'function(const guid: PGUID; prop: ALuint; source: ALuint; value: Pointer; '
          'size: ALuint): ALenum; cdecl', 'ResolveExport'),
         (0x009035DC, 'EAXGet', 'function(const guid: PGUID; prop: ALuint; source: ALuint; value: Pointer; '
          'size: ALuint): ALenum; cdecl', 'ResolveExport'),
         (0x009035F4, 'EAXSetBufferMode', 'function(n: ALsizei; buffers: PALuint; value: ALint): ALboolean; cdecl',
          'ExtensionResolver'),
         (0x009035F8, 'EAXGetBufferMode', 'function(buffer: ALuint; value: PALint): ALenum; cdecl',
          'ExtensionResolver')]
    for i, n in enumerate(['AL_EAX_RAM_SIZE', 'AL_EAX_RAM_FREE', 'AL_STORAGE_AUTOMATIC', 'AL_STORAGE_HARDWARE',
                           'AL_STORAGE_ACCESSIBLE']):
        e.append((0x009035E0 + 4 * i, n, 'ALenum', 'alGetEnumValue'))
    cell = 0x009035FC
    for obj, plural, _ in EFX_OBJ:
        sigs = [(f'alGen{plural}', f'procedure(n: ALsizei; ids: PALuint); cdecl'),
                (f'alDelete{plural}', f'procedure(n: ALsizei; const ids: PALuint); cdecl'),
                (f'alIs{obj}', f'function(id: ALuint): ALboolean; cdecl'),
                (f'al{obj}i', f'procedure(id: ALuint; param: ALenum; value: ALint); cdecl'),
                (f'al{obj}iv', f'procedure(id: ALuint; param: ALenum; const values: PALint); cdecl'),
                (f'al{obj}f', f'procedure(id: ALuint; param: ALenum; value: ALfloat); cdecl'),
                (f'al{obj}fv', f'procedure(id: ALuint; param: ALenum; const values: PALfloat); cdecl'),
                (f'alGet{obj}i', f'procedure(id: ALuint; param: ALenum; value: PALint); cdecl'),
                (f'alGet{obj}iv', f'procedure(id: ALuint; param: ALenum; values: PALint); cdecl'),
                (f'alGet{obj}f', f'procedure(id: ALuint; param: ALenum; value: PALfloat); cdecl'),
                (f'alGet{obj}fv', f'procedure(id: ALuint; param: ALenum; values: PALfloat); cdecl')]
        for n, d in sigs:
            e.append((cell, n, d, 'ExtensionResolver'))
            cell += 4
    return e


def main():
    text = '\n'.join(clean((FPCAL / n).read_text(encoding='latin-1')) for n in ('alh.inc', 'alch.inc', 'alexth.inc'))
    # routines
    sig = {}
    for m in re.finditer(r'\b(function|procedure)\s+(\w+)\s*(\((?:[^()]|\([^)]*\))*\))?\s*(:\s*\w+)?\s*;\s*cdecl\s*;'
                         r'\s*external\s*;', text, re.S):
        sig[m.group(2)] = (m.group(1), ' '.join((m.group(3) or '').split()), (m.group(4) or '').replace(' ', ''))
    # type and const sections: keep their declarations verbatim (without the routine lines)
    decl = re.sub(r'\b(function|procedure)\s+\w+\s*(\((?:[^()]|\([^)]*\))*\))?\s*(:\s*\w+)?\s*;\s*cdecl\s*;'
                  r'\s*external\s*;', '', text, flags=re.S)
    decl = re.sub(r'\{\$[^}]*\}', '', decl)
    decl = '\n'.join(l.rstrip() for l in decl.splitlines() if l.strip())
    decl = re.sub(r'\b(P{1,2}ALC?char\s*=\s*)\^?p*cchar\b', lambda m: m.group(1) + ('PAnsiChar' if m.group(1).upper().startswith('PAL') else 'PPAnsiChar'), decl, flags=re.I)
    decl = re.sub(r'\b(ALC?char\s*=\s*)cchar\b', r'\1AnsiChar', decl, flags=re.I)
    rec = REC.read_text(encoding='latin-1')
    names = re.findall(r"Entry(\w+)\s*:=\s*ResolveExport\('(\w+)'\)", rec)
    cells = stores(0x0056E2D4, 1523)
    assert cells[0] == 0x008F6F60 and cells[1] == 0x009034AC and len(cells) == len(names) + 2, (len(cells), len(names))
    L = []
    w = L.append
    w('unit OpenAL;')
    w('{$I oc3.inc}')
    w('')
    w('{ The game\'s dynamically loaded OpenAL 1.1 header (native unnamed unit _Unit172, 0x0056E2AC..0x0056F524).')
    w('  Generated by tools/port/gen_openal.py; do not edit by hand. Each entry point names its native data cell,')
    w('  so bodies that address the cells (dep_<VA>) map to the names below. }')
    w('')
    w('interface')
    w('')
    w('uses Windows, ctypes;')
    w('')
    w(decl)
    w('')
    w('type')
    w('  TExtensionResolver = function(Name: PAnsiChar): Pointer; cdecl;')
    w('')
    w('var')
    w('  LoadedModule: HMODULE;                { 0x008F6F60 }')
    w('  ExtensionResolver: TExtensionResolver; { 0x009034AC: alGetProcAddress }')
    for (n, _), cell in zip(names, cells[2:]):
        if n in sig:
            k, p, r = sig[n]
            w(f'  {n}: {k}{p}{r}; cdecl;  {{ 0x{cell:08X} }}')
        else:
            w(f'  {n}: Pointer;  {{ 0x{cell:08X} }}')
    w('')
    w('  { EAX / EFX extensions: filled by LoadALExtensions. }')
    for cell, n, d, _ in sorted(ext_entries()):
        w(f'  {n}: {d};  {{ 0x{cell:08X} }}')
    w('')
    w('function ResolveExport(Name: PAnsiChar): Pointer;            { 0x0056E2AC }')
    w('function LoadOpenAL(FileName: AnsiString): Boolean;          { 0x0056E2D4 }')
    w('procedure LoadALExtensions;                                  { 0x0056EE64 }')
    w('procedure UnloadOpenAL;                                      { 0x0056F438 }')
    w('procedure alutInit(argc: PALint; argv: array of PALbyte);    { 0x0056F480 }')
    w('procedure alutExit;                                          { 0x0056F4BC }')
    w('')
    w('implementation')
    w('')
    w('''function ResolveExport(Name: PAnsiChar): Pointer;
begin
  Result := nil;
  if Assigned(ExtensionResolver) then
    Result := ExtensionResolver(Name);
  if Result = nil then
    Result := Windows.GetProcAddress(LoadedModule, Name);
end;

function LoadOpenAL(FileName: AnsiString): Boolean;
begin
  try
    Result := False;
    if LoadedModule <> 0 then
      Windows.FreeLibrary(LoadedModule);
    LoadedModule := Windows.LoadLibraryA(PAnsiChar(FileName));
    ExtensionResolver := TExtensionResolver(Windows.GetProcAddress(LoadedModule, 'alGetProcAddress'));
    if LoadedModule <> 0 then
    begin''')
    for n, _ in names:
        tgt = f'@{n}' if n in sig else n
        w(f"      {tgt} := ResolveExport('{n}');")
    w('''      Result := True;
    end;
  except
  end;
end;

procedure LoadALExtensions;
begin
  try
    if LoadedModule <> 0 then
    begin
      if alIsExtensionPresent('EAX2.0') then
      begin
@@EAX@@
      end;
      if alIsExtensionPresent('EAX-RAM') then
      begin
@@RAM@@
      end;
      if alcIsExtensionPresent(alcGetContextsDevice(alcGetCurrentContext), 'ALC_EXT_EFX') then
      begin
@@EFX@@
      end;
    end;
  except
  end;
end;

procedure UnloadOpenAL;
begin
  try
    if LoadedModule <> 0 then
    begin
      FreeLibrary(LoadedModule);
      LoadedModule := 0;
    end;
  except
  end;
end;

procedure alutInit(argc: PALint; argv: array of PALbyte);
var
  Context: PALCcontext;
  Device: PALCdevice;
begin
  Device := alcOpenDevice(nil);
  Context := alcCreateContext(Device, nil);
  alcMakeContextCurrent(Context);
end;

procedure alutExit;
var
  Context: PALCcontext;
  Device: PALCdevice;
begin
  Context := alcGetCurrentContext;
  Device := alcGetContextsDevice(Context);
  alcDestroyContext(Context);
  alcCloseDevice(Device);
end;

end.''')
    text = '\n'.join(L) + '\n'
    ee = ext_entries()
    def line(c, n, d, r):
        if r == 'alGetEnumValue':
            return f"        {n} := alGetEnumValue('{n}');"
        return f"        @{n} := {r}('{n}');"
    text = text.replace('@@EAX@@', '\n'.join(line(*x) for x in ee[:2]))
    text = text.replace('@@RAM@@', '\n'.join(line(*x) for x in ee[2:9]))
    text = text.replace('@@EFX@@', '\n'.join(line(*x) for x in ee[9:]))
    OUT.write_text(text, encoding='utf-8')
    print('entries', len(names), 'typed', sum(1 for n, _ in names if n in sig))


if __name__ == '__main__':
    main()
