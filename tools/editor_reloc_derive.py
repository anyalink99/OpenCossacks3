"""Derive the editor .reloc site set from the owned pieces' own proofs and compare it with editor.exe.

Every owned piece of the ledger (recovery-editor/accepted.json functions[] / data[], the PE regions of
.local/ed2/sections.json, the .rsrc region) contributes the HIGHLOW sites ITS OWN proof shows: a field of the
piece whose proved content is a relocated absolute address. Nothing is read from the editor .reloc table to make a
claim; the table is only the comparison target.

  act1-transfer-v1 body          receipt patches [offset, 4, target, ev] whose proved field encodes target
                                 absolutely (dword == target: a rel32 field never does); d7-import-thunk-v1:
                                 `jmp [editor_cell]` operand at +2
  editor-carrier-v1 body         link_proof.patches with relative = false (address_link.prove_body emits an
                                 absolute field exactly where both images relocate it); C-layer replay bodies:
                                 the replay's absolute fields (.local/ed2/carrier_build/changed/c_layers/*.json)
  act1-data-transfer-v1 span     game sites of the span, shifted (tools/editor_data_transfer.py proved both images
                                 relocate the same offsets); PE DATA items (act1-data-section-transfer-v1) likewise
  editor-carrier-data-v1 row     pointers[] offsets (EVERY editor HIGHLOW of the row, re-checked by
                                 tools/editor_verify_receipts.py); glue rule rows likewise
  editor-c-replay-data-v1        the replay's absolute fields
  editor-carrier-block-v1        unit CODE block proved with compiled relocation offsets == editor offsets: the
                                 compiled DLL whose block bytes have the receipt's compiled_sha256 gives the sites
  literals (ansi / readonly)     proved relocation-free (address_link.ansi_literal / readonly_literal): no site
  TLS directory                  its 4 VA fields; other PE structures and .rsrc: no site

Report: derived == editor sites?, missing sites (owned bytes, no derived site) by route/unit, sites in unowned
bytes by section, derived sites absent from the editor table, and the proof formats that lack site information.

    python tools/editor_reloc_derive.py [--json OUT]
"""
import bisect
import collections
import hashlib
import json
import re
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
LEDGER = ROOT / 'recovery-editor/accepted.json'
SECTIONS = ROOT / '.local/ed2/sections.json'
VERIFIED = ROOT / '.local/ed2/verified_rows.json'
BUILDS = ROOT / '.local/ed2/carrier_build'
REPORT = ROOT / '.local/ed2/reloc_derive.json'


def hexint(v):
    return v if isinstance(v, int) else int(str(v), 16)


