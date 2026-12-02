"""Package proved winners as a template round: units, dpr, selection/targets, build/verify from a base round.

    python tools/d7_lifter/pack.py FINAL.json[,MORE.json ...] ROUND BASE_ROUND README.md GENERATOR.py [EXTRA.py ...]

FINAL.json is a list of winners (drive.py's winners.json values). The experiment is
decomp/experiments/game-template-bodies-ROUND-DATE and the units go to
decomp/recovered/pascal-game-template-bodies-ROUND-DATE; build.py and verify.py are copied from
the BASE_ROUND experiment (DATE and BASE_DATE env, default 20261123). The generator files are
stored in the experiment as its frozen inputs. Claim, build, freeze and ledger follow in finalize.sh.
Companion units of imported-data cells (GC<key>) are written too; their cells are bound only by
the build.py of round 30 or later (float constants from round 31), so use BASE_ROUND >= 31.
TOOLCHAIN=delphi71 makes the round compile, and install its layer, with the Delphi 7.1 Update set (toolchain71.py).
The build gets the rules-wave branches of 2026-11-30 (tools/d7_lifter/rules_wave.py: new bounds/link profiles, the
d7-data-refs-v1 binder, threadvar witnesses in the program file); RULES_WAVE=0 packages without them.
DCU_RETIRE=1 (stock DCU retirement, owner decision 2026-11-30): every row installs a proved Pascal body at the identical
interval of an installed stock_dcu row; the round's layer declares the retirements and its install drops those rows
from their stock layer after tools/recovery_dcu_retirement_v2.exchange (the reviewed exchange of rounds 202/244: same VA,
size, file offset, native hash and routine, the link proof replaying to that hash) accepts them.
INDEX_SPLIT=1 (index-split-v1, RULES4): a row may own the chunks of a fixed-index entry that lie wholly inside it while the
entry's other chunks belong to another proved routine (decomp/toolchain/c3/d7_index_split.py); rows list them as
`splits`, the build checks each row's index view with that module, verify.py admits exactly these entries.
EXTEND=1 (source extension v1, RULES4): every row grows an accepted recovered_pascal row of the same routine at the same
VA by bytes its fresh proof owns (tools/recovery_source_extension.py); the old rows are recorded in extends.json, the
round's layer declares `source_extension` and its install drops those rows from their layers.
A round of d7-guarded-two-level-case-v2 rows gets the case-table gap edits of rules_wave.py (wave 10): the guarded-case
sub-branch of the rules link profiles, and a multi-chunk index entry only when every gap between its chunks is exactly
one dispatch's case tables (decomp/toolchain/c3/d7_case_table_gap.py, d7-case-table-gap-v1).
A round of d7-rtl-except-handler-v1 rows (the RTL's BASM exception dispatchers) gets that profile's branch of the rules
link profiles (rules_wave.py RTLX_EDITS, wave 10).
PROGRAM round (wave 10 PROG): when the items carry `program` (all of them, one program, one .dpr text = their `text`),
the round's carrier is that real program: <program>.dpr (the items' text, not a GameTemplateBodies library with Keep[])
and its companion units; build.py compiles <program>.exe and reads <program>.map (rules_wave.PROG_EDITS: the
d7-program-block-v1 branch for the main block, every other row on the ordinary paths); verify.py installs the layer
with that entry point and image. Selection rows keep `program` and `native_finalization`.
A round of d7-except-compiler-tail-dead-done-v1 rows (early finally transitions with the dead DoneExcept completion) gets
that profile's module in the exception branch (rules_wave.py XTDD_EDITS, wave 10 TOOLS2).
"""
import json, os, re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
DATE = os.environ.get('DATE', '20261123'); BASE_DATE = os.environ.get('BASE_DATE', '20261123')
final, rnd, base, readme, *gens = sys.argv[1:]
# FINAL may list several winner files (comma-separated): one round per checkpoint keeps the
# number of fresh round verifiers, each with its own library compile, small
items, _seen = [], set()
for _f in final.split(','):
    for _g in json.loads(Path(_f).read_bytes()):
        if _g['va'] not in _seen:
            _seen.add(_g['va']); items.append(_g)
# dcc32 stops with "Line too long (more than 1023 characters)": report it here, before the round's build
_long = [hex(g['va']) for g in items
         for t in [g['text'], *g.get('extra', {}).values()] if any(len(l) > 1023 for l in t.splitlines())]
if _long:
    raise SystemExit('pack: source lines over 1023 characters (wrap them at spaces outside strings): ' + ', '.join(sorted(set(_long))))
