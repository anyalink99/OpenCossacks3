"""Interface thunk witness (owner decision V1 extended to the thunk operands): compile, gate, derive.

The witness library witness/IntfThunkWitness.dpr links one witness class per native class of declarations.json. Each
witness class is the declaration of the real class (parent, fields, implemented interfaces, the virtual methods that
the native thunks dispatch through VMT slots) in which every statically dispatched interface method is resolved by a
method resolution clause to a dep_<VA> boundary (empty body) naming the installed body that the native thunk jumps to
(owner decision V1 of 2026-12-02). The pinned Delphi 7.1 DCC32 lays out the class's interface thunks, its interface
method tables (IMT) and its IntfTable; describe.vmt_layout (compiled-typeinfo-tails-20261130, pinned) reads both
images.

gate() requires the witness class to describe the native class's interface implementation completely:

* same IntfTable: entry count, GUID, IOffset and getter of every entry, and the same IMT for every entry;
* same IMTs: count, length, and every slot points to the thunk of the same index (thunks ordered by address);
* same thunks: count, kind (static `add ..; jmp` or position independent dispatch body), head bytes, body bytes, and
  the same distance of every thunk from the first one;
* every static thunk of the witness jumps to a detailed-MAP public `<Class>.dep_<VA>` (the only public at that
  address), VA is the native thunk's jump target, and VA is the entry of an accepted ledger function;
* the byte before the first thunk is int3 (CC) in both images.

Not compared: the int3 run after the last thunk and therefore the distance of the IMTs/IntfTable from the VMT. DCC32
pads the thunk run after the class's position in the unit being compiled (measured: the same TInterfacedObject
declaration gives 2 CC in System, 1 or 3 elsewhere; the stock 7.1 DCUs reproduce every native run), so only a compile
of the real unit reproduces it; this route never selects those bytes.

derive() returns, for every gated class, the native rows this route can own: each static thunk's jmp operand
(`branch` model: the bound body minus the end of the operand) and the leading int3 (`raw` cc).
"""
from hashlib import sha256
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.relative_to(ROOT).as_posix() + '/'
sys.path.insert(0, str(HERE.parent / 'compiled-typeinfo-tails-20261130'))
import describe as dsc  # noqa: E402

COMPILER = 'decomp/recovered/tools/Delphi71/bin/DCC32.EXE'
LIBRARY = 'decomp/recovered/tools/Delphi71/lib'
UNIT_DIRS = ['decomp/recovered/pascal-synedit79/upstream']
DPR = 'IntfThunkWitness.dpr'
FLAGS = ['-B', '-Q', '-GD', '-Ebuild', '-Nbuild', '-$O+', '-$R-', '-$Q-', '-$B-']
PUBLIC = re.compile(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\S+)\s*$', re.M)
SEGMENT = re.compile(r'^\s*0001:([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+C=CODE\s+S=\.text\s+G=\S+\s+M=(\S+)', re.M)
DEP = re.compile(r'^(\w+)\.dep_([0-9A-F]{8})$')


def require(ok, why):
    if not ok:
        raise ValueError(why)