class MiniPE:
    """Sections + HIGHLOW sites of a compiled carrier DLL (no pefile: keeps the scan cheap)."""

    def __init__(self, data):
        self.data = data
        pe = struct.unpack_from('<I', data, 0x3C)[0]
        n, opt = struct.unpack_from('<HH', data, pe + 6)[0], struct.unpack_from('<H', data, pe + 20)[0]
        self.base = struct.unpack_from('<I', data, pe + 52)[0]
        rel_rva, rel_size = struct.unpack_from('<II', data, pe + 24 + 96 + 5 * 8)
        self.secs = []
        for i in range(n):
            o = pe + 24 + opt + 40 * i
            vs, va, rs, rp = struct.unpack_from('<IIII', data, o + 8)
            self.secs.append((va, max(vs, rs), rp, rs))
        self.sites = []
        o, end = self._off(rel_rva), None
        if o is not None:
            end = o + rel_size
            while o + 8 <= end:
                page, size = struct.unpack_from('<II', data, o)
                if size < 8:
                    break
                for k in range((size - 8) // 2):
                    e = struct.unpack_from('<H', data, o + 8 + 2 * k)[0]
                    if e >> 12 == 3:
                        self.sites.append(self.base + page + (e & 0xFFF))
                o += size
        self.sites.sort()

    def _off(self, rva):
        for va, vs, rp, rs in self.secs:
            if va <= rva < va + rs:
                return rp + rva - va
        return None

    def read(self, va, n):
        o = self._off(va - self.base)
        return None if o is None else self.data[o:o + n]


class Derivation:
    def __init__(self):
        import editor_pe_sections as ps
        self.ps = ps
        self.E = ps.PE(ps.EDITOR, ps.EDITOR_SHA)
        self.G = ps.PE(ps.GAME, ps.GAME_SHA)
        self.esites = set(self.E.sites)
        self.receipts = {}
        self.verified = json.loads(VERIFIED.read_text(encoding='utf-8')) if VERIFIED.exists() else {}
        self.replays = {}
        self.dlls = None
        self.claims = {}                 # site -> owner label
        self.pieces = []                 # (start, end, label, has_site_info)
        self.no_info = collections.Counter()
        self.notes = collections.Counter()

    # ------------------------------------------------------------------ helpers
    def receipt(self, key):
        if key not in self.receipts:
            try:
                self.receipts[key] = json.loads((ROOT / key).read_text(encoding='utf-8'))
            except (OSError, ValueError):
                self.receipts[key] = None
        return self.receipts[key]

    def dword(self, va):
        b = self.E.read(va, 4)
        return None if b is None else struct.unpack('<I', b)[0]

    def game_sites(self, g, n, e):
        return [s - g + e for s in self.G.sites_in(g, g + n)]

    def replay_fields(self, why):
        m = re.search(r'(\.local/\S+?\.json)', why or '')
        if not m:
            return None
        p = m.group(1)
        if p not in self.replays:
            try:
                self.replays[p] = sorted(a for a, _ in json.loads((ROOT / p).read_text(encoding='utf-8'))['absolute'])
            except (OSError, ValueError, KeyError):
                self.replays[p] = None
        return self.replays[p]

    def claim(self, sites, label, lo, hi):
        for s in sites:
            if lo <= s < hi:
                self.claims.setdefault(s, label)

    def piece(self, lo, hi, label, info=True):
        self.pieces.append((lo, hi, label, info))

    # ------------------------------------------------------------------ owners
    def act1_body(self, f, act1):
        va, n = f['va'], f['size']
        key = f['proof_sources'][0].split('#', 1)[1]
        r = act1.get(key)
        label = 'act1-transfer-v1:' + ((r or {}).get('cfg_profile') or 'plain')
        self.piece(va, va + n, label)
        if r is None:
            self.notes['act1_receipt_missing'] += 1
            return
        base = int(key, 16)
        sites = [base + o for o, w, t, _ in r.get('patches', []) if w == 4 and self.dword(base + o) == int(t, 16)]
        if r.get('cfg_profile') == 'd7-import-thunk-v1' and self.E.read(base, 2) == b'\xff\x25' \
                and self.dword(base + 2) == r['editor_cell']:
            sites.append(base + 2)
        self.claim(sites, label, va, va + n)
        if va == base and n == r['size']:  # cross-check: the Act 1 game counterpart relocates the same offsets
            same = sorted(sites) == self.game_sites(hexint(r['game_va']), n, base)
            self.notes['act1_body_sites_equal_game' if same else 'act1_body_sites_differ_from_game'] += 1

    def carrier_rows(self, key):
        """Site-bearing rows of a pinned carrier receipt: list of (kind, lo, hi, sites | None, unit)."""
        cache_key = ('rows', key)
        if cache_key in self.receipts:
            return self.receipts[cache_key]
        d = self.receipt(key) or {}
        rel = key[len('recovery-editor/proofs/carrier/'):]
        c_replay = d.get('route') == 'c-omf-replay-editor-bases-v1'
        rows = []
        for j, f in enumerate(d.get('functions') if isinstance(d.get('functions'), list) else []):
            if not isinstance(f, dict) or f.get('status', 'proved') != 'proved' or not f.get('size'):
                continue
            lp = f.get('link_proof') if isinstance(f.get('link_proof'), dict) else {}
            eva = f.get('editor_va') or lp.get('native_va')
            if not eva:
                continue
            va = hexint(eva)
            unit = f.get('unit') or d.get('unit')
            if c_replay:
                v = self.verified.get(f'{rel}#functions#{j}', {})
                rows.append(('function:c-replay', va, va + f['size'],
                             self.replay_fields(v.get('why')) if v.get('result') == 'pass' else None, unit))
            elif isinstance(lp.get('patches'), list) or isinstance(f.get('patches'), list):
                # prove_body patches (link_proof.patches, or the same records at row level)
                pts = lp['patches'] if isinstance(lp.get('patches'), list) else f['patches']
                rows.append(('function:link_proof', va, va + f['size'],
                             [va + p['offset'] for p in pts if not p.get('relative') and p.get('width') == 4], unit))
            elif lp.get('cfg_profile') == 'd7-import-thunk-v1' and lp.get('native_cell'):
                ok = self.E.read(va, 2) == b'\xff\x25' and self.dword(va + 2) == lp['native_cell']
                rows.append(('function:import_thunk', va, va + f['size'], [va + 2] if ok else None, unit))
            elif isinstance(f.get('byte_proof'), dict) and f['byte_proof'].get('relocations') == 0 \
                    and f['byte_proof'].get('native_sha256') == f['byte_proof'].get('compiled_sha256'):
                rows.append(('function:byte_proof', va, va + f['size'], [], unit))  # identical, relocation-free
            else:
                rows.append(('function:' + ('byte_proof' if 'byte_proof' in f else 'no_link_proof'), va,
                             va + f['size'], None, unit))
        for i, x in enumerate(d.get('data') if isinstance(d.get('data'), list) else []):
            if not isinstance(x, dict) or not x.get('editor_va') or not x.get('size'):
                continue
            if self.verified.get(f'{rel}#{i}', {}).get('result') != 'pass':
                continue
            va = hexint(x['editor_va'])
            ptrs = x.get('pointers')
            rows.append(('data:' + str(x.get('kind')), va, va + x['size'],
                         [va + p[0] for p in ptrs] if isinstance(ptrs, list) else None, x.get('unit') or d.get('unit')))
        for i, x in enumerate((d.get('c_data_sections') or []) if c_replay else []):
            v = self.verified.get(f'{rel}#c_data_sections#{i}', {})
            if v.get('result') == 'pass':
                va = hexint(x['editor_va'])
                rows.append(('c_data', va, va + x['size'], self.replay_fields(v.get('why')), d.get('unit')))
        for unit, u in (d.get('unit_code') or {}).items():
            b = (u.get('block') if isinstance(u, dict) else None) or {}
            if isinstance(b, dict) and b.get('status') == 'proved' and 'editor_start' in b:
                rows.append(('block', b['editor_start'], b['editor_start'] + b['size'],
                             self.block_sites(key, u, b), unit))
        rows.sort(key=lambda r: r[1])
        self.receipts[cache_key] = rows
        return rows

    def block_sites(self, key, u, b):
        """Compiled relocation offsets of the unit block (proved equal to the editor's) from the persisted build
        whose block bytes hash to the receipt's compiled_sha256."""
        want = b.get('compiled_sha256')
        if not want:
            return None
        if self.dlls is None:
            self.dlls = {}
            self.block_hits = {}
        lo, n = u['start'], b['size']
        rel = key[len('recovery-editor/proofs/carrier/'):]
        group = rel.split('/')[0].split('.')[0]
        stem = Path(rel).stem.casefold().replace('-shared', '')
        if group not in self.dlls:
            self.dlls[group] = sorted((BUILDS / group).rglob('*.dll')) if (BUILDS / group).is_dir() else []
        # builds of the receipt's group only (bounded), the receipt's own unit folder first
        order = sorted(self.dlls[group], key=lambda p: (stem not in p.as_posix().casefold(), -p.stat().st_mtime))
        for p in order:
            try:
                pe = MiniPE(p.read_bytes())
            except (OSError, struct.error):
                continue
            blob = pe.read(lo, n)
            if blob is None or len(blob) != n or hashlib.sha256(blob).hexdigest() != want:
                continue
            i, j = bisect.bisect_left(pe.sites, lo), bisect.bisect_left(pe.sites, lo + n)
            cs = pe.sites[i:j]
            if len(cs) != b.get('relocations'):
                continue
            self.block_hits[key + '#' + str(lo)] = p.relative_to(ROOT).as_posix()
            return [s - lo + b['editor_start'] for s in cs]
        return None

    def carrier_piece(self, x, kinds):
        va, n = x['va'], x['size']
        key = x['proof_sources'][0]
        rows = [r for r in self.carrier_rows(key) if r[0].split(':')[0] in kinds and r[1] < va + n and va < r[2]]
        unit = next((r[4] for r in rows if r[4]), x.get('unit') or x.get('name') or '?')
        label = f"{x['route']}:{key.split('/carrier/')[-1]}:{unit}"
        info = bool(rows) and all(r[3] is not None for r in rows)
        self.piece(va, va + n, label, info)
        if not info:
            what = {r[0] for r in rows if r[3] is None} or {'no_matching_row'}
            for w in what:
                self.no_info[(x['route'], w)] += n
            self.no_info_pieces.append((va, va + n, x['route'] + '/' + '+'.join(sorted(what)), unit))
        for r in rows:
            if r[3] is not None:
                self.claim(r[3], label, va, va + n)

    # ------------------------------------------------------------------ main
    def run(self, funcs, data, sec_rows, extra_regions=()):
        self.no_info_pieces = []
        act1 = json.loads((ROOT / 'recovery-editor/proofs/act1-transfer-v1.json').read_text(encoding='utf-8'))['receipts']
        for f in funcs:
            if f['route'] == 'act1-transfer-v1':
                self.act1_body(f, act1)
            elif f['route'] == 'editor-carrier-v1':
                self.carrier_piece(f, ('function',))
            else:
                self.piece(f['va'], f['va'] + f['size'], 'function:' + f['route'], False)
                self.no_info[(f['route'], 'unknown_route')] += f['size']
        for x in data:
            va, n, route = x['va'], x['size'], x['route']
            if route == 'act1-data-transfer-v1':
                self.piece(va, va + n, route)
                self.claim(self.game_sites(x['game_va'], n, va), route, va, va + n)
            elif route in ('editor-literal-v1', 'act1-transfer-literal-v1'):
                self.piece(va, va + n, route + ':' + str(x.get('kind', 'ansistring')))   # proved reloc-free
            elif route == 'editor-carrier-data-v1':
                self.carrier_piece(x, ('data',))
            elif route == 'editor-c-replay-data-v1':
                self.carrier_piece(x, ('c_data',))
            elif route == 'editor-carrier-block-v1':
                self.carrier_piece(x, ('block',))
            else:
                self.piece(va, va + n, 'data:' + route, False)
                self.no_info[(route, 'unknown_route')] += n
        for r in sec_rows:
            va, n, route = hexint(r['editor_va']), r['size'], r['route']
            if r.get('status', 'byte-exact') != 'byte-exact':
                continue
            if route == 'act1-data-section-transfer-v1':
                self.piece(va, va + n, 'pe:' + route)
                self.claim(self.game_sites(hexint(r['game_va']), n, va), 'pe:' + route, va, va + n)
            elif route == 'pe-linker-tls-v1':
                self.piece(va, va + n, 'pe:' + route)
                self.claim([va + k for k in (0, 4, 8, 12)], 'pe:' + route, va, va + n)  # Start/End/Index/Callbacks
            else:
                self.piece(va, va + n, 'pe:' + route)   # headers, imports, exports, padding, .reloc: no site
        for name in extra_regions:
            s = self.E.sec[name]
            self.piece(s['va'], s['va'] + max(s['vsize'], s['rsize']), 'region:' + name)
        return self.compare()

    def compare(self):
        ps = sorted(self.pieces)
        starts = [p[0] for p in ps]
        overl = sum(1 for a, b in zip(ps, ps[1:]) if b[0] < a[1])

        def owner(s):
            i = bisect.bisect_right(starts, s) - 1
            return ps[i] if i >= 0 and s < ps[i][1] else None

        missing, unowned, extra = collections.Counter(), collections.Counter(), collections.Counter()
        missing_no_info, missing_list, unowned_list = collections.Counter(), [], []
        ni = sorted(self.no_info_pieces)
        ni_starts = [p[0] for p in ni]
        for s in sorted(self.esites):
            if s in self.claims:
                continue
            p = owner(s)
            if p is None:
                unowned[self.E.section_of(s)['name']] += 1
                if len(unowned_list) < 20:
                    unowned_list.append('%08X' % s)
                continue
            if not p[3]:
                i = bisect.bisect_right(ni_starts, s) - 1
                fmt = ni[i][2] if i >= 0 and s < ni[i][1] else p[2]
                missing_no_info[fmt] += 1
            else:
                missing[p[2]] += 1
                if len(missing_list) < 20:
                    missing_list.append(['%08X' % s, p[2]])
        for s, label in self.claims.items():
            if s not in self.esites:
                extra[label] += 1
        # unowned sites by catalog item (unit / kind) when the local catalog is there
        by_item = collections.Counter()
        cat = ROOT / '.local/ed2/catalog.json'
        if unowned and cat.exists():
            items = sorted((c['va'], c['va'] + c['size'], c.get('kind'), c.get('unit') or '?') for c in
                           json.loads(cat.read_text(encoding='utf-8'))['items'])
            cs = [c[0] for c in items]
            for s in self.esites:
                if s in self.claims or owner(s) is not None:
                    continue
                i = bisect.bisect_right(cs, s) - 1
                c = items[i] if i >= 0 and s < items[i][1] else None
                by_item['%s/%s' % (c[3], c[2]) if c else self.E.section_of(s)['name'] + '/not_in_catalog'] += 1
        self.unowned_by_item = by_item
        derived = set(self.claims) & self.esites
        by_route = collections.Counter(lbl.split(':')[0] for s, lbl in self.claims.items() if s in self.esites)
        unit_missing = collections.Counter()
        for lbl, c in list(missing.items()) + list(missing_no_info.items()):
            unit_missing[lbl] += c
        rep = dict(
            editor_sites=len(self.esites), derived_sites=len(self.claims), derived_in_editor=len(derived),
            complete=not (missing or missing_no_info or unowned or extra) and set(self.claims) == self.esites,
            derived_sha256=hashlib.sha256(json.dumps(sorted(self.claims)).encode()).hexdigest(),
            editor_sha256=hashlib.sha256(json.dumps(sorted(self.esites)).encode()).hexdigest(),
            missing_in_owned=sum(missing.values()), missing_in_owned_without_site_info=sum(missing_no_info.values()),
            in_unowned_bytes=sum(unowned.values()), derived_not_in_editor=sum(extra.values()),
            derived_by_route=dict(by_route.most_common()),
            missing_by_owner=dict(missing.most_common(40)),
            missing_without_site_info_by_format=dict(missing_no_info.most_common(40)),
            formats_without_site_info_bytes={f'{a}/{b}': v for (a, b), v in self.no_info.most_common()},
            unowned_by_section=dict(unowned), unowned_by_catalog_item=dict(by_item.most_common(40)),
            unowned_catalog_items=len(by_item), unowned_examples=unowned_list, missing_examples=missing_list,
            derived_not_in_editor_by_owner=dict(extra.most_common(20)),
            overlapping_pieces=overl, notes=dict(self.notes),
            block_builds_found=len(getattr(self, 'block_hits', {})))
        return rep


def from_files():
    led = json.loads(LEDGER.read_text(encoding='utf-8'))
    sec = json.loads(SECTIONS.read_text(encoding='utf-8')) if SECTIONS.exists() else {'regions': []}
    regions = json.loads((ROOT / 'recovery-editor/regions.json').read_text(encoding='utf-8'))['regions']
    return led['functions'], led['data'], sec['regions'], [r['name'] for r in regions]


def derive(funcs, data, sec_rows, extra_regions=('.rsrc',)):
    return Derivation().run(funcs, data, sec_rows, extra_regions)


def derived_table(D):
    """The .reloc table rendered from the derived sites (rule of tools/editor_pe_sections.py: page blocks, odd pad,
    TLS block of the pe_linker description last)."""
    import copy
    ps = D.ps
    desc = ps.load_desc()
    d2 = copy.deepcopy(desc)
    d2['variants'] = {ps.VARIANT: desc['variants'][ps.VARIANT]}
    d2['layout']['section_sizes']['.reloc'] = D.E.sec['.reloc']['vsize']
    img = ps.pe_linker.Image(d2, ps.VARIANT)
    rd = img.base + img.section('.rdata')['va']
    tls = {rd + k for k in (0, 4, 8, 12)}
    table = ps.reloc_table(img.base, set(D.claims) - tls, bytes(img.tls_relocation_block().data),
                           img.section('.rdata')['va'] & ~0xFFF)
    return table


def table_from_derived(D):
    return D.ps.sha(derived_table(D))


def gate(funcs, data, sec_rows, extra_regions=('.rsrc',)):
    """Ledger rule: .reloc is accepted when every editor site is derived by its owner, no derived site is absent
    from the editor table, the table rendered from the derived sites equals the verified rendering
    (sections.json row sha256) and that rendering is byte-exact. Returns (accepted, why, summary)."""
    D = Derivation()
    rep = D.run(funcs, data, sec_rows, extra_regions)
    row = next((r for r in sec_rows if r.get('route') == 'editor-reloc-from-sites-v1'), None)
    rendered_ok = bool(row) and row.get('status') == 'byte-exact'
    table_ok = None
    if rep['complete'] and rendered_ok:
        table_ok = table_from_derived(D) == row.get('sha256')
    summary = {k: rep[k] for k in ('editor_sites', 'derived_sites', 'derived_in_editor', 'missing_in_owned',
                                   'missing_in_owned_without_site_info', 'in_unowned_bytes', 'derived_not_in_editor',
                                   'derived_sha256', 'derived_by_route', 'unowned_by_section',
                                   'formats_without_site_info_bytes')}
    summary.update(rendered_byte_exact=rendered_ok, table_from_derived_equals_rendered=table_ok)
    accepted = bool(rep['complete'] and rendered_ok and table_ok)
    if accepted:
        why = 'derived from owners: %d sites' % rep['derived_sites']
    else:
        parts = []
        if rep['in_unowned_bytes']:
            parts.append('%d sites in unowned bytes (%s)' % (rep['in_unowned_bytes'], ', '.join(
                '%s %d' % kv for kv in sorted(rep['unowned_by_section'].items()))))
        if rep['missing_in_owned'] or rep['missing_in_owned_without_site_info']:
            parts.append('%d sites in owned bytes not derived' % (rep['missing_in_owned'] +
                                                                  rep['missing_in_owned_without_site_info']))
        if rep['derived_not_in_editor']:
            parts.append('%d derived sites absent from the editor table' % rep['derived_not_in_editor'])
        if not rendered_ok:
            parts.append('rendered .reloc not byte-exact')
        if table_ok is False:
            parts.append('table from derived sites differs from the rendering')
        why = '; '.join(parts) + '; derived %d of %d' % (rep['derived_in_editor'], rep['editor_sites'])
    return accepted, why, summary


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument('--json', default=str(REPORT))
    a = ap.parse_args()
    rep = derive(*from_files())
    Path(a.json).write_text(json.dumps(rep, indent=1), encoding='utf-8')
    print(json.dumps(rep, indent=1))


if __name__ == '__main__':
    main()
