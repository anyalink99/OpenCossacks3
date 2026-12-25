"""PE linker structures and the DATA section of editor.exe from sources (Act 1 rules, Delphi 7.1 linker 2.25).

    python tools/editor_pe_sections.py extract   # write recovery-editor/sections/editor_pe.toml (once, like
                                                 # Act 1 discover_imports.py) and the local DATA/.reloc inputs
    python tools/editor_pe_sections.py build     # render every owned structure -> .local/ed2/pe_sections.bin
    python tools/editor_pe_sections.py verify    # build, compare with editor.exe, write .local/ed2/sections.json

Sources (tracked): recovery-editor/sections/editor_pe.toml, the typed linker description in the schema of
decomp/recovered/pe-linker/cossacks_pe.toml (Act 1). decomp/toolchain/c3/pe_linker.py (Act 1, unchanged) renders
the PE headers, the import directory (.idata), the export directory (.edata), the TLS directory (.rdata), the TLS
relocation block and the file-alignment padding of every section.

.reloc is generated from the set of HIGHLOW sites: one block per 4 KiB page in ascending page order, entries
(3 << 12) | (rva & 0xfff) in ascending order, one ABSOLUTE (0) entry when the count is odd; the .rdata block of the
TLS directory closes the table with the Act 1 rule (4 HIGHLOW + `relocation_padding` ABSOLUTE). The sites come from
the owners: each transferred function body / CODE data span / DATA item contributes the relocated offsets of its
Act 1 game counterpart (game site - game start + editor start); sites that no owner derives yet are a residual list
(.local/ed2/reloc_residual.json, count and sha256 pinned in the description).

DATA (initialized globals, typed constants): items of the game DATA section between referenced addresses are
transferred like tools/editor_data_transfer.py does for CODE gaps: the editor bytes equal the game bytes except
HIGHLOW dwords, both images relocate the same offsets, and every pointer maps (transfer map, CODE data span, DATA
item, Delphi AnsiString literal by content, or a data binding that stays one-to-one). Deltas are anchored by
data_bindings; an unanchored item between two items of the same delta is carried by that run.
"""
import argparse
import bisect
import collections
import copy
import hashlib
import json
import os
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import pe_linker  # noqa: E402  (Act 1, unchanged)

