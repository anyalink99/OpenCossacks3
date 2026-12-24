"""A mod of the players for the originals of a match (match.py --gamemod <folder>), loaded as the game does it: a folder in
mods beside the exe, whose files go before those of the game, and mods.ini with the order and the switches.

  gamemod.py check <folder of the mod>      what prepare() would refuse, and where the fields of a unit lie
  gamemod.py search <folder of the mod>     four folders for --gamemod to compare how often a unit looks for a free place: the game
                                            and the mod, each with 3.1 s and with 0.6 s and with a counter; no other difference

The folder is a copy made for the stand (inside .local/port/stand/mods), never that of a player. prepare() changes two
things in it: its doprogress.inc and doautosave.inc run bot.script and gui.script as the game data of the stand does (the commands of the stand come that
way), nothing else; and it stops when a servers.dat of the mod names a server that is not on this computer."""
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
MODS, GAME = ROOT / '.local/port/stand/mods', ROOT / '.local/port/game'
PROGRESS = 'data/gui/menu.inc/doprogress.inc'
HEAD = '   Code : struct.begin\n'
HOOK = ''.join('      [*] = ;%s\n' % x for x in (
    '// the commands of the test stand (gamemod.py)',
    'if ((gint_gui_progresstick mod 20)=0) then',
    'begin',
    "   var botFile : String = GetAppSaveDirectoryPath+'bot.script';",
    '   if IsFileExists(botFile) then',
    '   EvaluateFile(botFile);',
    'end;'))
AUTOSAVE = 'data/gui/menu.inc/doautosave.inc'
# a script that must run in the main thread (saving a replay): the state of the autosave, which nothing else calls on the stand
GUI_HOOK = ''.join('      [*] = ;%s\n' % x for x in (
    '// a command of the test stand for the main thread (gamemod.py)',
    "var guiFile : String = GetAppSaveDirectoryPath+'gui.script';",
    'if IsFileExists(guiFile) then',
    'begin',
    '   EvaluateFile(guiFile);',
    '   exit;',
    'end;'))
INI = """section.begin
   mods : struct.begin
      * : struct.begin
         dir = mods\\%s
         dis = False
      struct.end
   struct.end
section.end
"""


SEARCH, CONSTS = 'data/scripts/lib/miscext.script', 'data/scripts/dmscript.global'
OWN = 'stand-'                                             # folders with this name are the game without a mod of the players


def is_mod(name):
    """is it a mod of the players? '', 'none' and the small folders of the stand are the game as it is"""
    return name not in ('', 'none') and not name.startswith(OWN)


def counted(text):
    """miscext.script with two counters in the search for a free place: searches begun, orders given. Nothing else changes"""
    line = '\r\n' if '\r\n' in text else '\n'
    i = text.index('   function FindBestPosition(')
    j = text.index('   var plInd : Integer = TObj(pobj).pl;', i)
    body, order, begin = text[i:j], '_unit_OrderMove(goHnd', 'if (pobj<>nil) then' + line + '      begin' + line
    if (body.count(order), body.count(begin)) != (2, 1):
        raise SystemExit('the search for a free place is another one')
    body = body.replace(order, 'gint_stand_orders := gint_stand_orders+1; ' + order).replace(begin, begin + 'gint_stand_tries := gint_stand_tries+1;' + line)
    first = text.index('function ')
    return text[:first] + 'global gint_stand_tries, gint_stand_orders : Integer;' + line + text[first:i] + body + text[j:]


def every(text, steps):
    """dmscript.global with a search every STEPS tenths of a second"""
    new, n = re.subn(r'(gc_unit_TimeFindBestPosition = 0\.1\*)\d+(-gc_unit_TimeEpsilon;)', r'\g<1>%d\g<2>' % steps, text)
    if n != 1:
        raise SystemExit('the time between two searches is not there')
    return new


