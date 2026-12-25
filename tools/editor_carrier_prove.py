"""Prove freshly compiled Delphi 7 bodies of a carrier byte-exact against editor.exe.

Act 1 pipeline retargeted to the editor image; the Act 1 prover is imported, not forked.

USAGE (run from the repo root with .local/recovery310 python; keep TEMP/TMP = .local/tmp)

  python tools/editor_carrier_prove.py --carrier DIR --entry X.dpr --units U1,U2 --name NAME
         [--compiler d71|d70|auto] [--lib71] [--targets T.json] [--no-compile] [--make-stock] [--no-profiles]
         [--locate image|catalog|both] [--catalog-units U] [--accepted] [--reuse-receipts] [--thunks]
         [--anchor-retry] [--stub-dir DIR ...] [--no-decl] [--marker-targets]
  python tools/editor_carrier_prove.py --gen-stubs U1,TClass2,... --out DIR [--stub-depth N]

  --carrier   directory (repo-relative) with the .dpr library and any unit sources; units may also be
              referenced by `uses U in '<relative path>.pas'`. It is the -I/-R search dir too ($R files).
  --entry     the .dpr. The library must reference what editor.exe links (a Keep export returning class
              refs / @routines), since the smart linker drops unreferenced non-virtual routines.
  --units     units whose bodies are located and proved (every MAP public in their CODE contribution).
  --name      receipt .local/ed2/carrier_proofs/<NAME>.json; staged DLL/MAP/log/settings in
              .local/ed2/carrier_build/<NAME>/ (--no-compile reuses them).
  --compiler  d71 = decomp/recovered/tools/Delphi71 (default, matches the editor's VCL), d70 = Delphi7.
              auto: editor.exe links the 7.1 DCUs; units Update 1 changed (a source in delphi7-update1) are built
              by d71, every other stock unit by d70 --lib71 (7.0 DCC32 against the 7.1 lib); a mix is refused.
  --lib71     library_directory/unit dirs = Delphi71/lib (as recovery-editor/src/vcl/_run.py --lib71).
              Every compile passes an absolute -N (build/): a relative -N made DCC32 write the .dcu of
              `uses X in '<path>'` units next to their sources in decomp/reference (DLL bytes identical).
  --locate    image (default): masked signature search over all editor CODE; catalog: only the catalog function
              entries of --catalog-units (default --units) of .local/ed2/catalog.json (_targets.py rules);
              both: catalog first, image search for the rest.
  --accepted  recovery-editor/accepted.json: act1-transfer-v1 functions extend the game->editor identities and
              are refused locations; accepted carrier functions witness callees by unique name
              (accepted_function_name) and override IDR names (IDR can be wrong: Classes.Rect/Bounds); a body
              overlapping an accepted function of another name is refused (inside_accepted_function); a routine
              owned by a proved transfer is not re-located (extent failure owned_by_act1_transfer).
  --reuse-receipts  bodies proved by any carrier receipt at one editor VA become explicit targets (_run.py).
  --thunks    after the receipt: catalog interface thunks of --units proved as recovery-editor/src/vcl/_thunks.py,
              receipt <NAME>-thunks.json.
  --anchor-retry  round 5: unproved anchor guesses retried from the next proved neighbours (slower).
  Always on: a pointer operand (push/mov offset) to a `jmp [IAT]` thunk is witnessed by the unique DLL!name thunk
  identity, like a branch (unique_named_import_thunk, form = operand kind).
  --targets   JSON {map symbol: editor VA} to pin locations (e.g. from Ghidra / unit layout) instead of search.
              SYMBOL#2 is the second body of that name in the MAP (overloaded routines).
              Explicit targets inside proved Act 1 transfers are refused only with --accepted.
  --stub-dir DIR  (repeatable, repo-relative) extra unit search directory after the carrier (declaration stubs,
              e.g. recovery-editor/src/<U>/stubs). Routines/variables of units compiled from a --stub-dir or from
              recovery-editor/src/_decl are bound to editor addresses by their markers (witness stub_va_marker):
                `// @XXXXXXXX` / `// @VA XXXXXXXX` behind an interface declaration (Unit[.Class].Name; overloads in
                declaration order), `{@XXXXXXXX}` / `{ @VA XXXXXXXX }` on an implementation header (compiled address
                from the MAP line numbers; the MAP public there must carry that routine name), and MAP publics named
                `...dep_XXXXXXXX`. An operand pair to a marked address is admitted only at the marked editor VA
                (any other editor target refuses it); markers that disagree for one address are dropped
                (receipt stub_markers.conflicts). Stub bodies are never proved.
  --no-decl   do not fall back to recovery-editor/src/_decl. Default: when that directory exists and the compile
              fails on a missing unit, the compile is retried with _decl appended as the last search directory
              (a carrier that compiles without it is compiled exactly as before).
  --marker-targets  `{ editor XXXXXXXX, N bytes }` comments before implementations in the --units sources become
              explicit targets (location source_marker; as recovery-editor/src/_harness_p1.py).
  --gen-stubs U1,T2,..  --out DIR [--stub-depth N]   generation mode (no compile, no proof): declaration stub
              units for the editor classes of units U (RTTI unit name or catalog unit) and/or classes T, their
              ancestors and (to depth N, default 1) the classes of their published properties, from editor.exe
              RTTI/VMTs and the catalog/IDR/transfer/accepted names (port of p1's .local/tmp/p1/gen_units.py):
              one <Unit>.pas per editor unit with InstanceSize-exact layouts (published fields, F<Prop> fields,
              FPad arrays), virtual slots (`// slot N @VA`), published accessors (`// @VA`), `{@VA}` stub bodies,
              plus StubKeep.pas (keeps every stub VMT linked) and stub_units.json. DIR may hold p1's inputs
              stub_extra.json, stub_methods.json, stub_fields.json (read before), stub_patches.json
              [[file, old, new]] and <Unit>.manual (applied after); stub_linux_hints.txt lists the FPC Linux
              signatures (.local/ed2/linux_symbols.json) of the generated classes and units.
  --make-stock  generate DIR/Editor<U1>.dpr from the stock Borland source (decomp/reference/delphi7-update1
              if the update changed the unit, else delphi7/Source): Keep references every interface class and
              every non-overloaded interface routine; refused references are dropped and the compile retried.

  Example (pilot):  --carrier recovery-editor/src/stock --entry EditorStock.dpr
                    --units Gauges,CheckLst,FileCtrl,ColorGrd --name stock-d71

PIPELINE

  compile   save-replay-38 carrier_compile.compile_carrier (DCC32 -B -Q -GD -$O+ -$R- -$Q- -$B- -$C-).
  extents   body = closed CFG from the MAP entry, bounded by the next MAP public / end of the unit
            contribution; `push offset` SEH entries inside/adjacent to the reached span are walked.
            `jmp [r*4+table]` bodies use Act 1 d7_case_link (d7-guarded-dense-case-v1).
            A walk that leaves the bound / fails to decode is retried with only SEH-shaped `push offset` entries
            (frame registration / finally unlink; a `push offset <literal>` is then an operand: extent_rule
            seh_only_push_entries); else the first Act 1 profile walk (d7_*_bounds rules of the modules in
            ACT1_PROFILES) that bounds the compiled body gives the extent (extent_rule act1_profile_walk).
  locate    explicit --targets, else masked signature search over editor CODE (relocated dwords and
            outside branch fields masked). Unique hits are refused inside bodies already proved as
            transferred game code, then per unit only the longest chain whose editor order follows the
            compiled order (editor gap <= compiled gap + 64) is kept. Round 2/3: a body whose editor
            address appears in a proved caller's operand (operand_pair), the unit init/finalization
            from the editor InitTable after the left neighbour (init_table_after), else the compiled
            offset from the proved left/right neighbour (anchor_left/right; counts only if it proves).
            Round 4: an unproved anchor guess that blocks an operand / shared-name binding other bodies demand for
            the same routine is released (row released_anchor) and the run proved again.
  bind      address_link.prove_body (or d7_case_link.prove) unchanged; every unresolved operand pair
            (compiled -> editor, both decoded) needs a witness, recorded per body:
              handle_finally          System.@HandleFinally -> 0x404CEC
              unique_named_import_thunk / same_import_thunk   jmp [IAT] to the same DLL!name
              shared_routine_name     unique MAP name == game IDR name, game->editor transfer body-proved
              shared_routine_placed   same, transfer only placed (transfer.json), not body-proved
              callee_body             the callee's compiled body itself proves at the operand target
                                      (recursive; greatest fixpoint: a failing callee fails its callers)
              vmt_class_identity      VMT or self slot, same class name, InstanceSize, parent name
              typeinfo_identity       TTypeInfo (direct or self cell), same kind and name
              trailing_constant       literal behind a paired body, identical bytes, no relocations
              pointer_cell            DATA cell whose relocated content has one of the witnesses above
              resourcestring_texts    (also direct) code-resident PResStringRec: HInstance reloc + equal string texts
                                      or an identical resourcestring (texts all languages)
              consistent_data         DATA/BSS pair, one-to-one over all bodies of the run
              stub_va_marker          routine/variable of a --stub-dir / _decl unit, declared at that editor VA
            All code bindings of a run are one-to-one; conflicts fail the bodies involved.
  profiles  a body the plain prover refuses on its CFG/layout (unreachable_body_bytes, unterminated_body,
            indirect_jump_requires_table_proof, cfg_edge_not_instruction, incomplete_decode, extent:..., see
            PROFILE_REASONS) is retried with every Act 1 profile prover (ACT1_PROFILES: d7_except_*, d7_case_*,
            d7_switch_link, d7_basm_*, ... imported unchanged; compiled = fresh DCC32 body, native = editor body)
            whose walk bounds it, with the same witnesses. Exception runtimes (@HandleFinally, @HandleAnyException,
            @HandleOnException, @DoneExcept, @RaiseAgain, @TryFinallyExit, @RaiseExcept, @ClassCreate,
            @AfterConstruction) are bound by name: unique carrier MAP public -> game IDR name -> game->editor
            transfer (proved, else placed); a role missing on either side stays -1 (never guessed). The link_proof
            is the profile's own (cfg_profile, graphs/shapes, compiled/native_runtimes) plus runtime_identities and
            replay_check (module replay, else patch replay). Row: plain_failure; failed rows: profile_failures.
            TLS profiles (d7-threadvar-tls-*) are not wired: they need TlsWitness globals in the carrier.
            Plain image-range constants (editor-plain-imm-overlay-v1, PlainImmOverlay): a profile that refuses a body
            only for an unrelocated immediate inside the image range (`mov eax,$9090FF` colours: the editor image
            spans 0x400000..0xB..) is retried once with those immediates masked to 0 in both bodies, when the whole
            instruction is byte-identical and neither image relocates any byte of it (Act 1 d7_plain_imm_bounds
            rule); link_proof adds plain_immediates [[offset, 4, value]] and masked_*_sha256, the sha256s are the
            real bodies', and the patches must give the real editor body (row key <profile>+<rule> in
            profile_failures).
            --no-profiles restores the v1 behaviour (no profiles, no SEH-only retry, no round 4).
            Program block (d7-program-block-editor-v1, tools/editor_program_block.py): when the entry is a `program`,
            the main block of the unit named after it is bounded and proved by the Act 1 rule for `call @Halt0` as the
            last instruction. Its only location is the PE entry point of the editor; operands need the same witnesses.
  block     when every body of a unit proved at one displacement, the whole unit CODE contribution
            (VMTs, RTTI, method tables, literals) is compared: same relocation offsets, equal bytes
            outside relocated/branch fields, every relocated pointer witnessed (unit_code.<U>.block).
  receipt   .local/ed2/carrier_proofs/<NAME>.json: carrier (compiler + sha, settings, dll/map sha,
            source hashes), units, unit_code(+block), stats, functions[] {symbol, unit, compiled_va,
            editor_va, size, location, status, link_proof (Act 1 schema 1; case bodies add cfg_profile
            and compiled_case_shape), witnesses}, callee_bodies[], extent_failures[]. Each link_proof
            is re-checked by replay_link / d7_case_link.replay before it is written.
"""
import argparse
import bisect
import collections
import hashlib
import importlib.util
import inspect
import json
import os
import re
import shutil
import struct
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
sys.path.insert(0, str(ROOT / 'tools'))
import capstone  # noqa: E402
import address_link as al  # noqa: E402
import recovery_scan_imports as rsi  # noqa: E402
import d7_case_link as CASE  # noqa: E402  Act 1 guarded dense-case profile (d7-guarded-dense-case-v1)
import editor_program_block as PROGRAM  # noqa: E402  Act 1 program block rule with the editor identities


def _cached_bounded(real=CASE.bounded):
    """CASE.bounded is a pure function of the image and the bounds; units with many case tables ask for it thousands
    of times. Remember the results (the image stays referenced, so its id is not reused)."""
    memo = {}

    def bounded(pe, start, upper, handlers=()):
        key = (id(pe), start, upper, tuple(handlers))
        if key not in memo:
            memo[key] = (pe, real(pe, start, upper, handlers))
        raw, shape, instructions, targets = memo[key][1]
        return raw, shape, instructions, list(targets)
    return bounded


CASE.bounded = _cached_bounded()

_spec = importlib.util.spec_from_file_location('_editor_carrier_compile',
                                               ROOT / 'decomp/experiments/save-replay-38/carrier_compile.py')
carrier_compile = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(carrier_compile)