GAME = ROOT / 'decomp/game-g/cossacks.exe'
GAME_SHA = '60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178'
EDITOR = Path(os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe')))
EDITOR_SHA = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
GAME_DESC = ROOT / 'decomp/recovered/pe-linker/cossacks_pe.toml'
SRC = ROOT / 'recovery-editor/sections'
DESC = SRC / 'editor_pe.toml'
OUT = ROOT / '.local/ed2'
VARIANT = 'gog'
HIGHLOW = 3


def sha(data):
    return hashlib.sha256(data).hexdigest()


def require(test, message):
    if not test:
        raise SystemExit('editor_pe_sections: ' + message)


# ---------------------------------------------------------------------------------------------------------------
class PE:
    """Minimal PE32 reader: sections, file offsets, HIGHLOW sites."""

    def __init__(self, path, expect_sha):
        self.data = path.read_bytes()
        require(sha(self.data) == expect_sha, '%s: unexpected SHA-256' % path.name)
        d = self.data
        pe = struct.unpack_from('<I', d, 0x3C)[0]
        n, opt = struct.unpack_from('<H', d, pe + 6)[0], struct.unpack_from('<H', d, pe + 20)[0]
        self.base = struct.unpack_from('<I', d, pe + 52)[0]
        self.sections = []
        for i in range(n):
            o = pe + 24 + opt + 40 * i
            name = d[o:o + 8].rstrip(b'\0').decode('ascii')
            vs, va, rs, rp = struct.unpack_from('<IIII', d, o + 8)
            self.sections.append(dict(name=name, va=self.base + va, rva=va, vsize=vs, raw=rp, rsize=rs))
        self.sec = {s['name']: s for s in self.sections}
        r = self.sec['.reloc']
        self.relocs = {}
        cur, end = r['raw'], r['raw'] + r['vsize']
        self.reloc_blocks = []
        while cur < end:
            page, size = struct.unpack_from('<II', d, cur)
            ents = struct.unpack_from('<%dH' % ((size - 8) // 2), d, cur + 8)
            self.reloc_blocks.append((page, ents))
            for e in ents:
                if e >> 12:
                    self.relocs[self.base + page + (e & 0xFFF)] = e >> 12
            cur += size
        self.sites = sorted(self.relocs)

    def section_of(self, va):
        for s in self.sections:
            if s['va'] <= va < s['va'] + max(s['vsize'], s['rsize']):
                return s
        return None

    def off(self, va, n=1):
        s = self.section_of(va)
        if not s or va + n > s['va'] + s['rsize']:
            return None
        return s['raw'] + va - s['va']

    def read(self, va, n):
        o = self.off(va, n)
        return None if o is None else self.data[o:o + n]

    def sites_in(self, start, end):
        i = bisect.bisect_left(self.sites, start)
        j = bisect.bisect_left(self.sites, end)
        return self.sites[i:j]

    def dword(self, va):
        return struct.unpack('<I', self.read(va, 4))[0]

    def ansi_literal(self, va):
        """Immortal Delphi AnsiString (refcount -1, length, chars, NUL) without relocations, in CODE."""
        s = self.section_of(va - 8)
        if not s or s['name'] != 'CODE':
            return None
        h = self.read(va - 8, 8)
        if h is None:
            return None
        rc, n = struct.unpack('<iI', h)
        if rc != -1 or not 0 < n <= 65535:
            return None
        v = self.read(va, n + 1)
        if v is None or v[-1] != 0 or self.sites_in(va - 11, va + n + 1):
            return None
        return h + v


class Map:
    def __init__(self, segs):
        self.segs = sorted(segs)
        self.starts = [s[0] for s in self.segs]

    def __call__(self, t):
        i = bisect.bisect_right(self.starts, t) - 1
        if i >= 0:
            g, n, e = self.segs[i][:3]
            if g <= t < g + n:
                return e + t - g
        return None


def hexint(v):
    return v if isinstance(v, int) else int(v, 16) if isinstance(v, str) and not v.isdigit() else int(v)


def load_owners():
    """Act 1 transfer evidence: function bodies, CODE data spans, data bindings (all local outputs)."""
    tp = json.loads((OUT / 'transfer_proofs.json').read_text(encoding='utf-8'))
    funcs = [(p['game_va'], p['size'], p['editor_va'], 'act1-transfer-v1') for p in tp['proofs'].values()]
    binds = {int(k, 16): int(v, 16) for k, v in tp['data_bindings'].items()}
    inputs = {'transfer_proofs.json': sha((OUT / 'transfer_proofs.json').read_bytes())}
    for pname in ('transfer_proofs_profiles.json', 'transfer_proofs_residual.json'):
      prof = OUT / pname
      if prof.exists():
          pp = json.loads(prof.read_text(encoding='utf-8'))
          have = {f[2] for f in funcs}
          for p in pp['proofs'].values():
              e = int(p['editor_va'])
              if e not in have:
                  funcs.append((int(p['game_va']), int(p['size']), e, 'act1-transfer-profiles'))
          for k, v in pp.get('new_data_bindings', {}).items():
              binds.setdefault(int(k, 16), int(v, 16))
          inputs[pname] = sha(prof.read_bytes())
    dt = json.loads((OUT / 'data_transfer.json').read_text(encoding='utf-8'))
    spans = [(g, n, e, 'act1-data-transfer-v1') for e, n, g in dt['spans']]
    for k, v in dt['data_bindings'].items():
        binds.setdefault(int(k, 16), int(v, 16))
    inputs['data_transfer.json'] = sha((OUT / 'data_transfer.json').read_bytes())
    return funcs, spans, binds, inputs


# ---------------------------------------------------------------------------------------------------------------
# DATA section transfer
def data_transfer(G, E, funcs, spans, binds):
    gd, ed = G.sec['DATA'], E.sec['DATA']
    g0, g1, e0, e1 = gd['va'], gd['va'] + gd['vsize'], ed['va'], ed['va'] + ed['vsize']
    anchors = {g: e for g, e in binds.items() if g0 <= g < g1 and e0 <= e < e1}
    bounds = {g0, g1} | set(anchors)
    for s in G.sites:
        if G.off(s, 4) is not None:
            v = G.dword(s)
            if g0 <= v < g1:
                bounds.add(v)
    # a relocated dword never straddles an item boundary
    gsites = set(G.sites)
    bounds = sorted(b for b in bounds if not any(b - k in gsites for k in (1, 2, 3)))
    items = list(zip(bounds, bounds[1:]))
    stat = collections.Counter()

    def check(s, t, d):
        n = t - s
        if s + d < e0 or t + d > e1:
            return 'outside_editor_data'
        go = [a - s for a in G.sites_in(s - 3, t)]
        eo = [a - s - d for a in E.sites_in(s + d - 3, t + d)]
        if go != eo or any(o < 0 or o + 4 > n for o in go):
            return 'reloc_layout_differs'
        a, b = bytearray(G.read(s, n)), bytearray(E.read(s + d, n))
        ptrs = []
        for o in go:
            ptrs.append((s + o, struct.unpack_from('<I', a, o)[0], struct.unpack_from('<I', b, o)[0]))
            a[o:o + 4] = b[o:o + 4] = b'\0\0\0\0'
        if a != b:
            return 'bytes_differ'
        return ptrs

    fixed = Map([f[:3] for f in funcs] + [s[:3] for s in spans])
    assigned = {}   # item index -> (delta, route, ptrs)
    failed = {}     # item index -> reason (anchored items only)
    for i, (s, t) in enumerate(items):
        if s in anchors:
            r = check(s, t, anchors[s] - s)
            if isinstance(r, list):
                assigned[i] = (anchors[s] - s, 'anchored', r)
            else:
                failed[i] = r
    # runs: an unanchored item between two assigned items of the same delta
    changed = True
    while changed:
        changed = False
        keys = sorted(assigned)
        for a, b in zip(keys, keys[1:]):
            if b - a > 1 and assigned[a][0] == assigned[b][0]:
                d = assigned[a][0]
                rs = [check(*items[k], d) for k in range(a + 1, b)]
                if all(isinstance(r, list) for r in rs) and not any(k in failed for k in range(a + 1, b)):
                    for k, r in zip(range(a + 1, b), rs):
                        assigned[k] = (d, 'between', r)
                    changed = True
    # pointer consistency (iterate: dropping an item can unmap pointers of others)
    rounds = 0
    while True:
        rounds += 1
        dmap = Map([(items[k][0], items[k][1] - items[k][0], items[k][0] + v[0]) for k, v in assigned.items()])
        g2e, e2g = collections.defaultdict(set), collections.defaultdict(set)
        for g, e in binds.items():
            g2e[g].add(e)
            e2g[e].add(g)
        bad, unresolved, literals = set(), {}, {}
        for k, (d, route, ptrs) in assigned.items():
            for site, pg, pe in ptrs:
                m = fixed(pg)
                if m is None:
                    m = dmap(pg)
                if m is not None:
                    if m != pe:
                        bad.add(k)
                        stat['pointer_disagrees_with_map'] += 1
                    elif G.ansi_literal(pg) is not None and G.ansi_literal(pg) == E.ansi_literal(pe):
                        literals[pg] = pe     # listed although owned: editor_data_transfer.py reads the pairs again
                    continue
                gl, el = G.ansi_literal(pg), E.ansi_literal(pe)
                if gl is not None and gl == el:
                    literals[pg] = pe
                    continue
                g2e[pg].add(pe)
                e2g[pe].add(pg)
                unresolved.setdefault(k, []).append((pg, pe))
        conflict = {g for g, es in g2e.items() if len(es) > 1 or any(len(e2g[e]) > 1 for e in es)}
        for k, pairs in unresolved.items():
            if any(pg in conflict for pg, _ in pairs):
                bad.add(k)
                stat['pointer_binding_not_one_to_one'] += 1
        if not bad:
            break
        for k in bad:
            failed[k] = 'pointer'
            del assigned[k]
    new_binds = {pg: pe for pairs in unresolved.values() for pg, pe in pairs if pg not in binds}
    # editor items must not overlap
    rows = sorted((items[k][0] + v[0], items[k][1] - items[k][0], items[k][0], v[1]) for k, v in assigned.items())
    for x, y in zip(rows, rows[1:]):
        require(x[0] + x[1] <= y[0], 'overlapping DATA items %#x %#x' % (x[0], y[0]))
    for k, r in failed.items():
        stat['anchored_rejected:' + r] += 1
    return dict(items=rows, literals=literals, failed={items[k][0]: (anchors.get(items[k][0]), r) for k, r in failed.items()},
                new_bindings=new_binds, game_items=len(items), anchors=len(anchors), rounds=rounds, stat=stat)


def classify_data(E, rows, failed):
    """Editor DATA bytes not covered by an item: zero / changed values (bound game global differs) / editor-only."""
    ed = E.sec['DATA']
    e0, e1 = ed['va'], ed['va'] + ed['vsize']
    cover = bytearray(e1 - e0)
    for e, n, g, route in rows:
        cover[e - e0:e - e0 + n] = b'\1' * n
    failed_targets = sorted((e, r) for g, (e, r) in failed.items() if e is not None)
    ft = [f[0] for f in failed_targets]
    gaps, i = [], 0
    while i < len(cover):
        if cover[i]:
            i += 1
            continue
        j = i
        while j < len(cover) and not cover[j]:
            j += 1
        s, t = e0 + i, e0 + j
        data = E.read(s, t - s)
        k = bisect.bisect_left(ft, s)
        bound = [failed_targets[x] for x in range(k, len(ft)) if ft[x] < t]
        if not any(data):
            kind = 'zero'
        elif bound:
            kind = 'changed_values'
        else:
            kind = 'editor_only'
        gaps.append(dict(editor_va=s, size=t - s, kind=kind, sites=len(E.sites_in(s, t)),
                         reasons=dict(collections.Counter(r for _, r in bound))))
        i = j
    return gaps


# ---------------------------------------------------------------------------------------------------------------
# .reloc
def derived_sites(G, E, owners):
    """Sites each owner derives from its Act 1 game counterpart; spans whose native sites differ are reported."""
    sites, mismatch, per_route = set(), [], collections.Counter()
    for g, n, e, route in owners:
        gs = [a - g + e for a in G.sites_in(g, g + n)]
        es = E.sites_in(e, e + n)
        if gs == es:
            sites.update(gs)
            per_route[route] += len(gs)
        else:
            mismatch.append((e, n, g, route, len(gs), len(es)))
    return sites, mismatch, per_route


def reloc_table(base, sites, tls_block, tls_page_rva):
    pages = collections.defaultdict(list)
    for va in sorted(sites):
        rva = va - base
        pages[rva & ~0xFFF].append(rva & 0xFFF)
    out = bytearray()
    for page in sorted(pages):
        if page == tls_page_rva:
            continue
        ents = [(HIGHLOW << 12) | x for x in pages[page]]
        if len(ents) % 2:
            ents.append(0)
        out += struct.pack('<II', page, 8 + 2 * len(ents)) + struct.pack('<%dH' % len(ents), *ents)
    return bytes(out + tls_block)


# ---------------------------------------------------------------------------------------------------------------
# description
TOML_HEAD = '''# Linker structures of the Cossacks 3 editor, GOG build 2.0.0.2843 (`editor.exe`, Delphi 7.1 linker 2.25).
#
# Schema of decomp/recovered/pe-linker/cossacks_pe.toml (Act 1); rendered by decomp/toolchain/c3/pe_linker.py.
# Source of the PE/DOS headers, the section table, the export directory, the TLS directory with its relocation
# block, the import directory and the file-alignment padding. Every value is a named field of a PE structure, a
# linker option, an import/export name, or a layout fact of the fixed-address image ([layout]). No byte dumps.
# tools/editor_pe_sections.py verify renders it and compares every structure with the GOG editor.exe.

schema = 1
program = "editor"                       # `program editor;` - the program block is the entry symbol

[dos_header]                             # IMAGE_DOS_HEADER of the Borland/Delphi 7 MZ stub (same as Act 1)
signature = "MZ"
bytes_on_last_page = {dos[bytes_on_last_page]:#x}
pages = {dos[pages]}
relocations = {dos[relocations]}
header_paragraphs = {dos[header_paragraphs]}
min_alloc = {dos[min_alloc]:#x}
max_alloc = {dos[max_alloc]:#x}
initial_ss = {dos[initial_ss]}
initial_sp = {dos[initial_sp]:#x}
checksum = {dos[checksum]}
initial_ip = {dos[initial_ip]}
initial_cs = {dos[initial_cs]}
relocation_table = {dos[relocation_table]:#x}
overlay = {dos[overlay]:#x}
pe_header = {dos[pe_header]:#x}

[dos_stub]
code = [{stub_code}]
message = "This program must be run under Win32\\r\\n$"
trailer = "{stub[trailer]}"

[coff]
machine = "I386"
timestamp = {coff[timestamp]:#x}                   # fixed TimeDateStamp of the Delphi 7 linker
symbol_table = 0
symbols = 0
characteristics = [{coff_chars}]

[optional_header]
magic = "PE32"
linker_version = "{opt[linker_version]}"
entry = "editor"
base_of_code = "CODE"
base_of_data = "DATA"
image_base = {opt[image_base]:#x}
section_alignment = {opt[section_alignment]:#x}
file_alignment = {opt[file_alignment]:#x}
os_version = "{opt[os_version]}"
image_version = "{opt[image_version]}"
subsystem_version = "{opt[subsystem_version]}"
win32_version_value = 0
size_of_headers = {opt[size_of_headers]:#x}
checksum = 0
subsystem = "WINDOWS_GUI"
dll_characteristics = []
stack_reserve = {opt[stack_reserve]:#x}                # {{$MAXSTACKSIZE}}
stack_commit = {opt[stack_commit]:#x}                 # {{$MINSTACKSIZE}}
heap_reserve = {opt[heap_reserve]:#x}
heap_commit = {opt[heap_commit]:#x}
loader_flags = 0
rva_and_sizes = 16

[data_directories]
EXPORT = ".edata"
IMPORT = ".idata"
RESOURCE = ".rsrc"
BASERELOC = ".reloc"
TLS = ".rdata"
'''


def toml_list(items, per_line=4, indent='  '):
    lines = []
    for i in range(0, len(items), per_line):
        lines.append(indent + ', '.join('"%s"' % x for x in items[i:i + per_line]) + ',')
    return '[\n' + '\n'.join(lines) + '\n]'


def write_description(E, game):
    """The editor description: Act 1 linker options and stub (checked equal by the render), editor names/facts."""
    import pefile
    pe = pefile.PE(data=E.data, fast_load=True)
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY[k] for k in
                                           ('IMAGE_DIRECTORY_ENTRY_IMPORT', 'IMAGE_DIRECTORY_ENTRY_EXPORT')])
    libs = []
    for d in pe.DIRECTORY_ENTRY_IMPORT:
        names = []
        for imp in d.imports:
            require(imp.name is not None and not imp.hint, 'ordinal or hinted import')
            names.append(imp.name.decode('ascii'))
        libs.append((d.dll.decode('ascii'), names))
    exp = pe.DIRECTORY_ENTRY_EXPORT
    by_index = sorted(exp.symbols, key=lambda s: s.ordinal)
    clause = [s.name.decode('ascii') for s in reversed(by_index)]  # reverse numbering of the exports clause
    symbols = {s.name.decode('ascii'): E.base + s.address for s in exp.symbols}
    tls = struct.unpack_from('<6I', E.data, E.sec['.rdata']['raw'])
    oh = pe.OPTIONAL_HEADER
    text = TOML_HEAD.format(
        dos=game['dos_header'], stub=game['dos_stub'], coff=game['coff'], opt=game['optional_header'],
        stub_code=', '.join('"%s"' % c for c in game['dos_stub']['code']),
        coff_chars=', '.join('"%s"' % c for c in game['coff']['characteristics']))
    text += '\n'
    for s in game['sections']:
        text += '[[sections]]\nname = "%s"\ncharacteristics = [%s]\ncontent = "%s"\n' % (
            s['name'], ', '.join('"%s"' % c for c in s['characteristics']), s.get('content', 'layout'))
        if s.get('raw_data', True) is False:
            text += 'raw_data = false\n'
        text += '\n'
    text += '[reserved_record]\ncharacteristics = [%s]\n\n' % ', '.join(
        '"%s"' % c for c in game['reserved_record']['characteristics'])
    text += ('[exports]\nmodule = "%s"\nordinal_base = %d\ntimestamp = 0\nversion = "0.0"\n'
             '# exports clause in declaration order (the linker numbers them in reverse, names sorted)\n'
             'clause = [%s]\n\n') % (exp.name.decode('ascii'), exp.struct.Base, ', '.join('"%s"' % c for c in clause))
    text += ('[tls]\ndata = ".tls"\nindex = "SysInit.TlsIndex"\ncallbacks = "own-zero-field"\n'
             'size_of_zero_fill = 0\ncharacteristics = 0\nrelocation_padding = 2\n\n')
    text += '[variants.%s]                           # editor.exe class: GOG, no .bind\nentry = "editor"\n\n' % VARIANT
    sz = {s['name']: s['vsize'] for s in E.sections}
    text += '# Layout facts of the fixed-address image (content sizes produced by other sources, symbol addresses).\n'
    text += '# ".reloc" is not a fact: editor_pe_sections.py computes it from the relocation sites.\n'
    text += '[layout.section_sizes]\n'
    for k in ('CODE', 'DATA', 'BSS', '.tls', '.rsrc'):
        text += '%s = 0x%X\n' % (k if k.isalnum() else '"%s"' % k, sz[k])
    text += '\n[layout.symbols]\n'
    text += '"editor" = 0x%X                       # program block (AddressOfEntryPoint)\n' % (E.base + oh.AddressOfEntryPoint)
    text += '"SysInit.TlsIndex" = 0x%X             # TlsIndex: Integer = -1\n' % tls[2]
    for k in clause:
        text += '"%s" = 0x%X\n' % (k, symbols[k])
    text += '\n# Import directory: libraries in descriptor order, routines in thunk order. Hints are 0 (Delphi 7 linker).\n'
    text += '[imports]\nhints = "zero"\n'
    for dll, names in libs:
        text += '\n[[imports.library]]\ndll = "%s"\nfunctions = %s\n' % (dll, toml_list(names))
    return text


def reloc_source_text(residual_count, residual_sha):
    return ('\n# Base relocations (.reloc) are generated, not described byte by byte: block per page ascending, entries\n'
            '# (3 << 12) | (rva & 0xfff) ascending, one ABSOLUTE entry for an odd count; the TLS block closes the table.\n'
            '# Sites: derived from every owner (function body, CODE data span, DATA item, TLS directory) by its Act 1\n'
            '# game counterpart; the rest is the local residual list written by `extract`, pinned here.\n'
            '# The residual list serves this check only: tools/editor_image_build.py renders the table from the sites that\n'
            '# the proofs of the owned pieces give (tools/editor_reloc_derive.py).\n'
            '[relocations]\nrule = "delphi7-page-blocks-odd-pad"\nresidual = ".local/ed2/reloc_residual.json"\n'
            'residual_sites = %d\nresidual_sha256 = "%s"\n') % (residual_count, residual_sha)


# ---------------------------------------------------------------------------------------------------------------
def load_desc():
    require(DESC.exists(), 'run extract first (%s missing)' % DESC.relative_to(ROOT))
    return pe_linker.load(str(DESC))


def owner_list(funcs, spans, rows):
    return ([tuple(f) for f in funcs] + [tuple(s) for s in spans] +
            [(g, n, e, 'act1-data-section-transfer-v1:' + route) for e, n, g, route in rows])


def compute(G, E):
    funcs, spans, binds, inputs = load_owners()
    dt = data_transfer(G, E, funcs, spans, binds)
    return funcs, spans, binds, inputs, dt


def cmd_extract(args):
    G, E = PE(GAME, GAME_SHA), PE(EDITOR, EDITOR_SHA)
    game = pe_linker.load(str(GAME_DESC))
    text = write_description(E, game)
    funcs, spans, binds, inputs, dt = compute(G, E)
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'data_section.json').write_text(json.dumps(dict(
        schema=1, route='act1-data-section-transfer-v1', inputs=inputs,
        columns=['editor_va', 'size', 'game_va', 'route'],
        items=[['%08X' % e, n, '%08X' % g, r] for e, n, g, r in dt['items']],
        new_data_bindings={'%08X' % g: '%08X' % e for g, e in sorted(dt['new_bindings'].items())},
        literals={'%08X' % g: '%08X' % e for g, e in sorted(dt['literals'].items())},
        failed={'%08X' % g: ['%08X' % e if e else None, r] for g, (e, r) in sorted(dt['failed'].items())},
        stats=dict(game_items=dt['game_items'], anchors=dt['anchors'], rounds=dt['rounds'], **dt['stat']))),
        encoding='utf-8')
    owners = owner_list(funcs, spans, dt['items'])
    sites, mismatch, _ = derived_sites(G, E, owners)
    rdata = E.sec['.rdata']
    tls_sites = {rdata['va'] + k for k in (0, 4, 8, 12)}
    residual = sorted(set(E.sites) - sites - tls_sites)
    body = json.dumps(['%08X' % s for s in residual]).encode('ascii')
    (OUT / 'reloc_residual.json').write_bytes(body)
    SRC.mkdir(parents=True, exist_ok=True)
    DESC.write_text(text + reloc_source_text(len(residual), sha(body)), encoding='utf-8', newline='\n')
    print('wrote', DESC.relative_to(ROOT), 'and .local/ed2/{data_section,reloc_residual}.json;',
          'DATA items', len(dt['items']), 'bytes', sum(r[1] for r in dt['items']), 'residual sites', len(residual))


