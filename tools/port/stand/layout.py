"""Where the fields of the game's objects are in the memory of an exe: for sampler.lpr and desync.py.

The original: read in the machine code (port/DESYNC.md, 11.1). The port: asked from its debug information with the gdb
of the toolchain, once per build (kept by the checksum of the exe), so a new build needs no work by hand.

  layout.py <exe>      shows the table"""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
GDB = ROOT / '.local/fpc64/mingw/i386-win32/bin/gdb.exe'
CACHE = ROOT / '.local/port/net/desync/layouts.json'

ORIGINAL = dict(dms=0x905134, prj=0x4C, rec=0x6C, rectime=0x108, dt=0xD8, render=0x58, tree=0x34, part=0xB0, objs=0x190,
                lptr=8, lcnt=0xC, sto=0xB0, stp=0xB8, data=0xC8, uid=0x174, tag=0x188, pos=0x44, xyz=0x1C, sm=0x28,
                mach=0x10, args=0x1C, vals=0xC, plist=0x24, replay=0xFC, buf=8, tp=0xCC, vdir=0x100, ang=0xC4, t_pts=0xC, t_cur=0x44,
                t_goal=0x20, t_ext=0x1C, t_speed=0x30, t_turn=0x38, t_mode=0x48, t_tmode=0x7C, p_pos=4)
# name -> class and field of the port's source
FIELDS = dict(prj=('TXDMSCRIPT', 'F4C'), rec=('TXPROJECT', 'FRECORDMANAGER'), rectime=('TXRECORDMANAGER', 'FFIELD0680'),
              dt=('TXPROJECT', 'FDELTATIME'), render=('TXPROJECT', 'FRENDER'), tree=('TXRENDER', 'FRENDERTREE'),
              part=('TXRENDERTREE', 'FSPACEPARTITION'), objs=('TXSPACEPARTITION', 'FGAMEOBJECTS'),
              lptr=('TPERSISTENTOBJECTLIST', 'FLIST'), lcnt=('TPERSISTENTOBJECTLIST', 'FCOUNT'),
              sto=('TXGAMEOBJECT', 'FSTATETARGETOBJECT'), stp=('TXGAMEOBJECT', 'FSTATETARGETPOSITION'),
              data=('TXGAMEOBJECT', 'FOBJECTDATA'), uid=('TXGAMEOBJECT', 'FUNIQUEID'), tag=('TXGAMEOBJECT', 'FFIELD0808'),
              pos=('TXGAMEOBJECT', 'FPOSITION'), xyz=('TOSWCOORDINATES', 'FCOORDS'),
              sm=('TXPROPERTIES', 'FSTATEMACHINEPROPERTY'), mach=('TXSTATEMACHINEPROPERTY', 'FSTATEMACHINE'),
              args=('TXSTATEMACHINE', 'FARGS'), vals=('TXSTATEMACHINEARGS', 'FVALUES'), plist=('TPTRLIST', 'FLIST'),
              replay=('TXRECORDMANAGER', 'FFIELD0684'), buf=('TXPACKAGE', 'FBUFFER'),
              # the way of a unit, for tracer.lpr
              tp=('TXGAMEOBJECT', 'FFIELD0495'), vdir=('TXGAMEOBJECT', 'FFIELD0146'), ang=('TXGAMEOBJECT', 'FFIELD0794'),
              t_pts=('TXTRACKPOINT', 'FC'), t_cur=('TXTRACKPOINT', 'F44'), t_goal=('TXTRACKPOINT', 'F20'),
              t_ext=('TXTRACKPOINT', 'F1C'), t_speed=('TXTRACKPOINT', 'F30'), t_turn=('TXTRACKPOINT', 'F38'),
              t_mode=('TXTRACKPOINT', 'FMOVEMODE'), t_tmode=('TXTRACKPOINT', 'F7C'), p_pos=('TXTRACKPOINTPOINTINFO', 'FPOSITION'))


def is_original(exe):
    return Path(exe).stat().st_size < 20 << 20


def layout(exe):
    """{name: number} for an exe"""
    exe = Path(exe)
    if is_original(exe):
        return dict(ORIGINAL)
    key = hashlib.md5(exe.read_bytes()).hexdigest()
    known = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    if set(known.get(key, ())) != set(ORIGINAL):           # not known, or from before a field was added
        args = [str(GDB), '-batch', '-nx', '-ex', 'info address GDMSCRIPT', '-ex', 'set language c']
        for c, f in FIELDS.values():
            args += ['-ex', 'print/x (int)&((%s)0)->%s' % (c, f)]
        out = subprocess.run(args + [str(exe)], capture_output=True, text=True).stdout
        at = re.search(r'static storage at address (0x[0-9a-f]+)', out)
        got = re.findall(r'^\$\d+ = .*?(0x[0-9a-f]+)\s*$', out, re.M)
        if not at or len(got) != len(FIELDS):
            raise SystemExit('%s: gdb found %d of %d fields, is it built with debug information?\n%s' % (
                exe.name, len(got), len(FIELDS), out[-800:]))
        known[key] = dict(zip(FIELDS, (int(x, 16) for x in got)), dms=int(at.group(1), 16))
        CACHE.write_text(json.dumps(known, indent=1))
    return known[key]


if __name__ == '__main__':
    for k, v in layout(sys.argv[1]).items():
        print('%-8s 0x%X' % (k, v))
