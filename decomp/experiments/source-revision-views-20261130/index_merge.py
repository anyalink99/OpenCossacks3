"""index-merge-v1 ledger view for the frozen prior classifier (exe-inventory-20261116).

index-merge-v1 (owner decision 2026-11-30, rounds 261 and 262): a proved body owns the fixed-index entries wholly
inside its extent; the round lists them per row as `merges` in its selection.json and its proof.json counts their
bytes in the row's indexed_bytes. The ledger generator (decomp/toolchain/c3/source_coverage.py) still attributes to a
row only the chunks of the index entry at the row's own VA, so recovery/accepted.json declares the merged entries'
bytes as outside the index, while the frozen classifier counts every proved byte inside an index chunk as indexed
Pascal and requires the two to agree ('Indexed Pascal mismatch').

`ledger_view` is the ledger as index-merge-v1 accounts it, built only from checked facts: for every ledger row whose
proved ranges touch an index entry other than its own, (1) that set of entries equals the `merges` of the row in the
selection.json beside one of the row's proof reports, (2) every chunk of each merged entry lies wholly inside the
row's proved ranges, (3) no merged entry is an accepted VA of its own, and (4) the row's indexed ranges with the merged
chunks added have exactly the size the round's proof.json states as the row's indexed_bytes. Only those rows'
indexed_ranges and the derived source totals change; VA, ranges, proof sources and full_proved_bytes do not. The
frozen classifier then makes its unchanged checks against this view. Rows outside index-merge-v1 are untouched, so a
ledger that already agrees with the classifier gives an identical view.
"""
import bisect
import hashlib
import json

INDEX = 'decomp/reference/native_ranges.json'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def union(intervals):
    out = []
    for lo, hi in sorted(tuple(r) for r in intervals):
        if hi <= lo:
            continue
        if out and lo <= out[-1][1]:
            out[-1][1] = max(hi, out[-1][1])
        else:
            out.append([lo, hi])
    return out


def size(intervals):
    return sum(hi - lo for lo, hi in union(intervals))


def ledger_view(read, ledger_bytes):
    """(view ledger, summary); the view equals the ledger when no row owns merged index entries."""
    ledger = json.loads(ledger_bytes)
    index_bytes = read(INDEX)
    require(hashlib.sha256(index_bytes).hexdigest() == ledger['index_sha256'], 'Wrong fixed index')
    index = json.loads(index_bytes)['ranges']
    chunks = sorted((c['start'], c['end'], int(k)) for k, r in index.items() for c in r['chunks'])
    starts = [c[0] for c in chunks]
    accepted = {f['va'] for f in ledger['functions']}
    changed, added = [], 0
    functions = []
    for f in ledger['functions']:
        inner = set()
        for lo, hi in f['ranges']:
            at = max(0, bisect.bisect_right(starts, lo) - 1)
            while at < len(chunks) and chunks[at][0] < hi:
                start, end, owner = chunks[at]
                if end > lo and owner != f['va']:
                    inner.add(owner)
                at += 1
        if not inner:
            functions.append(f)
            continue
        merges, stated = set(), set()
        for source in f['proof_sources']:
            if not (source.startswith('decomp/experiments/') and source.endswith('/proof.json')):
                continue
            selection = json.loads(read(source[:-len('proof.json')] + 'selection.json'))
            rows = [item for item in selection if item['va'] == f['va'] and item.get('merges')]
            if not rows:
                continue
            item, = rows
            merges |= set(item['merges'])
            proof_row, = [row for row in json.loads(read(source))['functions'] if row['va'] == f['va']]
            stated.add(proof_row['indexed_bytes'])
        require(inner == merges and len(stated) == 1,
                f'{f["va"]:08X} overlaps index entries outside index-merge-v1: '
                + ', '.join(f'{k:08X}' for k in sorted(inner - merges)))
        merged = []
        for owner in sorted(inner):
            require(owner not in accepted, f'Merged entry {owner:08X} is also accepted on its own')
            for c in index[str(owner)]['chunks']:
                require(any(lo <= c['start'] and c['end'] <= hi for lo, hi in f['ranges']),
                        f'Merged entry {owner:08X} straddles {f["va"]:08X}')
                merged.append([c['start'], c['end']])
        indexed = union(f['indexed_ranges'] + merged)
        require(size(indexed) == stated.pop(), f'{f["va"]:08X} indexed bytes differ from its proof')
        added += size(indexed) - size(f['indexed_ranges'])
        changed.append(dict(va=f['va'], merges=sorted(inner), indexed_bytes=size(indexed)))
        functions.append(dict(f, indexed_ranges=indexed))
    if not changed:
        return ledger, dict(rows=0, bytes=0, changed=[])
    source = dict(ledger['source'])
    indexed = size([r for f in functions for r in f['indexed_ranges']])
    full = size([r for f in functions for r in f['ranges']])
    require(full == source['full_proved_bytes'] and indexed == source['indexed_bytes'] + added,
            'Merged index bytes are already counted elsewhere')
    source.update(indexed_bytes=indexed, outside_index_bytes=full - indexed,
                  unique_indexed_bodies=sum(1 for f in functions if f['indexed_ranges']),
                  byte_percentage=indexed * 100 / ledger['denominator']['indexed_bytes'])
    return dict(ledger, source=source, functions=functions), dict(rows=len(changed), bytes=added, changed=changed)
