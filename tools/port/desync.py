"""Desynchronisation tests: every unit of all copies of the network stand (net.py) compared by its unique id.

The original game only: the objects are read from the memory of the running copies (nothing is written, the game is
not paused), so a comparison takes some 100 ms and does not change what it measures. The orders and the creations go
through the game's own scripts (WriteNew on the host, WriteMove, WriteSquadNew ... on the copy that gives the order).

  desync.py game N [--ai K] [--peace] [--speed S]   N copies in a network game without peace time
  desync.py watch SECONDS [--every S] [--out FILE]   compares all copies again and again
  desync.py show                                     one comparison
  desync.py selftest                                 the comparison on made-up objects, no game
  desync.py match --exe port,original,original,port --teams 2x2 --units 2000 --seconds 180 --seed 7 --line lan --out NAME
                                                     a whole match of originals and ports (stand/match.py): armies,
                                                     bases, orders, measurements, a summary in desync-results/NAME.json
The game goes on until net.py stop. What the tests found: port/DESYNC.md, section 11."""
import ctypes
import math
import pickle
import re
import struct
import sys
import threading
import time
import zlib
from ctypes import wintypes as wt
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import net  # noqa: E402

k32 = ctypes.WinDLL('kernel32', use_last_error=True)
k32.OpenProcess.restype = wt.HANDLE
k32.ReadProcessMemory.argtypes = [wt.HANDLE, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p]
ntdll = ctypes.WinDLL('ntdll')
ntdll.NtSuspendProcess.argtypes = ntdll.NtResumeProcess.argtypes = [wt.HANDLE]

LOG_LIMIT = 300 << 20
SPEED_NORMAL = 10.0                       # one game second for each second
# state tags (dmscript.global)
TAG_BITS = {'none': 0, 'birth': 1, 'death': 2, 'idle': 3, 'walk': 4, 'turn': 5, 'attack': 7, 'build': 8, 'extract': 9,
            'execute_none': 10, 'execute_move': 11, 'hide': 25, 'sync_stp': 29, 'sync_endpoint': 30}
# the fields of the script record TObj that are kept (dmscript.global; every field takes 4 bytes, Booleans one)
OBJ_LEN = 0x90


