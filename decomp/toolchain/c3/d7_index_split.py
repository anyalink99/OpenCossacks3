"""Version 1 rule of fixed-index entries jointly owned by distinct proved routines: index-split-v1 (RULES4,
owner-approved prover rules of 2026-11-30 and the index-merge decision; the frozen native_ranges.json is unchanged).

The frozen index glued the head (or the whole body) of a neighbouring routine onto some entries as their first chunk.
Three entries are each covered exactly by two strictly proved routines with their own MAP symbols:

* 00405B84 = System.WStrError 00405B18 (chunk 00405B18..00405B1F; 8-byte row with its dead end-RET) + System._WStrAsg
  00405B84 (chunk 00405B84..00405BA8), Delphi 7.1;
* 0040E0B8 = SysUtils.CvtIntW 0040C6F8 (chunk 0040C6F8..0040C714, plus the whole entry 0040C714 by index-merge-v1) +
  SysUtils.WideFormatBuf 0040DF78 (chunks 0040E0B8..0040E0DF and 0040E123..0040E310, plus its own entry);
* 00409D48 = FreeLargeBlock 00409854 (chunk 00409854..004098EB) + FastFreeMem 00409D48 (its other eight chunks).

Each alone is refused today (pack: `index entry ... straddles the extent of ...`; round build: the row's own entry has a
chunk outside the row). A row of a round may own part of an index entry E (E is listed in the row's `splits`) when:

1. E has at least two chunks; the row overlaps some of them and every chunk it overlaps lies wholly inside the row
   (a chunk is never divided); the row does not contain every chunk of E (that is the row's own entry or an
   index-merge-v1 merge, unchanged rules);
2. every other entry the row overlaps is the row's own entry (key = row VA) with all chunks inside, an index-merge-v1
   merge (all chunks inside), or another listed split entry;
3. the parts of E outside the row are owned by other rows only under the same rule (each such row is its own proved
   routine with its own MAP symbol; installed intervals never overlap, so no byte has two owners). Partners may be
   installed by different rounds (a round holds rows of one proof profile; the three pairs above mix profiles); between
   those rounds E is partly owned, and `coverage` reports which chunks are owned, by whom, and which are pending.

Credit: a row's `indexed_bytes` counts the chunks of every entry inside it (own, merges, split parts). The ledger is
unchanged: its indexed sub-total credits a VA only with the chunks of its own key (as for index-merge-v1); every byte
is credited once through the proved ranges (the physical inventory metric). Claims: a row whose own entry is split
claims its extent as a range (`--range`), never the whole entry (`--va`), so the partner's chunk stays claimable.
"""
PROFILE = 'index-split-v1'


class SplitRefused(ValueError):
    pass


def _require(condition, message):
    if not condition:
        raise SplitRefused(message)


def _inside(c, lo, hi):
    return lo <= c['start'] and c['end'] <= hi


def _overlaps(c, lo, hi):
    return c['start'] < hi and lo < c['end']


def classify(index, va, size):
    """{entry key: 'own' | 'merge' | 'split'} for every fixed-index entry overlapping [va, va+size); raises SplitRefused
    for an entry with a chunk that the extent divides (a straddle)."""
    lo, hi = va, va + size
    out = {}
    for k, r in index['ranges'].items():
        chunks = r['chunks']
        hit = [c for c in chunks if _overlaps(c, lo, hi)]
        if not hit:
            continue
        _require(all(_inside(c, lo, hi) for c in hit), f'index entry {int(k):08X} straddles the extent of {va:08X}')
        if all(_inside(c, lo, hi) for c in chunks):
            out[int(k)] = 'own' if int(k) == va else 'merge'
        else:
            _require(len(chunks) >= 2, f'index entry {int(k):08X} has one chunk')
            out[int(k)] = 'split'
    return out


def splits(index, va, size):
    """The entries a row of extent [va, va+size) owns only in part (sorted keys)."""
    return sorted(k for k, kind in classify(index, va, size).items() if kind == 'split')


def check_row(index, va, size, listed, merges=()):
    """The index-split-v1 check of one row against its listed split entries; returns {entry key: bytes of its chunks
    inside the row} for the split entries."""
    kinds = classify(index, va, size)
    found = sorted(k for k, kind in kinds.items() if kind == 'split')
    _require(sorted(listed) == found, f'{va:08X}: split entries {sorted(listed)} differ from the overlapped {found}')
    _require(sorted(k for k, kind in kinds.items() if kind == 'merge') == sorted(merges),
             f'{va:08X}: merged entries differ from the listed merges')
    lo, hi = va, va + size
    return {k: sum(c['end'] - c['start'] for c in index['ranges'][str(k)]['chunks'] if _inside(c, lo, hi)) for k in found}


def own_chunks(index, va, size):
    """The chunks of the row's own entry (key = va) inside the row, in order (the row's own part of a split entry)."""
    r = index['ranges'].get(str(va))
    if r is None:
        return []
    return [dict(c) for c in r['chunks'] if _inside(c, va, va + size)]


def coverage(index, rows, installed=()):
    """Joint ownership of every split entry overlapped by `rows` ((va, size, name) of this round) and `installed`
    ((va, size, owner) of accepted rows): {entry: [{chunk, owner}...]} with owner None for a pending chunk."""
    entries = set()
    for va, size, _ in rows:
        entries.update(splits(index, va, size))
    out = {}
    for k in sorted(entries):
        parts = []
        for c in index['ranges'][str(k)]['chunks']:
            owner = [name for va, size, name in [*rows, *installed] if _inside(c, va, va + size)]
            _require(len(owner) <= 1, f'chunk {c["start"]:08X} of {k:08X} has two owners')
            _require(owner or not any(_overlaps(c, va, va + size) for va, size, _ in [*rows, *installed]),
                     f'chunk {c["start"]:08X} of {k:08X} divided by an owner')
            parts.append(dict(start=c['start'], end=c['end'], owner=owner[0] if owner else None))
        out[k] = parts
    return out
