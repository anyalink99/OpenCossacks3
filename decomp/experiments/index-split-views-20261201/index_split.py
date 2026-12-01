"""Ledger view v2 for the frozen prior classifier (exe-inventory-20261116): index-merge-v1 and index-split-v1.

v1 (source-revision-views-20261130/index_merge.py, SHA-pinned and executed unchanged for its helpers) admits a ledger
row that touches a fixed-index entry other than its own only through the index-merge-v1 `merges` of its round's
selection.json. index-split-v1 (RULES4, owner decision 2026-11-30; decomp/toolchain/c3/d7_index_split.py, SHA-pinned
and executed for the rule itself) lets a row own the chunks of an entry E that lie wholly inside it (E listed in the
row's `splits`); the partner routine owns the rest. The ledger generator credits a row only with the chunks of its own
key, so a split row's chunks of a foreign entry are outside the index in recovery/accepted.json while the classifier
counts every proved byte inside an index chunk as indexed ('Indexed Pascal mismatch'), and v1 stops first:
'00405B18 overlaps index entries outside index-merge-v1: 00405B84'.

`ledger_view` is v1 with exactly one addition, built only from checked facts:

* A row is examined when its proved ranges touch an index entry other than its own (v1), or when its own entry has a
  chunk outside its ranges (only an index-split-v1 row may own part of its own entry). Any other row is untouched.
* Its round rows come from the selection.json beside each of its experiment proof reports: rows with `merges` or
  `splits`; the proof.json row of the same VA states indexed_bytes (one value over all reports) and size.
* A row without `splits` is an index-merge-v1 row and gets v1's checks and view unchanged (set of touched entries =
  `merges`; no merged entry accepted on its own; every merged chunk inside the proved ranges; indexed size = the
  proof's indexed_bytes). Its own entry must lie wholly inside it.
* A row with `splits` is an index-split-v1 row: its ledger ranges are the single extent [VA, VA + proof size); the
  rule's check_row on that extent must accept the listed `splits` and `merges` exactly (every chunk it overlaps lies
  wholly inside it, no straddle, the split entries are exactly the partly-owned ones, the merges exactly the wholly
  owned foreign ones); the touched foreign entries equal merges + (splits without its own key), and its own entry
  is listed as split exactly when part of it lies outside. The ledger's indexed_ranges of the row must be exactly its
  own entry's chunks inside the extent (the ledger generator's rule). Merges get v1's checks. Of a foreign split
  entry only the chunks wholly inside the extent are added to indexed_ranges. The indexed size must equal the proof's
  indexed_bytes.
* Over all split rows, the rule's coverage gives each chunk of every split entry at most one owner and refuses a
  chunk divided by an owner; chunks of a partner not (yet) accepted are reported as pending, never credited.
* As in v1, the view changes only indexed_ranges of these rows and the derived source totals; VA, ranges, proof
  sources and full_proved_bytes are unchanged, and the added bytes must not be counted elsewhere.

On a ledger without split rows the view and the (rows, bytes, changed) facts are exactly v1's (test_index_split.py).
"""
import bisect
import hashlib
import json
import types

MERGE_V1 = 'decomp/experiments/source-revision-views-20261130/index_merge.py'
MERGE_V1_SHA256 = '858d62cbe9708774c6969183eaba3aa3fd5d04cf9b92412fa50a62cdc75a1781'
RULE = 'decomp/toolchain/c3/d7_index_split.py'
RULE_SHA256 = '7e8720ee97bd6401d2e338107e059f589230066b82202a88431cab0cf7fa6d49'
PROFILE = 'index-split-v1'