EDITOR = Path(os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe')))
EDITOR_SHA256 = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
E_FINALLY = 0x404CEC
COMPILERS = {
    'd71': 'decomp/recovered/tools/Delphi71',
    'd70': 'decomp/recovered/tools/Delphi7',
}
OUT = ROOT / '.local/ed2/carrier_proofs'
BUILD = ROOT / '.local/ed2/carrier_build'
sha = lambda b: hashlib.sha256(b).hexdigest()  # noqa: E731


# ---------------------------------------------------------------- compile

LIB71 = 'decomp/recovered/tools/Delphi71/lib'


def update1_units():
    """Stock units Delphi 7.1 (Update 1) changed: a non-CLX source in decomp/reference/delphi7-update1."""
    return {p.stem.casefold() for p in (ROOT / STOCK_SOURCES[0]).rglob('*.pas') if p.parent.name.casefold() != 'clx'}


def auto_compiler(units):
    """editor.exe links the 7.1 DCUs: units Update 1 changed were compiled by 7.1, every other stock unit is Borland's
    7.0-compiled DCU, reproduced by the 7.0 DCC32 against the 7.1 library (--lib71). One DCC32 per carrier."""
    changed = update1_units()
    new = [u for u in units if u.casefold() in changed]
    old = [u for u in units if u.casefold() not in changed]
    if new and old:
        raise SystemExit('--compiler auto: split the carrier, Update-1 units %s need d71, units %s need d70 --lib71'
                         % (','.join(new), ','.join(old)))
    return ('d71', False) if new else ('d70', True)


class _AbsoluteDcuOutput:
    """subprocess shim for carrier_compile: DCC32 resolves a relative -N against each unit's own directory for units
    named by `uses X in '<path>'` (writing .dcu files into decomp/reference); an absolute -N keeps them in build/.
    The DLL is byte-identical either way."""

    def __init__(self, real, build):
        self.real, self.build = real, build

    def __getattr__(self, name):
        return getattr(self.real, name)

    def run(self, args, *k, **kw):
        args = ['-N' + str(self.build) if a == '-Nbuild' else a for a in args]
        return self.real.run(args, *k, **kw)


DECL = ROOT / 'recovery-editor/src/_decl'  # canonical declaration units (metadata agents)


def compile_carrier(carrier, entry, compiler, lib71=False, extra_dirs=(), decl=None):
    """``extra_dirs`` (--stub-dir) follow the carrier in the unit search path. ``decl``: a directory (normally
    DECL) appended last only when the compile without it fails on a missing unit (so carriers that compile without
    it are compiled exactly as before)."""
    if decl is not None and Path(decl).is_dir():
        try:
            return compile_carrier(carrier, entry, compiler, lib71, extra_dirs)
        except RuntimeError as e:
            if not re.search(r"File not found: '\w+\.dcu'", str(e)):
                raise
        return compile_carrier(carrier, entry, compiler, lib71, tuple(extra_dirs) + ((Path(decl), 'last'),))
    tool = COMPILERS[compiler]
    dcc = ROOT / tool / 'bin/DCC32.EXE'
    support = [ROOT / tool / 'bin' / n for n in ('DCC70.DLL', 'RLINK32.DLL') if (ROOT / tool / 'bin' / n).is_file()]
    rel = lambda p: p.resolve().relative_to(ROOT).as_posix()  # noqa: E731
    first = [rel(Path(d)) for d in extra_dirs if not isinstance(d, tuple)]
    last = [rel(Path(d[0])) for d in extra_dirs if isinstance(d, tuple)]
    settings = dict(compiler=rel(dcc), compiler_sha256=sha(dcc.read_bytes()), libraries=[],
                    compiler_support=[dict(path=rel(p), sha256=sha(p.read_bytes())) for p in support],
                    source_directory=rel(carrier), entry_point=entry,
                    output_image=Path(entry).stem + '.dll', library_directory=tool + '/lib',
                    unit_directories=[rel(carrier)] + first + [tool + '/lib'] * any(
                        (ROOT / tool / 'lib' / r).is_file() for r in ('CONTROLS.RES', 'BUTTONS.RES')) + last)
    if lib71 and settings['library_directory'] != LIB71:
        # as recovery-editor/src/vcl/_run.py --lib71: the 7.0 DCC32 against the 7.1 library
        old = settings['library_directory']
        settings['library_directory'] = LIB71
        settings['unit_directories'] = [LIB71 if d == old else d for d in settings['unit_directories']]
    (carrier / 'build').mkdir(exist_ok=True)
    real = carrier_compile.subprocess
    carrier_compile.subprocess = _AbsoluteDcuOutput(real, (carrier / 'build').resolve())
    try:
        return _compile_retry(carrier, entry, settings)
    finally:
        carrier_compile.subprocess = real


def _compile_retry(carrier, entry, settings):
    for attempt in range(40):
        try:
            carrier_compile.compile_carrier(ROOT, settings)
            break
        except RuntimeError as e:
            # generated stock carriers only: drop a Keep reference the compiler refuses (platform-specific,
            # not callable through @, ...) and retry; hand-written carriers fail at once
            m = re.search(re.escape(entry) + r'\((\d+)\) Error: ', str(e))
            lines = (carrier / entry).read_text(encoding='latin1').split('\n')
            if not m or 'Generated by tools/editor_carrier_prove.py' not in lines[2] or \
                    not re.match(r'\s+\d+: Result := ', lines[int(m[1]) - 1]):
                raise
            del lines[int(m[1]) - 1]
            (carrier / entry).write_text('\n'.join(lines), encoding='latin1')
    out = carrier / 'build'
    dll, mp = out / (Path(entry).stem + '.dll'), out / (Path(entry).stem + '.map')
    return settings, dll.read_bytes(), mp.read_bytes(), (out / 'compiler.log').read_text(encoding='utf-8')


# ---------------------------------------------------------------- MAP

def parse_map(text, pe):
    """Segment contributions per unit and publics with absolute VAs (all segments)."""
    base = pe.OPTIONAL_HEADER.ImageBase
    # Delphi section table: 0001 CODE (.text), 0002 DATA (.data and .bss in DGROUP)
    sections = {1: next(s for s in pe.sections if s.Characteristics & 0x20),
                2: next(s for s in pe.sections if s.Name.rstrip(b'\0').lower() in (b'.data', b'data'))}
    segs = {k: base + s.VirtualAddress for k, s in sections.items()}
    contrib = []
    for m in re.finditer(r'^\s*000([12]):([0-9A-F]{8}) ([0-9A-F]{8}) C=(\w+)\s+S=(\S+)\s+G=\S+\s+M=(\S+)', text, re.M):
        a = segs[int(m[1])] + int(m[2], 16)
        contrib.append(dict(segment=int(m[1]), cls=m[4], start=a, end=a + int(m[3], 16), unit=m[6]))
    publics = {}
    head = text.find('Publics by Value')
    tail = text.find('Line numbers', head)
    for m in re.finditer(r'^\s*000([12]):([0-9A-F]{8})\s+(\S+)\s*$', text[head:tail if tail > 0 else None], re.M):
        a = segs[int(m[1])] + int(m[2], 16)
        publics.setdefault(a, []).append(m[3])
    code_units = sorted((c['start'], c['end'], c['unit']) for c in contrib)
    qualified = {}
    for va, ns in publics.items():
        owners = {u for lo, hi, u in code_units if lo <= va < hi}
        unit = next(iter(owners)) if len(owners) == 1 else None
        qualified[va] = [n if unit is None or n.casefold().startswith(unit.casefold() + '.') else unit + '.' + n
                         for n in ns]
    return contrib, qualified


# ---------------------------------------------------------------- images

class Image:
    def __init__(self, data):
        self.data = data
        self.pe = al.load_pe(data)
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        self.relocs = al.relocation_types(self.pe)
        self.code = [(self.base + s.VirtualAddress, s.get_data()[:s.Misc_VirtualSize])
                     for s in self.pe.sections if s.Characteristics & 0x20000000]
        self.thunks = rsi.UniqueThunks(self.pe)

    def is_code(self, va):
        return any(b <= va < b + len(d) for b, d in self.code)

    def dword(self, va):
        return struct.unpack('<I', al.image_bytes(self.pe, va, 4))[0]

    def shortstring(self, va):
        n = al.image_bytes(self.pe, va, 1)[0]
        return al.image_bytes(self.pe, va + 1, n) if n else b''


MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
MD.detail = True


SEH_UNLINK = bytes.fromhex('33c05a5959648910')  # xor eax,eax; pop edx; pop ecx; pop ecx; mov fs:[eax],edx


def seh_push(raw, off):
    """`push offset` at raw[off] in a Delphi SEH shape: frame registration (`xor r,r; push ebp; push @handler;
    push fs:[r]`) or the try/finally unlink (`...; mov fs:[eax],edx; push @continuation`)."""
    if off >= 3 and raw[off - 1] == 0x55 and raw[off - 3] == 0x33 and raw[off + 5:off + 7] == b'\x64\xff' \
            and raw[off + 7:off + 8] in (b'\x30', b'\x31', b'\x32'):
        return True
    return off >= 8 and raw[off - 8:off] == SEH_UNLINK


def extent(img, start, upper, handlers, seh_only=False):
    """Closed CFG from ``start`` inside [start, upper): body end, or a LinkFailure reason.

    Relocated `push imm32` targets (SEH handler / finally continuation entries) are walked only when they
    fall inside, or directly after, the span already reached, so literals behind the body never become code.
    ``seh_only``: only pushes in a Delphi SEH frame shape (seh_push) are entries; any other relocated push (a PChar
    literal behind the body, e.g. `push offset ''`) is an operand, bound later like every other address.
    """
    raw = al.image_bytes(img.pe, start, upper - start)
    rows = {}

    def walk(pending):
        while pending:
            at = pending.pop()
            if at in rows:
                continue
            if not start <= at < upper:
                raise al.LinkFailure('cfg_leaves_map_bound', hex(at))
            ins = next(MD.disasm(raw[at - start:], at, count=1), None)
            if ins is None:
                raise al.LinkFailure('decode_failed', hex(at))
            rows[at] = ins
            if ins.group(capstone.CS_GRP_RET):
                continue
            branch_imm = len(ins.operands) == 1 and ins.operands[0].type == capstone.x86_const.X86_OP_IMM
            if ins.group(capstone.CS_GRP_JUMP):
                if not branch_imm:
                    raise al.LinkFailure('indirect_jump', hex(at))
                t = ins.operands[0].imm & 0xffffffff
                if start <= t < upper:
                    pending.append(t)
                if ins.mnemonic != 'jmp' or t in handlers:
                    pending.append(at + ins.size)
                continue
            if ins.group(capstone.CS_GRP_CALL) and branch_imm:
                t = ins.operands[0].imm & 0xffffffff
                if start <= t < upper:
                    pending.append(t)
            pending.append(at + ins.size)

    walk([start])
    while True:
        end = max(a + i.size for a, i in rows.items())
        more = []
        for at, ins in list(rows.items()):
            # `push offset @handler` / `push offset @continuation` of Delphi try blocks
            if ins.mnemonic == 'push' and ins.size == 5 and img.relocs.get(at + 1) == 3:
                if seh_only and not seh_push(raw, at - start):
                    continue
                t = img.dword(at + 1)
                if start < t <= end and t not in rows:
                    more.append(t)
        if not more:
            return end
        walk(more)


CASE_BODIES = {}  # (id(img), start) -> instructions of a d7-guarded-dense-case-v1 body
SEH_ONLY_BODIES = set()  # (id(img), start) bounded by extent(seh_only=True)
SEH_RETRY = [True]  # --no-profiles clears it
PROFILE_BODIES = {}  # (id(img), start) -> (cfg_profile, instructions) of a body bounded by an Act 1 profile walk


def body_end(img, start, upper, handlers):
    """Plain closed CFG (address_link profile), else Act 1's guarded dense-case profile for `jmp [r*4+table]`."""
    try:
        return extent(img, start, upper, handlers)
    except al.LinkFailure as e:
        if SEH_RETRY[0] and e.reason in ('cfg_leaves_map_bound', 'decode_failed'):
            # a relocated literal push walked as an SEH entry: retry with SEH-shaped pushes only (new in -p2;
            # bodies the default walk already bounds are unchanged)
            try:
                end = extent(img, start, upper, handlers, seh_only=True)
                SEH_ONLY_BODIES.add((id(img), start))
                return end
            except al.LinkFailure:
                pass
        if e.reason != 'indirect_jump':
            raise
        try:
            raw, shape, ins, fields = CASE.bounded(img.pe, start, upper, list(handlers))
        except al.LinkFailure as f:
            raise al.LinkFailure('indirect_jump', 'case profile: ' + str(f))
        CASE_BODIES[(id(img), start)] = ins
        return start + len(raw)


def signature(img, start, size):
    """Fixed bytes of a body: relocated dwords and outside relative branch immediates masked."""
    code = al.image_bytes(img.pe, start, size)
    masked = set()
    for ins in (CASE_BODIES.get((id(img), start)) or (PROFILE_BODIES.get((id(img), start)) or (None, None))[1]
                or al.decode(code, start)):
        if (ins.group(capstone.CS_GRP_CALL) or ins.group(capstone.CS_GRP_JUMP)) and ins.imm_size:
            t = ins.operands[0].imm & 0xffffffff if ins.operands else None
            if t is None or not start <= t < start + size:
                o = ins.address - start + ins.imm_offset
                masked.update(range(o, o + ins.imm_size))
    for k in range(size):
        if img.relocs.get(start + k) == 3:
            masked.update(range(k, k + 4))
    return code, masked


def search(native, code, masked):
    runs, pos = [], 0
    for stop in sorted({i for i in masked if i < len(code)} | {len(code)}):
        if stop - pos >= 1:
            runs.append((pos, code[pos:stop]))
        pos = stop + 1
    if not runs:
        return []
    off, needle = max(runs, key=lambda r: len(r[1]))
    if len(needle) < 6:
        return None
    fixed = [(i, code[i]) for i in range(len(code)) if i not in masked]
    hits = []
    for base, data in native.code:
        h = data.find(needle)
        while h >= 0:
            p = h - off
            if p >= 0 and p + len(code) <= len(data) and all(data[p + i] == v for i, v in fixed):
                hits.append(base + p)
            h = data.find(needle, h + 1)
    return hits


# ---------------------------------------------------------------- Act 1 cfg profiles (fallback)

# Exception runtimes by role (the keys of Act 1 link_proof.compiled_runtimes / native_runtimes). Compiled side: the
# unique carrier MAP public; editor side: the same name in the game IDR map, through the game->editor transfer
# (body-proved, else placed in .local/ed2/transfer.json). Never guessed: a role without both stays unbound (-1).
RUNTIME_NAMES = (('finally', 'System.@HandleFinally'), ('any', 'System.@HandleAnyException'),
                 ('done', 'System.@DoneExcept'), ('raise', 'System.@RaiseAgain'),
                 ('typed', 'System.@HandleOnException'), ('exit_finally', 'System.@TryFinallyExit'),
                 ('raise_except', 'System.@RaiseExcept'), ('class_create', 'System.@ClassCreate'),
                 ('after_construction', 'System.@AfterConstruction'))
EXCEPT_ROLES = ('finally', 'any', 'done', 'raise', 'typed', 'exit_finally')
CTOR_ROLES = EXCEPT_ROLES + ('raise_except', 'class_create', 'after_construction')
# (cfg_profile, module, call style, runtime roles) in trial order; call styles as tools/editor_transfer_profiles.py.
# The modules are Act 1's, imported unchanged; a module that fails to import (pinned source changed) is skipped.
ACT1_PROFILES = (
    ('d7-except-complete-multiframe-v1', 'd7_except_link', 'except', EXCEPT_ROLES),
    ('d7-except-multiframe-stack-v2', 'd7_except_link_v2', 'except', EXCEPT_ROLES),
    ('d7-except-early-finally-v3', 'd7_except_link_v3', 'except', EXCEPT_ROLES),
    ('d7-except-compiler-tail-v4', 'd7_except_link_v4', 'except', EXCEPT_ROLES),
    ('d7-except-near-finally-v5', 'd7_except_near_finally', 'except', EXCEPT_ROLES),
    ('d7-except-sparse-case-v6', 'd7_except_sparse_link', 'except', EXCEPT_ROLES),
    ('d7-except-procvar-v1', 'd7_except_procvar_link', 'except', EXCEPT_ROLES),
    ('d7-except-dead-tail-v1', 'd7_except_dead_tail_link', 'except', EXCEPT_ROLES),
    ('d7-except-dead-unlink-v1', 'd7_except_dead_unlink', 'except', EXCEPT_ROLES),
    ('d7-except-compiler-tail-dead-done-v1', 'd7_except_tail_dead_done', 'except', EXCEPT_ROLES),
    ('d7-except-pop-leave-v1', 'd7_except_pop_leave', 'except', EXCEPT_ROLES),
    ('d7-except-opcodes-v1', 'd7_opcodes_except', 'except', EXCEPT_ROLES),
    ('d7-except-opcodes-v2', 'd7_except_opcodes_v2', 'except', EXCEPT_ROLES),
    ('d7-except-combo-v1', 'd7_except_combo', 'except', CTOR_ROLES),
    ('d7-except-combo-jmp-v1', 'd7_except_combo_jmp', 'except', CTOR_ROLES),
    ('d7-except-class-constructor-catch-v1', 'd7_ctor_catch_link', 'except', CTOR_ROLES),
    ('d7-except-nested-catch-body-v1', 'd7_except_nested_catch', 'except', CTOR_ROLES),  # try/except in a handler
    ('d7-guarded-dense-case-v1', 'd7_case_link', 'case', ()),
    ('d7-guarded-case-finally-v1', 'd7_case_finally_link', 'case', ()),
    ('d7-guarded-two-level-case-v1', 'd7_case_byte_link', 'case', ()),
    ('d7-guarded-two-level-case-v2', 'd7_case_byte_link_v2', 'case', ()),
    ('d7-guarded-dense-case-record-copy-v1', 'd7_case_record_copy', 'case', ()),
    ('d7-guarded-dense-case-copy-v1', 'd7_case_copy_link', 'case', ()),
    ('d7-guarded-dense-case-copy-cmc-v1', 'd7_case_cmc', 'case', ()),
    ('d7-guarded-case-opcodes-v1', 'd7_opcodes_case', 'case', ()),
    ('d7-guarded-switch-multiframe-v1', 'd7_switch_link', 'switch', ()),
    ('d7-basm-indirect-v1', 'd7_basm_indirect_link', 'case', ()),
    ('d7-basm-indirect-ladder-v1', 'd7_basm_indirect_ladder', 'case', ()),
    ('d7-basm-indirect-dead-v1', 'd7_basm_indirect_dead', 'case', ()),
    ('d7-near-finally-v1', 'd7_near_finally_link', 'case', ()),
    ('d7-dead-statement-v1', 'd7_dead_statement', 'case', ()),
    ('d7-basm-dead-end-ret-v1', 'd7_basm_dead_end_ret', 'case', ()),
    ('d7-basm-inline-data-v1', 'd7_basm_condjump_data', 'case', ()),
    ('d7-basm-inline-data-loop-v1', 'd7_basm_inline_data_loop', 'case', ()),
)
# plain-prover failures a profile walk can answer (the compiled body's own CFG / layout), not witness failures
PROFILE_REASONS = ('unreachable_body_bytes', 'unterminated_body', 'indirect_jump_requires_table_proof',
                   'cfg_edge_not_instruction', 'incomplete_decode', 'relocation_not_in_address_operand',
                   'instruction_boundaries_differ', 'address_operand_layout_differs', 'non_address_bytes_differ',
                   'unsupported_relocation', 'image_address_without_relocation', 'case_layout_differs',
                   'body_size_differs', 'extent',
                   # the plain case route (d7_case_link) bounds one side and its pinned SEH discovery refuses the
                   # other: recovery_seh linear-decodes a jump table between registration and handler as code, so
                   # the frame is missed only where the table bytes do not decode. Retried with the profiles, i.e.
                   # d7-guarded-case-finally-v1 (table-aware frame discovery, strict case walk on both sides).
                   'case_unregistered_segment')


def runtime_identities(va_of, names):
    """{role: dict(name, compiled, game_va, editor_va, evidence)} for RUNTIME_NAMES."""
    out = {}
    for role, name in RUNTIME_NAMES:
        cs = va_of.get(name.casefold()) or set()
        g, e = names.editor(name)
        evidence = 'transfer_proved' if e is not None else None
        if e is None and g is not None and names.placed.get(g) is not None:
            e, evidence = names.placed[g], 'transfer_placed'
        if role == 'finally' and e is not None and e != E_FINALLY:
            e, evidence = None, 'conflicts_pinned_handle_finally'
        out[role] = dict(name=name, compiled=next(iter(cs)) if len(cs) == 1 else None, game_va=g, editor_va=e,
                         evidence=evidence)
    return out


class Profiles:
    """Act 1 profile provers with the carrier as the compiled side and editor.exe as the native side."""

    def __init__(self, ci, ni, handlers, runtimes, enabled=True):
        self.ci, self.ni, self.handlers, self.runtimes = ci, ni, tuple(handlers), runtimes
        self.mods, self.fns, self.unavailable, self.cache, self.structural = {}, {}, {}, {}, {}
        self.asked = {}  # (compiled, editor, profile) -> operand pairs the profile asked to witness, in order
        if not enabled:
            return
        for prof, mod, style, roles in ACT1_PROFILES:
            try:
                m = importlib.import_module(mod)
                fn = getattr(m, 'prove', None) or getattr(m, 'prove_body', None)
                if getattr(m, 'PROFILE', prof) != prof or not callable(fn) or not callable(getattr(m, 'bounded', None)):
                    raise ImportError('profile entry points')
                self.mods[prof] = (m, style, roles)
                self.fns[prof] = fn
            except Exception as e:  # noqa: BLE001  (a pinned Act 1 source changed: profile unavailable)
                self.unavailable[prof] = type(e).__name__ + ': ' + str(e)[:120]

    def roles(self, roles):
        c = {r: (self.runtimes[r]['compiled'] if self.runtimes[r]['compiled'] is not None else -1) for r in roles}
        n = {r: (self.runtimes[r]['editor_va'] if self.runtimes[r]['compiled'] is not None
                 and self.runtimes[r]['editor_va'] is not None else -1) for r in roles}
        return c, n

    def _bounded(self, prof, pe, start, upper, native):
        m, style, roles = self.mods[prof]
        if style == 'except':
            return m.bounded(pe, start, upper, self.roles(roles)[1 if native else 0])
        hs = [E_FINALLY] if native else list(self.handlers)
        if list(inspect.signature(m.bounded).parameters)[3] == 'handler':
            return m.bounded(pe, start, upper, hs[0] if hs else 0)
        return m.bounded(pe, start, upper, hs)

    def extents(self, start, upper):
        """[(cfg_profile, size, instructions)] of the profiles whose walk bounds the compiled body in [start, upper)."""
        key = (start, upper)
        if key not in self.cache:
            out = []
            try:  # every exception-frame profile needs a registration `xor r,r; push ebp; push @handler`
                frame = re.search(rb'\x33[\xc0\xc9\xd2]\x55\x68', al.image_bytes(self.ci.pe, start, upper - start))
            except al.LinkFailure:
                frame = True
            for prof in self.mods:
                if self.mods[prof][1] == 'except' and not frame:
                    continue
                try:
                    r = self._bounded(prof, self.ci.pe, start, upper, False)
                except Exception:  # noqa: BLE001  (LinkFailure / shape refusals of the profile walk)
                    continue
                if isinstance(r, tuple) and r and isinstance(r[0], (bytes, bytearray)) and r[0]:
                    ins = r[2] if len(r) > 2 and isinstance(r[2], list) else None
                    out.append((prof, len(r[0]), ins))
            self.cache[key] = out
        return self.cache[key]

    def call(self, prof, code, ca, native, nva, bindings, pes=None):
        _, style, roles = self.mods[prof]
        fn = self.fns[prof]
        cpe, npe = pes or (self.ci.pe, self.ni.pe)  # pes: PlainImmOverlay views (plain_immediate_overlay)
        args = (code, ca, cpe, native, nva, npe, bindings)
        if style == 'except':
            c, n = self.roles(roles)
            return fn(*args, compiled_runtimes=c, native_runtimes=n), dict(compiled_runtimes=c, native_runtimes=n)
        if style == 'switch':
            return fn(*args, compiled_finally=self.handlers, native_finally=(E_FINALLY,)), {}
        return fn(*args, spans=(), finally_handlers=(E_FINALLY,)), {}

    def link_proof(self, prof, result, extra, code, ca, native, nva, ins, bindings, overlay=None):
        """Act 1 link_proof (schema 1) from the profile's result; checked by patch replay and the module's replay.
        ``overlay`` (plain_immediate_overlay): code/native are the masked bodies the profile proved; the proof is
        replayed on the masked views, then restated for the real bodies (see PlainImmOverlay)."""
        m = self.mods[prof][0]
        replay_pe = overlay.cpe if overlay is not None else self.ci.pe
        if isinstance(result, dict):
            proof = dict(result)
        else:
            patches, shapes = (result[0], result[1:]) if isinstance(result, tuple) else (result, ())
            proof = dict(patches=patches)
            if len(shapes) > 0 and isinstance(shapes[0], dict):
                proof['compiled_case_shape'] = shapes[0]
            if len(shapes) > 1 and isinstance(shapes[1], dict):
                proof['native_case_shape'] = shapes[1]
        proof.update({k: v for k, v in extra.items() if k not in proof})
        proof.setdefault('schema', 1)
        proof.update(cfg_profile=proof.get('cfg_profile') or prof, compiled_va=ca, native_va=nva, size=len(code),
                     compiled_sha256=sha(code), native_sha256=sha(native))
        if proof['cfg_profile'] != prof:
            raise al.LinkFailure('profile_tag_differs', proof['cfg_profile'])
        proof.setdefault('compiled_finally_handlers', [h for h in self.handlers if h in bindings])
        if ins and 'instruction_sizes' not in proof:
            proof['instruction_sizes'] = [i.size for i in ins]
        out = bytearray(code)
        for p in proof['patches']:
            out[p['offset']:p['offset'] + p['width']] = bytes.fromhex(p['native_field_hex'])
        if bytes(out) != native:
            raise al.LinkFailure('profile_patches_do_not_reproduce_native')
        try:
            ok = m.replay(code, ca, replay_pe, nva, proof)
            check = 'module_replay' if ok is None or bytes(ok) == native else None
            if check is None:
                raise al.LinkFailure('profile_replay_differs')
        except (KeyError, TypeError) as e:  # the module's replay wants receipt keys only its Act 1 builder wrote
            check = 'patch_replay (module replay n/a: %s %s)' % (type(e).__name__, str(e)[:60])
        proof['replay_check'] = check
        if self.mods[prof][1] == 'except':
            proof['runtime_identities'] = {r: self.runtimes[r] for r in self.mods[prof][2]}
        if overlay is not None:
            overlay.restate(proof)
        return json.loads(json.dumps(proof, default=lambda o: o.hex() if isinstance(o, (bytes, bytearray)) else str(o)))


# Profile refusals of an unrelocated immediate in the image address range (Act 1 walks, unchanged): the editor image
# spans 0x400000..0xB.., so plain colour constants ($9090FF, clGray $808080) fall inside it.
PLAIN_IMM_REASONS = re.compile(r'unrelocated_(image|address)_immediate')
PLAIN_IMM_RULE = 'editor-plain-imm-overlay-v1'


class _PeView:
    """A PE whose bytes [va, va + len(data)) read as ``data`` (pefile get_data only; everything else forwarded)."""

    def __init__(self, pe, va, data):
        self._pe, self._rva, self._data = pe, va - pe.OPTIONAL_HEADER.ImageBase, bytes(data)

    def __getattr__(self, name):
        return getattr(self._pe, name)

    def get_data(self, rva=0, length=None):
        b = bytearray(self._pe.get_data(rva, length))
        lo, hi = max(rva, self._rva), min(rva + len(b), self._rva + len(self._data))
        if lo < hi:
            b[lo - rva:hi - rva] = self._data[lo - self._rva:hi - self._rva]
        return bytes(b)


class PlainImmOverlay:
    """editor-plain-imm-overlay-v1: an Act 1 profile retried with plain image-range constants masked.

    Admitted instructions (from the compiled profile walk, same offsets on the editor side): not a control transfer,
    exactly one immediate operand, the last one, 4 bytes, ending the instruction (Act 1 d7_plain_imm_bounds rule),
    value inside the editor or the carrier image range, the WHOLE instruction byte-identical in both bodies, and no
    base relocation over any byte of it in either image (editor.exe .reloc is complete: every absolute address
    operand the linker emitted is relocated, likewise in the carrier DLL). Such an immediate is a plain number in
    both programs. Its 4 bytes are replaced by 0 in both bodies (views of both PEs, so the profile walks read the
    masked bytes); the profile then proves the masked pair with its own strict walk, witnesses and replay. The
    proof is restated for the real bodies: real sha256s, `plain_immediates` [[offset, 4, value]], the masked sha256s,
    and the check that the profile's patches applied to the real compiled body give the real editor body (no patch
    may touch an admitted field)."""

    def __init__(self, ci, ni, ca, nva, code, native, ins):
        self.code, self.native, self.ca, self.nva = bytes(code), bytes(native), ca, nva
        mc, mn, self.plain = bytearray(code), bytearray(native), []
        for i in ins or ():
            if i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP) or i.group(capstone.CS_GRP_RET) \
                    or i.group(capstone.CS_GRP_BRANCH_RELATIVE) or i.mnemonic in ('loop', 'loope', 'loopne'):
                continue
            imms = [o for o in i.operands if o.type == capstone.x86_const.X86_OP_IMM]
            if len(imms) != 1 or i.operands[-1].type != capstone.x86_const.X86_OP_IMM or i.imm_size != 4 \
                    or not i.imm_offset or i.imm_offset + 4 != i.size:
                continue
            o, v = i.address - ca, imms[0].imm & 0xffffffff
            if not 0 <= o <= len(code) - i.size or not (al.image_contains(ni.pe, v) or al.image_contains(ci.pe, v)):
                continue
            if code[o:o + i.size] != native[o:o + i.size] or al.has_relocation(ci.pe, i.address, i.size) \
                    or al.has_relocation(ni.pe, nva + o, i.size):
                continue
            k = o + i.imm_offset
            mc[k:k + 4] = mn[k:k + 4] = bytes(4)
            self.plain.append([k, 4, v])
        self.mcode, self.mnative = bytes(mc), bytes(mn)
        self.cpe, self.npe = _PeView(ci.pe, ca, mc), _PeView(ni.pe, nva, mn)

    def restate(self, proof):
        fields = {k for k, w, _ in self.plain for k in range(k, k + w)}
        out = bytearray(self.code)
        for p in proof['patches']:
            if fields & set(range(p['offset'], p['offset'] + p['width'])):
                raise al.LinkFailure('plain_immediate_patched')
            out[p['offset']:p['offset'] + p['width']] = bytes.fromhex(p['native_field_hex'])
        if bytes(out) != self.native:
            raise al.LinkFailure('plain_immediate_overlay_differs')
        proof.update(plain_immediate_rule=PLAIN_IMM_RULE, plain_immediates=self.plain,
                     masked_compiled_sha256=sha(self.mcode), masked_native_sha256=sha(self.mnative),
                     compiled_sha256=sha(self.code), native_sha256=sha(self.native))
        return proof


