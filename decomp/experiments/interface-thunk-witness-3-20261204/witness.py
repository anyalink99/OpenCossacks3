"""Interface thunk witness 3: layout-only interface blocks from the real unit's own compile (stock units included).

Versioned copy of interface-thunk-witness-2-20261204/witness.py (rules Q-THUNK-1 and Q-THUNK-2; extension
Q-THUNK2-1, .local/wave13/THUNK2/QUESTIONS.md). The V1 operand gate (gate, compile_witness) and the layout gates
(layout_rows, layout_gate) are unchanged; this batch declares layout-only classes (no V1 witness unit), so a class
yields rows only when its layout witness reproduces its whole interface block (every interface role at the same
distance from the VMT and width, every value encoding to the native bytes, int3 before the first thunk in both), and
then the native int3 before the first thunk is a row as well. The jmp operands are never taken from a layout compile.

Layout witnesses (the class's real unit, compiled afresh, never cached):

* `layer`: an installed recovered Pascal layer (profile d7-save-closure-no-carrier-assert-literals-v1; `directory` or
  `directory#key` for one settings variant, key = plan.layer_key), compiled by compiled-typeinfo-tails-20261130
  plan.compile_layer; the installed settings must equal the pinned layers.json (as interface-thunk-witness-2);
* `system`: the installed System layer (unchanged from interface-thunk-witness-2; not used by this batch's classes);
* `stock` (new, Q-THUNK2-1): a Delphi 7 RTL/VCL unit under its own name, from witness/stock/<unit>.pas, a byte copy
  of the decomp/reference/delphi7 file pinned in stock.json. It is compiled alone by the command of the Delphi 7 RTL
  makefile (`dcc32 -q <unit> -z -$D- -u<lib> -r<lib> -n<out>`) with the pinned Delphi 7.1 DCC32 and library (the
  game's compiler), then witness/<dpr>, which only references the declared classes, is linked against that DCU
  (search path: the fresh DCU first, no -B). Each declared class must have its only VMT inside that unit's code
  segment of the detailed MAP. A renamed copy of the unit (C3StockVariants, pascal-variant-source-probe-20261121)
  gives another int3 run after the last thunk (measured: 2 against native 0; the run depends on the unit's own
  code stream).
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

REC = ROOT / 'decomp/recovered'
EXCLUDED = ('functions', 'module', 'claim', 'skipped')
SYSTEM = 'pascal-system-source'
SYSTEM_PROFILE = 'd7-system-unit-source-v1'
SYSTEM_SOURCES = ('System.pas', 'SysInit.pas', 'getmem.inc')
LAYER_PROFILE = 'd7-save-closure-no-carrier-assert-literals-v1'
IFACE = re.compile(r'^(interface_count|interface_\d+_(guid|vtable|offset|getter)|imt_\d+_slot_\d+|thunk_\d+_(head|tail|body))$')

COMPILER = 'decomp/recovered/tools/Delphi71/bin/DCC32.EXE'
LIBRARY = 'decomp/recovered/tools/Delphi71/lib'
UNIT_DIRS = []
DPR = 'IntfThunkWitness3.dpr'
FLAGS = ['-B', '-Q', '-GD', '-Ebuild', '-Nbuild', '-$O+', '-$R-', '-$Q-', '-$B-']
PUBLIC = re.compile(r'^\s*0001:([0-9A-Fa-f]{8})\s+(\S+)\s*$', re.M)
SEGMENT = re.compile(r'^\s*0001:([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]{8})\s+C=CODE\s+S=\.text\s+G=\S+\s+M=(\S+)', re.M)
DEP = re.compile(r'^(\w+)\.dep_([0-9A-F]{8})$')


def require(ok, why):
    if not ok:
        raise ValueError(why)


def compile_witness(root=ROOT):
    """(image bytes, MAP text) of a fresh compile of witness/ (no cache)."""
    work = Path(tempfile.mkdtemp(prefix='itw3', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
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


def layer_key(settings):
    """compiled-typeinfo-tails plan.layer_key: source directory # first 12 hex of the settings' SHA-256."""
    return settings['source_directory'] + '#' + sha256(json.dumps(settings, sort_keys=True).encode()).hexdigest()[:12]


def installed_settings(manifest, layer):
    """Settings (without functions/module/claim/skipped) of the installed recovered layer `layer` (a source directory,
    or `directory#key` for one settings variant of it); all chosen copies must agree."""
    source, _, key = layer.partition('#')
    found = [{k: v for k, v in item.items() if k not in EXCLUDED} for item in manifest['pascal_layers']
             if item.get('source_directory') == source and item.get('origin') == 'recovered_pascal']
    if key:
        found = [f for f in found if layer_key(f) == layer]
    require(found, 'Layer not installed: ' + layer)
    require(all(f == found[0] for f in found[1:]), 'Installed layer settings differ: ' + layer)
    return found[0]