def search(name):
    """stand-search31, stand-search06 (the game) and NAME-search31, NAME-search06 (the mod, all other files hard links)"""
    out = []
    for source, base in ((None, 'stand'), (MODS / name, name)):
        for steps in (31, 6):
            to = MODS / ('%s-search%02d' % (base, steps))
            for f in source.rglob('*') if source else ():
                g = to / f.relative_to(source)
                if f.is_dir():
                    g.mkdir(parents=True, exist_ok=True)
                elif f.relative_to(source).as_posix() not in (SEARCH, CONSTS) and not g.exists():
                    g.parent.mkdir(parents=True, exist_ok=True)
                    os.link(f, g)
            for file, change in ((SEARCH, counted), (CONSTS, lambda t: every(t, steps))):
                g = to / file
                g.parent.mkdir(parents=True, exist_ok=True)
                g.unlink(missing_ok=True)                  # never write into a file that has two names
                g.write_bytes(change(((source or GAME) / file).read_bytes().decode('latin-1')).encode('latin-1'))
            if not source:
                g = to / AUTOSAVE
                g.parent.mkdir(parents=True, exist_ok=True)
                g.write_bytes((GAME / AUTOSAVE).read_bytes())
            out.append(prepare(to).name)
    return out


def servers(text):
    """the servers of a servers.dat that are not commented out"""
    return [x.split('=', 1)[1].strip() for x in text.splitlines() if '=' in x and not x.strip().startswith('//')]


def foreign(folder):
    """the servers in any servers.dat below FOLDER that are not on this computer"""
    out = []
    for f in Path(folder).rglob('*'):
        if f.name.lower() == 'servers.dat':
            out += [s for s in servers(f.read_text(encoding='latin-1')) if not re.fullmatch(r'127\.\d+\.\d+\.\d+:\d+', s)]
    return out


def hooked(text, hook=HOOK, known="'bot.script'"):
    """doprogress.inc with the commands of the stand; as it is when they are there already"""
    if known in text:
        return text
    line = '\r\n' if '\r\n' in text else '\n'
    head, hook = HEAD.replace('\n', line), hook.replace('\n', line)
    if text.count(head) != 1:
        raise SystemExit('a script of the mod has no place for the commands of the stand')
    return text.replace(head, head + hook)


def prepare(folder):
    folder = Path(folder)
    folder = (folder if folder.is_absolute() else MODS / folder).resolve()
    if MODS.resolve() not in folder.parents:
        raise SystemExit('%s: copy the mod to .local/port/stand/mods first' % folder.name)
    bad = foreign(folder)
    if bad:
        raise SystemExit('the mod names servers that are not on this computer: %s' % ', '.join(bad))
    for name, hook, known in ((PROGRESS, HOOK, "'bot.script'"), (AUTOSAVE, GUI_HOOK, "'gui.script'")):
        f = folder / name
        if f.exists():
            old = f.read_bytes().decode('latin-1')
            new = hooked(old, hook, known)
            if new != old:
                f.write_bytes(new.encode('latin-1'))
    return folder


def plain():
    """a mod that has only the game's own script of the autosave with the command of the stand in it: the originals without a mod
    of the players need it to save a replay by a script (match.py --gamemod none --replay 1)"""
    f = MODS / 'stand-replay' / AUTOSAVE
    f.parent.mkdir(parents=True, exist_ok=True)
    f.write_bytes((GAME / AUTOSAVE).read_bytes())
    return prepare(MODS / 'stand-replay')


# ---------------------------------------------------------------------------------- the record of a unit (TObj)

SIZES = {'Boolean': 1, 'Byte': 1, 'Integer': 4, 'Float': 4, 'String': 4}


def structs(text):
    """({name: [(field, type, count)]}, {constant: number}) of a dmscript.global"""
    consts = {k: int(v) for k, v in re.findall(r'(?m)^\s*(\w+)\s*=\s*(-?\d+)\s*;', text)}
    out = {}
    for name, body in re.findall(r'(?ms)^\s*(T\w+) : struct\.begin\s*?$(.*?)^\s*struct\.end', text):
        out[name] = [(f, t, consts.get(n, n) if n else 1) for f, t, n in          # a count that is not known stays a name
                     re.findall(r'(?m)^\s*(\w+)\s*=\s*(\w+)(?:\[(\w+)\])?\s*(?://.*)?$', body)]
    return out