# ---------------------------------------------------------------- witnesses

def vmt_identity(ci, ni, a, b):
    """Delphi 7 class reference: VMT (self pointer at -76) or the self-pointer slot itself."""
    def at(img, va):
        try:
            return img.dword(va)
        except (al.LinkFailure, struct.error):
            return None

    def view(img, x):
        try:
            if img.is_code(x) and at(img, x - 76) == x:
                vmt, form = x, 'vmt'
            elif img.is_code(x) and at(img, x) == x + 76:
                vmt, form = x + 76, 'self_slot'
            else:
                return None
            name = img.shortstring(img.dword(vmt - 44))
            size = img.dword(vmt - 40)
            parent = img.dword(vmt - 36)
            pname = img.shortstring(img.dword(img.dword(parent) - 44)) if parent else b''
            return form, name, size, pname
        except (al.LinkFailure, struct.error, IndexError):
            return None
    x, y = view(ci, a), view(ni, b)
    if x and x == y:
        return dict(kind='vmt_class_identity', form=x[0], class_name=x[1].decode('latin1'),
                    instance_size=x[2], parent=x[3].decode('latin1'))
    return None


def typeinfo_identity(ci, ni, a, b):
    """TTypeInfo (kind byte, ShortString name) addressed directly or through its self cell (TypeInfo-4)."""
    def view(img, x):
        def at(va):
            try:
                return img.dword(va)
            except (al.LinkFailure, struct.error):
                return None
        try:
            if img.is_code(x) and at(x - 4) == x:
                ti, form = x, 'typeinfo'
            elif img.is_code(x) and at(x) == x + 4:
                ti, form = x + 4, 'typeinfo_cell'
            else:
                return None
            kind = al.image_bytes(img.pe, ti, 1)[0]
            return form, kind, img.shortstring(ti + 1) if kind <= 21 else None
        except (al.LinkFailure, struct.error, IndexError):
            return None
    x, y = view(ci, a), view(ni, b)
    if x and x == y and x[2]:
        return dict(kind='typeinfo_identity', form=x[0], type_kind=x[1], type_name=x[2].decode('latin1'))
    return None


class Names:
    """Compiled MAP name -> editor VA through the game IDR map and proved game->editor transfers."""

    def __init__(self):
        idr = (ROOT / '.local/ed2/cossacks_idr.map').read_text(encoding='latin1')
        by = collections.defaultdict(set)
        for off, label, va in re.findall(r'^\s*0001:([0-9A-Fa-f]+)\s+(\S+)_([0-9A-Fa-f]{8})\s*$', idr, re.M):
            if int(off, 16) + 0x401000 == int(va, 16):
                by[label.casefold()].add(int(va, 16))
        self.game = {k: next(iter(v)) for k, v in by.items() if len(v) == 1}
        proofs = json.loads((ROOT / '.local/ed2/transfer_proofs.json').read_bytes())['proofs']
        self.g2e = {p['game_va']: p['editor_va'] for p in proofs.values()}
        tmap = json.loads((ROOT / '.local/ed2/transfer.json').read_bytes())['map']
        self.placed = {int(k, 16): v['editor_va'] for k, v in tmap.items() if v.get('editor_va')}
        self.shared = sorted((p['editor_va'], p['editor_va'] + p['size']) for p in proofs.values())
        self.shared_starts = [a for a, _ in self.shared]

    def in_shared(self, va, size):
        """Editor range overlaps a body proved as transferred game code (so it is not editor-only code)."""
        i = bisect.bisect_right(self.shared_starts, va + size - 1) - 1
        while i >= 0 and self.shared[i][1] > va:
            return True
        return False

    def editor(self, name):
        g = self.game.get(name.casefold())
        return (g, self.g2e.get(g)) if g is not None else (None, None)


# ---------------------------------------------------------------- unit tables

def init_table(img):
    """Delphi InitTable from the entry point (`mov eax, InitTable; call @InitExe/@InitLib`): [(init, fin)]."""
    ep = img.base + img.pe.OPTIONAL_HEADER.AddressOfEntryPoint
    rows = list(MD.disasm(al.image_bytes(img.pe, ep, 96), ep))
    for k, ins in enumerate(rows[:-1]):
        if ins.mnemonic == 'mov' and ins.op_str.startswith('eax, 0x') and rows[k + 1].mnemonic == 'call':
            table = ins.operands[1].imm
            count, entries = struct.unpack('<II', al.image_bytes(img.pe, table, 8))
            raw = al.image_bytes(img.pe, entries, 8 * count)
            return [struct.unpack_from('<II', raw, 8 * i) for i in range(count)]
    raise al.LinkFailure('init_table_not_found')


def package_units(img):
    """Contained units of the PACKAGEINFO RCDATA resource, in table order."""
    import pefile
    img.pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_RESOURCE']])
    for t in img.pe.DIRECTORY_ENTRY_RESOURCE.entries:
        if t.id != 10:
            continue
        for e in t.directory.entries:
            if e.name is not None and str(e.name) == 'PACKAGEINFO':
                d = e.directory.entries[0].data.struct
                pk = img.pe.get_data(d.OffsetToData, d.Size)
                q = 8
                for _ in range(struct.unpack_from('<I', pk, 4)[0]):
                    q = pk.index(b'\0', q + 1) + 1
                count = struct.unpack_from('<I', pk, q)[0]
                q += 4
                out = []
                for _ in range(count):
                    q += 2
                    e2 = pk.index(b'\0', q)
                    out.append(pk[q:e2].decode('latin1'))
                    q = e2 + 1
                return out
    raise al.LinkFailure('packageinfo_not_found')


# ---------------------------------------------------------------- stock carriers

STOCK_SOURCES = ('decomp/reference/delphi7-update1/Source', 'decomp/reference/delphi7/Source')


def stock_source(unit):
    """Unmodified Borland source of a stock unit: the Update 1 file if the update changed it, else Delphi 7.0."""
    for base in STOCK_SOURCES:
        for p in sorted((ROOT / base).rglob('*.pas')):
            if p.stem.casefold() == unit.casefold() and not p.parent.name.casefold() == 'clx':
                return p
    raise SystemExit('No stock source for ' + unit)


def make_stock_carrier(units, directory):
    """Write <directory>/Editor<first unit>.dpr: `uses U in '<stock source>'`, and a Keep export that references
    every class declared in each unit's interface (its VMT keeps virtual and published methods)."""
    directory.mkdir(parents=True, exist_ok=True)
    rel_up = '\\'.join(['..'] * len(directory.resolve().relative_to(ROOT).parts))
    uses, refs = [], []
    for u in units:
        src = stock_source(u)
        text = src.read_text(encoding='latin1')
        iface = re.split(r'^implementation\b', text, flags=re.M | re.I)[0]
        iface = re.sub(r'\{\$IFDEF LINUX\}.*?\{\$ENDIF\}', '', iface, flags=re.S | re.I)
        iface = re.sub(r'\{[^}]*\}|\(\*.*?\*\)|//[^\n]*', '', iface, flags=re.S)
        classes = []
        for m in re.finditer(r'^\s+(T\w+)\s*=\s*class\b(?!\s*of\b)(?!\s*;)', iface, re.M | re.I):
            if m[1] not in classes:
                classes.append(m[1])
        decl = collections.Counter(m[2].casefold() for m in re.finditer(
            r'^(procedure|function)\s+(\w+)\b', iface, re.M | re.I))
        plain = []
        for m in re.finditer(r'^(procedure|function)\s+(\w+)\b([^;]*(?:\([^)]*\))?[^;]*);([^\n]*)', iface, re.M | re.I):
            if decl[m[2].casefold()] == 1 and 'overload' not in m[4].casefold() and m[2] not in plain:
                plain.append(m[2])
        classes += ['@' + r for r in plain]
        uses.append("  %s in '%s\\%s'" % (src.stem, rel_up, src.resolve().relative_to(ROOT).as_posix().replace('/', '\\')))
        refs += [('@%s.%s' % (src.stem, c[1:])) if c.startswith('@') else '%s.%s' % (src.stem, c) for c in classes]
    name = 'Editor' + re.sub(r'\W', '', units[0])
    body = ['library %s;' % name, '',
            '{ Generated by tools/editor_carrier_prove.py --make-stock: unmodified Borland sources; Keep',
            '  references every interface class so the smart linker keeps its VMT and methods. }', '',
            'uses', ',\n'.join(uses) + ';', '',
            'function Keep(Index: Integer): Pointer; stdcall;', 'begin', '  Result := nil;', '  case Index of']
    body += ['    %d: Result := %s;' % (i, c) for i, c in enumerate(refs)]
    body += ['    -1: ;', '  end;', 'end;', '', 'exports', '  Keep;', '', 'begin', 'end.', '']
    entry = directory / (name + '.dpr')
    entry.write_text('\n'.join(body), encoding='latin1')
    return entry.name


# ---------------------------------------------------------------- accepted functions, catalog, receipts (stock group)

ACCEPTED = ROOT / 'recovery-editor/accepted.json'
CATALOG = ROOT / '.local/ed2/catalog.json'


def load_accepted(names):
    """recovery-editor/accepted.json into the run (as recovery-editor/src/vcl/_run.py): an accepted act1-transfer-v1
    function is the same game->editor body identity as transfer_proofs.json (names.g2e) and its ranges are no location
    for a carrier body (names.shared); accepted carrier functions give editor identities by unique name."""
    fs = json.loads(ACCEPTED.read_text(encoding='utf-8'))['functions']
    spans = set(names.shared)
    by_name, at, named = collections.defaultdict(set), {}, []
    for f in fs:
        rs = f.get('ranges') or [(f['va'], f['va'] + f['size'])]
        if f.get('route') == 'act1-transfer-v1':
            if f.get('game_va') is not None:
                names.g2e.setdefault(f['game_va'], f['va'])
            spans.update((lo, hi) for lo, hi in rs)
        elif f.get('name'):
            by_name[f['name'].casefold()].add(f['va'])
            at[f['va']] = f['name']
            named += [(lo, hi, f['name']) for lo, hi in rs]
    merged = []
    for lo, hi in sorted(spans):
        if merged and lo <= merged[-1][1]:
            merged[-1] = (merged[-1][0], max(merged[-1][1], hi))
        else:
            merged.append((lo, hi))
    names.shared, names.shared_starts = merged, [lo for lo, _ in merged]
    named.sort()
    return dict(name_va={k: next(iter(v)) for k, v in by_name.items() if len(v) == 1}, name_at=at,
                spans=named, starts=[s[0] for s in named], functions=fs)


def reused_targets(name):
    """{symbol: editor VA} of every body a carrier receipt proved at one editor VA (as _run.py); one-to-one."""
    seen = collections.defaultdict(set)
    for prev in sorted(OUT.rglob('*.json')):
        try:
            d = json.loads(prev.read_text(encoding='utf-8'))
        except (ValueError, OSError):
            continue
        if not isinstance(d, dict):
            continue
        for f in (d.get('functions') or []) + (d.get('callee_bodies') or []):
            if isinstance(f, dict) and f.get('status') == 'proved' and f.get('editor_va') and f.get('symbol'):
                seen[f['symbol'].casefold()].add(f['editor_va'])
    out = {s: next(iter(v)) for s, v in seen.items() if len(v) == 1}
    used = collections.Counter(out.values())
    return {s: v for s, v in out.items() if used[v] == 1}


def catalog_targets(ci, ni, bodies, cunits):
    """Catalog-guided locate (as recovery-editor/src/vcl/_targets.py): a body pairs with a catalog function entry of
    the catalog units when its masked signature equals the editor bytes there; ambiguity resolved by the catalog
    method name, else dropped; one-to-one. {compiled_va: editor_va}."""
    items = json.loads(CATALOG.read_text(encoding='utf-8'))['items']
    pool = [it for it in items if it['kind'] == 'function' and it.get('unit') in cunits]
    by_va = {it['va']: it for it in pool}
    matches, back, sym = collections.defaultdict(list), collections.defaultdict(list), {}
    for b in bodies:
        try:
            code, masked = signature(ci, b['compiled_va'], b['size'])
        except al.LinkFailure:
            continue
        keep = [k for k in range(len(code)) if k not in masked]
        if not keep:
            continue
        k0, v0 = keep[0], code[keep[0]]
        for it in pool:
            try:
                if al.image_bytes(ni.pe, it['va'] + k0, 1)[0] != v0:
                    continue
                nat = al.image_bytes(ni.pe, it['va'], len(code))
            except al.LinkFailure:
                continue
            if all(nat[k] == code[k] for k in keep):
                matches[b['compiled_va']].append(it['va'])
                back[it['va']].append(b['compiled_va'])
        sym[b['compiled_va']] = b['symbol']

    def short(s):
        return '.'.join(s.split('/')[0].split('.')[1:]).casefold()

    out = {}
    for ca, vas in matches.items():
        if len(vas) == 1 and len(back[vas[0]]) == 1:
            out[ca] = vas[0]
            continue
        named = [v for v in vas if (by_va[v].get('name') or '').casefold() == short(sym[ca])]
        if len(named) == 1:
            others = [c for c in back[named[0]] if short(sym[c]) == (by_va[named[0]].get('name') or '').casefold()]
            if len(others) == 1:
                out[ca] = named[0]
    used = collections.Counter(out.values())
    return {k: v for k, v in out.items() if used[v] == 1}


# ---------------------------------------------------------------- declaration stubs (--stub-dir, _decl)

MARK_DECL = re.compile(r'//\s*@(?:VA\s*)?(?:0x)?([0-9A-Fa-f]{8})\b')
MARK_IMPL = re.compile(r'\{\s*@(?:VA\s*)?(?:0x)?([0-9A-Fa-f]{8})\s*\}')
MARK_EMPTY = re.compile(r'(?m)^((?:class +)?(?:procedure|function|constructor|destructor) [^\n]*'
                        r'\{\s*@(?:VA\s*)?(?:0x)?[0-9A-Fa-f]{8}\s*\})\s*\nbegin\s*\nend;', re.I)
MARK_DEP = re.compile(r'(?:^|\.)dep_([0-9A-Fa-f]{8})$')
MARK_SOURCE = re.compile(r'\{ editor ([0-9a-fA-F]+), \d+ bytes \}\s*\n\s*(?:class\s+)?'
                         r'(?:procedure|function|constructor|destructor)\s+([\w.]+)')


def map_line_numbers(text):
    """{source file name (casefold): (unit, [(line, CODE offset)])} of the MAP `Line numbers for` sections."""
    out = {}
    for sec in re.finditer(r'Line numbers for (\w+)\(([^)]+)\) segment \.text\s*\n(.*?)'
                           r'(?=\n\s*\n(?:Line numbers|Bound|\Z)|\Z)', text, re.S):
        rows = sorted((int(ln), int(o, 16)) for ln, o in re.findall(r'(\d+)\s+0001:([0-9A-F]{8})', sec[3]))
        out[sec[2].replace('\\', '/').split('/')[-1].casefold()] = (sec[1], rows)
    return out


def stub_markers(text, ci, contrib, publics, va_of, units, carrier, dirs):
    """compiled VA -> dict(editor_va, form, name, unit, source) of the routines / variables declared by markers in the
    units compiled from ``dirs`` (--stub-dir directories, then _decl; a unit whose source the carrier directory holds,
    or one of --units, is never a stub; only routines of a --units source with an empty body and `{@VA}` on the
    implementation header are bound too, and never proved). Forms: decl_comment (`// @VA` behind an interface declaration, by MAP name;
    overloads in declaration order), impl_header (`{@VA}` on an implementation header, by MAP line numbers; the MAP
    public there must carry the routine's name), dep_name (MAP public `...dep_<VA>`). Disagreeing markers for one
    compiled address are dropped. Returns (markers, info)."""
    lines = map_line_numbers(text)
    linked = {c['unit'] for c in contrib}
    mine = {u.casefold() for u in units}
    sources, files = {}, {}
    for u in sorted(linked):
        if u.casefold() in mine:
            p = next((p for p in carrier.glob('*.pas') if p.stem.casefold() == u.casefold()), None)
            if p is not None and MARK_EMPTY.search(p.read_text(encoding='latin1')):
                files[u] = p
                sources[p.relative_to(ROOT).as_posix()] = sha(p.read_bytes())
            continue
        fname = next((f for f, (uu, _) in lines.items() if uu.casefold() == u.casefold()), u.casefold() + '.pas')
        if any(p.name.casefold() == fname for p in carrier.glob('*.pas')):
            continue
        for d in dirs:
            p = next((p for p in sorted(d.glob('*.pas')) if p.name.casefold() == fname), None)
            if p is not None:
                files[u] = p
                sources[p.relative_to(ROOT).as_posix()] = sha(p.read_bytes())
                break
    found = collections.defaultdict(dict)  # compiled -> {form: (editor_va, name, unit, source)}
    code_base = ci.base + next(s for s in ci.pe.sections if s.Characteristics & 0x20).VirtualAddress
    for u, p in files.items():
        src = p.relative_to(ROOT).as_posix()
        text_ = p.read_text(encoding='latin1')
        cls, decl = None, collections.defaultdict(list)
        own = u.casefold() in mine
        empty = {text_.count('\n', 0, m.start(1)) + 1 for m in MARK_EMPTY.finditer(text_)}
        for line in text_.split('\n') if not own else ():
            if re.match(r'\s*implementation\b', line, re.I):
                break
            m = re.match(r'\s+(\w+)\s*=\s*class\b(?!\s*;)(?!\s+of\b)', line, re.I)
            if m:
                cls = m[1]
                continue
            if re.match(r'\s+end;', line):
                cls = None
                continue
            m = MARK_DECL.search(line)
            if not m:
                continue
            d = re.match(r'\s*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+(\w+)', line, re.I) or \
                re.match(r'\s*(\w+)\s*:', line)
            if d:
                decl[('%s.%s%s' % (u, cls + '.' if cls else '', d[1])).casefold()].append(int(m[1], 16))
        for key, vs in decl.items():
            cs = sorted(va_of.get(key, ()))
            if len(cs) == len(vs):
                for c, v in zip(cs, vs):
                    found[c]['decl_comment'] = (v, key, u, src)
        rows = lines.get(p.name.casefold(), (None, []))[1]
        for ln, line in enumerate(text_.split('\n'), 1):
            m = MARK_IMPL.search(line)
            h = re.match(r'\s*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)', line, re.I)
            if not m or not h or not rows or own and ln not in empty:
                continue
            after = [l for l, _ in rows if l > ln]
            if not after:
                continue
            c = code_base + min(o for l, o in rows if l == min(after))
            want = (u + '.' + h[1]).casefold()
            if want in {n.casefold() for n in publics.get(c, ())}:
                found[c]['impl_header'] = (int(m[1], 16), want, u, src)
    owners = sorted((c['start'], c['end'], c['unit']) for c in contrib)
    for va, ns in publics.items():
        for n in ns:
            m = MARK_DEP.search(n)
            if m:
                own = [uu for lo, hi, uu in owners if lo <= va < hi]
                if own and own[0] in files and own[0].casefold() not in mine:
                    found[va]['dep_name'] = (int(m[1], 16), n, own[0], files[own[0]].relative_to(ROOT).as_posix())
    out, conflicts = {}, []
    for c, forms in found.items():
        vas = {v[0] for v in forms.values()}
        if len(vas) != 1:
            conflicts.append(dict(compiled=c, markers={f: '%08x' % v[0] for f, v in forms.items()}, name=publics.get(c)))
            continue
        form = next(f for f in ('impl_header', 'dep_name', 'decl_comment') if f in forms)
        v, n, u, src = forms[form]
        out[c] = dict(editor_va=v, form='+'.join(sorted(forms)), name=n, unit=u, source=src)
    rev = collections.defaultdict(list)
    for c, m in out.items():
        rev[m['editor_va']].append(c)
    for v, cs in rev.items():
        if len(cs) > 1:  # two stub addresses declared at one editor VA: not one-to-one, both dropped
            conflicts.append(dict(editor_va=v, compiled=cs, reason='editor_va_declared_twice'))
            for c in cs:
                out.pop(c)
    info = dict(directories=[d.relative_to(ROOT).as_posix() for d in dirs], units=sorted(files), sources=sources,
                bound=len(out), forms=dict(collections.Counter(m['form'] for m in out.values())),
                conflicts=conflicts[:200], conflict_count=len(conflicts))
    return out, info