def pinned(read, path, digest, name):
    """The module `path` executed from exactly the bytes `read` returns, refused unless they have SHA-256 `digest`."""
    data = read(path)
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError('Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = path
    exec(compile(data, path, 'exec'), module.__dict__)
    return module


def inside(chunk, lo, hi):
    return lo <= chunk['start'] and chunk['end'] <= hi


def ledger_view(read, ledger_bytes):
    """(view ledger, facts); the view equals v1's on a ledger without index-split-v1 rows."""
    v1 = pinned(read, MERGE_V1, MERGE_V1_SHA256, '_index_merge_v1')
    rule = pinned(read, RULE, RULE_SHA256, '_d7_index_split')
    require, union, size = v1.require, v1.union, v1.size
    ledger = json.loads(ledger_bytes)
    index_bytes = read(v1.INDEX)
    require(hashlib.sha256(index_bytes).hexdigest() == ledger['index_sha256'], 'Wrong fixed index')
    fixed = json.loads(index_bytes)
    index = fixed['ranges']
    chunks = sorted((c['start'], c['end'], int(k)) for k, r in index.items() for c in r['chunks'])
    starts = [c[0] for c in chunks]
    accepted = {f['va'] for f in ledger['functions']}
    changed, checked, split_rows, added = [], [], [], 0
    functions = []
    for f in ledger['functions']:
        va = f['va']
        inner = set()
        for lo, hi in f['ranges']:
            at = max(0, bisect.bisect_right(starts, lo) - 1)
            while at < len(chunks) and chunks[at][0] < hi:
                start, end, owner = chunks[at]
                if end > lo and owner != va:
                    inner.add(owner)
                at += 1
        own = index.get(str(va))
        own_out = own is not None and not all(any(inside(c, lo, hi) for lo, hi in f['ranges']) for c in own['chunks'])
        if not inner and not own_out:
            functions.append(f)
            continue
        merges, splits, stated, sizes = set(), set(), set(), set()
        for source in f['proof_sources']:
            if not (source.startswith('decomp/experiments/') and source.endswith('/proof.json')):
                continue
            selection = json.loads(read(source[:-len('proof.json')] + 'selection.json'))
            rows = [item for item in selection if item['va'] == va and (item.get('merges') or item.get('splits'))]
            if not rows:
                continue
            item, = rows
            merges |= set(item.get('merges') or ())
            splits |= set(item.get('splits') or ())
            proof_row, = [row for row in json.loads(read(source))['functions'] if row['va'] == va]
            stated.add(proof_row['indexed_bytes'])
            sizes.add(proof_row['size'])
        outside = sorted(inner - merges - (splits - {va}))
        require(not outside, f'{va:08X} overlaps index entries outside index-merge-v1 and {PROFILE}: '
                + ', '.join(f'{k:08X}' for k in outside))
        require(splits or not own_out, f'{va:08X} owns part of its own index entry outside {PROFILE}')
        require(len(stated) == 1, f'{va:08X}: its proof reports state no or different indexed bytes')
        merged = []
        if not splits:  # index-merge-v1 row: v1's checks
            require(inner == merges, f'{va:08X} lists merged entries it does not overlap')
            for owner in sorted(inner):
                require(owner not in accepted, f'Merged entry {owner:08X} is also accepted on its own')
                for c in index[str(owner)]['chunks']:
                    require(any(lo <= c['start'] and c['end'] <= hi for lo, hi in f['ranges']),
                            f'Merged entry {owner:08X} straddles {va:08X}')
                    merged.append([c['start'], c['end']])
            indexed = union(f['indexed_ranges'] + merged)
            require(size(indexed) == stated.pop(), f'{va:08X} indexed bytes differ from its proof')
            added += size(indexed) - size(f['indexed_ranges'])
            changed.append(dict(va=va, merges=sorted(inner), indexed_bytes=size(indexed)))
            functions.append(dict(f, indexed_ranges=indexed))
            continue
        # index-split-v1 row
        require(len(sizes) == 1, f'{va:08X}: its proof reports state different sizes')
        extent = sizes.pop()
        lo, hi = va, va + extent
        require([list(r) for r in f['ranges']] == [[lo, hi]],
                f'{va:08X}: {PROFILE} row is not the one extent of its proof')
        require(not merges & splits, f'{va:08X} lists an entry both as merged and as split')
        parts = rule.check_row(fixed, va, extent, sorted(splits), sorted(merges))
        require(inner == merges | (splits - {va}) and own_out == (va in splits),
                f'{va:08X}: overlapped entries differ from its merges and splits')
        own_inside = [[c['start'], c['end']] for c in (own['chunks'] if own else ()) if inside(c, lo, hi)]
        require(union(f['indexed_ranges']) == union(own_inside),
                f'{va:08X}: indexed ranges are not its own chunks inside the row')
        for owner in sorted(merges):
            require(owner not in accepted, f'Merged entry {owner:08X} is also accepted on its own')
            for c in index[str(owner)]['chunks']:
                require(inside(c, lo, hi), f'Merged entry {owner:08X} straddles {va:08X}')
                merged.append([c['start'], c['end']])
        for owner in sorted(splits):
            entry = index[str(owner)]['chunks']
            part = [[c['start'], c['end']] for c in entry if inside(c, lo, hi)]
            require(part and size(part) == parts[owner] and len(part) < len(entry),
                    f'Split entry {owner:08X} is not partly inside {va:08X}')
            if owner != va:
                merged += part
        indexed = union(f['indexed_ranges'] + merged)
        require(size(indexed) == stated.pop(), f'{va:08X} indexed bytes differ from its proof')
        split_rows.append((va, extent, va))
        row = dict(va=va, merges=sorted(merges), splits=sorted(splits), indexed_bytes=size(indexed))
        if indexed == union(f['indexed_ranges']):
            checked.append(row)
            functions.append(f)
        else:
            added += size(indexed) - size(f['indexed_ranges'])
            changed.append(row)
            functions.append(dict(f, indexed_ranges=indexed))
    coverage = rule.coverage(fixed, split_rows)
    entries = {f'{k:08X}': [dict(start=p['start'], end=p['end'],
                                 owner=None if p['owner'] is None else f'{p["owner"]:08X}') for p in parts]
               for k, parts in coverage.items()}
    pending = sum(p['end'] - p['start'] for parts in coverage.values() for p in parts if p['owner'] is None)
    split_facts = dict(rows=len(split_rows), unchanged=checked, entries=entries, pending_bytes=pending)
    if not changed:
        return ledger, dict(rows=0, bytes=0, changed=[], splits=split_facts)
    source = dict(ledger['source'])
    indexed = size([r for f in functions for r in f['indexed_ranges']])
    full = size([r for f in functions for r in f['ranges']])
    require(full == source['full_proved_bytes'] and indexed == source['indexed_bytes'] + added,
            'Merged index bytes are already counted elsewhere')
    source.update(indexed_bytes=indexed, outside_index_bytes=full - indexed,
                  unique_indexed_bodies=sum(1 for f in functions if f['indexed_ranges']),
                  byte_percentage=indexed * 100 / ledger['denominator']['indexed_bytes'])
    return (dict(ledger, source=source, functions=functions),
            dict(rows=len(changed), bytes=added, changed=changed, splits=split_facts))