def merged(shipped, mod):
    """the records as the game has them with a mod: it reads its own dmscript.global first, so the fields of the mod come behind
    the shipped ones, wherever the mod's file has them (measured: builttime of TObj at 929, squad still at 52)"""
    out = dict(shipped)
    for name, fields in mod.items():
        old = shipped.get(name, [])
        known = {f for f, _, _ in old}
        out[name] = old + [x for x in fields if x[0] not in known]
    return out


def offsets(all_, name, packed=False):
    """({field: place}, size). A record inside another one has its fields and its end on multiples of 4 (single bytes
    anywhere), the outer record is packed, but a record in it begins on a multiple of 4 (measured in memory)"""
    at, p = {}, 0
    for f, t, n in all_[name]:
        one = SIZES.get(t) or offsets(all_, t)[1]
        if one > 1 and (not packed or t not in SIZES):
            p += -p % 4
        at[f] = p
        p += one * int(n)
    return at, p + -p % 4


def record(shipped, mod=''):
    """what sampler.lpr and tracer.lpr read of a unit, as names of their layout file; from the texts of dmscript.global"""
    s = merged(structs(shipped), structs(mod))
    o, order, info = offsets(s, 'TObj', True)[0], offsets(s, 'TOrder'), offsets(s, 'TOrderInfo')[0]
    if (order[0]['itype'], order[0]['info'], info['trg'], info['x'], info['y']) != (0, 4, 0, 4, 8) or o['hp'] != 20:
        raise SystemExit('the record of a unit is another one: sampler.lpr has to learn it')
    return {'o_dead': o['bdead'], 'o_built': o['bbuilt'], 'o_inside': o['insideofuid'], 'o_squad': o['squad'],
            'o_order': o['orders'], 'o_next': order[1], 'o_exec': order[0]['bexecute']}


SHIPPED = {'o_dead': 40, 'o_built': 41, 'o_inside': 44, 'o_squad': 52, 'o_order': 172, 'o_next': 56, 'o_exec': 52}


def unit_record(folder=None):
    f = [Path(x) / 'data/scripts/dmscript.global' for x in (GAME, folder) if x]
    if not folder or not f[1].exists():
        return dict(SHIPPED)
    return record(*(x.read_text(encoding='latin-1') for x in f))


# ---------------------------------------------------------------------------------- the copies

def through(text, port):
    """servers.dat with the relay of the stand at PORT for every server (those of a copy behind a slow line)"""
    return re.sub(r'(?m)^(\s*[^/\s=][^=\n]*=\s*)127\.\S+', r'\g<1>127.0.0.1:%d' % port, text)


def behind(folder, port):
    """a second copy of the mod for PORT whose servers.dat names the relay there: the one of the mod goes before that of the
    copy's data. All other files are hard links to those of the mod's folder, so each line costs no room on the disk"""
    new = folder.with_name('%s-relay%d' % (folder.name, port))
    for f in folder.rglob('*'):
        to = new / f.relative_to(folder)
        if f.is_dir():
            to.mkdir(parents=True, exist_ok=True)
        elif f.name.lower() == 'servers.dat':
            to.parent.mkdir(parents=True, exist_ok=True)
            to.write_bytes(through(f.read_bytes().decode('latin-1'), port).encode('latin-1'))
        elif not to.exists():
            to.parent.mkdir(parents=True, exist_ok=True)
            os.link(f, to)
    return prepare(new)


def install(copy_folder, folder, link):
    """the mod in the mods folder of one copy: a link to the one folder, and mods.ini"""
    mods = Path(copy_folder) / 'mods'
    mods.mkdir(parents=True, exist_ok=True)
    for x in mods.iterdir():                                # links of an earlier match with another line; only the links go
        if x.name != folder.name and x.name != 'mods.ini' and (x.is_symlink() or x.is_junction()):
            os.rmdir(x)
    link(mods / folder.name, folder)
    (mods / 'mods.ini').write_text(INI % folder.name, encoding='latin-1')


def main(a):
    if len(a) != 2 or a[0] not in ('check', 'search'):
        raise SystemExit(__doc__)
    if a[0] == 'search':
        return print(search(a[1]))
    print('servers that are not on this computer:', foreign(a[1]) or 'none')
    print('record of a unit:', unit_record(a[1]), 'the shipped one:', SHIPPED)


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