def source_marker_targets(carrier, units):
    """`{ editor XXXXXXXX, N bytes }` before an implementation header of a --units source: {symbol: editor VA}."""
    out = {}
    for u in units:
        for p in carrier.glob('*.pas'):
            if p.stem.casefold() != u.casefold():
                continue
            for m in MARK_SOURCE.finditer(p.read_text(encoding='latin1')):
                out.setdefault((u + '.' + m[2]).casefold(), int(m[1], 16))
    return out


# ---------------------------------------------------------------- --gen-stubs (port of .local/tmp/p1/gen_units.py)

class _Rtti:
    """Byte access to an image for the RTTI / VMT walk of the stub generator."""

    def __init__(self, img):
        self.img = img

    def bytes(self, va, n):
        return al.image_bytes(self.img.pe, va, n)

    def d(self, va):
        return struct.unpack('<I', self.bytes(va, 4))[0]

    def w(self, va):
        return struct.unpack('<H', self.bytes(va, 2))[0]

    def b(self, va):
        return self.bytes(va, 1)[0]

    def ss(self, va):
        n = self.b(va)
        return self.bytes(va + 1, n).decode('latin1') if n else ''

    def clsname(self, vmt):
        return self.ss(self.d(vmt - 44))

    def parent(self, vmt):
        p = self.d(vmt - 36)
        return self.d(p) if p else 0


RTTI_KINDS = ['tkUnknown', 'tkInteger', 'tkChar', 'tkEnumeration', 'tkFloat', 'tkString', 'tkSet', 'tkClass',
              'tkMethod', 'tkWChar', 'tkLString', 'tkWString', 'tkVariant', 'tkArray', 'tkRecord', 'tkInterface',
              'tkInt64', 'tkDynArray']


def rtti_type_info(img, ti):
    """TTypeInfo record (kind, name; ordinal ranges, enum values, set base, float type, class props)."""
    def pp(x):
        return img.d(x) if x else 0
    k = img.b(ti)
    nm = img.ss(ti + 1)
    p = ti + 2 + len(nm)
    r = dict(ti=ti, kind=RTTI_KINDS[k] if k < len(RTTI_KINDS) else k, name=nm)
    if k in (1, 2, 3, 9, 6):
        r['ord'] = img.b(p)
        if k == 6:
            r['comp'] = pp(img.d(p + 1))
        else:
            r['min'] = struct.unpack('<i', img.bytes(p + 1, 4))[0]
            r['max'] = struct.unpack('<i', img.bytes(p + 5, 4))[0]
            if k == 3:
                r['base'] = pp(img.d(p + 9))
                if r['base'] == ti:
                    q, vals = p + 13, []
                    for _ in range(r['max'] - r['min'] + 1):
                        s = img.ss(q)
                        vals.append(s)
                        q += 1 + len(s)
                    r['values'] = vals
    elif k == 4:
        r['float'] = ['Single', 'Double', 'Extended', 'Comp', 'Currency'][img.b(p)]
    elif k == 7:
        r['vmt'] = img.d(p)
        r['parent_ti'] = pp(img.d(p + 4))
        r['propcount'] = img.w(p + 8)
        r['unit'] = img.ss(p + 10)
        q = p + 11 + len(r['unit'])
        n = img.w(q)
        q += 2
        props = []
        for _ in range(n):
            pt, g, s, st, idx, df, ni_ = (img.d(q), img.d(q + 4), img.d(q + 8), img.d(q + 12), img.d(q + 16),
                                          img.d(q + 20), img.w(q + 24))
            pn = img.ss(q + 26)
            props.append(dict(name=pn, type=pp(pt), get=g, set=s, stored=st, index=idx, default=df, nameindex=ni_))
            q += 27 + len(pn)
        r['props'] = props
        r['end'] = q
    return r


def editor_classes(img):
    """{class name: dict(vmt, size, parent, unit)} of every VMT in the first section (self pointer at VMT-76)."""
    sec = img.img.pe.sections[0]
    b = img.img.base + sec.VirtualAddress
    data = sec.get_data()
    out = {}
    for o in range(0, len(data) - 80, 4):
        v = struct.unpack_from('<I', data, o)[0]
        if v == b + o + 76:
            try:
                nm, sz, par = img.clsname(v), img.d(v - 40), img.parent(v)
                ti, unit = img.d(v - 60), None
                if ti:
                    k, n = img.b(ti), img.ss(ti + 1)
                    if k == 7:
                        unit = img.ss(ti + 2 + len(n) + 10)
                out[nm] = dict(vmt=v, size=sz, parent=img.clsname(par) if par else None, unit=unit)
            except Exception:  # noqa: BLE001  (a dword that only looks like a self pointer)
                pass
    return out


def editor_names():
    """editor VA -> name: catalog functions (vmt/typeinfo items tagged), IDR names of placed / proved game->editor
    transfers, accepted functions (as p1's dz.load_names)."""
    names = {}
    for it in json.loads(CATALOG.read_bytes())['items']:
        if it['kind'] in ('function', 'vmt', 'typeinfo') and it.get('name'):
            names[it['va']] = it['name'] + ('' if it['kind'] == 'function' else ' [' + it['kind'] + ']')
    idr = (ROOT / '.local/ed2/cossacks_idr.map').read_text(encoding='latin1')
    game = {int(va, 16): label for off, label, va in
            re.findall(r'^\s*0001:([0-9A-Fa-f]+)\s+(\S+)_([0-9A-Fa-f]{8})\s*$', idr, re.M)}
    for k, v in json.loads((ROOT / '.local/ed2/transfer.json').read_bytes())['map'].items():
        if v.get('editor_va') and int(k, 16) in game:
            names.setdefault(v['editor_va'], game[int(k, 16)])
    for p in json.loads((ROOT / '.local/ed2/transfer_proofs.json').read_bytes())['proofs'].values():
        if p['game_va'] in game:
            names[p['editor_va']] = game[p['game_va']]
    for f in json.loads(ACCEPTED.read_bytes()).get('functions', []):
        if isinstance(f, dict) and f.get('name') and f.get('va'):
            names.setdefault(f['va'] if isinstance(f['va'], int) else int(f['va'], 16), f['name'])
    return names


GEN_STOCK = {'TObject': 'System', 'TPersistent': 'Classes', 'TComponent': 'Classes', 'TCollection': 'Classes',
             'TCollectionItem': 'Classes', 'TList': 'Classes', 'TStrings': 'Classes', 'TStringList': 'Classes',
             'TStream': 'Classes', 'TOwnedCollection': 'Classes', 'TThread': 'Classes', 'TInterfacedObject': 'System',
             'TControl': 'Controls', 'TWinControl': 'Controls', 'TCustomControl': 'Controls',
             'TGraphicControl': 'Controls', 'TForm': 'Forms', 'TCustomForm': 'Forms', 'TFrame': 'Forms',
             'TCustomFrame': 'Forms', 'TScrollingWinControl': 'Forms', 'TGraphic': 'Graphics', 'TBitmap': 'Graphics',
             'TFont': 'Graphics', 'TCanvas': 'Graphics', 'TPicture': 'Graphics', 'TPanel': 'ExtCtrls',
             'TCustomPanel': 'ExtCtrls', 'TImage': 'ExtCtrls', 'TTimer': 'ExtCtrls'}
GEN_BASIC = {'Single', 'Double', 'Extended', 'Integer', 'Cardinal', 'Boolean', 'Byte', 'Word', 'SmallInt', 'ShortInt',
             'String', 'string', 'AnsiString', 'WideString', 'Char', 'LongInt', 'LongWord', 'Int64', 'TColor',
             'TNotifyEvent', 'Variant', 'TDateTime', 'TCaption', 'TAlign', 'TShortCut', 'TCursor', 'TImageIndex'}


def stock_classes():
    """{class name: [stock units]} of the interface sections under decomp/reference whose DCU the 7.1 library has."""
    dcu = {p.stem.casefold() for p in (ROOT / 'decomp/recovered/tools/Delphi71/lib').iterdir()
           if p.suffix.casefold() == '.dcu'}
    out = collections.defaultdict(list)
    for base in ('decomp/reference/delphi7-update1', 'decomp/reference/delphi7'):
        for p in sorted((ROOT / base).rglob('*.pas')):
            if p.stem.casefold() not in dcu or re.match('Q[A-Z]', p.stem):  # Q*: CLX
                continue
            text = re.split(r'(?im)^\s*implementation\b', p.read_text(encoding='latin1'))[0]
            for m in re.finditer(r'(?im)^\s*(\w+)\s*=\s*class\b(?!\s*;)(?!\s+of\b)', text):
                if p.stem not in out[m[1]]:
                    out[m[1]].append(p.stem)
    return dict(out)


def stock_unit(cls, info, stock):
    """Stock Delphi unit of an editor class, or None: a class whose RTTI names another unit is not the stock one."""
    units = stock.get(cls, [])
    if info and info.get('unit'):
        return next((u for u in units if u.casefold() == info['unit'].casefold()), None)
    return units[0] if units else None


def wrap_uses(units, width=118):
    """The body of a `uses` clause, wrapped (DCC32 refuses lines over 1023 characters)."""
    lines, cur = [], ' '
    for i, u in enumerate(units):
        t = ' ' + u + (';' if i == len(units) - 1 else ',')
        if len(cur) + len(t) > width:
            lines.append(cur)
            cur = ' '
        cur += t
    return '\n'.join(lines + [cur])