# BASM (`asm` blocks in Pascal units) is source since 2026-11-28 (PROGRESS.md, owner decision): it is compiled by dcc32
# and proved like any body; the rows are listed so the metric can show BASM as its own line
# (tools/d7_lifter/basm_split.py). The machine NASM translation is not a Pascal unit and never reaches pack.
_strip = lambda t: re.sub(r"'[^'\n]*'|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*", ' ', t, flags=re.S)
_asm = sorted(hex(g['va']) for g in items for t in [g['text'], *g.get('extra', {}).values()] if re.search(r'\basm\b', _strip(t), re.I))
if _asm:
    print('pack: BASM unit(s) ' + ', '.join(_asm))
# rules wave 3 (RULES3): an item's proof profile is the probe's (`proved.profile`, as the RULES2/RULES3 packaging lists
# carry it) when the item has none of its own; a stated profile must agree with it. Without the profile a row of a
# dedicated link profile takes the ordinary path of the round build and fails there (incomplete_decode, handler_gaps,
# graph_indirect_control_flow) although the probe proved it.
for _g in items:
    _p = (_g.get('proved') or {}).get('profile')
    if _g.get('profile') is None and _p:
        _g['profile'] = _p
    elif _p and _g.get('profile') != _p:
        raise SystemExit(f"pack: {_g['va']:08X} profile {_g.get('profile')} differs from its probe result {_p}")
_profiles = {g.get('profile') for g in items}
sys.path.insert(0, str(Path(__file__).resolve().parent))
from installed_profiles import installed as _installed, extensions as _extensions, BOUNDS_ONLY as _BOUNDS_ONLY
import rules_wave
_RULES = os.environ.get('RULES_WAVE', '1') == '1'
# bounds-only profiles (large-body walks; the rules wave's condjump/seh/plain-imm/opcodes walks) are ordinary rows
_bounds_only = ('d7-large-body-bounds-v1', 'd7-large-body-cmc-bounds-v1', 'd7-large-body-btr-bounds-v1') + (_BOUNDS_ONLY if _RULES else ())
_uninstallable = sorted(p for p in _profiles - {None} if p not in _installed() | set(_extensions()) and p not in _bounds_only)
if _uninstallable:
    # the whole-image installer has no replay for these: the round would fail late in the full EXE build
    raise SystemExit('pack: no installed replay for proof profile(s) ' + ', '.join(_uninstallable) + ' (see installed_profiles.py)')
if len(_profiles) > 1:
    raise SystemExit('pack: rows with a proof profile (try/except) need a round of their own: ' + repr(sorted(map(str, _profiles))))
# PROG (wave 10): a program round (all items one program and one .dpr text)
_program = {g.get('program') for g in items}
if len(_program) != 1 or (_program != {None} and (len({g['text'] for g in items}) != 1 or any(g['unit'] != g['program'] for g in items))):
    raise SystemExit('pack: program items must form a whole round of one program text (unit = program)')
_program = next(iter(_program))
if _program and not _RULES:
    raise SystemExit('pack: a program round needs the rules wave (rules_wave.PROG_EDITS)')
E = ROOT / f'decomp/experiments/game-template-bodies-{rnd}-{DATE}'
U = ROOT / f'decomp/recovered/pascal-game-template-bodies-{rnd}-{DATE}'
E.mkdir(parents=True, exist_ok=True); U.mkdir(parents=True, exist_ok=True)
sel, targets = [], {}
DECL = re.compile(r'\s*(?:class )?(function|procedure|constructor) ')
for g in items:
    (U / (g['unit'] + ('.dpr' if _program else '.pas'))).write_bytes(g['text'].replace('\r\n', '\n').encode('latin-1'))
    sel.append(dict(idr_name=g['name'], symbol=g['symbol'], unit=g['unit'], va=g['va'], size=g['size'], **({'profile': g['profile']} if g.get('profile') else {}),
                    **({k_: g[k_] for k_ in ('program', 'native_finalization') if g.get(k_)} if _program else {})))
    # PROG: the program text has no interface/implementation (its dep_ boundaries are in the companion units)
    iface, impl = g['text'].split('\nimplementation\n', 1) if not _program else ('', '')
    calls_text = '\n'.join(l for l in impl.split('\n') if not DECL.match(l))
    # rules wave 2 (RULES2): a dep_ method of any class binds as probe.py binds it (every MAP name `Unit.[Class.]dep_X`):
    # TC<slot> stand-ins, real class shapes (TOSWParserStruct.dep_00895430); only the view classes T[VWDPM]<VA> were read
    # here before, and such rows failed in the round build (unresolved operand) although the probe proved them
    for m in re.finditer(r'^(?:class )?(?:function|procedure|constructor) (?:(T[VWDPM][0-9A-F]{8}(?:_\d+)?|[A-Za-z_]\w*)\.)?(dep_([0-9A-F]{8}))', impl, re.M):
        # a stub method left on a class view that nothing calls is dropped by the linker
        if m[1] and re.fullmatch(r'TW[0-9A-F]{8}(?:_\d+)?', m[1]) and not re.search(r'\b' + m[2] + r'\b', calls_text):
            continue
        targets[g['unit'] + '.' + (m[1] + '.' if m[1] else '') + m[2]] = int(m[3], 16)
    for line in re.findall(r'^var ([^:\n]*):', iface, re.M):
        for nm in re.findall(r'dep_([0-9A-F]{8})', line):
            targets[g['unit'] + '.dep_' + nm] = int(nm, 16)
    # rules wave 2 (RULES2): interface variables of a `var` block (`var` on its own line, then `  dep_X: T;`) bind as in
    # probe.py (every MAP name `Unit.dep_X`); a name the MAP lacks (not a variable) is dropped by build.py as eliminated
    for line in re.findall(r'^[ \t]+(dep_[0-9A-F]{8}(?:[ \t]*,[ \t]*dep_[0-9A-F]{8})*)[ \t]*:', iface, re.M):
        for nm in re.findall(r'dep_([0-9A-F]{8})', line):
            targets[g['unit'] + '.dep_' + nm] = int(nm, 16)
    for k, v in g.get('binds', {}).items():
        targets[k] = v
    for unit, text in g.get('extra', {}).items():
        # companion unit of imported-data cells; the round's prover must also bind the cells
        (U / (unit + '.pas')).write_bytes(text.replace('\r\n', '\n').encode('latin-1'))
        for nm in re.findall(r'^  dep_([0-9A-F]{8}):', text, re.M):
            targets[unit + '.dep_' + nm] = int(nm, 16)
