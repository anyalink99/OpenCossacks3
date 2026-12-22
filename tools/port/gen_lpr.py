"""Write port/OpenCossacks3.lpr, the port's program, from the game's own InitTable.

    python tools/port/gen_lpr.py

The uses clause lists the game units in the order of the native InitTable (PackageInfo of the program's main
block at 0x008F1A08, table at 0x008F0B48), so FPC initialises them in the original order. Unit names come from
.local/port/inventory.json (init/fini routines named by unit). Units that exist neither in port/game, port/decl
nor port/compat are written as comments until they are ported. Units without an init/fini routine (unnamed in the
table) are pulled in by their users. The main block is the recovered cossacks.dpr main block (0x008F1A08)."""
import json
import struct
from pathlib import Path

import pefile

ROOT = Path(__file__).resolve().parents[2]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
INV = ROOT / '.local/port/inventory.json'
INIT_TABLE = 0x008F0B48

# RTL/VCL units of the table that the port takes from FPC/LCL (or that the LCL replaces).
RTL = {'system', 'types', 'windows', 'sysconst', 'sysutils', 'strutils', 'variants', 'rtlconsts', 'typinfo',
       'classes', 'consts', 'graphics', 'math', 'contnrs', 'commctrl', 'helpintfs', 'multimon', 'syncobjs',
       'uxtheme', 'listactns', 'stdctrls', 'dialogs', 'extctrls', 'toolwin', 'inifiles', 'registry', 'buttons',
       'extdlgs', 'clipbrd', 'stdactns', 'comstrs', 'comctrls', 'themes', 'menus', 'winhelpviewer', 'flatsb',
       'forms', 'imglist', 'actnlist', 'controls', 'zlibconst', 'zlib', 'jconsts', 'jpeg', 'wsdlintf', 'winsock',
       'scktcomp', 'comconst', 'maskutils', 'mask', 'grids', 'oleconst', 'oleserver', 'cossacks'}
# Unnamed native units the port provides as compat units.
NATIVE = {'_unit30': 'SysDEP', '_unit216': 'RegLayers'}
# Unnamed native game units named by .local/port/unit_names.json (kind "game").
_UN = ROOT / '.local/port/unit_names.json'
if _UN.exists():
    for _k, _v in json.loads(_UN.read_text(encoding='utf-8')).items():
        if _v.get('kind') == 'game' and _v.get('name'):
            NATIVE.setdefault(_k.lower(), _v['name'])

MAIN = r"""
var
  NXLayerSet: Boolean;      { 0x008FA2E8 }
  StartupMutex: THandle;    { 0x0090513C }
  FileIO: TOSWApplicationFileIO;

begin
  OC3DiagLCL.DiagHookApplication;  { port: errors of the main loop go to the error window }
  DEPStartup;
  if not IsNXLayerSet('') then
    NXLayerSet := SetNXLayer('')
  else
    NXLayerSet := True;
  StartupMutex := CreateMutex(nil, False, 'UnicornStartup');
  if SystemDEPPolicy = DEPPolicyAlwaysOn then
    MessageBox(0, 'Your system DEP setting is set to AlwaysOn. This won''t allow game to function properly and run smoothly. ' +
      'In order to run game, you have to change DEP setting. You can find more info by searching "DEP turn off"',
      'Warning', MB_OK)
  { PORT: OpenCossacks3.ini AllowSecondCopy = true or the switch -secondcopy start one more copy next to a running
    game (the port's or the original's: they share the mutex), as -restart does in the original }
  else if (GetLastError = ERROR_ALREADY_EXISTS) and ((ParamCount < 1) or (ParamStr(1) <> '-restart')) and
    not OSWCrossPlatform.PortSecondCopyAllowed then
    MessageBox(0, 'Can not be run twice', 'Warning', MB_OK)
  else
  begin
    SetCurrentDir(ExtractFilePath(Application.ExeName));
    FileIO := TOSWApplicationFileIO.Create(nil);
    with FileIO do
    begin
      {$I CossacksMain.inc}
      Free;
    end;
    {$I CossacksRestart.inc}
  end;
end.
"""


def init_order():
    pe = pefile.PE(str(EXE), fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    rd = lambda va, n: pe.get_data(va - base, n)
    inv = json.loads(INV.read_text(encoding='utf-8'))['functions']
    count, table = struct.unpack('<II', rd(INIT_TABLE, 8))
    out = []
    for k in range(count):
        init, fini = struct.unpack('<II', rd(table + 8 * k, 8))
        name = None
        for a in (init, fini):
            f = inv.get(hex(a))
            if f:
                name = f['unit']
                break
        out.append(name or f'_Unit{k + 1}')
    return out


def main():
    have = {}
    for d in ('port/game', 'port/decl', 'port/compat'):
        for p in (ROOT / d).glob('*.pas'):
            have.setdefault(p.stem.lower(), p.stem)
    queued = {l.strip().lower(): l.strip() for q in (ROOT / '.local/port/queues').glob('q*.txt')
              for l in q.read_text().splitlines() if l.strip()}
    lines, seen, pending = [], set(), []
    for name in init_order():
        key = name.lower()
        if key in NATIVE:
            unit = NATIVE[key]
        elif key.startswith('_unit') or key in RTL:
            continue
        else:
            unit = have.get(key) or queued.get(key)
            if unit is None:
                continue  # third-party library unit outside the port (e.g. tga, Tnt*, Id*, SynEdit*)
        if unit.lower() in seen:
            continue
        seen.add(unit.lower())
        if unit.lower() in have:
            lines.append(unit)
        else:
            pending.append(unit)
            lines.append('{ ' + unit + ': not ported yet }')
    # Port units the table does not name (no init/fini routine): after the named ones.
    for key, unit in sorted(have.items()):
        if key not in seen and key not in ('appevnts',) and (ROOT / 'port/compat' / (unit + '.pas')).exists() is False:
            seen.add(key)
            lines.append(unit)
    real = [l for l in lines if not l.startswith('{')]
    body = []
    for i, l in enumerate(lines):
        if l.startswith('{'):
            body.append('  ' + l)
        else:
            body.append('  ' + l + (',' if l != real[-1] else ''))
    head = ['program OpenCossacks3;',
            '{ The port\'s program: generated by tools/port/gen_lpr.py. Uses clause in the order of the native',
            '  InitTable (0x008F0B48), main block from the recovered cossacks.dpr main block (0x008F1A08). }', '',
            '{$I oc3.inc}', '{$apptype gui}',
            '{ stack as in the native PE header: reserve $1000000, commit $F00000. The script code generator emits',
            '  frames of 100 KB and more without stack probes, which only work with the stack committed in advance. }',
            '{$MAXSTACKSIZE $01000000}', '{$MINSTACKSIZE $00F00000}',
            '{ large address aware, as the native PE header (characteristics $81AE): 4 GB of address space on a 64-bit',
            '  Windows instead of 2 GB; the game loads the models and textures of all objects it shows }',
            '{$SETPEFLAGS $20}', '',
            'uses',
            '  Interfaces, // LCL widgetset first',
            '  Windows, SysUtils, Forms,',
            '  OC3Diag, OC3DiagWindow, OC3DiagLCL, // port: error window, logs\\ and dumps (port/diag)']
    text = '\n'.join(head + body) + ';\n' + MAIN
    (ROOT / 'port/OpenCossacks3.lpr').write_text(text, encoding='utf-8')
    print('units:', len(real), 'pending:', len(pending))


if __name__ == '__main__':
    main()