def build(G, E):
    """Render every owned structure. Returns (image bytearray over 0..end of .reloc raw, regions, report)."""
    desc = load_desc()
    funcs, spans, binds, inputs = load_owners()
    ds = json.loads((OUT / 'data_section.json').read_text(encoding='utf-8'))
    require(ds['inputs'] == inputs, 'data_section.json is stale (inputs changed): rerun extract')
    rows = [(int(e, 16), n, int(g, 16), r) for e, n, g, r in ds['items']]
    binds = dict(binds)
    literals = {int(k, 16): int(v, 16) for k, v in ds['literals'].items()}
    for k, v in ds['new_data_bindings'].items():
        binds.setdefault(int(k, 16), int(v, 16))
    # ---- relocation sites and table size
    owners = owner_list(funcs, spans, rows)
    sites, mismatch, per_route = derived_sites(G, E, owners)
    rel = desc['relocations']
    body = (ROOT / rel['residual']).read_bytes()
    require(sha(body) == rel['residual_sha256'], 'reloc residual differs from the pinned sha256')
    residual = {int(x, 16) for x in json.loads(body)}
    require(len(residual) == rel['residual_sites'], 'reloc residual count')
    # pe_linker needs the .reloc content size: render the table once without the TLS block to size it
    d2 = copy.deepcopy(desc)
    d2['variants'] = {VARIANT: desc['variants'][VARIANT]}
    d2['layout']['section_sizes']['.reloc'] = 0
    img0 = pe_linker.Image(d2, VARIANT)
    tls0 = img0.tls_relocation_block()
    page_rva = img0.section('.rdata')['va'] & ~0xFFF
    tls_sites = {desc['optional_header']['image_base'] + img0.section('.rdata')['va'] + k for k in (0, 4, 8, 12)}
    all_sites = sites | residual
    require(not (all_sites & tls_sites), 'TLS sites must come from the TLS directory only')
    require(not any((s - img0.base) & ~0xFFF == page_rva for s in all_sites), 'other sites on the .rdata page')
    table = reloc_table(img0.base, all_sites, bytes(tls0.data), page_rva)
    d2['layout']['section_sizes']['.reloc'] = len(table)
    img = pe_linker.Image(d2, VARIANT)
    tls_block = img.tls_relocation_block()
    table = reloc_table(img.base, all_sites, bytes(tls_block.data), page_rva)
    require(len(table) == img.section('.reloc')['vsize'], '.reloc size rule')
    # ---- regions
    regions = []
    for r in img.regions():
        if r.name == 'TLS relocation block':
            continue  # part of the generated .reloc table
        route = {'PE headers': 'pe-linker-description-v1', 'import directory': 'pe-linker-imports-v1',
                 'export directory': 'pe-linker-exports-v1', 'TLS directory': 'pe-linker-tls-v1'}.get(
            r.name, 'pe-linker-file-alignment-v1')
        regions.append(dict(name=r.name, file_offset=r.file_offset, va=r.va, data=bytes(r.data), route=route))
    rs = img.section('.reloc')
    regions.append(dict(name='.reloc relocation table', file_offset=rs['raw'], va=img.base + rs['va'], data=table,
                        route='editor-reloc-from-sites-v1',
                        detail=dict(blocks=None, sites=len(all_sites) + 4, derived=len(sites) + 4,
                                    residual=len(residual))))
    # ---- DATA items
    fixed = Map([f[:3] for f in funcs] + [s[:3] for s in spans] + [(g, n, e) for e, n, g, _ in rows])
    for e, n, g, route in rows:
        a = bytearray(G.read(g, n))
        for site in G.sites_in(g, g + n):
            o = site - g
            pg = struct.unpack_from('<I', a, o)[0]
            pe = fixed(pg)
            if pe is None:
                pe = binds.get(pg)
            if pe is None and pg in literals:
                # AnsiString literal proved by content (game literal bytes == editor literal bytes)
                pe = literals[pg]
                require(G.ansi_literal(pg) is not None and E.ansi_literal(pe) == G.ansi_literal(pg), 'literal %#x' % pg)
            require(pe is not None, 'unmapped DATA pointer %#x at %#x' % (pg, site))
            struct.pack_into('<I', a, o, pe)
        regions.append(dict(name='DATA item %08X' % e, file_offset=E.off(e), va=e, data=bytes(a),
                            route='act1-data-section-transfer-v1', game_va=g, how=route))
    # header facts of the template
    report = dict(inputs=inputs, reloc_mismatch_spans=mismatch, reloc_per_route=dict(per_route),
                  reloc_sites_derived=len(sites) + 4, reloc_sites_residual=len(residual), image=img, desc=desc,
                  data_rows=rows, binds=binds, funcs=funcs, spans=spans)
    end = rs['raw'] + rs['rsize']
    out = bytearray(end)
    mask = bytearray(end)
    for r in regions:
        o, d = r['file_offset'], r['data']
        out[o:o + len(d)] = d
        mask[o:o + len(d)] = b'\1' * len(d)
    return out, mask, regions, report


