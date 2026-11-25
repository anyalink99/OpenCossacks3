"""Freeze the fourth relocation selection and compose it onto the .reloc chunk row.

Usage: python generate.py INVENTORY_DIR
INVENTORY_DIR holds physical-ranges.csv of the installed tree
(decomp/experiments/native-index-audit-20261116/physical/inventory.py --output INVENTORY_DIR).

Code words: the frozen 2026-11-24 derivation (`generate`) over the accepted Pascal link proofs,
minus every word of the two earlier selections. Data words: each unowned PE HIGHLOW entry whose
relocated four-byte field lies wholly inside one range built by a source data route and holds an
image address (the rule of the second selection, applied to the data installed since).
"""
import bisect
import csv
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import compose as c


def reloc_entries(manifest, native):
    """(word file offset, field va) for every HIGHLOW entry of the native .reloc section."""
    section, = [s for s in manifest['sections'] if s['name'] == '.reloc']
    at, end, out = section['raw_offset'], section['raw_offset'] + section['virtual_size'], []
    while at + 8 <= end:
        page, size = int.from_bytes(native[at:at + 4], 'little'), int.from_bytes(native[at + 4:at + 8], 'little')
        if size < 8:
            break
        for word in range(at + 8, at + size, 2):
            entry = int.from_bytes(native[word:word + 2], 'little')
            if entry >> 12 == 3:
                out.append((word, manifest['image_base'] + page + (entry & 0xfff)))
        at += size
    return out


def data_words(manifest, native, directory, taken):
    rows = list(csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')))
    spans = [(int(r['file_start'], 16), int(r['file_end'], 16), r['source_availability']) for r in rows]
    starts = [s for s, _, _ in spans]
    sections = [(s['va'], s['va'] + s['virtual_size'], s['raw_offset']) for s in manifest['sections']]
    limit = max(end for _, end, _ in sections)
    found = []
    for word, field in reloc_entries(manifest, native):
        if word in taken:
            continue
        wlo, whi, wkind = spans[bisect.bisect_right(starts, word) - 1]
        if wkind != 'no_accepted_pascal' or word + 2 > whi:
            continue
        located = [raw + field - va for va, end, raw in sections if va <= field and field + 4 <= end]
        if len(located) != 1:
            continue
        lo, hi, kind = spans[bisect.bisect_right(starts, located[0]) - 1]
        value = int.from_bytes(native[located[0]:located[0] + 4], 'little')
        if kind == 'source_owned_data' and lo <= located[0] and located[0] + 4 <= hi and \
                manifest['image_base'] <= value < limit:
            found.append([word, field])
    return found


def unowned_words(directory):
    words = set()
    for r in csv.DictReader(open(Path(directory) / 'physical-ranges.csv', encoding='utf-8-sig')):
        if r['source_availability'] == 'no_accepted_pascal':
            words.update(range(int(r['file_start'], 16), int(r['file_end'], 16) - 1))
    return words


def main(directory):
    project = c.ROOT / 'decomp/recovered/project.json'
    manifest = json.loads(project.read_bytes())
    ledger = json.loads((c.ROOT / 'recovery/accepted.json').read_bytes())
    native = (c.ROOT / 'decomp/game/cossacks.exe').read_bytes()
    ops = c.operands()
    old = c.earlier(lambda p: (c.ROOT / p).read_bytes())
    rows = [row for row in ops.generate(manifest, ledger, native) if row[0] not in old]
    unowned = unowned_words(directory)
    rows = [row for row in rows if row[0] in unowned]  # words a later route (the TX64 registry) already owns stay theirs
    chunk, = [r for r in manifest['chunks'] if r['source'] == c.OLD_ASM]
    require_prior = c.row_hash(chunk)
    rec = c.ROOT / 'decomp/recovered'
    text = (rec / c.OLD_ASM).read_bytes().decode('ascii').replace('\r\n', '\n')
    data_rows = sorted(data_words(manifest, native, directory, old | {row[0] for row in rows}))
    new = c.compose(text, chunk['file_offset'], rows, data_rows).encode('ascii')
    (rec / c.NEW_ASM).parent.mkdir(exist_ok=True)
    (rec / c.NEW_ASM).write_bytes(new)
    proof = ops.source_fields(manifest, ledger, rows)
    proof.update(module=c.MODULE, prior_row_sha256=require_prior, old_source_sha256=chunk['source_sha256'],
                 new_source_sha256=c.digest(new), chunk_file_offset=chunk['file_offset'])
    (c.ROOT / c.BASE / 'selection.json').write_bytes(ops.encoded(rows))
    (c.ROOT / c.BASE / 'data-selection.json').write_bytes(ops.encoded(data_rows))
    proof.update(data_words=len(data_rows), data_selection_sha256=c.digest(ops.encoded(data_rows)))
    (c.ROOT / c.BASE / 'proof.json').write_bytes((json.dumps(proof, indent=1, sort_keys=True) + '\n').encode())
    chunk.update(source=c.NEW_ASM, source_sha256=c.digest(new))
    chunk[c.TAG] = c.MODULE
    project.write_bytes(json.dumps(manifest, ensure_ascii=False, indent=2).encode('utf-8') + b'\n')
    print(len(rows), 'code words', proof['functions'], 'functions;', len(data_rows), 'data words;',
          (len(rows) + len(data_rows)) * 2, 'bytes')


if __name__ == '__main__':
    main(sys.argv[1])