def gen_stubs(items, outdir, depth=1, ni=None):
    """Declaration stub units for the editor classes of ``items`` (class names, or units: RTTI unit / catalog vmt unit)
    into ``outdir``; p1's gen_units.py semantics (see the --gen-stubs help). Returns a summary dict."""
    outdir = Path(outdir)
    outdir.mkdir(parents=True, exist_ok=True)
    if ni is None:
        edata = EDITOR.read_bytes()
        if sha(edata) != EDITOR_SHA256:
            raise SystemExit('editor.exe differs from the pinned SHA-256')
        ni = Image(edata)
    img = _Rtti(ni)
    C = editor_classes(img)
    names = editor_names()
    declared = stock_classes()
    stock = {c: u for c, i in C.items() for u in [stock_unit(c, i, declared)] if u}
    stock.update(GEN_STOCK)
    type_info = lambda ti: rtti_type_info(img, ti)  # noqa: E731
    cat_unit = collections.defaultdict(set)
    for it in json.loads(CATALOG.read_bytes())['items']:
        if it['kind'] == 'vmt' and it.get('class') and it.get('unit'):
            cat_unit[it['unit'].casefold()].add(it['class'])
    roots = []
    for x in items:
        if x in C:
            roots.append(x)
            continue
        hit = sorted({c for c, i in C.items() if (i['unit'] or '').casefold() == x.casefold()} |
                     {c for c in cat_unit.get(x.casefold(), ()) if c in C}, key=lambda c: C[c]['vmt'])
        if not hit:
            print('--gen-stubs: %s has no classes, skipped' % x, file=sys.stderr)
            continue
        roots += hit
    SZ = {'Single': 4, 'Double': 8, 'Extended': 10, 'Comp': 8, 'Currency': 8}

    def tsize(t):
        k = t['kind']
        if k in ('tkEnumeration', 'tkSet', 'tkInteger', 'tkChar', 'tkWChar'):
            return {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4}.get(t['ord'], 4)
        if k == 'tkFloat':
            return SZ[t['float']]
        if k in ('tkInt64',):
            return 8
        if k == 'tkMethod':
            return 8
        if k == 'tkVariant':
            return 16
        return 4

    def nslots(vmt):
        ends = [img.d(vmt + o) for o in (-72, -68, -64, -60, -56, -52, -48, -44)]
        ends = [e for e in ends if e > vmt]
        return (min(ends) - vmt) // 4 if ends else 0

    def slot_decls(c, xm):
        info = C[c]
        vmt, par = info['vmt'], info['parent']
        if par not in C:
            return []
        a, b = nslots(C[par]['vmt']), nslots(vmt)
        out, over = [], {}
        for line in xm:
            m = re.match(r'\s*(?:procedure|function|constructor)\s+(\w+).*\bvirtual;', line)
            if m:
                over[m[1]] = line
            m2 = re.search(r'// slot (\d+)', line)
            if m and m2:
                over['#' + m2[1]] = line
        for k in range(a, b):
            va = img.d(vmt + 4 * k)
            n = names.get(va, '')
            s = n.split('.')[-1] if n else ''
            if s == '@AbstractError':
                out.append('procedure VirtualSlot%d; virtual; abstract; // slot %d' % (k, k))
                continue
            nm = s if s and not s.startswith('sub_') and '[' not in s and not s.startswith('@') else 'VirtualSlot%d' % k
            if nm == 'Create' and nm not in over:
                out.append('constructor Create(AOwner: TObject); virtual; // slot %d @%08X' % (k, va))
                continue
            if '#%d' % k in over:
                out.append(over['#%d' % k].split('//')[0].rstrip() + ' // slot %d @%08X' % (k, va))
                continue
            if nm in over:
                out.append(over[nm].split('//')[0].rstrip() + ' // slot %d @%08X' % (k, va))
                continue
            out.append('procedure %s; virtual; // slot %d @%08X' % (nm, k, va))
        return out

    def load(n):
        p = outdir / n
        return json.loads(p.read_text(encoding='utf-8')) if p.exists() else {}
    extra, xmeth, xfld = load('stub_extra.json'), load('stub_methods.json'), load('stub_fields.json')
    OVER = {c: u for u, ex in extra.items() for c in ex.get('classes', [])}

    def unit_of(cls):
        if cls in OVER:
            return OVER[cls]
        if cls in stock:
            return stock[cls]
        info = C.get(cls)
        return info['unit'] if info and info['unit'] else None

    want = {}
    roots = roots + list(OVER)
    q = collections.deque((r, 0) for r in roots)
    while q:
        c, d = q.popleft()
        if c in want or c in stock or c not in C:
            continue
        want[c] = d
        q.append((C[c]['parent'], d))
        for line in xmeth.get(c, ()):
            for t in re.findall(r'\bT\w+', line):
                if t in C and t not in want:
                    q.append((t, depth))
        if d < depth:
            ti = img.d(C[c]['vmt'] - 60)
            if ti:
                for p in type_info(ti)['props']:
                    if p['type']:
                        t = type_info(p['type'])
                        if t['kind'] == 'tkClass':
                            q.append((t['name'], d + 1))
    ucls = collections.defaultdict(list)
    for c in want:
        ucls[unit_of(c) or ('XUnknown_' + c)].append(c)
    edges = collections.defaultdict(set)
    for c in want:
        par = C[c]['parent']
        if par in want and unit_of(par) != unit_of(c):
            edges[unit_of(c)].add(unit_of(par))
    for c in want:
        ti = img.d(C[c]['vmt'] - 60)
        if not ti:
            continue
        for p in type_info(ti)['props']:
            if p['type']:
                t = type_info(p['type'])
                if t['kind'] == 'tkClass' and t['name'] in want and unit_of(t['name']) and unit_of(c) and \
                        unit_of(t['name']) != unit_of(c):
                    edges[unit_of(c)].add(unit_of(t['name']))
    for u, ex in extra.items():
        for d in ex.get('uses', []):
            if d in ucls or d in extra:
                edges[u].add(d)
    units = list(dict.fromkeys(list(ucls) + list(extra)))
    order, seen = [], set()

    def visit(u, stack=()):
        if u in seen or u in stack:
            return
        for d in sorted(edges[u]):
            visit(d, stack + (u,))
        seen.add(u)
        order.append(u)
    for u in sorted(units):
        visit(u)
    pos = {u: i for i, u in enumerate(order)}
    PUSH = collections.defaultdict(dict)
    for c in want:
        par = C[c]['parent']
        if par not in C:
            continue
        ti = img.d(C[c]['vmt'] - 60)
        if not ti:
            continue
        for p in type_info(ti)['props']:
            if p['get'] >= 0xff000000 and p['type']:
                o = p['get'] & 0xffffff
                if o < C[par]['size']:
                    a_ = par
                    while a_ in C and C[a_]['parent'] in C and C[C[a_]['parent']]['size'] > o:
                        a_ = C[a_]['parent']
                    if a_ in want and C[a_]['parent'] in C:
                        tt = type_info(p['type'])
                        if tt['kind'] in ('tkRecord', 'tkArray', 'tkInterface', 'tkDynArray', 'tkMethod'):
                            continue
                        PUSH[a_].setdefault(o, ('F' + p['name'], tt['name'], tsize(tt), C[c]['unit']))
    declared_in, EMIT, enums_done, written = {}, {}, set(), []
    SZB = {'Integer': 4, 'Single': 4, 'Boolean': 1, 'Byte': 1, 'Word': 2, 'Double': 8, 'Cardinal': 4, 'Pointer': 4,
           'string': 4, 'String': 4, 'TNotifyEvent': 8, 'TVector': 16, 'TAffineVector': 12, 'SmallInt': 2}
    for u in order:
        cl = ucls.get(u, [])

        def depthc(c):
            n = 0
            while c in want:
                c = C[c]['parent']
                n += 1
            return n
        cl.sort(key=lambda c: (depthc(c), C[c]['vmt']))
        avail = set(stock) | {c2 for c2, uu in declared_in.items() if pos[uu] < pos[u]} | set(cl)
        enums, body = [], []
        for c in cl:
            info = C[c]
            vmt, size, par = info['vmt'], info['size'], info['parent']
            psize = C[par]['size'] if par in C else None
            ti = img.d(vmt - 60)
            T = type_info(ti) if ti else None
            props = T['props'] if T else []
            fields, meths, plines = {}, {}, []
            for p in props:
                tt = type_info(p['type']) if p['type'] else None
                tn = tt['name'] if tt else 'Pointer'
                if tt and tt['kind'] == 'tkClass' and tn not in avail:
                    tn = 'TObject'
                if tt and tt['kind'] == 'tkEnumeration' and 'values' in tt and tn != 'Boolean' and tn not in enums_done:
                    enums_done.add(tn)
                    enums.append('  %s = (%s);' % (tn, ', '.join(tt['values'])))
                if tt and tt['kind'] == 'tkSet':
                    ct = type_info(tt['comp'])
                    if ct['name'] not in enums_done and 'values' in ct:
                        enums_done.add(ct['name'])
                        enums.append('  %s = (%s);' % (ct['name'], ', '.join(ct['values'])))
                    if tn not in enums_done:
                        enums_done.add(tn)
                        enums.append('  %s = set of %s;' % (tn, ct['name']))
                if tt and tt['kind'] in ('tkInteger', 'tkChar') and tn not in GEN_BASIC and tn not in enums_done and \
                        tn not in ('Integer', 'Cardinal', 'LongInt', 'Byte', 'Word', 'SmallInt', 'ShortInt', 'Char',
                                   'LongWord'):
                    enums_done.add(tn)
                    enums.append('  %s = %d..%d;' % (tn, tt['min'], tt['max']) if tt['kind'] == 'tkInteger'
                                 else '  %s = Char;' % tn)
                if tt and tt['kind'] == 'tkMethod' and tn not in enums_done and tn not in GEN_BASIC:
                    enums_done.add(tn)
                    enums.append('  %s = procedure(Sender: TObject) of object;' % tn)
                if tt and tt['kind'] in ('tkRecord', 'tkArray', 'tkInterface', 'tkDynArray'):
                    continue

                def acc(x, kind):
                    if x >= 0xff000000:
                        o = x & 0xffffff
                        fields.setdefault(o, ('F' + p['name'], tn, tsize(tt) if tt else 4))
                        return fields[o][0]
                    if x >= 0xfe000000 or x == 0:
                        return None
                    n = names.get(x)
                    s = n.split('.')[-1] if n else ''
                    nm = s if s and not s.startswith('sub_') and '[' not in s and not s.isupper() else \
                        ('Get' if kind == 'get' else 'Set') + p['name']
                    if x not in meths:
                        ix = 'Index: Integer' if p['index'] != 0x80000000 else ''
                        if kind == 'get':
                            sig = 'function %s%s: %s;' % (nm, '(' + ix + ')' if ix else '', tn)
                        else:
                            sig = 'procedure %s(%s%sValue: %s);' % (nm, ix + '; ' if ix else '', 'const ' if tn.lower()
                                                                     in ('string', 'ansistring') else '', tn)
                        meths[x] = (nm, sig)
                    return meths[x][0]
                g = acc(p['get'], 'get')
                s = acc(p['set'], 'set')
                if not g:
                    continue
                line = '    property %s: %s' % (p['name'], tn)
                if p['index'] != 0x80000000:
                    line += ' index %d' % p['index']
                line += ' read ' + g
                if s:
                    line += ' write ' + s
                plines.append(line + ';')
            for o, (fn, ft, fs, fu) in PUSH.get(c, {}).items():
                if o in fields:
                    continue
                if ft in avail or ft in GEN_BASIC or not ft.startswith('T'):
                    fields[o] = (fn, ft, fs)
                elif fs == 4 and ft in C:
                    fields[o] = (fn, 'TObject', fs)
                else:
                    fields[o] = (fn, {1: 'Byte', 2: 'Word', 4: 'Integer'}.get(fs, 'Integer'), fs)
            for e in xfld.get(c, []):
                off, fn, ft = e[:3]
                fields[int(off, 16)] = (fn, ft, SZB.get(ft, 4))
                if len(e) > 3 and e[3] == 'prop':
                    plines.append('    property %s: %s read %s write %s;' % (fn[1:], ft, fn, e[4] if len(e) > 4 else fn))
            body.append('  { %s: VMT %08X, InstanceSize %d }' % (c, vmt, size))
            body.append('  %s = class(%s)' % (c, par))
            if psize is not None:
                body.append('  protected')
                p0 = psize
                for o in sorted(fields):
                    if o < p0:
                        continue
                    if o > p0:
                        body.append('    FPad%X: array[0..%d] of Byte;' % (p0, o - p0 - 1))
                    n, t, sz = fields[o]
                    body.append('    %s: %s; // +%X' % (n, t, o))
                    p0 = o + sz
                if size > p0:
                    body.append('    FPad%X: array[0..%d] of Byte;' % (p0, size - p0 - 1))
            sl = slot_decls(c, xmeth.get(c, []))
            slotnames = {m[1] for m in (re.search(r'(?:procedure|function|constructor|destructor)\s+(\w+)', x)
                                        for x in sl) if m}
            if meths or c in xmeth or sl:
                body.append('  public')
                for x in sl:
                    body.append('    ' + x)
                for va, (nm, sig) in sorted(meths.items()):
                    if nm not in slotnames:
                        body.append('    %s // @%08X' % (sig, va))
                have = {nm.lower() for nm, sig in meths.values()} | {x.lower() for x in slotnames}
                for line in xmeth.get(c, []):
                    m = re.match(r'\s*(?:class )?(?:procedure|function|constructor)\s+(\w+)', line)
                    if 'virtual;' not in line and not (m and m[1].lower() in have and 'overload' not in line):
                        body.append('    ' + line)
            start = max(i for i, l in enumerate(body) if l.startswith('  { %s: VMT' % c))
            EMIT[c] = {l.split(':')[0].strip(): l.split(':')[1].split(';')[0].strip() for l in body[start:]
                       if re.match(r'\s+F\w+: ', l)}
            emitted, a_ = {}, c
            while a_ in EMIT:
                emitted.update(EMIT[a_])
                a_ = C[a_]['parent']

            def okprop(l):
                m = re.match(r'\s+property \w+(?:\[[^\]]*\])?: ([\w.]+)', l)
                pt = m[1] if m else None
                for f in re.findall(r'(?:read|write) (\w+)', l):
                    if f.startswith('F'):
                        if f not in emitted:
                            return False
                        if emitted[f] != pt and emitted[f] in ('Byte', 'Word', 'Integer', 'TObject') and \
                                pt not in ('Byte', 'Word', 'Integer'):
                            return False
                return True
            plines = [l for l in plines if okprop(l)]
            xprops = {re.match(r'\s*property (\w+)', l)[1].lower() for l in xmeth.get(c, [])
                      if re.match(r'\s*property \w+', l)}
            plines = [l for l in plines if re.match(r'\s+property (\w+)', l)[1].lower() not in xprops]
            seenp, pl2 = set(), []
            for l in plines:
                pn = re.match(r'\s+property (\w+)', l)[1].lower()
                if pn not in seenp:
                    seenp.add(pn)
                    pl2.append(l)
            plines = [re.sub(r'(read|write) (F\w+)\[', r'\1 \2[', l) for l in pl2]
            if plines:
                body.append('  public')
                body.extend(plines)
            body.append('  end;')
            body.append('')
            declared_in[c] = u
        uses = ['Windows', 'SysUtils', 'Classes', 'Graphics', 'Controls', 'Forms', 'StdCtrls']
        uses += sorted({stock[x] for c in cl for x in (C[c]['parent'],) if x in stock} - set(uses) - {'System', u})
        uses += order[:pos[u]]
        uses += [x for x in extra.get(u, {}).get('uses_stock', []) if x not in uses]
        ex = extra.get(u, {})
        txt = ['unit %s;' % u, '',
               '{ Declaration stub (tools/editor_carrier_prove.py --gen-stubs): class layouts and the routines',
               '  carriers call, generated from editor.exe RTTI/VMTs. `// @VA` binds a routine to its editor address. }',
               '',
               '{$WARNINGS OFF}{$HINTS OFF}', '', 'interface', '', 'uses', wrap_uses(uses), ''] + \
            (['type'] if cl or enums else [])
        txt += ['  %s = class;' % c for c in cl]
        txt += enums + [''] + body
        if ex.get('interface'):
            txt.append(ex['interface'])
        txt += ['implementation', '']
        cur, impl = None, []
        for line in (body + ex.get('interface', '').split('\n')):
            m = re.match(r'\s+(\w+) = class(?! of)', line)
            if m:
                cur = m[1]
                continue
            if re.match(r'\s+end;', line):
                cur = None
                continue
            m = re.match(r'\s*((?:class )?(?:procedure|function|constructor|destructor))\s+(\w+)(\([^)]*\))?'
                         r'(\s*:\s*[\w.]+)?;', line)
            if m and '@' in line and 'abstract;' not in line:
                kind, nm, rest = m[1], m[2], (m[3] or '') + (m[4] or '')
                vm = re.search(r'@([0-9A-F]{8})', line)
                impl.append('%s %s%s; {@%s}\nbegin\nend;\n' % (kind, (cur + '.' if cur else '') + nm, rest, vm[1]))
        txt += impl
        if ex.get('implementation'):
            txt.append(ex['implementation'])
        txt += ['end.', '']
        with open(outdir / (u + '.pas'), 'w', newline='\r\n', encoding='latin1') as f:
            f.write('\n'.join(txt))
        written.append(u)
    (outdir / 'stub_units.json').write_text(json.dumps(order), encoding='utf-8')
    keep = ['unit StubKeep;', '', '{ References every stub class so its VMT is linked. }', '', 'interface', '', 'uses',
            wrap_uses(order), '', 'function KeepStubClass(Index: Integer): TClass;', '', 'implementation',
            '', 'function KeepStubClass(Index: Integer): TClass;', 'begin', '  case Index of']
    allc = [c for u in order for c in ucls.get(u, [])]
    keep += ['    %d: Result := %s;' % (i, c) for i, c in enumerate(allc)]
    keep += ['  else', '    Result := nil;', '  end;', 'end;', '', 'end.', '']
    with open(outdir / 'StubKeep.pas', 'w', newline='\r\n', encoding='latin1') as f:
        f.write('\n'.join(keep))
    # p1's regen step: stub_patches.json [[file, old, new]], then <Unit>.manual replaces <Unit>.pas
    misses = []
    pf = outdir / 'stub_patches.json'
    for f_, old, new in (json.loads(pf.read_text(encoding='utf-8')) if pf.exists() else []):
        p = outdir / f_
        t = p.read_bytes().decode('latin1').replace('\r\n', '\n') if p.exists() else ''
        if old not in t:
            misses.append(f_)
            continue
        with open(p, 'w', newline='\r\n', encoding='latin1') as f:
            f.write(t.replace(old, new))
    manual = sorted(p.stem for p in outdir.glob('*.manual'))
    for m in manual:
        shutil.copyfile(outdir / (m + '.manual'), outdir / (m + '.pas'))
    # FPC Linux signatures of the generated classes / units (hints for stub_methods.json; never bound by name)
    lin = json.loads((ROOT / '.local/ed2/linux_symbols.json').read_bytes())['symbols']
    by_cls, by_unit = collections.defaultdict(list), collections.defaultdict(list)
    for x in lin:
        if x.get('type') == 'func':
            (by_cls[x['cls']] if x.get('cls') else by_unit[x.get('unit') or '?']).append(x)
    hint = []
    for u in order:
        for c in [None] + ucls.get(u, []):
            xs = sorted(by_cls.get(c.upper(), []) if c else by_unit.get(u.upper(), []), key=lambda x: x['addr'])
            if xs:
                hint.append('## %s' % (c or 'unit ' + u))
                hint += ['  %s(%s)%s' % (x['name'], ', '.join(x.get('params') or []),
                                         ': ' + x['result'] if x.get('result') else '') for x in xs]
    (outdir / 'stub_linux_hints.txt').write_text('\n'.join(hint) + '\n', encoding='utf-8')
    return dict(units=written, classes=len(want), roots=len(roots), patches_missed=misses, manual=manual,
                out=str(outdir))


def prove_thunks(name, units, ci, ni, publics, contrib, names, receipt, stub_va=None):
    """Compiler-generated interface method thunks of --units (catalog functions tagged interface-thunk), ported from
    recovery-editor/src/vcl/_thunks.py unchanged in behaviour: located in the compiled unit contribution by masked
    bytes (final jmp rel32 masked; ambiguity by the neighbouring thunk's displacement), the jmp target pair witnessed
    by a proved body of this receipt or the shared IDR name / accepted transfer, proved with address_link.prove_body
    (or identical position-independent bytes for virtual-dispatch thunks). Receipt <name>-thunks.json."""
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    acc = json.loads(ACCEPTED.read_text(encoding='utf-8'))['functions']
    for f in acc:
        if f.get('route') == 'act1-transfer-v1' and f.get('game_va') is not None:
            names.g2e.setdefault(f['game_va'], f['va'])
    count = collections.Counter(n.casefold() for ns in publics.values() for n in ns)
    code = {}
    for f in receipt.get('functions', []) + receipt.get('callee_bodies', []):
        if f.get('status') == 'proved':
            # a row whose own location was refused (refused_location) but which proved as a callee pair carries no
            # editor_va: its link_proof's native_va is where it proved
            e = f.get('editor_va', (f.get('link_proof') or {}).get('native_va'))
            if e is not None:
                code[f['compiled_va']] = e
            for w in f.get('witnesses') or []:
                if 'compiled' in w and 'native' in w:
                    code.setdefault(w['compiled'], w['native'])
    owned = {lo for f in acc for lo, hi in f.get('ranges') or []}

    def shape(img, va, n):
        b = al.image_bytes(img.pe, va, n)
        ins = list(md.disasm(b, va))
        if sum(i.size for i in ins) != n:
            return None
        last = ins[-1]
        if last.mnemonic == 'jmp' and last.bytes[0] == 0xE9:
            o = last.address - va + 1
            return b, set(range(o, o + 4)), last.operands[0].imm & 0xffffffff
        if last.mnemonic in ('jmp', 'ret'):
            return b, set(), None
        return None

    cat = json.loads(CATALOG.read_text(encoding='utf-8'))['items']
    thunks = sorted((it for it in cat if it.get('unit') in units and it['kind'] == 'function'
                     and 'interface-thunk' in (it.get('evidence') or []) and it['va'] not in owned),
                    key=lambda it: it['va'])
    ucode = {c['unit'].casefold(): (c['start'], c['end']) for c in contrib if c['segment'] == 1}

    def witness(x, y):
        if code.get(x) == y:
            return dict(kind='code_body')
        if stub_va and x in stub_va:
            sv = stub_va[x]
            return dict(kind='stub_va_marker', form=sv['form'], name=sv['name'], source=sv['source']) \
                if sv['editor_va'] == y else None
        ns = publics.get(x)
        if ns and len(ns) == 1 and count[ns[0].casefold()] == 1:
            g, e = names.editor(ns[0])
            if e is not None and e == y:
                return dict(kind='shared_routine_name', name=ns[0], game_va=g)
        return None

    located, out, fails = {}, [], collections.Counter()
    for it in thunks:
        e, n = it['va'], it['size']
        s = shape(ni, e, n)
        if not s or it['unit'].casefold() not in ucode:
            fails['editor_shape'] += 1
            continue
        nb, mask, nt = s
        lo, hi = ucode[it['unit'].casefold()]
        blob = al.image_bytes(ci.pe, lo, hi - lo)
        prefix = nb[:min(mask) if mask else n]
        hits, nowit = [], []
        p = blob.find(prefix)
        while p >= 0:
            c = lo + p
            cs = shape(ci, c, n) if p + n <= len(blob) else None
            if cs and all(cs[0][k] == nb[k] for k in range(n) if k not in mask) and bool(cs[2]) == bool(nt):
                if nt is None or witness(cs[2], nt):
                    hits.append((c, cs))
                else:
                    nowit.append(cs[2])
            p = blob.find(prefix, p + 1)
        if len(hits) > 1 and located:
            prev = max((k for k in located if k < e), default=None)
            if prev is not None:
                d = prev - located[prev]
                hits = [h for h in hits if e - h[0] == d] or hits
        if len(hits) != 1:
            fails['hits_%s' % ('many' if hits else 'unwitnessed_target' if nowit else '0')] += 1
            continue
        c, (cb, _, ct) = hits[0]
        bindings, ws = {}, []
        if ct is not None:
            w = witness(ct, nt)
            bindings[ct] = nt
            w.update(compiled=ct, native=nt)
            ws.append(w)
        sym = '%s.%s.interface_thunk@%x' % (it['unit'], it.get('class') or '?', e)
        if ct is None and not any(ci.relocs.get(c + k) for k in range(n)) and cb == nb:
            # virtual-dispatch thunk: no address operand, no relocation; the proof is the identical bytes
            out.append(dict(symbol=sym, unit=it['unit'], compiled_va=c, size=n, editor_va=e,
                            location='catalog_thunk_signature', status='proved', link_proof=None,
                            byte_proof=dict(kind='identical_position_independent_bytes', compiled_sha256=sha(cb),
                                            native_sha256=sha(nb), relocations=0,
                                            instructions=[(i.mnemonic + ' ' + i.op_str).strip()
                                                          for i in md.disasm(cb, c)]),
                            witnesses=[]))
            located[e] = c
            continue
        try:
            patches = al.prove_body(cb, c, ci.pe, nb, e, ni.pe, bindings, finally_handlers=(E_FINALLY,))
            proof = dict(schema=1, compiled_va=c, native_va=e, size=n, compiled_sha256=sha(cb),
                         native_sha256=sha(nb), instruction_sizes=[i.size for i in al.decode(cb, c)],
                         patches=patches, compiled_finally_handlers=[])
            if al.replay_link(cb, c, ci.pe, e, proof) != nb:
                raise al.LinkFailure('replay_differs')
        except al.LinkFailure as x:
            fails['prove:' + x.reason] += 1
            continue
        located[e] = c
        out.append(dict(symbol=sym, unit=it['unit'], compiled_va=c, size=n, editor_va=e,
                        location='catalog_thunk_signature', status='proved', link_proof=proof, witnesses=ws))
    stats = dict(thunks=len(thunks), thunk_bytes=sum(t['size'] for t in thunks), proved=len(out),
                 proved_bytes=sum(f['size'] for f in out), failures=dict(fails))
    res = dict(schema=1, profile='stock-interface-thunks-v1', name=name + '-thunks', editor=receipt['editor'],
               carrier=receipt['carrier'], prover=dict(path='tools/editor_carrier_prove.py --thunks',
                                                         sha256=sha(Path(__file__).read_bytes())),
               units=units, stats=stats, functions=out)
    (OUT / (name + '-thunks.json')).write_text(json.dumps(res, indent=1), encoding='utf-8')
    return stats