name = f'GameTemplateBodies{rnd}'
keeps = [f"@{g['unit']}.{g['keep'][1:]}" for g in items]
# a class tested only by `is` keeps its VMT (the linker would otherwise resolve it to PtrToNil);
# its vmtSelfPtr is bound to the native one by build.py's vmt_bindings (round 34 or later)
keeps += [f"Pointer({g['unit']}.{c_})" for g in items for c_ in g.get('keep_classes', [])]
# rules wave (d7-threadvar-tls-v1): one witness `TlsWitness<j>[0] := @Unit.Var;` per bound threadvar names its compiled
# TLS offset; harness lines like Keep[], the declaring units appended to uses (already linked before the program)
_wuses, _wdecl, _wbody = rules_wave.dpr_witness(items, targets) if _RULES else ([], '', '')
dpr = f'library {name};\nuses\n' + ',\n'.join('  ' + u_ for u_ in [g['unit'] for g in items] + _wuses) + ';\n' + \
      f'var Keep: array[0..{len(keeps) - 1}] of Pointer;\n' + (_wdecl + '\n' if _wdecl else '') + 'begin\n' + \
      '\n'.join(f"  Keep[{i}] := {k_};" for i, k_ in enumerate(keeps)) + '\n' + (_wbody + '\n' if _wbody else '') + 'end.\n'
if _wdecl:
    print('pack: threadvar witnesses', _wdecl.count('TlsWitness'))
if not _program:  # PROG: a program round's carrier is the program itself, written above
    (U / f'{name}.dpr').write_bytes(dpr.encode())
(U / 'README.md').write_bytes((ROOT / 'decomp/recovered/pascal-game-template-bodies-8-20261123/README.md').read_bytes()
                              .replace(b'round 8', f'round {rnd}'.encode()).replace(b'bodies-8-20261123', f'bodies-{rnd}-{DATE}'.encode()))
enc = lambda v: (json.dumps(v, indent=2, sort_keys=True) + '\n').encode()
(E / 'selection.json').write_bytes(enc(sel))
(E / 'targets.json').write_bytes(enc(dict(targets=dict(sorted(targets.items())))))
(E / 'README.md').write_bytes(Path(readme).read_bytes())
for i, gpath in enumerate(gens):
    dest = 'generator.py' if i == 0 else Path(gpath).name
    (E / dest).write_bytes(Path(gpath).read_bytes().replace(b'\r\n', b'\n'))
B = ROOT / f'decomp/experiments/game-template-bodies-{base}-{BASE_DATE}'
count, size = len(items), sum(g['size'] for g in items)
b = (B / 'build.py').read_text(encoding='utf-8')
b = b.replace(f'bodies-{base}-{BASE_DATE}', f'bodies-{rnd}-{DATE}').replace(f'GameTemplateBodies{base}', name) \
     .replace(f".local/game-template-bodies-{base}'", f".local/game-template-bodies-{rnd}'").replace(f'_game_template{base}_base65', f'_game_template{rnd}_base65')