def compile_witness(root=ROOT):
    """(image bytes, MAP text) of a fresh compile of witness/ (no cache)."""
    work = Path(tempfile.mkdtemp(prefix='itw', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    try:
        for d in UNIT_DIRS:  # copied, so that DCC32 writes no unit output next to an accepted source
            for f in sorted((root / d).iterdir()):
                if f.is_file() and f.suffix.lower() != '.dcu':
                    shutil.copyfile(f, work / f.name)
        for f in sorted((HERE / 'witness').iterdir()):
            shutil.copyfile(f, work / f.name)
        (work / 'build').mkdir()
        dirs = str(root / LIBRARY)
        run = subprocess.run([str(root / COMPILER), *FLAGS, '-U' + dirs, '-R' + dirs, '-I' + dirs, DPR], cwd=work,
                             capture_output=True, text=True, creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
        require(run.returncode == 0, 'Witness compile failed: ' + run.stdout[-2000:])
        name = DPR[:-4]
        return (work / 'build' / (name + '.dll')).read_bytes(), (work / 'build' / (name + '.map')).read_text('latin1')
    finally:
        shutil.rmtree(work, ignore_errors=True)


class Witness:
    """Compiled witness image with its detailed-MAP publics and unit code segments."""

    def __init__(self, data, map_text):
        self.data = data
        self.image = dsc.Image(data)
        code = self.image.sections[0][0]
        start = map_text.find('Publics by Value')
        end = map_text.find('Line numbers', start)
        self.publics = {}
        for off, name in PUBLIC.findall(map_text[start:end if end > 0 else None]):
            self.publics.setdefault(code + int(off, 16), set()).add(name)
        self.segments = [(code + int(a, 16), code + int(a, 16) + int(n, 16), m) for a, n, m in SEGMENT.findall(map_text)]
        lo, hi = dsc.code_range(self.image)
        self.vmts = {}
        for (kind, name), cells in dsc.named_cells(self.image, lo, hi).items():
            if kind == 'VMT':
                for c in cells:
                    self.vmts.setdefault(name, []).append(c)

    def unit_of(self, va):
        found = [m for a, b, m in self.segments if a <= va < b]
        return found[0] if len(found) == 1 else None

    def vmt(self, cls, unit):
        """The unique VMT named `cls` whose code lies in the witness unit `unit`."""
        hits = [c for c in self.vmts.get(cls.casefold(), []) if self.unit_of(c) == unit]
        require(len(hits) == 1, 'Witness class %s.%s: %d VMTs' % (unit, cls, len(hits)))
        return hits[0]


def interface_part(img, vmt):
    """(intf entries, imts, thunks) of a VMT from describe.vmt_layout, positions absolute.

    intf entries: [(guid hex, IOffset, getter, imt index)]; imts: [[thunk index per slot]];
    thunks: [dict(at, kind 'static'|'body', head hex, body hex, operand at, target, size)] ordered by address."""
    kind, name, rows = dsc.vmt_layout(img, vmt)
    d = {r[0]: r for r in rows}
    thunks = {}
    for role, rel, enc, value, width in rows:
        m = re.match(r'thunk_(\d+)_(head|target|tail|body)$', role)
        if not m:
            continue
        t = thunks.setdefault(int(m.group(1)), {})
        if m.group(2) == 'head':
            t.update(at=vmt + rel, kind='static', head=value, size=width)
        elif m.group(2) == 'body':
            t.update(at=vmt + rel, kind='body', body=value, size=width)
        elif m.group(2) == 'target':
            t.update(operand=vmt + rel, target=value)
            t['size'] = t.get('size', 0) + width
        else:
            t['tail'] = (vmt + rel, value, width)
    order = [thunks[k] for k in sorted(thunks)]
    require([t['at'] for t in order] == sorted(t['at'] for t in order), 'Thunk order')
    starts = [t['at'] for t in order]
    imts, starts_imt = [], []
    n = 0
    while 'imt_%d_slot_0' % n in d:
        slots, s = [], 0
        while 'imt_%d_slot_%d' % (n, s) in d:
            target = d['imt_%d_slot_%d' % (n, s)][3]
            require(target in starts, 'IMT slot outside the thunks')
            slots.append(starts.index(target))
            s += 1
        starts_imt.append(vmt + d['imt_%d_slot_0' % n][1])
        imts.append(slots)
        n += 1
    entries = []
    i = 0
    while 'interface_%d_guid' % i in d:
        vt = d['interface_%d_vtable' % i][3]
        require(vt in starts_imt, 'IntfTable entry without IMT')
        entries.append((d['interface_%d_guid' % i][3], d['interface_%d_offset' % i][3],
                        d['interface_%d_getter' % i][3], starts_imt.index(vt)))
        i += 1
    return name, entries, imts, order


def gate(native, nvmt, witness, wvmt, accepted):
    """Bound rows of one class: [(role, native va, width, model)], or ValueError with the reason."""
    nname, nent, nimt, nth = interface_part(native, nvmt)
    wname, went, wimt, wth = interface_part(witness.image, wvmt)
    require(nname == wname, 'Class name')
    require(nent and nent == went, 'IntfTable entries differ: %s' % nname)
    require(nimt == wimt, 'IMT slots differ: %s' % nname)
    require(len(nth) == len(wth), 'Thunk count differs: %s' % nname)
    rows = []
    for j, (n, w) in enumerate(zip(nth, wth)):
        require(n['kind'] == w['kind'] and n['size'] == w['size'], 'Thunk %d shape: %s' % (j, nname))
        require(n['at'] - nth[0]['at'] == w['at'] - wth[0]['at'], 'Thunk %d position: %s' % (j, nname))
        if n['kind'] == 'body':
            require(n['body'] == w['body'], 'Thunk %d body: %s' % (j, nname))
            continue
        require(n['head'] == w['head'], 'Thunk %d head: %s' % (j, nname))
        names = witness.publics.get(w['target'], set())
        require(len(names) == 1, 'Thunk %d: no unique MAP public at the witness target: %s' % (j, nname))
        m = DEP.match(next(iter(names)))
        require(m and m.group(1) == nname, 'Thunk %d target %s is no dep_ boundary of %s' % (j, names, nname))
        va = int(m.group(2), 16)
        require(va == n['target'], 'Thunk %d: dep_%08X is not the native target %08x: %s' % (j, va, n['target'], nname))
        require(va in accepted, 'Thunk %d: %08x is no accepted ledger entry: %s' % (j, va, nname))
        rel = n['operand'] - nvmt
        rows.append(('thunk_%d_target' % j, n['operand'], 4, ['branch', 'addr@%08x' % va, 'VMT:' + nname, rel + 4]))
    lead_n, lead_w = nth[0]['at'] - 1, wth[0]['at'] - 1
    require(native.bytes(lead_n, 1) == b'\xcc' and witness.image.bytes(lead_w, 1) == b'\xcc', 'Lead int3: ' + nname)
    rows.append(('thunk_lead', lead_n, 1, ['raw', 'cc']))
    return rows


def ledger(read):
    """Accepted entry VAs (recovery/accepted.json)."""
    return {r['va'] for r in json.loads(read('recovery/accepted.json'))['functions']}


def derive(read, witness=None):
    """(records, placements) for every declared class: records = {native vmt: (class, unit, rows)}."""
    decl = json.loads(read(EXP + 'declarations.json'))
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    if witness is None:
        witness = Witness(*compile_witness())
    accepted = ledger(read)
    records, place = {}, {}
    for c in decl['classes']:
        nvmt = int(c['vmt'], 16)
        require(dsc.vmt_head(native, nvmt) == c['class'], 'Native VMT name: ' + c['class'])
        wvmt = witness.vmt(c['class'], c['unit'])
        rows = gate(native, nvmt, witness, wvmt, accepted)
        records[nvmt] = (c['class'], c['unit'], rows)
        place['VMT:' + c['class']] = dict(cell=nvmt, via=['name', c['unit']])
        for role, va, width, m in rows:
            if m[0] == 'branch':
                place[m[1]] = dict(cell=int(m[1][5:], 16), via=['dep', 'dep_' + m[1][5:].upper()])
    return records, place, witness


def digest(data):
    return sha256(data).hexdigest()