# ---------------------------------------------------------------- run

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--carrier', help='carrier directory (required unless --gen-stubs)')
    ap.add_argument('--entry', help='carrier .dpr (default with --make-stock: the generated one)')
    ap.add_argument('--make-stock', action='store_true',
                    help='generate the carrier .dpr for --units from the stock Delphi 7 sources first')
    ap.add_argument('--units', help='comma-separated units whose bodies are proved (required unless --gen-stubs)')
    ap.add_argument('--name', help='receipt name (required unless --gen-stubs)')
    ap.add_argument('--compiler', default='d71', choices=sorted(COMPILERS) + ['auto'],
                    help='auto: d71 when every --units unit was changed by Update 1, else d70 --lib71 (refuses a mix)')
    ap.add_argument('--lib71', action='store_true', help='compile against the Delphi 7.1 library (with --compiler d70)')
    ap.add_argument('--targets', help='JSON {map symbol: editor VA (int or hex)}; default: locate by signature')
    ap.add_argument('--no-compile', action='store_true', help='reuse the staged DLL/MAP of this --name')
    ap.add_argument('--no-profiles', action='store_true',
                    help='v1 behaviour: no Act 1 cfg-profile fallback (extents, proofs), SEH-only extent retry or '
                         'anchor release / retry rounds')
    ap.add_argument('--locate', default='image', choices=('image', 'catalog', 'both'),
                    help='signature search over all editor CODE (default), only the catalog function entries of the '
                         'unit (.local/ed2/catalog.json, as recovery-editor/src/vcl/_targets.py), or catalog first')
    ap.add_argument('--catalog-units', help='catalog units searched by --locate catalog/both (default: --units)')
    ap.add_argument('--accepted', action='store_true',
                    help='use recovery-editor/accepted.json: accepted functions witness callees (act1 transfers by '
                         'game VA, carrier functions by name, preferred over IDR names), are forbidden locations, and '
                         'routines owned by a proved transfer are not re-located (extent failure owned_by_act1_transfer)')
    ap.add_argument('--reuse-receipts', action='store_true',
                    help='bodies other carrier receipts proved (same symbol, one editor VA) become explicit targets')
    ap.add_argument('--anchor-retry', action='store_true',
                    help='round 5: retry unproved anchor guesses from the next 4 proved neighbours per side (slower)')
    ap.add_argument('--thunks', action='store_true',
                    help='also prove the catalog interface thunks of --units (recovery-editor/src/vcl/_thunks.py): '
                         'receipt <name>-thunks.json')
    ap.add_argument('--stub-dir', action='append', default=[], metavar='DIR',
                    help='extra unit search directory (repeatable, after the carrier); routines/variables of units '
                         'compiled from it (or from recovery-editor/src/_decl) are bound by their `// @VA` / `{@VA}` / '
                         'dep_<VA> markers (witness stub_va_marker)')
    ap.add_argument('--no-decl', action='store_true',
                    help='never append recovery-editor/src/_decl (default: appended last only when the compile '
                         'without it fails on a missing unit)')
    ap.add_argument('--marker-targets', action='store_true',
                    help='`{ editor XXXXXXXX, N bytes }` comments before implementations in the --units sources are '
                         'explicit targets (location source_marker)')
    ap.add_argument('--gen-stubs', metavar='U1,T2,...',
                    help='generation mode: declaration stub units for the classes of these editor units / classes '
                         '(with --out DIR, --stub-depth N); no compile, no proof')
    ap.add_argument('--out', help='--gen-stubs output directory (repo-relative or absolute)')
    ap.add_argument('--stub-depth', type=int, default=1,
                    help='--gen-stubs: published-property class depth followed from the roots (default 1)')
    a = ap.parse_args()

    if a.gen_stubs:
        if not a.out:
            ap.error('--gen-stubs needs --out DIR')
        print(json.dumps(gen_stubs([x.strip() for x in a.gen_stubs.split(',') if x.strip()], ROOT / a.out,
                                   a.stub_depth), indent=1))
        return
    for k in ('carrier', 'units', 'name'):
        if not getattr(a, k):
            ap.error('the following arguments are required: --' + k)
    carrier = (ROOT / a.carrier).resolve()
    stub_dirs = [(ROOT / d).resolve() for d in a.stub_dir]
    for d in stub_dirs:
        if not d.is_dir():
            raise SystemExit('--stub-dir %s is not a directory' % d)
    if a.compiler == 'auto':
        a.compiler, lib71 = auto_compiler([u.strip() for u in a.units.split(',') if u.strip()])
        a.lib71 = a.lib71 or lib71
    if a.make_stock and not a.no_compile:
        a.entry = make_stock_carrier([u.strip() for u in a.units.split(',') if u.strip()], carrier)
    if not a.entry:
        raise SystemExit('--entry required')
    stage = BUILD / a.name
    if a.no_compile:
        settings = json.loads((stage / 'settings.json').read_text(encoding='utf-8'))
        dll, mp = (stage / 'carrier.dll').read_bytes(), (stage / 'carrier.map').read_bytes()
    else:
        settings, dll, mp, log = compile_carrier(carrier, a.entry, a.compiler, lib71=a.lib71, extra_dirs=stub_dirs,
                                                 decl=None if a.no_decl else DECL)
        stage.mkdir(parents=True, exist_ok=True)
        (stage / 'carrier.dll').write_bytes(dll)
        (stage / 'carrier.map').write_bytes(mp)
        (stage / 'compiler.log').write_text(log, encoding='utf-8')
        (stage / 'settings.json').write_text(json.dumps(settings, indent=1), encoding='utf-8')
    edata = EDITOR.read_bytes()
    if sha(edata) != EDITOR_SHA256:
        raise SystemExit('editor.exe differs from the pinned SHA-256')
    ci, ni = Image(dll), Image(edata)
    text = mp.decode('cp1252')
    contrib, publics = parse_map(text, ci.pe)
    name_of = {va: ns[0] for va, ns in publics.items() if len(ns) == 1}
    va_of = collections.defaultdict(set)
    for va, ns in publics.items():
        for n in ns:
            va_of[n.casefold()].add(va)
    c_finally = [va for va, ns in publics.items() if any(n.casefold() == 'system.@handlefinally' for n in ns)]
    handlers = tuple(c_finally)
    names = Names()
    runtimes = runtime_identities(va_of, names)
    profiles = Profiles(ci, ni, handlers, runtimes, enabled=not a.no_profiles)
    if a.no_profiles:
        SEH_RETRY[0] = False

    def profile_extent(ca, upper):
        """Extent fallback: the first Act 1 profile walk that bounds the compiled body (d7_*_bounds rules)."""
        for prof, size, ins in profiles.extents(ca, upper):
            PROFILE_BODIES[(id(ci), ca)] = (prof, ins)
            return prof, size
        return None
    units = [u.strip() for u in a.units.split(',') if u.strip()]
    data_ranges = [(c['start'], c['end'], c['unit']) for c in contrib if c['segment'] == 2]
    code_starts = sorted(publics)
    # declaration stubs: every search directory of the compile other than the carrier and the Delphi library
    # (--stub-dir, then _decl when the compile needed it)
    lib_dirs = {settings['library_directory'], LIB71} | {t + '/lib' for t in COMPILERS.values()}
    marker_dirs = [(ROOT / d).resolve() for d in settings.get('unit_directories', [])[1:] if d not in lib_dirs]
    own_stubs = any(p.stem.casefold() in {u.casefold() for u in units}
                    and MARK_EMPTY.search(p.read_text(encoding='latin1')) for p in carrier.glob('*.pas'))
    stub_va, stub_info = stub_markers(text, ci, contrib, publics, va_of, units, carrier, marker_dirs) \
        if marker_dirs or own_stubs else ({}, None)

    explicit = {}
    if a.targets:
        explicit = {k.casefold(): (int(v, 16) if isinstance(v, str) else v)
                    for k, v in json.loads(Path(a.targets).read_text(encoding='utf-8')).items()}
    marker_targets = set()
    if a.marker_targets:
        for k, v in source_marker_targets(carrier, units).items():
            if k not in explicit:
                explicit[k] = v
                marker_targets.add(k)
    explicit = {k: v for k, v in explicit.items() if len(va_of.get(k, ())) < 2}  # a shared name places no body
    if a.reuse_receipts:
        for k, v in reused_targets(a.name).items():
            explicit.setdefault(k, v)
        used = collections.Counter(explicit.values())
        explicit = {k: v for k, v in explicit.items() if used[v] == 1}
    acc = load_accepted(names) if a.accepted else None

    def acc_conflict(va, size, symbol):
        """Name of an accepted carrier function of another name overlapping [va, va + size), else None."""
        if not acc:
            return None
        mine = {s.casefold() for s in symbol.split('/')}
        i = bisect.bisect_right(acc['starts'], va + size - 1) - 1
        while i >= 0 and acc['spans'][i][1] > va:
            if acc['spans'][i][2].casefold() not in mine:
                return acc['spans'][i][2]
            i -= 1
        return None
    owned = set()
    if acc:
        # a carrier routine whose unique MAP name is a game routine with a proved game->editor transfer is owned:
        # not re-located (callers bind it by the shared_routine_name witness); explicit targets stay bodies
        for va, ns in publics.items():
            if len(ns) == 1 and len(va_of[ns[0].casefold()]) == 1 and names.editor(ns[0])[1] is not None \
                    and ns[0].casefold() not in explicit:
                owned.add(va)

    # ------------- the main block of a `program` carrier
    program = None
    only = lambda name: next(iter(va_of[name])) if len(va_of.get(name, ())) == 1 else None  # noqa: E731
    halt0, initexe = only('system.@halt0'), only('sysinit.@initexe')
    if not a.no_profiles and halt0 and initexe and Path(a.entry).stem.casefold() in {u.casefold() for u in units}:
        try:
            program = PROGRAM.compiled_block(text, Path(a.entry).stem, ci.pe, halt0, handlers)
        except al.LinkFailure as e:
            print('program block:', e)

    # ------------- bodies
    bodies = []  # dict(symbol, unit, ca, size) or failure
    failures = []
    for u in units:
        cs = [c for c in contrib if c['segment'] == 1 and c['unit'].casefold() == u.casefold()]
        if len(cs) != 1:
            failures.append(dict(unit=u, reason='unit_not_linked_or_split'))
            continue
        lo, hi = cs[0]['start'], cs[0]['end']
        entries = [va for va in code_starts if lo <= va < hi]
        for i, ca in enumerate(entries):
            if ca in stub_va:  # empty routine declared by a marker: bound for its callers, not proved
                continue
            sym = '/'.join(publics[ca])
            upper = entries[i + 1] if i + 1 < len(entries) else hi
            if program and ca == program['main']:
                bodies.append(dict(symbol=sym, unit=u, compiled_va=ca, size=program['size'],
                                   extent_rule='program_block', extent_profile=PROGRAM.PROFILE))
                continue
            try:
                end = body_end(ci, ca, upper, handlers)
                bodies.append(dict(symbol=sym, unit=u, compiled_va=ca, size=end - ca))
                if (id(ci), ca) in SEH_ONLY_BODIES:
                    bodies[-1]['extent_rule'] = 'seh_only_push_entries'
            except al.LinkFailure as e:
                # only walk refusals (an 'owned_by_act1_transfer' refusal of a wrapper stays a refusal)
                pe_ = profile_extent(ca, upper) if e.reason in ('indirect_jump', 'decode_failed',
                                                                'cfg_leaves_map_bound') else None
                if pe_:
                    bodies.append(dict(symbol=sym, unit=u, compiled_va=ca, size=pe_[1], extent_profile=pe_[0],
                                       extent_rule='act1_profile_walk', plain_extent_failure=e.reason))
                    continue
                failures.append(dict(symbol=sym, unit=u, compiled_va=ca, stage='extent', reason=e.reason))

    # ------------- locate
    cat = catalog_targets(ci, ni, bodies, set((a.catalog_units or a.units).split(','))) \
        if a.locate != 'image' else {}
    if owned:  # owned routines leave the body list unless an explicit or catalog target names them (as _run.py)
        keep = []
        for b in bodies:
            if b['compiled_va'] in owned and b['compiled_va'] not in cat and b['symbol'].casefold() not in explicit:
                failures.append(dict(symbol=b['symbol'], unit=b['unit'], compiled_va=b['compiled_va'], stage='extent',
                                     reason='owned_by_act1_transfer'))
            else:
                keep.append(b)
        bodies[:] = keep
    # NAME#N: the Nth body of a name that overloaded routines share in the MAP
    numbered = {va: explicit[key] for name, vas in va_of.items() if len(vas) > 1
                for n, va in enumerate(sorted(vas), 1) for key in ['%s#%d' % (name, n)] if key in explicit}
    for b in bodies:
        if program and b['compiled_va'] == program['main']:  # the rule admits no other place
            b['editor_va'], b['location'] = PROGRAM.entry_point(ni.pe), 'program_entry'
            continue
        if b['compiled_va'] in numbered:
            b['editor_va'], b['location'] = numbered[b['compiled_va']], 'explicit_target'
            continue
        if b['symbol'].casefold() in explicit:
            b['editor_va'], b['location'] = explicit[b['symbol'].casefold()], (
                'source_marker' if b['symbol'].casefold() in marker_targets else 'explicit_target')
            continue
        if b['compiled_va'] in cat:
            b['editor_va'], b['location'] = cat[b['compiled_va']], 'catalog_signature'
            continue
        if a.locate == 'catalog':
            b['hits'] = 0
            continue
        try:
            code, masked = signature(ci, b['compiled_va'], b['size'])
            hits = search(ni, code, masked)
        except al.LinkFailure:
            hits = None
        b['hits'] = None if hits is None else len(hits)
        if hits and len(hits) == 1:
            b['editor_va'], b['location'] = hits[0], 'unique_signature'
        else:
            b['candidates'] = hits or []
    # ------------- prove: greatest fixpoint over body pairs (compiled entry -> editor entry)
    imports_c, imports_n = ci.thunks, ni.thunks
    import_c, import_n = rsi.checker.import_thunks(ci.pe), rsi.checker.import_thunks(ni.pe)
    code_publics = sorted(va for va in publics if ci.is_code(va))
    code_units = sorted((c['start'], c['end'], c['unit']) for c in contrib if c['segment'] == 1)
    placed = names.placed

    def region(x):
        """[x, upper): a code public up to the next public or the end of its unit contribution."""
        i = bisect.bisect_left(code_publics, x)
        if i == len(code_publics) or code_publics[i] != x:
            return None
        j = bisect.bisect_right(code_units, (x, 1 << 32)) - 1
        if j < 0 or not code_units[j][0] <= x < code_units[j][1]:
            return None
        nxt = code_publics[i + 1] if i + 1 < len(code_publics) else code_units[j][1]
        return x, min(nxt, code_units[j][1]), code_units[j][2]

    def region_of(x):
        i = bisect.bisect_right(code_publics, x) - 1
        return region(code_publics[i]) if i >= 0 else None

    LAST_RUN = dict(conflicts=set())  # compiled VAs whose demanded operand pair conflicted in the last prove_all

    def prove_all(seed):
        pairs = dict(seed)
        reverse = {v: k for k, v in pairs.items()}
        named = {}
        sizes = {b['compiled_va']: b['size'] for b in bodies}
        data_pairs = collections.defaultdict(set)
        deps = collections.defaultdict(set)
        conflicts = set()
        demanded = set()  # name-witnessed bindings refused by an existing pair (diagnostic for round 4 only)

        def claim(x, y):
            """Every code binding of the run is one-to-one."""
            if pairs.get(x, y) != y or named.get(x, y) != y or reverse.get(y, x) != x:
                demanded.add(x)
                return False
            named[x], reverse[y] = y, x
            return True

        def pair(x, y, owner):
            if pairs.get(x, y) != y or named.get(x, y) != y or reverse.get(y, x) != x:
                conflicts.add(x)
                return False
            pairs[x], reverse[y] = y, x
            deps[owner].add(x)
            return True

        def cell_target(img, at):
            return img.dword(at) if img.relocs.get(at) == 3 and not any(img.relocs.get(at + k) for k in (1, 2, 3)) else None

        def witness(x, y, kind, ca, nva, depth=0):
            if x in handlers and y == E_FINALLY:
                return dict(kind='handle_finally')
            sv = stub_va.get(x)
            if sv is not None:
                # a declaration stub (--stub-dir / _decl) routine or variable: only its declared editor address; the
                # stub body itself is never proved
                if sv['editor_va'] != y or not claim(x, y):
                    return None
                return dict(kind='stub_va_marker', form=sv['form'], name=sv['name'], unit=sv['unit'],
                            source=sv['source'])
            w = rsi.witness(imports_c, imports_n, x, y, kind)
            if w:
                return w
            if kind != 'relative_branch':
                # an address operand (push/mov offset) of a `jmp [IAT]` thunk: the same unique DLL!name thunk identity
                # as for branches (as recovery-editor/src/vcl/_run.py)
                nm = imports_c.names.get(x)
                if nm and nm == imports_n.names.get(y):
                    return dict(kind='unique_named_import_thunk', form=kind, compiled=x, native=y,
                                library=nm[0].decode('ascii'), symbol=nm[1].decode('ascii'))
            if kind == 'relative_branch':
                a_, b_ = import_c(x), import_n(y)
                if a_ and a_ == b_:
                    return dict(kind='same_import_thunk', library=a_[0].decode('ascii'),
                                symbol=a_[1].decode('ascii'))
            if region(x) and x != ca and ni.is_code(y):
                # a code public of the carrier: the shared IDR name + proved transfer, else the callee's own body proof
                ns = publics[x]
                n = ns[0] if len(ns) == 1 and len(va_of[ns[0].casefold()]) == 1 else None
                g, e = names.editor(n) if n else (None, None)
                if acc and n:
                    # accepted carrier functions (proved by name in an earlier carrier) win over IDR names, which can
                    # be wrong (game IDR Classes.Bounds is the editor's Classes.Rect body)
                    ev, other = acc['name_va'].get(n.casefold()), acc['name_at'].get(y)
                    if ev is not None and ev == y:
                        return dict(kind='accepted_function_name', name=n, editor_va=y) if claim(x, y) else None
                    if ev is not None or (other and other.casefold() != n.casefold()):
                        g, e = None, None  # no IDR-name witness; the callee's own body proof still may bind it
                if e is not None and e == y:
                    return dict(kind='shared_routine_name', name=n, game_va=g) if claim(x, y) else None
                if e is None and g is not None and placed.get(g) == y:
                    # Act 1 RTL/stock binding by unique IDR name; the game->editor placement is not body-proved
                    return dict(kind='shared_routine_placed', name=n, game_va=g) if claim(x, y) else None
                if not pair(x, y, ca):
                    return None
                return dict(kind='callee_body', name='/'.join(ns), game_va=g,
                            name_evidence=('idr_transfer_conflict' if e is not None else
                                           'transfer_placed' if g is not None and placed.get(g) == y else
                                           'idr_name_unique' if g is not None else 'none'))
            w = vmt_identity(ci, ni, x, y) or typeinfo_identity(ci, ni, x, y)
            if w:
                return w
            if ci.is_code(x) and ni.is_code(y) and x not in publics:
                # a resourcestring record in CODE (D7: `mov eax, offset PResStringRec; call LoadResString`, records
                # placed before the unit's first routine): HInstance-relocated cell + identical string-table texts
                a_, b_ = al.resource_string_identity(ci.pe, x), al.resource_string_identity(ni.pe, y)
                if a_ and b_ and a_[1] == b_[1] and claim(x, y):
                    data_pairs[a_[0]].add(b_[0])
                    return dict(kind='resourcestring_texts', form='code_record', module_compiled=a_[0],
                                module_native=b_[0], sha256=sha(repr(sorted(a_[1].items())).encode()))
            r = region_of(x)
            if r and ci.is_code(x) and x not in publics and r[0] in pairs and y - pairs[r[0]] == x - r[0]:
                # constant placed after a paired body (Delphi emits a routine's literals behind its code)
                size = r[1] - x
                try:
                    cb, nb = al.image_bytes(ci.pe, x, size), al.image_bytes(ni.pe, y, size)
                except al.LinkFailure:
                    return None
                if cb == nb and not al.has_relocation(ci.pe, x, size) and not al.has_relocation(ni.pe, y, size):
                    if r[0] != ca:
                        deps[ca].add(r[0])
                    return dict(kind='trailing_constant', owner=publics[r[0]][0], offset=x - r[0], size=size,
                                sha256=sha(cb))
                return None
            if depth == 0 and not ci.is_code(x):
                cx, cy = cell_target(ci, x), cell_target(ni, y)
                if cx is not None and cy is not None:
                    inner = witness(cx, cy, 'image_immediate', ca, nva, 1)
                    if inner is None:
                        a_, b_ = al.resource_string_identity(ci.pe, cx), al.resource_string_identity(ni.pe, cy)
                        if a_ and b_ and a_[1] == b_[1]:
                            data_pairs[a_[0]].add(b_[0])
                            inner = dict(kind='resourcestring_texts', module_compiled=a_[0], module_native=b_[0],
                                         sha256=sha(repr(sorted(a_[1].items())).encode()))
                    if inner:
                        inner.update(compiled=cx, native=cy)
                        return dict(kind='pointer_cell', target=inner, compiled_target=cx, native_target=cy)
            if not ci.is_code(x) and not ni.is_code(y):
                for lo, hi, unit in data_ranges:
                    if lo <= x < hi:
                        data_pairs[x].add(y)
                        return dict(kind='consistent_data', unit=unit, name=name_of.get(x))
            return None

        def unbound_pair(e, ca):
            """(compiled, native, kind) of an unbound operand reported by the plain prover or an Act 1 profile."""
            m = re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \((\w+)\)', str(e))
            if m:
                return int(m[1], 16), int(m[2], 16), m[3]
            m = re.search(r'unbound_operand_0x([\da-f]+)_0x([\da-f]+)_(\d+)', str(e))
            if m:  # absolute fields carry a HIGHLOW relocation, relative branch fields never do
                kind = 'image_immediate' if ci.relocs.get(ca + int(m[3])) == 3 else 'relative_branch'
                return int(m[1], 16), int(m[2], 16), kind
            return None

        def plausible_pair(ca, nva, span):
            """Cheap sound pre-check before any profile walk. Every profile body holds the straight-line prefix from
            the entry up to the first ret/jmp (x86 decoding from the entry is unique), and every profile links only
            relocated dwords and branch immediates: any other differing byte in that prefix refuses the pair."""
            try:
                raw = al.image_bytes(ci.pe, ca, min(span, 64))
                native = al.image_bytes(ni.pe, nva, len(raw))
            except al.LinkFailure:
                return False
            masked, n = set(), 0
            for i in MD.disasm(raw, ca):
                n = i.address - ca + i.size
                if (i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP)) and i.imm_size:
                    o = i.address - ca + i.imm_offset
                    masked.update(range(o, o + i.imm_size))
                if i.group(capstone.CS_GRP_RET) or i.mnemonic == 'jmp':
                    break
            for k in range(-3, n):
                if ci.relocs.get(ca + k) == 3 or ni.relocs.get(nva + k) == 3:
                    masked.update(range(k, k + 4))
            return all(raw[k] == native[k] for k in range(n) if k not in masked)

        def profile_attempts(ca, nva, tried):
            """(cfg_profile, size, instructions, overlay) in trial order: each profile walk that bounds the compiled
            body; right after a profile refused it only for an unrelocated image-range immediate (PLAIN_IMM_REASONS),
            the same profile once more with those plain constants masked (PlainImmOverlay), when the compiled walk
            gave its instructions and admits at least one."""
            for prof, size, ins in profiles.extents(ca, region(ca)[1]):
                yield prof, size, ins, None
                if not PLAIN_IMM_REASONS.search(tried.get(prof, '')) or not ins \
                        or not all(hasattr(i, 'group') for i in ins):
                    continue
                try:
                    ov = PlainImmOverlay(ci, ni, ca, nva, al.image_bytes(ci.pe, ca, size),
                                         al.image_bytes(ni.pe, nva, size), ins)
                except al.LinkFailure:
                    continue
                if ov.plain:
                    yield prof, size, ins, ov

        def prove_profile(ca, nva, plain):
            """Fallback for a body the plain prover refuses on its CFG/layout: every Act 1 profile whose walk bounds
            the compiled body (compiled = fresh DCC32 body, native = editor body; runtimes bound by name through the
            transfer map). Same witnesses and one-to-one bindings as the plain path."""
            reason = plain['failure'][7:] if plain['failure'].startswith('native:') else plain['failure']
            if not profiles.mods or reason.split(':')[0] not in PROFILE_REASONS or region(ca) is None:
                return plain
            tried = {}
            if not plausible_pair(ca, nva, region(ca)[1] - ca):
                return plain
            for prof, size, ins, ov in profile_attempts(ca, nva, tried):
                key = (ca, nva, prof) if ov is None else (ca, nva, prof, PLAIN_IMM_RULE)
                tag = prof if ov is None else prof + '+' + PLAIN_IMM_RULE
                if key in profiles.structural:
                    tried[tag] = profiles.structural[key]
                    continue
                try:
                    code, native = al.image_bytes(ci.pe, ca, size), al.image_bytes(ni.pe, nva, size)
                    if ins and all(hasattr(i, 'group') for i in ins):
                        # every profile links only address fields (relocated dwords, branch immediates): any other
                        # differing byte refuses the pair before the (costly) paired walk
                        mask = set()
                        for i in ins:
                            if (i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_JUMP)) and i.imm_size:
                                o = i.address - ca + i.imm_offset
                                mask.update(range(o, o + i.imm_size))
                        for k in range(size):
                            if ci.relocs.get(ca + k) == 3 or ni.relocs.get(nva + k) == 3:
                                mask.update(range(k, k + 4))
                        if any(code[k] != native[k] for k in range(size) if k not in mask):
                            raise al.LinkFailure('profile_prefilter_non_address_bytes_differ')
                    bindings, witnesses = {h: E_FINALLY for h in handlers}, []
                    if profiles.mods[prof][1] == 'except':
                        c, n = profiles.roles(profiles.mods[prof][2])
                        bindings.update({c[k]: n[k] for k in c if c[k] != -1 and n[k] != -1})
                    order = []
                    # a later prove_all round asks the same operand pairs in the same order: witness the recorded
                    # sequence first (same checks, same side effects), then let the profile report anything left
                    pending = list(profiles.asked.get(key, ()))
                    for _ in range(1024):
                        try:
                            if pending:
                                raise al.LinkFailure('unresolved_address_identity', '%08x -> %08x (%s)' % pending.pop(0))
                            if ov is None:
                                result, extra = profiles.call(prof, code, ca, native, nva, bindings)
                            else:
                                result, extra = profiles.call(prof, ov.mcode, ca, ov.mnative, nva, bindings,
                                                              pes=(ov.cpe, ov.npe))
                            break
                        except al.LinkFailure as e:
                            u = unbound_pair(e, ca)
                            if u is None:
                                raise
                            x, y, kind = u
                            order.append(u)
                            if x in bindings:
                                raise al.LinkFailure('conflicting_operand_identity', str(e))
                            w = witness(x, y, kind, ca, nva)
                            if w is None:
                                raise al.LinkFailure('unwitnessed_address_identity',
                                                     '%08x -> %08x (%s) %s' % (x, y, kind, name_of.get(x, '')))
                            w.update(compiled=x, native=y)
                            witnesses.append(w)
                            bindings[x] = y
                    else:
                        raise al.LinkFailure('profile_binding_limit')
                    profiles.asked[key] = order
                    if ov is None:
                        proof = profiles.link_proof(prof, result, extra, code, ca, native, nva, ins, bindings)
                    else:
                        proof = profiles.link_proof(prof, result, extra, ov.mcode, ca, ov.mnative, nva, ins, bindings,
                                                    overlay=ov)
                    sizes[ca] = size
                    return dict(link_proof=proof, witnesses=witnesses, plain_failure=plain['failure'])
                except al.LinkFailure as e:
                    tried[tag] = str(e)[:160]
                    if not re.search(r'unwitnessed|conflicting|unbound|unresolved|callee', str(e)):
                        profiles.structural[key] = tried[tag]  # binding-independent: same next round
                except Exception as e:  # noqa: BLE001  (a profile refusing an unexpected shape by assertion)
                    tried[tag] = 'error:%s %s' % (type(e).__name__, str(e)[:100])
                    profiles.structural[key] = tried[tag]
            return dict(plain, profile_failures=tried) if tried else plain

        def prove_program(ca, nva):
            """The program block by the Act 1 rule. Every operand is bound by witness(), as in prove_plain; the rule
            itself binds only the InitTable record and the literals at the end of the section."""
            code = al.image_bytes(ci.pe, ca, program['size'])
            bindings, witnesses = {h: E_FINALLY for h in handlers}, []

            def bind(x, y, kind):
                if x in bindings:
                    raise al.LinkFailure('conflicting_operand_identity', '%08x -> %08x (%s)' % (x, y, kind))
                w = witness(x, y, kind, ca, nva)
                if w is None:
                    raise al.LinkFailure('unwitnessed_address_identity',
                                         '%08x -> %08x (%s) %s' % (x, y, kind, name_of.get(x, '')))
                w.update(compiled=x, native=y)
                witnesses.append(w)
                bindings[x] = y
            try:
                entry, native = PROGRAM.native_block(ni.pe)
                if entry != nva or len(native) != len(code):
                    raise al.LinkFailure('program_block_size_differs', '%d %d' % (len(code), len(native)))
                bind(halt0, PROGRAM.HALT0, 'relative_branch')
                bind(initexe, PROGRAM.INITEXE, 'relative_branch')
                while True:
                    try:
                        result = PROGRAM.prove(code, ca, ci.pe, native, nva, ni.pe, bindings, halt0=halt0,
                                               initexe=initexe, finalization=program['finalization'])
                        break
                    except al.LinkFailure as e:
                        m = re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \((\w+)\)', str(e))
                        if not m:
                            raise
                        bind(int(m[1], 16), int(m[2], 16), m[3])
                proof = dict(schema=1, cfg_profile=PROGRAM.PROFILE, compiled_va=ca, native_va=nva, size=len(code),
                             compiled_sha256=sha(code), native_sha256=sha(native),
                             instruction_sizes=[i.size for i in al.decode(code, ca)],
                             compiled_finally_handlers=[h for h in handlers if h in bindings], **result)
                proof = json.loads(json.dumps(proof))
                if PROGRAM.recheck(ci.pe, ni.pe, proof, witnesses) != native:
                    raise al.LinkFailure('replay_differs')
                return dict(link_proof=proof, witnesses=witnesses)
            except al.LinkFailure as e:
                return dict(failure=str(e))

        def prove_one(ca, nva):
            if program and ca == program['main']:
                sizes.setdefault(ca, program['size'])
                return prove_program(ca, nva)
            r = prove_plain(ca, nva)
            return prove_profile(ca, nva, r) if 'failure' in r else r

        def prove_plain(ca, nva):
            if ca not in sizes:
                r = region(ca)
                try:
                    sizes[ca] = body_end(ci, ca, r[1], handlers) - ca
                except al.LinkFailure as e:
                    return dict(failure='extent:' + e.reason)
            size = sizes[ca]
            code = al.image_bytes(ci.pe, ca, size)
            case = (id(ci), ca) in CASE_BODIES
            try:
                native = al.image_bytes(ni.pe, nva, size)
                if case:
                    left = CASE.bounded(ci.pe, ca, ca + size, list(handlers))[3]
                    right = CASE.bounded(ni.pe, nva, nva + size, [E_FINALLY])[3]
                else:
                    left = al.address_fields(al.decode(code, ca), ca, ci.pe)
                    right = al.address_fields(al.decode(native, nva), nva, ni.pe)
            except al.LinkFailure as e:
                return dict(failure='native:' + str(e))
            bindings, witnesses = {h: E_FINALLY for h in handlers}, []
            try:
                while True:
                    try:
                        if case:
                            patches, case_shape, _ = CASE.prove(code, ca, ci.pe, native, nva, ni.pe, bindings,
                                                                finally_handlers=(E_FINALLY,))
                        else:
                            patches = al.prove_body(code, ca, ci.pe, native, nva, ni.pe, bindings,
                                                    finally_handlers=(E_FINALLY,))
                        break
                    except al.LinkFailure as e:
                        m = re.fullmatch(r'unresolved_address_identity: ([\da-f]+) -> ([\da-f]+) \((\w+)\)', str(e))
                        if not m:
                            raise
                        x, y = int(m[1], 16), int(m[2], 16)
                        if x in bindings or not any(l.target == x and r.target == y for l, r in zip(left, right)):
                            raise al.LinkFailure('conflicting_operand_identity', m[0])
                        w = witness(x, y, m[3], ca, nva)
                        if w is None:
                            raise al.LinkFailure('unwitnessed_address_identity',
                                                 '%08x -> %08x (%s) %s' % (x, y, m[3], name_of.get(x, '')))
                        w.update(compiled=x, native=y)
                        witnesses.append(w)
                        bindings[x] = y
                proof = dict(schema=1, compiled_va=ca, native_va=nva, size=len(code),
                             compiled_sha256=sha(code), native_sha256=sha(native),
                             instruction_sizes=[i.size for i in (CASE_BODIES[(id(ci), ca)] if case
                                                                 else al.decode(code, ca))],
                             patches=patches, compiled_finally_handlers=[h for h in handlers if h in bindings])
                if case:
                    proof.update(cfg_profile=CASE.PROFILE, compiled_case_shape=case_shape)
                    if CASE.replay(code, ca, ci.pe, nva, proof) != native:
                        raise al.LinkFailure('replay_differs')
                elif al.replay_link(code, ca, ci.pe, nva, proof) != native:
                    raise al.LinkFailure('replay_differs')
                return dict(link_proof=proof, witnesses=witnesses)
            except al.LinkFailure as e:
                return dict(failure=str(e))

        results = {}
        pending = list(pairs)
        while pending:
            ca = pending.pop()
            if ca in results:
                continue
            results[ca] = prove_one(ca, pairs[ca])
            pending.extend(x for x in deps[ca] if x not in results)
        inverse = collections.defaultdict(set)
        for x, ys in data_pairs.items():
            for y in ys:
                inverse[y].add(x)
        bad_data = {x for x, ys in data_pairs.items() if len(ys) > 1 or any(len(inverse[y]) > 1 for y in ys)}
        for ca, r in results.items():
            if 'failure' in r:
                continue
            if ca in conflicts:
                r.pop('link_proof', None); r['failure'] = 'conflicting_callee_pair'
            for w in r['witnesses']:
                for v in (w, w.get('target') or {}):
                    if v.get('kind') == 'consistent_data' and v['compiled'] in bad_data:
                        r.pop('link_proof', None); r['failure'] = 'inconsistent_data_binding'
                if w.get('kind') == 'pointer_cell' and w['target'].get('module_compiled') in bad_data:
                    r.pop('link_proof', None); r['failure'] = 'inconsistent_data_binding'
        changed = True
        while changed:
            changed = False
            for ca, r in results.items():
                if 'failure' in r:
                    continue
                bad = [x for x in deps[ca] if 'failure' in results.get(x, {'failure': 1})]
                if bad:
                    r.pop('link_proof', None); r['failure'] = 'callee_unproved:' + name_of.get(bad[0], hex(bad[0]))
                    changed = True
        LAST_RUN['conflicts'] = conflicts | demanded
        return results, pairs, sizes

    # unit window: a location inside transferred game code is refused; per unit keep the longest chain of
    # locations whose editor order follows the compiled order with editor gaps <= compiled gaps (+64; not checked
    # in a unit with empty marker stubs): the
    # editor links a subset of the unit's routines, in the same order
    for b in bodies:
        # an explicit target (--targets / --reuse-receipts / --marker-targets) inside a proved transfer is the user's
        # pin: refused there only with --accepted (where transfers are forbidden locations)
        if 'editor_va' in b and names.in_shared(b['editor_va'], b['size']) and not acc and \
                b['location'] in ('explicit_target', 'source_marker'):
            b['_pinned_in_transfer'] = True  # kept, and outside the unit chain below (as before this fix)
        elif 'editor_va' in b and names.in_shared(b['editor_va'], b['size']):
            b['refused_location'] = dict(editor_va=b.pop('editor_va'), reason='inside_transferred_game_code')
            b.pop('location')
        elif 'editor_va' in b and acc and acc_conflict(b['editor_va'], b['size'], b['symbol']):
            other = acc_conflict(b['editor_va'], b['size'], b['symbol'])
            b['refused_location'] = dict(editor_va=b.pop('editor_va'), reason='inside_accepted_function',
                                         accepted=other)
            b.pop('location')
    for u in units:
        bs = sorted((b for b in bodies if b['unit'] == u and 'editor_va' in b and not b.pop('_pinned_in_transfer', 0)),
                    key=lambda b: b['compiled_va'])
        best = [1] * len(bs)
        prev = [-1] * len(bs)
        # empty marker stubs of the unit are shorter than the routines they stand for: only the order counts then
        stubbed = any(sv['unit'].casefold() == u.casefold() for sv in stub_va.values())
        for j in range(len(bs)):
            for i in range(j):
                dc = bs[j]['compiled_va'] - bs[i]['compiled_va']
                dn = bs[j]['editor_va'] - bs[i]['editor_va']
                if 0 < dn and (stubbed or dn <= dc + 64) and best[i] + 1 > best[j]:
                    best[j], prev[j] = best[i] + 1, i
        keep = set()
        if bs:
            j = max(range(len(bs)), key=lambda k: (best[k], -k))
            while j >= 0:
                keep.add(j)
                j = prev[j]
        for k, b in enumerate(bs):
            if k not in keep:
                b['refused_location'] = dict(editor_va=b.pop('editor_va'), reason='outside_unit_chain',
                                             location=b.pop('location'))
    strong = {b['compiled_va']: b['editor_va'] for b in bodies if 'editor_va' in b}
    results, pairs, sizes = prove_all(strong)
    # rounds 2-3: target bodies placed by the operands of other bodies, else by the compiled offset from the
    # proved neighbour on the left, then on the right (a guess counts only if the body then proves)
    by_unit = collections.defaultdict(list)
    for b in bodies:
        by_unit[b['unit']].append(b)
    table = init_table(ni)
    for side in ('left', 'right'):
        for b in bodies:
            if 'editor_va' not in b and b['compiled_va'] in pairs:
                b['editor_va'], b['location'] = pairs[b['compiled_va']], 'operand_pair'
        current = {b['compiled_va']: b['editor_va'] for b in bodies if 'editor_va' in b}
        for u, bs in by_unit.items():
            done = sorted((b for b in bs if 'link_proof' in results.get(b['compiled_va'], {})),
                          key=lambda b: b['compiled_va'])
            for b in bs:
                ca = b['compiled_va']
                if 'link_proof' in results.get(ca, {}):
                    continue
                if 'editor_va' in b and not b['location'].startswith('anchor_'):
                    continue
                near = ([d for d in done if d['compiled_va'] < ca][-1:] if side == 'left' else
                        [d for d in done if d['compiled_va'] > ca][:1])
                if not near:
                    continue
                near = near[0]
                guess = near['editor_va'] + ca - near['compiled_va']
                if side == 'left' and b['symbol'].casefold() in (u.casefold() + '.' + u.casefold(),
                                                                  u.casefold() + '.finalization'):
                    # unit initialization / finalization: an InitTable entry after the left neighbour
                    fin = b['symbol'].casefold().endswith('.finalization')
                    gap = ca - near['compiled_va']
                    hits = [e[1] if fin else e[0] for e in table]
                    hits = [h for h in hits if near['editor_va'] < h <= near['editor_va'] + gap + 64
                            and h not in set(pairs.values())]
                    if len(hits) == 1:
                        b['editor_va'], b['location'] = hits[0], 'init_table_after:' + near['symbol']
                        continue
                taken = set(pairs.values()) | {o['editor_va'] for o in bodies if o is not b and 'editor_va' in o}
                if (b.get('candidates') and guess not in b['candidates'] or names.in_shared(guess, b['size'])
                        or guess in taken or acc_conflict(guess, b['size'], b['symbol'])):
                    continue
                b['editor_va'], b['location'] = guess, 'anchor_%s:%s' % (side, near['symbol'])
        if {b['compiled_va']: b['editor_va'] for b in bodies if 'editor_va' in b} != current:
            results, pairs, sizes = prove_all({b['compiled_va']: b['editor_va'] for b in bodies if 'editor_va' in b})
    # round 4 (-p2): an anchor guess that did not prove must not block the operand pair other bodies demand for the
    # same compiled routine (a pair() conflict); release those guesses, let the operand pairs place them, prove again
    blocked = [b for b in bodies if not a.no_profiles and b.get('location', '').startswith('anchor_')
               and 'link_proof' not in results.get(b['compiled_va'], {}) and b['compiled_va'] in LAST_RUN['conflicts']]
    if blocked:
        for b in blocked:
            b['released_anchor'] = dict(editor_va=b.pop('editor_va'), location=b.pop('location'),
                                        reason='unproved_guess_conflicts_operand_pair')
        results, pairs, sizes = prove_all({b['compiled_va']: b['editor_va'] for b in bodies if 'editor_va' in b})
        for b in bodies:  # proved in that run already (as callee pairs): no further round needed
            if 'editor_va' not in b and b['compiled_va'] in pairs:
                b['editor_va'], b['location'] = pairs[b['compiled_va']], 'operand_pair'
    # round 5 (-p2): an anchor guess that did not prove is retried from the next proved neighbours of the unit (up to
    # 4 per side, nearest first; the editor may pad differently between routines); still only counts if it proves
    for _ in range(3 if a.anchor_retry else 0):
        changed = False
        for u, bs in by_unit.items():
            done = [d for d in bs if 'link_proof' in results.get(d['compiled_va'], {})]
            for b in bs:
                ca = b['compiled_va']
                if 'link_proof' in results.get(ca, {}) or not b.get('location', '').startswith('anchor_'):
                    continue
                tried = b.setdefault('_tried', {b['editor_va']})
                near = sorted([d for d in done if d['compiled_va'] < ca], key=lambda d: -d['compiled_va'])[:4] + \
                    sorted([d for d in done if d['compiled_va'] > ca], key=lambda d: d['compiled_va'])[:4]
                taken = set(pairs.values()) | {o['editor_va'] for o in bodies if o is not b and 'editor_va' in o}
                for d in sorted(near, key=lambda d: abs(d['compiled_va'] - ca)):
                    guess = d['editor_va'] + ca - d['compiled_va']
                    if guess in tried or guess in taken or names.in_shared(guess, b['size']) or \
                            (b.get('candidates') and guess not in b['candidates']) or \
                            acc_conflict(guess, b['size'], b['symbol']):
                        continue
                    tried.add(guess)
                    b['editor_va'] = guess
                    b['location'] = 'anchor_%s_retry:%s' % ('left' if d['compiled_va'] < ca else 'right', d['symbol'])
                    changed = True
                    break
        if not changed:
            break
        results, pairs, sizes = prove_all({b['compiled_va']: b['editor_va'] for b in bodies if 'editor_va' in b})
    for b in bodies:
        b.pop('_tried', None)
    unit_code = {c['unit']: dict(start=c['start'], size=c['end'] - c['start'])
                 for c in contrib if c['segment'] == 1 and c['unit'] in units}
    def unit_blocks(results, pairs):
        # whole unit block (bodies + VMTs, RTTI, method tables, literals): when every body of the unit proved at one
        # constant displacement, the unit's CODE contribution must equal the editor bytes outside relocated dwords,
        # with the same relocation offsets, and every relocated dword pair must be one of the run's witnessed
        # identities (or point inside the block at the same displacement, or be a VMT / TypeInfo identity)
        known = {ca: pairs[ca] for ca, r in results.items() if 'link_proof' in r}
        for r in results.values():
            if 'link_proof' not in r:
                continue
            for w in r.get('witnesses') or ():
                known.setdefault(w['compiled'], w['native'])
                if w.get('target'):
                    known.setdefault(w['target']['compiled'], w['target']['native'])
        blocks, seeds = {}, {}
        for u in units:
            rs = [dict(b, link_proof=results[b['compiled_va']]['link_proof']) for b in bodies if b['unit'] == u
                  and 'editor_va' in b and 'link_proof' in results.get(b['compiled_va'], {})]
            deltas = {r['editor_va'] - r['compiled_va'] for r in rs}
            if not rs or len(deltas) != 1 or len(rs) != sum(1 for b in bodies if b['unit'] == u) or u not in unit_code:
                continue
            delta = deltas.pop()
            lo, size = unit_code[u]['start'], unit_code[u]['size']
            cb, nb = al.image_bytes(ci.pe, lo, size), al.image_bytes(ni.pe, lo + delta, size)
            cr = sorted(k for k in range(size) if ci.relocs.get(lo + k) == 3)
            nr = sorted(k for k in range(size) if ni.relocs.get(lo + delta + k) == 3)
            block = dict(editor_start=lo + delta, size=size, displacement=delta, relocations=len(cr))
            masked = {k + i for k in cr for i in range(4)}
            for r in rs:  # relative branch fields of the bodies, each linked by its own proof
                for pt in r['link_proof']['patches']:
                    if pt['relative']:
                        o = r['compiled_va'] - lo + pt['offset']
                        masked.update(range(o, o + pt['width']))
            if cr != nr:
                block['status'] = 'relocation_layout_differs'
            elif any(cb[k] != nb[k] for k in range(size) if k not in masked):
                block['status'] = 'bytes_differ'
            else:
                unresolved = []
                kinds = collections.Counter()
                pointers = []  # [block offset, editor dword, kind]: rebuild needs no resolution
                for k in cr:
                    x, y = ci.dword(lo + k), ni.dword(lo + delta + k)
                    if lo <= x < lo + size and y == x + delta:
                        kinds['unit_internal'] += 1
                        pointers.append([k, y, 'unit_internal'])
                    elif known.get(x) == y:
                        kinds['witnessed_identity'] += 1
                        pointers.append([k, y, 'witnessed_identity'])
                    elif vmt_identity(ci, ni, x, y) or typeinfo_identity(ci, ni, x, y):
                        kinds['vmt_or_typeinfo_identity'] += 1
                        pointers.append([k, y, 'vmt_or_typeinfo_identity'])
                    elif import_c(x) and import_c(x) == import_n(y):
                        kinds['import_thunk'] += 1
                        pointers.append([k, y, 'import_thunk'])
                    elif x in stub_va and stub_va[x]['editor_va'] == y:
                        kinds['stub_va_marker'] += 1
                        pointers.append([k, y, 'stub_va_marker'])
                    elif name_of.get(x) and len(va_of[name_of[x].casefold()]) == 1 and y in (
                            names.editor(name_of[x])[1], names.placed.get(names.editor(name_of[x])[0])):
                        kinds['shared_routine_name' if names.editor(name_of[x])[1] == y else 'shared_routine_placed'] += 1
                        pointers.append([k, y, 'shared_routine_name' if names.editor(name_of[x])[1] == y else 'shared_routine_placed'])
                    else:
                        unresolved.append(dict(offset=k, compiled=x, native=y, name=name_of.get(x)))
                        if x in publics and ci.is_code(x) and ni.is_code(y):
                            seeds[x] = y
                if not unresolved:
                    block['pointers'] = pointers
                block.update(status='proved' if not unresolved else 'unresolved_pointers', pointer_kinds=dict(kinds),
                             unresolved=unresolved[:50], unresolved_count=len(unresolved),
                             compiled_sha256=sha(cb), native_sha256=sha(nb))
            blocks[u] = block
        return blocks, seeds

    blocks, seeds = unit_blocks(results, pairs)
    if seeds:
        # VMT / method-table pointers to inherited routines without a name proof: prove those bodies too
        results, pairs, sizes = prove_all({**{b["compiled_va"]: b["editor_va"] for b in bodies if "editor_va" in b},
                                               **seeds})
        blocks, _ = unit_blocks(results, pairs)
    for u, block in blocks.items():
        unit_code[u]['block'] = block
    located = {b['compiled_va']: b for b in bodies if 'editor_va' in b}
    callee_rows = []
    for ca, r in sorted(results.items()):
        if ca in located:
            continue
        callee_rows.append(dict(symbol=name_of.get(ca, hex(ca)), compiled_va=ca, editor_va=pairs[ca],
                                size=sizes.get(ca), status='proved' if 'link_proof' in r else 'failed',
                                reason=r.get('failure'), link_proof=r.get('link_proof'),
                                witnesses=r.get('witnesses')))
        for k in ('plain_failure', 'profile_failures'):
            if k in r:
                callee_rows[-1][k] = r[k]

    # ------------- receipt
    rows, proved_bytes = [], 0
    per_unit = collections.defaultdict(lambda: dict(bodies=0, compiled_bytes=0, located=0, proved=0, proved_bytes=0))
    for b in bodies:
        r = results.get(b['compiled_va'])
        if r and 'link_proof' in r and r['link_proof']['size'] != b['size']:
            # a profile walk proved another extent than the plain CFG walk (try/except tails, case tables)
            b['plain_extent_size'], b['size'] = b['size'], r['link_proof']['size']
        pu = per_unit[b['unit']]
        pu['bodies'] += 1
        pu['compiled_bytes'] += b['size']
        row = {k: b[k] for k in ('symbol', 'unit', 'compiled_va', 'size')}
        row.update({k: b[k] for k in ('extent_rule', 'extent_profile', 'plain_extent_failure', 'plain_extent_size',
                                      'released_anchor', 'refused_location') if k in b})
        if 'editor_va' in b:
            pu['located'] += 1
            row.update(editor_va=b['editor_va'], location=b['location'])
        else:
            row.update(status='unlocated', signature_hits=b.get('hits'))
        r = results.get(b['compiled_va'])
        if r and 'link_proof' in r:
            pu['proved'] += 1
            pu['proved_bytes'] += b['size']
            proved_bytes += b['size']
            row.update(status='proved', link_proof=r['link_proof'], witnesses=r['witnesses'])
            if 'plain_failure' in r:
                row['plain_failure'] = r['plain_failure']
        elif r:
            row.update(status='failed', reason=r['failure'])
            if 'profile_failures' in r:
                row['profile_failures'] = r['profile_failures']
        rows.append(row)
    for f in failures:
        per_unit[f.get('unit', '?')]['extent_failures'] = per_unit[f.get('unit', '?')].get('extent_failures', 0) + 1
    receipt = dict(
        schema=1, profile='editor-carrier-prove-v1', name=a.name,
        editor=dict(path=EDITOR.name, sha256=EDITOR_SHA256, handle_finally=E_FINALLY),
        carrier=dict(directory=a.carrier.replace('\\', '/'), entry=a.entry, compiler=a.compiler,
                     settings=settings, dll_sha256=sha(dll), map_sha256=sha(mp),
                     sources={p.relative_to(ROOT).as_posix(): sha(p.read_bytes())
                              for p in sorted(carrier.glob('*')) if p.is_file()},
                     referenced_sources=referenced_sources(carrier, a.entry)),
        units=dict(per_unit), unit_code=unit_code,
        stats=dict(bodies=len(bodies), located=len(located), proved=sum(1 for r in rows if r.get('status') == 'proved'),
                   proved_bytes=proved_bytes,
                   failures=dict(collections.Counter(
                       (r.get('reason') or '').split(':')[0] for r in rows if r.get('status') == 'failed').most_common()),
                   unlocated=sum(1 for r in rows if r.get('status') == 'unlocated'),
                   extent_failures=dict(collections.Counter(f['reason'] for f in failures if 'reason' in f)),
                   cfg_profiles=dict(collections.Counter(
                       (r['link_proof'].get('cfg_profile') or 'address_link') for r in rows
                       if r.get('status') == 'proved').most_common()),
                   extent_rules=dict(collections.Counter(r['extent_rule'] for r in rows if 'extent_rule' in r))),
        options=dict(compiler=a.compiler, lib71=bool(a.lib71), locate=a.locate, catalog_units=a.catalog_units,
                     accepted=bool(a.accepted), reuse_receipts=bool(a.reuse_receipts), profiles=not a.no_profiles,
                     accepted_sha256=sha(ACCEPTED.read_bytes()) if a.accepted else None,
                     catalog_sha256=sha(CATALOG.read_bytes()) if a.locate != 'image' else None),
        act1_profiles=dict(enabled=not a.no_profiles, available=sorted(profiles.mods),
                           unavailable=profiles.unavailable, runtime_identities=runtimes),
        callees=dict(total=len(callee_rows), proved=sum(1 for c in callee_rows if c['status'] == 'proved'),
                     failures=dict(collections.Counter((c['reason'] or '').split(':')[0] for c in callee_rows
                                                       if c['status'] != 'proved').most_common())),
        functions=rows, callee_bodies=callee_rows, extent_failures=failures)
    if stub_info is not None or a.marker_targets:
        # new keys only when the run used declaration stubs / source markers (other receipts stay as before)
        receipt['options'].update(stub_dirs=[d.replace('\\', '/') for d in a.stub_dir], decl=not a.no_decl,
                                  marker_targets=bool(a.marker_targets))
    if stub_info is not None:
        receipt['stub_markers'] = stub_info
    # build spec (editor-carrier-build-v1): everything the image builder needs to recompile this carrier from
    # tracked files alone (toolchain, switches, search paths, every compiled file with sha256, pinned)
    wt = lambda rel: (ROOT / rel).read_bytes() if (ROOT / rel).is_file() else None  # noqa: E731
    receipt['build'] = carrier_build_spec(settings, wt, text)
    pin_build_sources(receipt['build'], wt)
    (OUT / (a.name + '.json')).parent.mkdir(parents=True, exist_ok=True)
    (OUT / (a.name + '.json')).write_text(json.dumps(receipt, indent=1), encoding='utf-8')
    print(json.dumps(dict(stats=receipt['stats'], units=receipt['units']), indent=1))
    if a.thunks:
        print(json.dumps(dict(thunks=prove_thunks(a.name, units, ci, ni, publics, contrib, names,
                                                  json.loads(json.dumps(receipt)), stub_va=stub_va))))