(E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
v = (B / 'verify.py').read_text(encoding='utf-8')
v = re.sub(r'^COUNT, BYTES = \d+, \d+', f'COUNT, BYTES = {count}, {size}', v.replace(f'bodies-{base}-{BASE_DATE}', f'bodies-{rnd}-{DATE}'), flags=re.M)
(E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
if os.environ.get('TOOLCHAIN', 'delphi70') == 'delphi71':
    # Delphi 7.1 Update compiler set (tools/d7_lifter/toolchain71.py) for the round's compile and its installed layer
    def one(text, old, new):
        if text.count(old) != 1:
            raise SystemExit('pack: base round has no single ' + repr(old.strip()))
        return text.replace(old, new)
    b = one(b, "\nUNIT = '", "\nsys.path.insert(0, str(ROOT / 'tools/d7_lifter'))\nimport toolchain71\nUNIT = '")
    b = one(b, '    cfg = base.settings(m)\n', '    cfg = toolchain71.delphi71(base.settings(m))  # Delphi 7.1 Update compiler set\n')
    v = one(v, "layer = dict(copy.deepcopy(m['pascal']), module=", "layer = dict(build.toolchain71.delphi71(m['pascal']), module=")
    (E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: Delphi 7.1 Update toolchain')
elif os.environ.get('TOOLCHAIN', 'delphi70') != 'delphi70':
    raise SystemExit('pack: TOOLCHAIN must be delphi70 or delphi71')
# official VCL resources pinned as library inputs of every new round (tools/d7_lifter/vcl_res.py, owner decision
# 2026-11-30): the round's compile and its installed layer list CONTROLS/BUTTONS/EXTDLGS.RES with their hashes
_cfg = re.compile(r'^    cfg = (toolchain71\.delphi71\(base\.settings\(m\)\)|base\.settings\(m\))', re.M)
_lay = re.compile(r"layer = dict\((build\.toolchain71\.delphi71\(m\['pascal'\]\)|copy\.deepcopy\(m\['pascal'\]\)), module=")
if len(_cfg.findall(b)) != 1 or len(_lay.findall(v)) != 1:
    raise SystemExit('pack: base round has no single compiler-set line for the VCL resources')
b = _cfg.sub(lambda mm: '    cfg = vcl_res.with_res(' + mm.group(1) + ')', b)
if 'import toolchain71\n' not in b:
    b = b.replace("\nUNIT = '", "\nsys.path.insert(0, str(ROOT / 'tools/d7_lifter'))\nUNIT = '", 1)
b = b.replace("\nUNIT = '", "\nimport vcl_res\nUNIT = '", 1)
v = _lay.sub(lambda mm: 'layer = dict(build.vcl_res.with_res(' + mm.group(1) + '), module=', v)
(E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
(E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
# index-merge-v1 (owner decision 2026-11-30): a proved body may own the fixed-index entries that lie wholly inside its
# extent (the index cut one routine at an internal label or after a leading jmp). They are listed per row as `merges`;
# build.py takes the whole extent, verify.py admits exactly these entries, finalize.sh claims them.
_idx = json.loads((ROOT / 'decomp/reference/native_ranges.json').read_bytes())['ranges']
_merged = False
_SPLIT = os.environ.get('INDEX_SPLIT') == '1'
if _SPLIT:
    # index-split-v1 (RULES4): entries a row owns only in part (each overlapped chunk wholly inside the row, the others
    # another routine's); classify refuses a divided chunk exactly as the straddle check below
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import d7_index_split as _split
_split_rows = []
for item in sel:
    lo, hi = item['va'], item['va'] + item['size']
    inner = []
    if _SPLIT:
        try:
            _kinds = _split.classify({'ranges': _idx}, lo, item['size'])
        except _split.SplitRefused as error:
            raise SystemExit('pack: ' + str(error))
        if any(v == 'split' for v in _kinds.values()):
            item['splits'] = sorted(k for k, v in _kinds.items() if v == 'split')
            _split_rows.append(item)
    for k, r in _idx.items():
        if int(k) == lo or int(k) in item.get('splits', ()) or not any(ch['start'] < hi and lo < ch['end'] for ch in r['chunks']):
            continue
        if not all(lo <= ch['start'] and ch['end'] <= hi for ch in r['chunks']):
            raise SystemExit(f'pack: index entry {int(k):08X} straddles the extent of {lo:08X}')
        inner.append(int(k))
    if inner:
        item['merges'] = sorted(inner)
        _merged = True
if _merged:
    (E / 'selection.json').write_bytes(enc(sel))
    b = b.replace('\ndef handler_gaps(', '''
def merged_extent(va, item, index):
    """index-merge-v1 (owner decision 2026-11-30): the row owns the fixed-index entries listed in `merges`, each wholly
    inside its extent; every other entry stays outside. Returns the whole extent and the indexed byte count."""
    end = va + item['size']
    found = []
    for k, r in index['ranges'].items():
        if int(k) == va or not any(ch['start'] < end and va < ch['end'] for ch in r['chunks']):
            continue
        assert int(k) in item['merges'], 'merge: unlisted index entry inside the row'
        assert all(va <= ch['start'] and ch['end'] <= end for ch in r['chunks']), 'merge: index entry straddles the row'
        found.append(int(k))
    assert sorted(found) == sorted(item['merges']), 'merge: listed entry not inside the row'
    own = index['ranges'][str(va)]['chunks'] if str(va) in index['ranges'] else []
    assert all(va <= ch['start'] and ch['end'] <= end for ch in own), 'merge: head entry outside the row'
    in_index = sum(ch['end'] - ch['start'] for k in [va, *found] if str(k) in index['ranges'] for ch in index['ranges'][str(k)]['chunks'])
    return [dict(start=va, end=end)], va + in_index


def handler_gaps(''', 1)
    if b.count("        if len(chunks) > 1:\n            # the row may run past") != 1:
        raise SystemExit('pack: base build.py has no single chunk-extent branch for index-merge-v1')
    b = b.replace("        if len(chunks) > 1:\n            # the row may run past",
                  "        if item.get('merges'):\n            chunks, entry_end = merged_extent(va, item, index)  # index-merge-v1\n"
                  "            indexed = True\n        elif len(chunks) > 1:\n            # the row may run past", 1)
    if v.count("                assert int(k) in vas, k\n") != 1:
        raise SystemExit('pack: base verify.py has no single index ownership check for index-merge-v1')
    v = v.replace("                assert int(k) in vas, k\n",
                  "                assert int(k) in vas or int(k) in MERGES, k  # index-merge-v1\n", 1)
    v = v.replace("PROOF = '", "MERGES = {k for x in build.read('selection.json') for k in x.get('merges', [])}  # index-merge-v1\nPROOF = '", 1)
    (E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: index-merge-v1 rows', sum(1 for s_ in sel if s_.get('merges')))
if _SPLIT:
    if not _split_rows:
        raise SystemExit('pack: INDEX_SPLIT=1 but no row owns part of an index entry')
    (E / 'selection.json').write_bytes(enc(sel))
    if _merged:
        # merged_extent: a split entry is checked by the split module, its inside chunks count as indexed bytes
        def one_(text, old, new):
            if text.count(old) != 1:
                raise SystemExit('pack: merged_extent has no single ' + repr(old.strip()[:60]))
            return text.replace(old, new)
        b = one_(b, "        if int(k) == va or not any(ch['start'] < end and va < ch['end'] for ch in r['chunks']):\n",
                 "        if int(k) == va or int(k) in item.get('splits', ()) or not any(ch['start'] < end and va < ch['end'] for ch in r['chunks']):\n")
        b = one_(b, "    own = index['ranges'][str(va)]['chunks'] if str(va) in index['ranges'] else []\n",
                 "    own = index['ranges'][str(va)]['chunks'] if str(va) in index['ranges'] and va not in item.get('splits', ()) else []\n")
        b = one_(b, "    in_index = sum(ch['end'] - ch['start'] for k in [va, *found] if str(k) in index['ranges'] for ch in index['ranges'][str(k)]['chunks'])\n",
                 "    in_index = sum(ch['end'] - ch['start'] for k in [va, *found] if str(k) in index['ranges'] and k not in item.get('splits', ())\n"
                 "                   for ch in index['ranges'][str(k)]['chunks'])\n"
                 "    in_index += sum(SPLIT.check_row(index, va, item['size'], item.get('splits', []), item['merges']).values())  # index-split-v1\n")
    _check = "                assert int(k) in vas or int(k) in MERGES, k  # index-merge-v1\n" if _merged else "                assert int(k) in vas, k\n"
    if v.count(_check) != 1:
        raise SystemExit('pack: base verify.py has no single index ownership check for index-split-v1')
    v = v.replace(_check, "                assert int(k) in vas or int(k) in MERGES or int(k) in SPLITS, k  # index-merge-v1, index-split-v1\n"
                          "                if int(k) in SPLITS:  # index-split-v1: a split entry's chunk lies wholly inside one row\n"
                          "                    assert any(lo <= part['start'] and part['end'] <= hi for lo, hi in spans), k\n", 1)
    v = v.replace("PROOF = '", ("" if _merged else "MERGES = set()\n") +
                  "SPLITS = {k for x in build.read('selection.json') for k in x.get('splits', [])}  # index-split-v1\nPROOF = '", 1)
    (E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    # joint ownership of each split entry after this round: chunks inside this round's rows, inside accepted rows, pending
    _project = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    _installed = [(q['va'], q['size'], layer.get('module') or 'pascal') for layer in [_project['pascal'], *_project['pascal_layers']]
                  for q in layer.get('functions', [])]
    try:
        _joint = _split.coverage({'ranges': _idx}, [(s_['va'], s_['size'], s_['symbol']) for s_ in sel], _installed)
    except _split.SplitRefused as error:
        raise SystemExit('pack: ' + str(error))
    for _k, _parts in _joint.items():
        print(f'pack: index-split-v1 entry {_k:08X}: ' + ', '.join(f"{c['start']:08X}..{c['end']:08X} {c['owner'] or 'PENDING'}" for c in _parts))
    print('pack: index-split-v1 rows', len(_split_rows))
if os.environ.get('DCU_RETIRE') == '1':
    if os.environ.get('REVISION') == '1':
        raise SystemExit('pack: DCU_RETIRE and REVISION are separate rounds')
    # stock DCU retirement: each row must stand at the identical interval of exactly one installed stock_dcu row (same VA,
    # size, routine; System's `_Name` is the MAP's `@Name`, recovery_dcu_retirement_v2.routine); the exchange itself is
    # checked again at install, against the installed layer row (file offset, native hash, link proof)
    sys.path.insert(0, str(ROOT / 'tools'))
    import recovery_dcu_retirement_v2 as _dcu
    project = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    owner = {}
    for layer in project['pascal_layers']:
        for row in layer.get('functions', []):
            owner.setdefault(row['va'], []).append((layer, row))
    for item in sel:
        found = owner.get(item['va'], [])
        if len(found) != 1 or found[0][0].get('origin') != 'stock_dcu' or found[0][1]['size'] != item['size']:
            raise SystemExit(f'pack: {item["va"]:08X} is not one installed stock_dcu row of the same size')
        layer, row = found[0]
        if _dcu.routine(row['map_symbol']) != _dcu.routine(item['symbol']):
            raise SystemExit(f'pack: {item["va"]:08X} replaces {row["map_symbol"]} by another routine ({item["symbol"]})')
        if all(r['va'] in {s['va'] for s in sel} for r in layer['functions']):
            raise SystemExit(f'pack: retiring {item["va"]:08X} would empty stock layer {layer.get("source_directory")}')
        item['retires_dcu'] = layer['source_directory']
    (E / 'selection.json').write_bytes(enc(sel))

    def one(text, old, new):
        if text.count(old) != 1:
            raise SystemExit('pack: base verify.py has no single ' + repr(old.strip()[:60]))
        return text.replace(old, new)
    v = one(v, "PROOF = '",
            "RETIRES = {(x['retires_dcu'], x['va']) for x in build.read('selection.json')}  # stock DCU retirement\n"
            "sys.path.insert(0, str(ROOT / 'tools'))\n"
            "import recovery_dcu_retirement_v2 as DCU  # the reviewed exchange (SHA-pinned v1 text)\n"
            "PROOF = '")
    v = one(v, "            for q in layer.get('functions', []):\n                assert not overlaps(",
            "            for q in layer.get('functions', []):\n"
            "                if layer.get('origin') == 'stock_dcu' and (layer.get('source_directory'), q['va']) in RETIRES:\n"
            "                    continue  # the stock DCU row this round retires (dropped from its layer at install)\n"
            "                assert not overlaps(")
    v = one(v, "    layer.pop('unit_directories', None)\n",
            "    layer.pop('unit_directories', None)\n"
            "    layer['dcu_retirement'] = dict(schema=1, exchange='recovery_dcu_retirement_v2', retires=[dict(layer=k, va=va) for k, va in sorted(RETIRES, key=lambda x: x[1])])\n")
    v = one(v, "        assert not old\n        m['pascal_layers'].append(layer)\n",
            "        assert not old\n"
            "        new_layer = json.loads(ENC(layer))\n"
            "        retired = set()\n"
            "        for i, q in enumerate(m['pascal_layers']):\n"
            "            if q.get('origin') == 'stock_dcu' and any(k == q.get('source_directory') for k, _ in RETIRES):\n"
            "                kept = dict(q, functions=[r for r in q['functions'] if (q.get('source_directory'), r['va']) not in RETIRES])\n"
            "                retired |= {(q.get('source_directory'), r['va']) for r in DCU.exchange(q, kept, [new_layer])}\n"
            "                m['pascal_layers'][i] = kept\n"
            "        assert retired == RETIRES, sorted(RETIRES - retired)\n"
            "        m['pascal_layers'].append(layer)\n")
    v = one(v, "    else:\n        assert old == [json.loads(ENC(layer))]\n",
            "    else:\n"
            "        assert not any((q.get('source_directory'), r['va']) in RETIRES for q in m['pascal_layers'] if q.get('origin') == 'stock_dcu' for r in q.get('functions', []))\n"
            "        assert old == [json.loads(ENC(layer))]\n")
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: stock DCU retirement of', len(sel), 'rows')
if _RULES:
    # rules wave of 2026-11-30 (owner-approved prover rules): every new bounds/link profile branch and binder of probe.py
    # case-table gaps (wave 10 TOOLS): a round of a guarded two-level case v2 profile gets that sub-branch and the
    # d7-case-table-gap-v1 check of its multi-chunk index entries; every other round's build is unchanged
    _casegap = bool(_profiles & set(rules_wave.CASEGAP_PROFILES))
    # RTL exception dispatchers (wave 10 TOOLS): a round of d7-rtl-except-handler-v1 rows gets that profile's branch
    _rtlx = bool(_profiles & set(rules_wave.RTLX_PROFILES))
    # early finally transitions + dead DoneExcept (wave 10 TOOLS2): a round of d7-except-compiler-tail-dead-done-v1 rows
    _xtdd = bool(_profiles & set(rules_wave.XTDD_PROFILES))
    b = rules_wave.patch_build(b, split=_SPLIT, casegap=_casegap, rtlx=_rtlx, xtdd=_xtdd)
    if _program:
        # PROG (wave 10): a program round's carrier and the d7-program-block-v1 branch, on top of the NEST build
        b = rules_wave.patch_program(b, _program)
    (E / 'build.py').write_text(b, encoding='utf-8', newline='\n')
    print('pack: rules wave 2026-11-30' + (' + case-table gaps (wave 10)' if _casegap else '')
          + (' + RTL exception dispatchers (wave 10)' if _rtlx else '')
          + (' + early finally transitions with dead DoneExcept (wave 10)' if _xtdd else '')
          + (' + program carrier ' + _program + ' (wave 10 PROG)' if _program else ''))
if os.environ.get('REVISION') == '1':
    # source revision v1 (tools/recovery_source_revision.py): every row replaces the source of an accepted Pascal body at
    # its identical interval; the round's layer declares the retirements and its install drops those rows from their layers
    project = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    owner = {}
    for layer in project['pascal_layers']:
        for row in layer.get('functions', []):
            owner.setdefault(row['va'], []).append((layer, row))
    for item in sel:
        found = owner.get(item['va'], [])
        if len(found) != 1 or found[0][0].get('origin') != 'recovered_pascal' or found[0][1]['size'] != item['size']:
            raise SystemExit(f'pack: {item["va"]:08X} is not one accepted recovered_pascal row of the same size')
        layer = found[0][0]
        if all(r['va'] in {s['va'] for s in sel} for r in layer['functions']):
            raise SystemExit(f'pack: revising {item["va"]:08X} would empty layer {layer.get("module")}')
        item['revises'] = layer['module']
    (E / 'selection.json').write_bytes(enc(sel))
    def one(text, old, new):
        if text.count(old) != 1:
            raise SystemExit('pack: base verify.py has no single ' + repr(old.strip()[:60]))
        return text.replace(old, new)
    v = one(v, "PROOF = '", "REVISES = {(x['revises'], x['va']) for x in build.read('selection.json')}  # source revision v1\nPROOF = '")
    v = one(v, "            for q in layer.get('functions', []):\n                assert not overlaps(",
            "            for q in layer.get('functions', []):\n"
            "                if layer.get('origin') == 'recovered_pascal' and (layer.get('module'), q['va']) in REVISES:\n"
            "                    continue  # the accepted row this round revises (dropped from its layer at install)\n"
            "                assert not overlaps(")
    v = one(v, "        if q['va'] in vas:\n            assert all(s == PROOF",
            "        if q['va'] in {va for _, va in REVISES}:\n"
            "            assert all(any(a <= lo and hi <= b for a, b in spans) for lo, hi in q['ranges']), hex(q['va'])\n"
            "        elif q['va'] in vas:\n            assert all(s == PROOF")
    v = one(v, "    layer.pop('unit_directories', None)\n",
            "    layer.pop('unit_directories', None)\n"
            "    layer['source_revision'] = dict(schema=1, retires=[dict(module=k, va=va) for k, va in sorted(REVISES, key=lambda x: x[1])])\n")
    v = one(v, "        assert not old\n        m['pascal_layers'].append(layer)\n",
            "        assert not old\n"
            "        for q in m['pascal_layers']:\n"
            "            if q.get('origin') == 'recovered_pascal' and q.get('module') != build.MODULE:\n"
            "                q['functions'] = [r for r in q['functions'] if (q.get('module'), r['va']) not in REVISES]\n"
            "        m['pascal_layers'].append(layer)\n")
    v = one(v, "    else:\n        assert old == [json.loads(ENC(layer))]\n",
            "    else:\n"
            "        assert not any((q.get('module'), r['va']) in REVISES for q in m['pascal_layers'] for r in q.get('functions', []) if q.get('module') != build.MODULE)\n"
            "        assert old == [json.loads(ENC(layer))]\n")
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: source revision of', len(sel), 'accepted bodies')
if os.environ.get('EXTEND') == '1':
    if os.environ.get('REVISION') == '1' or os.environ.get('DCU_RETIRE') == '1':
        raise SystemExit('pack: EXTEND, REVISION and DCU_RETIRE are separate rounds')
    # source extension v1 (tools/recovery_source_extension.py, RULES4): every row grows one accepted recovered_pascal row
    # of the same routine at the same VA; the old rows are recorded exactly as installed (extends.json, a frozen input)
    project = json.loads((ROOT / 'decomp/recovered/project.json').read_bytes())
    owner = {}
    for layer in project['pascal_layers']:
        for pos, row in enumerate(layer.get('functions', [])):
            owner.setdefault(row['va'], []).append((layer, pos, row))
    extends = []
    for item in sel:
        found = owner.get(item['va'], [])
        if len(found) != 1 or found[0][0].get('origin') != 'recovered_pascal' or not found[0][2]['size'] < item['size']:
            raise SystemExit(f'pack: {item["va"]:08X} does not grow one accepted recovered_pascal row')
        layer, pos, row = found[0]
        if row['name'] != item['symbol'].split('.')[-1]:
            raise SystemExit(f'pack: {item["va"]:08X} extends {row["name"]} by another routine ({item["symbol"]})')
        item['extends'] = layer['module']
        extends.append(dict(module=layer['module'], va=item['va'], position=pos, row=row))
    (E / 'selection.json').write_bytes(enc(sel))
    (E / 'extends.json').write_bytes(enc(dict(schema=1, rule='source_extension', extends=extends)))

    def one(text, old, new):
        if text.count(old) != 1:
            raise SystemExit('pack: base verify.py has no single ' + repr(old.strip()[:60]))
        return text.replace(old, new)
    v = one(v, "PROOF = '",
            "EXTENDS = build.read('extends.json')['extends']  # source extension v1 (RULES4)\n"
            "EXTENDED = {(x['module'], x['va']) for x in EXTENDS}\n"
            "sys.path.insert(0, str(ROOT / 'tools'))\n"
            "import recovery_source_extension as EXT\n"
            "PROOF = '")
    v = one(v, "            for q in layer.get('functions', []):\n                assert not overlaps(",
            "            for q in layer.get('functions', []):\n"
            "                if layer.get('origin') == 'recovered_pascal' and (layer.get('module'), q['va']) in EXTENDED:\n"
            "                    continue  # the accepted row this round extends (dropped from its layer at install)\n"
            "                assert not overlaps(")
    v = one(v, "        if q['va'] in vas:\n            assert all(s == PROOF",
            "        if q['va'] in {va for _, va in EXTENDED}:\n"
            "            olds = {f'decomp/experiments/{m_}/proof.json' for m_, va in EXTENDED if va == q['va']}\n"
            "            assert all(s == PROOF or s in olds or s.startswith('recovered/project.json:') for s in q['proof_sources']), hex(q['va'])\n"
            "            assert all(any(a <= lo and hi <= b for a, b in spans) for lo, hi in q['ranges']), hex(q['va'])\n"
            "        elif q['va'] in vas:\n            assert all(s == PROOF")
    v = one(v, "    layer.pop('unit_directories', None)\n",
            "    layer.pop('unit_directories', None)\n"
            "    layer['source_extension'] = dict(schema=1, extends=EXTENDS)\n")
    v = one(v, "        assert not old\n        m['pascal_layers'].append(layer)\n",
            "        assert not old\n"
            "        before = copy.deepcopy(m)\n"
            "        natives = {q['va']: bytes.fromhex(q['native']) for q in report['functions']}\n"
            "        for x in EXTENDS:\n"
            "            target = [q for q in m['pascal_layers'] if q.get('module') == x['module']]\n"
            "            assert len(target) == 1 and target[0]['functions'][x['position']] == x['row'], hex(x['va'])\n"
            "            EXT.check_prefix(x['row'], natives[x['va']])\n"
            "        for x in sorted(EXTENDS, key=lambda e: -e['position']):\n"
            "            target, = [q for q in m['pascal_layers'] if q.get('module') == x['module']]\n"
            "            del target['functions'][x['position']]\n"
            "        m['pascal_layers'].append(layer)\n"
            "        assert set(EXT.retirements(before, json.loads(ENC(m)))) == {x['va'] for x in EXTENDS}\n")
    v = one(v, "    else:\n        assert old == [json.loads(ENC(layer))]\n",
            "    else:\n"
            "        assert not any((q.get('module'), r['va']) in EXTENDED for q in m['pascal_layers'] for r in q.get('functions', []) if q.get('module') != build.MODULE)\n"
            "        natives = {q['va']: bytes.fromhex(q['native']) for q in report['functions']}\n"
            "        assert all(EXT.check_prefix(x['row'], natives[x['va']]) for x in EXTENDS)\n"
            "        assert old == [json.loads(ENC(layer))]\n")
    (E / 'verify.py').write_text(v, encoding='utf-8', newline='\n')
    print('pack: source extension of', len(sel), 'accepted bodies')
print(count, size, len(targets))