class Memory:
    """the objects of a running original (cossacks_gog.exe), read only"""

    def __init__(self, pid):
        self.pid = pid
        self.h = k32.OpenProcess(0x0400 | 0x0010 | 0x0800, False, pid)          # query, read, suspend
        if not self.h:
            raise OSError('no access to process %d' % pid)
        self.args = {}                    # (object, unique id) -> address of its TObj
        self.first = 1                    # objects of the map are skipped after the first look

    def read(self, addr, n):
        b = ctypes.create_string_buffer(n)
        got = ctypes.c_size_t()
        k32.ReadProcessMemory(self.h, addr, b, n, ctypes.byref(got))
        return b.raw[:got.value]

    def u32(self, addr):
        d = self.read(addr, 4)
        return struct.unpack('<I', d)[0] if len(d) == 4 else 0

    def project(self):
        return self.u32(self.u32(0x905134) + 0x4C)

    def game_time(self, prj=None):
        prj = prj or self.project()
        d = self.read(self.u32(prj + 0x6C) + 0x108, 8)
        return struct.unpack('<d', d)[0] / SPEED_NORMAL if len(d) == 8 else 0.0

    def frame(self):
        """the time of the last frame, s"""
        d = self.read(self.project() + 0xD8, 8)
        return struct.unpack('<d', d)[0] if len(d) == 8 else 0.0

    def table(self):
        """the addresses of all objects, the index is the unique id"""
        part = self.u32(self.u32(self.u32(self.project() + 0x58) + 0x34) + 0xB0)
        lst = self.u32(part + 0x190)
        items, count = self.u32(lst + 8), self.u32(lst + 0xC)
        d = self.read(items, 4 * count)
        return struct.unpack('<%dI' % (len(d) // 4), d)

    def tobj(self, obj, uid, objdata):
        a = self.args.get((obj, uid))
        if a is None:
            rec = self.u32(self.u32(self.u32(self.u32(objdata + 0x28) + 0x10) + 0x1C) + 0xC)
            a = self.u32(self.u32(rec + 0x24)) if rec else 0
            self.args[obj, uid] = a
        return a

    def snapshot(self):
        """{uid: (kind, player, country, id, x, z, hp, tag, target uid, stp x, stp z, squad, dead, order type)} of the
        units and buildings (kind 1), and of the projectiles (kind 3, only the kind counts)"""
        t0 = time.time()
        prj = self.project()
        gt = self.game_time(prj)
        out, ptr = {}, {}
        table = self.table()
        for uid in range(self.first, len(table)):
            obj = table[uid]
            if not obj:
                continue
            w = self.read(obj, 0x194)
            if len(w) < 0x194 or struct.unpack_from('<i', w, 0x174)[0] != uid:
                continue
            ptr[obj] = uid
            data = struct.unpack_from('<I', w, 0xC8)[0]
            t = self.read(self.tobj(obj, uid, data), OBJ_LEN)
            if len(t) < OBJ_LEN:
                continue
            kind = struct.unpack_from('<i', t, 0)[0]
            if kind != 1:
                if kind == 3:                                 # 0 and 2: trees, stones, decoration
                    out[uid] = (kind,)
                continue
            p = self.read(struct.unpack_from('<I', w, 0x44)[0] + 0x1C, 12)
            if len(p) < 12:
                continue
            x, _, z = struct.unpack('<3f', p)
            _, tid, _, pl, cid, hp = struct.unpack_from('<6i', t, 0)
            tag = struct.unpack_from('<I', w, 0x188)[0]
            sto = struct.unpack_from('<I', w, 0xB0)[0]
            sx, _, sz = struct.unpack_from('<3f', w, 0xB8)
            dead, squad = t[OFS['bdead']], struct.unpack_from('<i', t, OFS['squad'])[0]
            out[uid] = (1, pl, cid, tid, x, z, hp, tag, sto, sx, sz, squad, dead)
        out = {u: v if v[0] != 1 else v[:8] + (ptr.get(v[8], 0),) + v[9:] for u, v in out.items()}
        if self.first == 1 and out:
            self.first = min(out)                             # everything before belongs to the map
        return {'t': t0, 'took': time.time() - t0, 'gt': gt, 'next': len(table), 'obj': out}

    def suspend(self):
        ntdll.NtSuspendProcess(self.h)

    def resume(self):
        ntdll.NtResumeProcess(self.h)


OFS = {'bdead': 40, 'squad': 52}


def snapshots(mems):
    """one of every copy, read at the same moment"""
    out = [None] * len(mems)

    def one(i):
        out[i] = mems[i].snapshot()
    th = [threading.Thread(target=one, args=(i,)) for i in range(len(mems))]
    for t in th:
        t.start()
    for t in th:
        t.join()
    return out


def compare(host, client, sample=5):
    """the differences of one client: counts, shares and the worst ones"""
    h, c = host['obj'], client['obj']
    units = [u for u in h if h[u][0] == 1]
    r = {'gt': host['gt'], 'dt': client['gt'] - host['gt'], 'next': client['next'] - host['next'],
         'n': len(units), 'lack': [], 'extra': [], 'other': [], 'd1': 0, 'd4': 0, 'd16': 0, 'far': (0.0, 0),
         'hp': 0, 'hpsum': 0, 'tag': 0, 'squad': 0, 'dist': []}
    for u in units:
        a, b = h[u], c.get(u)
        if b is None:
            if not a[12]:                                     # a dying one is removed at different moments
                r['lack'].append(u)
            continue
        if b[0] != 1 or a[1:4] != b[1:4]:
            r['other'].append(u)
            continue
        d = math.hypot(a[4] - b[4], a[5] - b[5])
        r['dist'].append(d)
        r['d1'] += d > 1
        r['d4'] += d > 4
        r['d16'] += d > 16
        if d > r['far'][0]:
            r['far'] = (d, u)
        r['hp'] += a[6] != b[6]
        r['hpsum'] += abs(a[6] - b[6])
        r['tag'] += (a[7] ^ b[7]) & 0x3FFFFFF != 0
        r['squad'] += (a[11] >= 0) != (b[11] >= 0)
    r['extra'] = [u for u in c if c[u][0] == 1 and u not in h and not c[u][12]]
    r['dist'].sort()
    return r


def line(r):
    d = r['dist']
    return ('gt %7.1f %+5.2f s | next id %+d | units %d, lack %d, extra %d, other type/owner %d | distance: median '
            '%.2f, >1: %d, >4: %d, >16: %d, largest %.1f (uid %d) | hit points: %d differ, sum %d | tags %d | squad %d'
            % (r['gt'], r['dt'], r['next'], r['n'], len(r['lack']), len(r['extra']), len(r['other']),
               d[len(d) // 2] if d else 0, r['d1'], r['d4'], r['d16'], r['far'][0], r['far'][1], r['hp'], r['hpsum'],
               r['tag'], r['squad']))


class Logs:
    """the new lines of the newest log of a copy, the interesting ones counted by kind"""
    KINDS = (('invalid action', r'Invalid action'), ('invalid uid', r'created invalid (?:proj )?uid'),
             ('unknown object', r'invalid uid\(|unknown gameobject|free invalid'), ('sync', r'nextuid|SyncClient|SyncServer|sync'),
             ('squad', r'squid|psquad|Squad not created'), ('net error', r'NET ERROR'), ('exception', r'xception|Access viol'),
             ('error', r'(?i)error'))

    def __init__(self, copy):
        logs = sorted((copy.game / 'log').glob('cos_*.log'), key=lambda f: f.stat().st_mtime)
        self.path = logs[-1] if logs else None
        self.pos = self.path.stat().st_size if logs else 0
        self.count = {}
        self.first = {}

    def size(self):
        return self.path.stat().st_size if self.path else 0

    def update(self, gt=0.0, keep=6):
        """counts what is new; [(kind, line)] of the first KEEP lines of each kind"""
        new = []
        if not self.path:
            return new
        with open(self.path, 'rb') as f:
            f.seek(self.pos)
            d = f.read(32 << 20)
        d = d[:d.rfind(b'\n') + 1]
        self.pos += len(d)
        for t in d.decode('latin-1').splitlines():
            if 'FileStreamExists' in t:                       # a file asked for that is not there: the answer files
                continue
            for kind, pat in self.KINDS:
                if re.search(pat, t):
                    self.count[kind] = self.count.get(kind, 0) + 1
                    if self.count[kind] <= keep:
                        self.first.setdefault(kind, []).append((gt, t.strip()))
                        new.append((kind, t.strip()))
                    break
        return new


# ------------------------------------------------------------------------------------------ orders by scripts

def spawn(player, units, cid=6):
    """script for the HOST: units (base name, x, z) of PLAYER, made as a building makes them (WriteNew: created here
    and sent to all)"""
    s = ['var pl : Integer = GetPlayerHandleByIndex(%d);' % player,
         'var a : Pointer = StateMachineGetArgDataByInd(GetPlayerStateMachineHandle(pl), gc_argplayer_plr);']
    for name, x, z in units:
        s.append("if (GetMapCollisionTag(%.3f, %.3f, False)=0) then begin TPlayerArgs(a).fracename := 'units'; "
                 "TPlayerArgs(a).fbasename := '%s'; TPlayerArgs(a).fposx := %.3f; TPlayerArgs(a).fposz := %.3f; "
                 "TPlayerArgs(a).fcid := -%d; PlayerExecuteStateByHandle(pl, 'WriteNew'); end;" % (x, z, name, x, z, cid))
    return '\n'.join(s) + '\n'


# the units of a player in a list; %(cond)s: a condition on h (the handle) and p (its TObj)
PICK = """var pl : Integer = GetPlayerHandleByIndex(%(player)d);
var list : TIntegerList;
var i : Integer;
for i:=0 to GetPlayerGameObjectsCountByHandle(pl)-1 do
begin
   var h : Integer = GetGameObjectHandleByIndex(i, pl);
   if (_misc_GetBaseObjID(h)=gc_baseid_obj) then
   begin
      var p : Pointer = _unit_GetTObj(h);
      if (p<>nil) and (not TObj(p).bdead) and (not gObjProp[TObj(p).cid][TObj(p).id].bbuilding) and (%(cond)s) then
      list.Add(h);
   end;
end;
res := 'picked='+IntToStr(list.GetCount);
"""


def move(player, x, z, cond='True', attack=False):
    """script for the copy of PLAYER: its units that meet COND go to a place, as the player's click orders it"""
    return (PICK % {'player': player, 'cond': cond}) + (
        "if (list.GetCount>0) then _player_SetUnitsPosition(%d, %s, list, %.3f, %.3f, 0, -1);\n"
        % (player, 'gc_obj_order_move_mode_attack' if attack else 'gc_obj_order_move_mode_default', x, z))


# ------------------------------------------------------------------------------------------ a game

def start(n, ai=0, peace=False, speed=None):
    copies = net.start(n, net.EXES['original'])
    for c in copies:
        net.say(c.name, c.login('net%d' % c.i))
    time.sleep(5)
    net.room(copies)
    time.sleep(3)
    old = net.START
    if not peace:
        net.START = net.START.replace('gc_mapsettings_peacetime_15', 'gc_mapsettings_peacetime_default')
    try:
        ok = net.go(copies, ai)
    finally:
        net.START = old
    if not ok:
        raise SystemExit('the maps differ or a file was lost: this game cannot be used')
    if speed:
        copies[0].command('SetTimeSpeedFactor(%g);' % speed)
    return copies


def players(copies):
    """the player of every copy"""
    return [int(c.command("res := 'player='+IntToStr(GetPlayerIndexByHandle(GetPlayerHandleInterfaceIO));")['player'])
            for c in copies]


def pack(series, path):
    Path(path).write_bytes(zlib.compress(pickle.dumps(series, protocol=4), 6))


def unpack(path):
    return pickle.loads(zlib.decompress(Path(path).read_bytes()))


def selftest():
    u = (1, 0, 6, 5, 1.0, 2.0, 100, 8, 0, 1.0, 2.0, -1, 0)
    moved, other = u[:4] + (4.0, 6.0) + u[6:], u[:3] + (9,) + u[4:]
    host = {'gt': 10.0, 'next': 9, 'obj': {5: u, 6: u, 7: u, 8: (3,)}}
    client = {'gt': 9.5, 'next': 8, 'obj': {5: moved, 6: other, 9: u}}
    r = compare(host, client)
    assert (r['n'], r['lack'], r['extra'], r['other'], r['next']) == (3, [7], [9], [6], -1), r
    assert (r['d1'], r['d4'], r['d16'], r['far']) == (1, 1, 0, (5.0, 5)), r
    net.say('selftest passed')


def main():
    a = sys.argv[1:]
    if not a:
        print(__doc__)
        return
    opts = {k: v for k, v in zip(a, a[1:] + [''])}
    if a[0] == 'selftest':
        selftest()
    elif a[0] == 'match':
        sys.path.insert(0, str(Path(__file__).parent / 'stand'))
        import match
        raise SystemExit(match.main(a[1:]))
    elif a[0] == 'game':
        start(int(a[1]), int(opts.get('--ai', 0)), '--peace' in a, float(opts.get('--speed', 0)) or None)
    elif a[0] in ('show', 'watch'):
        copies = net.saved_copies()
        mems, logs = [Memory(c.pid) for c in copies], [Logs(c) for c in copies]
        end, series = time.time() + (float(a[1]) if a[0] == 'watch' else 0), []
        while True:
            s = snapshots(mems)
            for c, x in zip(copies[1:], s[1:]):
                net.say(c.name, line(compare(s[0], x)))
            series.append(s)
            for c, l in zip(copies, logs):
                for kind, text in l.update(s[0]['gt']):
                    net.say('   ', c.name, kind + ':', text[:300])
                if l.size() > LOG_LIMIT:
                    net.stop()
                    raise SystemExit('the log of %s is above 300 MB: stopped' % c.name)
            if time.time() >= end:
                break
            time.sleep(float(opts.get('--every', 10)))
        if '--out' in opts:
            pack(series, opts['--out'])


if __name__ == '__main__':
    main()