def referenced_sources(carrier, entry):
    """Unit files named by `in '...'` clauses of the .dpr, with their SHA-256."""
    text = (carrier / entry).read_text(encoding='latin1')
    out = {}
    for rel in re.findall(r"\bin\s+'([^']+\.pas)'", text, re.I):
        p = (carrier / rel.replace('\\', '/')).resolve()
        out[p.relative_to(ROOT).as_posix()] = sha(p.read_bytes())
    return out

# ---------------------------------------------------------------- build spec (editor-carrier-build-v1)

BUILD_SWITCHES = ['-B', '-Q', '-GD', '-$O+', '-$R-', '-$Q-', '-$B-', '-$C-']  # save-replay-38 carrier_compile
_SRC_TOKEN = re.compile(r"\{\$[^}]*\}|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*|'(?:[^']|'')*'|[^{(/']+|.", re.S)
_DIRECTIVE = re.compile(r"\{\$(I|INCLUDE|R|RESOURCE)\s+('[^']*'|[^\s}]+)", re.I)
_USES = re.compile(r"\b(?:uses|contains|requires)\b(.*?);", re.I | re.S)
_USES_TAIL = re.compile(r"\s*([A-Za-z_][\w.]*(?:\s+in\s+'[^']*')?(?:\s*,\s*[A-Za-z_][\w.]*(?:\s+in\s+'[^']*')?)*)\s*;")
_NOT_UNIT = {'type', 'const', 'var', 'resourcestring', 'threadvar', 'procedure', 'function', 'constructor',
             'destructor', 'begin', 'end', 'implementation', 'initialization', 'finalization', 'exports', 'label',
             'class', 'uses', 'interface', 'asm', 'property'}