def cmd_build(args):
    G, E = PE(GAME, GAME_SHA), PE(EDITOR, EDITOR_SHA)
    out, mask, regions, report = build(G, E)
    (OUT / 'pe_sections.bin').write_bytes(out)
    print('built', len(regions), 'regions,', sum(len(r['data']) for r in regions), 'bytes -> .local/ed2/pe_sections.bin')


def evidence(E, report):
    """Bind the layout symbols to Act 1 transfer evidence."""
    desc, funcs, binds = report['desc'], report['funcs'], report['binds']
    by_game = {f[0]: f[2] for f in funcs}
    sym = desc['layout']['symbols']
    game = pe_linker.load(str(GAME_DESC))['layout']['symbols']
    out = {}
    for name, eva in sym.items():
        gva = game.get(name) if name != 'editor' else game.get('engine')
        how = None
        if gva is not None:
            if by_game.get(gva) == eva:
                how = 'transferred body game %08X' % gva
            elif binds.get(gva) == eva:
                how = 'data binding game %08X' % gva
        out[name] = dict(editor_va='%08X' % eva, evidence=how or 'layout fact (unbound)')
    return out


def cmd_verify(args):
    G, E = PE(GAME, GAME_SHA), PE(EDITOR, EDITOR_SHA)
    out, mask, regions, report = build(G, E)
    img, desc = report['image'], report['desc']
    # the description renders the native section table and directories (checked byte-wise below), and its
    # linker options equal Act 1's
    game = pe_linker.load(str(GAME_DESC))
    same = {k: desc[k] == game[k] for k in ('dos_header', 'dos_stub', 'coff', 'sections', 'reserved_record', 'tls')}
    diff_opt = {k: (game['optional_header'][k], v) for k, v in desc['optional_header'].items()
                if game['optional_header'].get(k) != v}
    bad = []
    rec = []
    for r in regions:
        o, d = r['file_offset'], r['data']
        nat = E.data[o:o + len(d)]
        ok = nat == d
        if not ok:
            first = next(i for i in range(len(d)) if d[i] != nat[i])
            bad.append((r['name'], o, len(d), first))
        row = dict(name=r['name'], editor_va='%08X' % r['va'], file_offset=o, size=len(d), route=r['route'],
                   status='byte-exact' if ok else 'mismatch', sha256=sha(d))
        for k in ('game_va', 'how', 'detail'):
            if k in r:
                row[k] = '%08X' % r[k] if k == 'game_va' else r[k]
        rec.append(row)
    # .reloc layout cross-checks on the native table
    blocks = E.reloc_blocks
    pad_rule = all(len(ents) % 2 == 0 and (sum(1 for x in ents if x == 0) == (sum(1 for x in ents if x >> 12) % 2))
                   for page, ents in blocks[:-1])
    # negative tests: one site less / one site more / reorder must change the table
    neg = {}
    rows = report['data_rows']
    s0 = sorted(E.sites)[1000]
    base = img.base
    page_rva = img.section('.rdata')['va'] & ~0xFFF
    tls = bytes(img.tls_relocation_block().data)
    t_ref = reloc_table(base, set(E.sites) - {img.base + img.section('.rdata')['va'] + k for k in (0, 4, 8, 12)},
                        tls, page_rva)
    neg['all_native_sites_render_native'] = t_ref == E.data[E.sec['.reloc']['raw']:E.sec['.reloc']['raw'] + E.sec['.reloc']['vsize']]
    t_minus = reloc_table(base, set(E.sites) - {s0} - {img.base + img.section('.rdata')['va'] + k for k in (0, 4, 8, 12)},
                          tls, page_rva)
    neg['drop_one_site_changes_table'] = t_minus != t_ref
    # description edits change exactly the expected structures (Act 1 edit-test style)
    d0 = copy.deepcopy(desc)
    d0['variants'] = {VARIANT: desc['variants'][VARIANT]}
    d0['layout']['section_sizes']['.reloc'] = img.section('.reloc')['vsize']

    def render(d):
        return {r.name: bytes(r.data) for r in pe_linker.Image(d, VARIANT).regions()}

    ref = render(d0)
    edits = {
        'stack_commit': (lambda d: d['optional_header'].__setitem__('stack_commit', 0x100000), {'PE headers'}),
        'import_name_spelling': (lambda d: d['imports']['library'][0]['functions'].__setitem__(
            0, d['imports']['library'][0]['functions'][0].upper()), {'import directory'}),
        'tls_index_symbol': (lambda d: d['layout']['symbols'].__setitem__('SysInit.TlsIndex', 0xA260B8),
                             {'TLS directory'}),
        'export_symbol': (lambda d: d['layout']['symbols'].__setitem__('SFEncodeDT', 0x9F2EE4),
                          {'export directory'}),
    }
    for name, (edit, expect) in edits.items():
        d = copy.deepcopy(d0)
        edit(d)
        got = render(d)
        changed = {k for k in ref if ref[k] != got.get(k)}
        neg['edit_' + name] = changed == expect
    # DATA accounting
    ed = E.sec['DATA']
    data_rows = [r for r in rec if r['route'] == 'act1-data-section-transfer-v1']
    data_bytes = sum(r['size'] for r in data_rows if r['status'] == 'byte-exact')
    ds = json.loads((OUT / 'data_section.json').read_text(encoding='utf-8'))
    failed = {int(g, 16): (int(e, 16) if e else None, r) for g, (e, r) in ds['failed'].items()}
    gaps = classify_data(E, rows, failed)
    gap_kinds = collections.Counter()
    for gp in gaps:
        gap_kinds[gp['kind']] += gp['size']
    by_how = collections.Counter()
    for r in data_rows:
        by_how[r['how']] += r['size']
    # relocation sites by location
    owners = owner_list(report['funcs'], report['spans'], rows)
    om = Map([(e, n, e) for g, n, e, _ in owners])
    resid = {int(x, 16) for x in json.loads((ROOT / desc['relocations']['residual']).read_bytes())}
    loc = collections.Counter()
    for s in resid:
        sec = E.section_of(s)['name']
        loc[(sec, 'inside_owned_span' if om(s) is not None else 'not_yet_owned')] += 1
    exact = {}
    for r in rec:
        key = r['route']
        exact.setdefault(key, [0, 0])
        exact[key][0 if r['status'] == 'byte-exact' else 1] += r['size']
    # sections summary
    sec_bytes = {}
    for name in ('headers', 'CODE padding', 'DATA', '.idata', '.edata', '.rdata', '.reloc'):
        sec_bytes[name] = 0
    for r in rec:
        if r['status'] != 'byte-exact':
            continue
        o = r['file_offset']
        s = 'headers' if o < 0x400 else next(x['name'] for x in E.sections if x['rsize'] and x['raw'] <= o < x['raw'] + x['rsize'])
        if s == 'CODE':
            s = 'CODE padding'
        sec_bytes[s] = sec_bytes.get(s, 0) + r['size']
    section_sizes = {'headers': 0x400, 'CODE padding': E.sec['CODE']['rsize'] - E.sec['CODE']['vsize'],
                     **{n: E.sec[n]['rsize'] for n in ('DATA', '.idata', '.edata', '.rdata', '.reloc')}}
    stats = dict(
        regions=len(rec), mismatched_regions=len(bad), byte_exact_bytes=sum(r['size'] for r in rec if r['status'] == 'byte-exact'),
        by_route={k: dict(byte_exact=v[0], mismatch=v[1]) for k, v in sorted(exact.items())},
        by_section={k: dict(byte_exact=sec_bytes.get(k, 0), size=section_sizes[k]) for k in section_sizes},
        data=dict(section_vsize=ed['vsize'], raw_size=ed['rsize'], transferred_bytes=data_bytes, items=len(data_rows),
                  by_how=dict(by_how), remaining=dict(gap_kinds), remaining_gaps=len(gaps),
                  game_items=ds['stats'].get('game_items'), anchors=ds['stats'].get('anchors'),
                  rejected={k: v for k, v in ds['stats'].items() if k.startswith(('anchored', 'pointer'))},
                  new_data_bindings=len(ds['new_data_bindings'])),
        reloc=dict(native_sites=len(E.sites), derived=report['reloc_sites_derived'],
                   residual=report['reloc_sites_residual'], derived_by_route=report['reloc_per_route'],
                   owner_spans_with_differing_sites=len(report['reloc_mismatch_spans']),
                   residual_by_location={'%s/%s' % k: v for k, v in sorted(loc.items())},
                   blocks=len(blocks), native_odd_pad_rule=pad_rule, tests=neg),
        description=dict(same_as_act1=same, optional_header_differs=diff_opt,
                         imports=sum(len(l['functions']) for l in desc['imports']['library']),
                         import_descriptors=len(desc['imports']['library']), exports=desc['exports']['clause'],
                         symbols=evidence(E, report)))
    doc = dict(schema=1, editor_sha256=EDITOR_SHA, game_sha256=GAME_SHA, tool='tools/editor_pe_sections.py',
               sources=['recovery-editor/sections/editor_pe.toml', 'decomp/toolchain/c3/pe_linker.py'],
               inputs=report['inputs'], stats=stats, data_remaining=[
                   dict(gp, editor_va='%08X' % gp['editor_va'], file_offset=E.off(gp['editor_va'])) for gp in gaps],
               reloc_mismatch_spans=[['%08X' % e, n, '%08X' % g, r, a, b] for e, n, g, r, a, b in report['reloc_mismatch_spans']],
               regions=rec)
    (OUT / 'sections.json').write_text(json.dumps(doc, indent=1), encoding='utf-8')
    print(json.dumps(stats, indent=1))
    if bad:
        for b in bad[:20]:
            print('MISMATCH', b)
        raise SystemExit(1)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('cmd', choices=['extract', 'build', 'verify'])
    a = ap.parse_args()
    {'extract': cmd_extract, 'build': cmd_build, 'verify': cmd_verify}[a.cmd](a)


if __name__ == '__main__':
    main()