def _pinned(path, expected):
    target = REC / path
    require(sha256(target.read_bytes()).hexdigest() == expected, 'Changed layout witness input: ' + path)
    return target


def compile_system(settings, dpr):
    """Fresh image of witness/<dpr> linked against the accepted System.pas (the System layer's two commands)."""
    require(settings.get('compiler_profile') == SYSTEM_PROFILE, 'Unexpected System compiler profile')
    compiler = _pinned(settings['compiler'], settings['compiler_sha256'])
    files = {Path(item['path']).name: item for item in settings['sources']}
    require(set(SYSTEM_SOURCES) <= set(files), 'System sources missing')
    home = Path(tempfile.mkdtemp(prefix='itw3s', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    try:
        for name in SYSTEM_SOURCES:
            shutil.copyfile(_pinned(files[name]['path'], files[name]['sha256']), home / name)
        shutil.copyfile(HERE / 'witness' / dpr, home / dpr)
        (home / 'build').mkdir()
        for flags in (['-Q', 'System.pas', '-M', '-Y', '-Z', '-$D+', '-$L+', '-Nbuild'],
                      ['-Q', '-GD', '-Ebuild', '-Nbuild', '-Ubuild', '-$O+', '-$D+', '-$L+', dpr]):
            run = subprocess.run([str(compiler), *flags], cwd=home, capture_output=True, text=True, errors='replace',
                                 creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
            require(run.returncode == 0, 'System layout witness compile failed: ' + run.stdout[-2000:])
        return (home / 'build' / (dpr[:-4] + '.dll')).read_bytes()
    finally:
        shutil.rmtree(home, ignore_errors=True)


def compile_layer(settings):
    """Fresh image of an installed layer (compiled-typeinfo-tails plan.compile_layer, the layer's own profile)."""
    require(settings.get('compiler_profile') == LAYER_PROFILE, 'Unexpected layer compiler profile')
    _pinned(settings['compiler'], settings['compiler_sha256'])
    import plan  # compiled-typeinfo-tails-20261130 (pinned)
    return plan.compile_layer(settings, 'C:/Temp' if Path('C:/Temp').is_dir() else None)


STOCK_FLAGS = ['-Q', '-Z', '-$D-']  # Delphi 7 RTL makefile: $(DCC) sys\<unit> -z $(RTLDEBUG) -u$(LIB) -r$(LIB) -n$(LIB)
LINK_FLAGS = ['-Q', '-GD', '-Ebuild', '-Nbuild']


def compile_stock(unit, read, classes):
    """Fresh image of witness/<dpr> linked against the stock unit `unit` compiled from witness/stock/<unit>.pas."""
    pinned = json.loads(read(EXP + 'stock.json'))[unit]
    source = read(EXP + 'witness/stock/' + unit + '.pas')
    require(sha256(source).hexdigest() == pinned['sha256'] == sha256(read(pinned['reference'])).hexdigest(),
            'Stock unit differs from its decomp/reference/delphi7 file: ' + unit)
    compiler, library = str(ROOT / COMPILER), str(ROOT / LIBRARY)
    home = Path(tempfile.mkdtemp(prefix='itw3k', dir='C:/Temp' if Path('C:/Temp').is_dir() else None))
    try:
        units = home / 'u'
        units.mkdir()
        (home / 'build').mkdir()
        (units / (unit + '.pas')).write_bytes(source)
        for flags, cwd in (([unit + '.pas', *STOCK_FLAGS, '-U' + library, '-R' + library, '-N.'], units),
                           ([*LINK_FLAGS, '-U' + str(units) + ';' + library, '-R' + library, '-I' + library,
                             pinned['dpr']], home)):
            if cwd == home:
                (units / (unit + '.pas')).unlink()  # the link uses the fresh DCU, it does not recompile the unit
                require((units / (unit + '.dcu')).is_file(), 'Stock unit compile wrote no DCU: ' + unit)
                shutil.copyfile(HERE / 'witness' / pinned['dpr'], home / pinned['dpr'])
            run = subprocess.run([compiler, *flags], cwd=cwd, capture_output=True, text=True, errors='replace',
                                 creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
            require(run.returncode == 0, 'Stock layout witness compile failed: ' + run.stdout[-2000:])
        name = pinned['dpr'][:-4]
        data = (home / 'build' / (name + '.dll')).read_bytes()
        witness = Witness(data, (home / 'build' / (name + '.map')).read_text('latin1'))
        for cls in classes:
            witness.vmt(cls, unit)  # the only VMT of the class lies in the unit's code segment
            require(len(witness.vmts.get(cls.casefold(), [])) == 1, 'Stock layout witness of %s: VMTs' % cls)
        return data
    finally:
        shutil.rmtree(home, ignore_errors=True)


def layout_vmt(img, name):
    """The only VMT named `name` in a layout witness image."""
    lo, hi = dsc.code_range(img)
    cells = dsc.named_cells(img, lo, hi).get(('VMT', name.casefold()), set())
    require(len(cells) == 1, 'Layout witness of %s: %d VMTs' % (name, len(cells)))
    return next(iter(cells))


def layout_rows(native, nvmt, img, lvmt, name):
    """(rows, refused) of the interface roles of the layout witness class placed at the native VMT.

    rows: [(role, native va, width, model)] whose distance and width agree (describe.model) and whose value encodes
    to the native bytes; refused: [(role, reason)] of the interface roles that are not selected."""
    kind, cname, rows, refused = dsc.model(img, lvmt, native, nvmt, lambda value: None, 'VMT:' + name)
    require(cname == name, 'Layout witness class name')
    out, why = [], [(role, reason) for role, reason in refused if IFACE.match(role)]
    for role, va, width, m in rows:
        if not IFACE.match(role):
            continue
        data, _ = dsc.encode(m, {'VMT:' + name: nvmt}, width)
        if native.bytes(va, width) != data:
            why.append((role, 'value'))
            continue
        out.append((role, va, width, m))
    require(out, 'Layout witness of %s: no interface role agrees' % name)
    return out, why


def layout_gate(native, nvmt, img, lvmt, name, complete):
    """layout_rows plus: the first thunk at the same distance from the VMT and int3 before it in the layout witness.

    complete (a class without V1 witness): the layout witness must reproduce every interface role of the native class
    (no refusal), and the native int3 before the first thunk is added (`raw` cc); the jmp operands are not compared."""
    rows, why = layout_rows(native, nvmt, img, lvmt, name)
    nfirst = interface_part(native, nvmt)[3][0]['at']
    lfirst = interface_part(img, lvmt)[3][0]['at']
    require(lfirst - lvmt == nfirst - nvmt, 'First thunk distance of the layout witness: ' + name)
    require(img.bytes(lfirst - 1, 1) == b'\xcc', 'Lead int3 of the layout witness: ' + name)
    if complete:
        roles = {r[0] for r in dsc.vmt_layout(native, nvmt)[2] if IFACE.match(r[0])}
        require(not why and {r[0] for r in rows} == roles, 'Layout witness does not reproduce the block: ' + name)
        require(native.bytes(nfirst - 1, 1) == b'\xcc', 'Lead int3: ' + name)
        rows = rows + [('thunk_lead', nfirst - 1, 1, ['raw', 'cc'])]
    return rows, why


def layout_images(decl, read, cache=None):
    """{layout key: image bytes} of the declared layouts, compiled afresh (no cache) unless `cache` is given."""
    if cache is not None:
        return cache
    manifest = json.loads(read('decomp/recovered/project.json'))
    pinned = json.loads(read(EXP + 'layers.json'))
    out = {}
    for c in decl['classes']:
        spec = c.get('layout')
        if not spec:
            continue
        (kind, value), = spec.items()
        key = kind + ':' + value
        if key in out:
            continue
        if kind == 'stock':
            out[key] = compile_stock(value, read, [d['class'] for d in decl['classes']
                                                    if d.get('layout') == {'stock': value}])
            continue
        source = SYSTEM if kind == 'system' else value
        settings = installed_settings(manifest, source)
        require(pinned.get(source) == settings, 'Installed layer differs from layers.json: ' + source)
        out[key] = compile_system(settings, value) if kind == 'system' else compile_layer(settings)
    return out


def derive(read, witness=None, layouts=None):
    """(records, placements, witness, refused) for every declared class: records = {native vmt: (class, unit, rows)}."""
    decl = json.loads(read(EXP + 'declarations.json'))
    native = dsc.Image(read('decomp/game/cossacks.exe'))
    if witness is None and any(c.get('unit') for c in decl['classes']):
        witness = Witness(*compile_witness())
    images = layout_images(decl, read, layouts)
    accepted = ledger(read)
    records, place, refused = {}, {}, {}
    for c in decl['classes']:
        nvmt = int(c['vmt'], 16)
        require(dsc.vmt_head(native, nvmt) == c['class'], 'Native VMT name: ' + c['class'])
        unit = c.get('unit')
        require(unit or c.get('layout'), 'Neither V1 witness nor layout: ' + c['class'])
        rows = gate(native, nvmt, witness, witness.vmt(c['class'], unit), accepted) if unit else []
        if c.get('layout'):
            (kind, value), = c['layout'].items()
            img = dsc.Image(images[kind + ':' + value])
            extra, why = layout_gate(native, nvmt, img, layout_vmt(img, c['class']), c['class'], complete=not unit)
            rows = rows + extra
            refused[c['class']] = why
        unit = unit or c['real_unit']
        records[nvmt] = (c['class'], unit, rows)
        place['VMT:' + c['class']] = dict(cell=nvmt, via=['name', unit])
        for role, va, width, m in rows:
            if m[0] == 'branch':
                place[m[1]] = dict(cell=int(m[1][5:], 16), via=['dep', 'dep_' + m[1][5:].upper()])
    return records, place, witness, refused


def digest(data):
    return sha256(data).hexdigest()