def _uses_clauses(code):
    """Identifier lists of uses / contains / requires clauses; with conditional alternatives ({$IFDEF} A; {$ELSE}
    B; {$ENDIF}, directives removed) every alternative list is returned."""
    out = []
    for m in _USES.finditer(code):
        out.append(m.group(1))
        pos = m.end()
        while True:
            t = _USES_TAIL.match(code, pos)
            if not t or t.group(1).split()[0].lower() in _NOT_UNIT:
                break
            out.append(t.group(1))
            pos = t.end()
    return out
_USE_ITEM = re.compile(r"([A-Za-z_][\w.]*)(?:\s+in\s+'([^']+)')?", re.S)


def _source_parts(text):
    """(code with comments removed but strings kept, [compiler directives])."""
    code, dirs = [], []
    for t in _SRC_TOKEN.findall(text):
        if t.startswith('{$'):
            dirs.append(t)
            code.append(' ')
        elif t.startswith('{') or t.startswith('(*') or t.startswith('//'):
            code.append(' ')
        else:
            code.append(t)
    return ''.join(code), dirs


def _repo_rel(p):
    """Repo-relative form of a path (build specs never carry absolute paths)."""
    q = str(p).replace('\\', '/')
    if re.match(r'^[A-Za-z]:/', q) or q.startswith('/'):
        try:
            return Path(q).resolve().relative_to(ROOT.resolve()).as_posix()
        except ValueError:
            raise ValueError('build spec path outside the repository: ' + q)
    return q


def _norm(p):
    p = _repo_rel(p)
    parts = []
    for x in p.replace('\\', '/').split('/'):
        if x in ('', '.'):
            continue
        if x == '..':
            if parts:
                parts.pop()
            continue
        parts.append(x)
    return '/'.join(parts)


def carrier_build_spec(settings, read, map_text=None, extra=()):
    """Build specification of a DCC32 carrier compile (schema editor-carrier-build-v1): toolchain, switches, search
    paths and the FULL list of repository files the compile reads, with sha256: the .dpr, every unit reached through
    uses / contains clauses (dpr `in` paths first, then the project directory and -U search directories, as DCC32
    resolves them), every {$I}/{$R} include, form and resource file, and units the compiler can only take as .dcu
    from a non-library directory. Units of the compiler library (library_directory, the Delphi lib trees) are
    toolchain. ``read(rel)`` returns the bytes of a repo-relative file or None. ``map_text`` (optional, the -GD MAP of
    the compile) adds every linked unit and lists linked units the spec could not resolve (``unresolved_map_units``)."""
    tool_libs = {_norm(settings['library_directory']), LIB71} | {t + '/lib' for t in COMPILERS.values()}
    is_lib = lambda rel: any(rel.lower().startswith(d.lower() + '/') for d in tool_libs)  # noqa: E731
    src_dir = _norm(settings['source_directory'])
    search = [src_dir] + [_norm(d) for d in settings.get('unit_directories', []) if _norm(d) != src_dir]
    found, data = {}, {}

    def have(rel):
        if rel not in data:
            data[rel] = read(rel)
        return data[rel] is not None

    def add(rel, role):
        # toolchain files count only when a search directory copies them into the carrier (resources / forms of
        # library units are found through -R = the unit directories)
        if rel in found or (is_lib(rel) and role not in ('resource', 'form')) or not have(rel):
            return False
        found[rel] = role
        return True
    explicit = {}
    lib_dirs = [_norm(settings['library_directory'])] + [d for d in search if is_lib(d + '/x')]
    lib_units = set()

    def unit_file(name, near):
        if name.lower() in explicit:
            return explicit[name.lower()], 'unit'
        for ext, role in (('.pas', 'unit'), ('.dcu', 'dcu')):
            for d in search + [near]:
                rel = _norm(d + '/' + name + ext)
                if not is_lib(rel) and have(rel):
                    return rel, role
        if any(have(_norm(d + '/' + name + '.dcu')) for d in lib_dirs):
            if name.lower() not in lib_units:
                lib_units.add(name.lower())
                # a library unit links its own {$R} resources / forms, found through the unit directories
                for ext, role in (('.res', 'resource'), ('.dfm', 'form')):
                    for d in search:
                        if add(_norm(d + '/' + name + ext), role):
                            break
            return None, 'library'
        return None, None
    entry = _norm(src_dir + '/' + settings['entry_point'])
    todo = [(entry, 'project')]
    unresolved = set()
    for name in extra:
        # a file the compiler reported missing ("File not found: 'X'"): a unit (.dcu/.pas) or a resource / include
        stem, ext = (name.rsplit('.', 1) + [''])[:2]
        if ext.lower() in ('dcu', 'pas', ''):
            f, r_role = unit_file(stem, src_dir)
            if f is not None:
                todo.append((f, r_role))
            continue
        for d in search:
            cand = _norm(d + '/' + name)
            if have(cand):
                todo.append((cand, 'include-src' if ext.lower() in ('inc', 'pas') else
                             ('form' if ext.lower() == 'dfm' else 'resource')))
                break
    while todo:
        rel, role = todo.pop()
        if not add(rel, role) or role in ('dcu', 'resource', 'form'):
            continue
        text = data[rel].decode('latin1')
        near = rel.rsplit('/', 1)[0] if '/' in rel else ''
        stem = rel.rsplit('/', 1)[-1].rsplit('.', 1)[0]
        code, dirs = _source_parts(text)
        for dv in dirs:
            m = _DIRECTIVE.match(dv)
            if not m:
                continue
            kind, name = m.group(1).upper(), m.group(2).strip("'")
            name = name.replace('*', stem)
            r_role = 'include' if kind in ('I', 'INCLUDE') else ('form' if name.lower().endswith('.dfm') else 'resource')
            if r_role == 'include' and '.' not in name.rsplit('/', 1)[-1]:
                name += '.pas'
            if r_role == 'resource' and '.' not in name.rsplit('/', 1)[-1]:
                name += '.res'
            for d in [near] + search:
                cand = _norm(d + '/' + name)
                if have(cand):
                    if r_role == 'include':
                        # an include is source text: scan it for further directives / uses as well
                        todo.append((cand, 'include-src'))
                    else:
                        add(cand, r_role)
                    break
        clauses = _uses_clauses(code)
        for clause in clauses:
            for name, path in _USE_ITEM.findall(clause):
                if path:
                    p = _norm(near + '/' + path)
                    explicit.setdefault(name.lower(), p)
        for clause in clauses:
            for name, path in _USE_ITEM.findall(clause):
                f, r_role = unit_file(name, near)
                if f is not None and f not in found:
                    todo.append((f, r_role))
                elif f is None and r_role is None:
                    unresolved.add(name)
    for rel, role in list(found.items()):
        if role == 'include-src':
            found[rel] = 'include'
    map_missing = []
    if map_text:
        for unit in sorted(set(re.findall(r'^\s*000[12]:[0-9A-F]{8} [0-9A-F]{8} C=\w+\s+S=\S+\s+G=\S+\s+M=(\S+)',
                                          map_text, re.M))):
            if any(r.rsplit('/', 1)[-1].rsplit('.', 1)[0].lower() == unit.lower() for r in found):
                continue
            f, r_role = unit_file(unit, src_dir)
            if f is not None:
                found.setdefault(f, r_role)
            elif r_role != 'library':
                map_missing.append(unit)
    spec = dict(
        schema='editor-carrier-build-v1',
        compiler=dict(path=_repo_rel(settings['compiler']), sha256=settings['compiler_sha256'],
                      support=[dict(x, path=_repo_rel(x['path'])) for x in settings.get('compiler_support', [])],
                      library_directory=_norm(settings['library_directory']),
                      libraries=[dict(x, path=_repo_rel(x['path'])) for x in settings.get('libraries', [])]),
        switches=BUILD_SWITCHES, defines=[],
        # source paths are compiled into the image (Assert / file-name literals): the absolute path length of
        # the directory the compile ran in (the repository root)
        compile_root_length=len(str(ROOT.resolve())),
        source_directory=src_dir, entry_point=settings['entry_point'], output_image=settings['output_image'],
        unit_directories=[_norm(d) for d in settings.get('unit_directories', [])],
        sources=[dict(path=rel, sha256=hashlib.sha256(data[rel]).hexdigest(), role=role)
                 for rel, role in sorted(found.items())],
        unresolved_uses=sorted(unresolved), unresolved_map_units=map_missing)
    if extra:
        spec['added_from_compiler_errors'] = sorted(set(extra))
    return spec


def build_settings(spec):
    """carrier_compile settings of a build spec (inverse of carrier_build_spec)."""
    c = spec['compiler']
    if spec.get('switches') != BUILD_SWITCHES or spec.get('defines'):
        raise ValueError('build spec switches / defines differ from carrier_compile')
    return dict(compiler=c['path'], compiler_sha256=c['sha256'], compiler_support=c.get('support', []),
                libraries=c.get('libraries', []), library_directory=c['library_directory'],
                source_directory=spec['source_directory'], entry_point=spec['entry_point'],
                output_image=spec['output_image'], unit_directories=spec.get('unit_directories', []))


_repository = set()


def in_repository(path, want):
    """The file of the repository itself has this content (it is not ignored by git): it needs no pinned copy."""
    if not _repository:
        r = subprocess.run(['git', 'ls-files', '-co', '--exclude-standard', '-z', 'recovery-editor', 'decomp', 'src', 'tools', 'port'],
                           cwd=ROOT, capture_output=True, check=True)
        _repository.update(r.stdout.decode('utf-8').split('\0'))
    if path not in _repository:
        return False
    try:
        return hashlib.sha256((ROOT / path).read_bytes()).hexdigest() == want
    except OSError:
        return False


def pin_build_sources(spec, read):
    """Content-addressed copies of the build spec's sources: recovery-editor/pinned/<sha[:2]>/<sha256><ext>."""
    n = 0
    for s in spec['sources']:
        blob = ROOT / 'recovery-editor/pinned' / s['sha256'][:2] / (s['sha256'] + Path(s['path']).suffix.lower())
        if blob.exists() or in_repository(s['path'], s['sha256']):
            continue
        d = read(s['path'])
        if d is None or hashlib.sha256(d).hexdigest() != s['sha256']:
            raise ValueError('build source changed while pinning: ' + s['path'])
        blob.parent.mkdir(parents=True, exist_ok=True)
        tmp = blob.with_name(blob.name + '.tmp')
        tmp.write_bytes(d)
        os.replace(tmp, blob)
        n += 1
    return n


if __name__ == '__main__':
    main()
