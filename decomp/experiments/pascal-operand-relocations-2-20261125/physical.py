"""Ownership of the second Pascal operand relocation selection.

`prior_manifest` points the .reloc chunk row back at the original composed assembly,
which the earlier relocation proofs check by hash. `owners` re-derives every selected
word from the accepted Pascal link proofs with the frozen 2026-11-24 derivation, checks
that the new assembly is exactly the original with those words composed in, and that
the native image holds each word.
"""
import importlib.util
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('_relocations2_compose', HERE / 'compose.py')
c = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c)
require = c.require


def prior_manifest(read, manifest):
    proof = json.loads(read(c.BASE + 'proof.json'))
    rows, seen = [], 0
    for row in manifest['chunks']:
        if row.get(c.TAG) == c.MODULE:
            require(row['source'] == c.NEW_ASM and row['source_sha256'] == proof['new_source_sha256'],
                    'Different composed relocation row')
            before = {k: v for k, v in row.items() if k != c.TAG}
            before.update(source=c.OLD_ASM, source_sha256=proof['old_source_sha256'])
            require(c.row_hash(before) == proof['prior_row_sha256'], 'Changed predecessor relocation row')
            rows.append(before)
            seen += 1
        else:
            rows.append(row)
    require(seen == 1, 'Missing composed relocation row')
    return dict(manifest, chunks=rows)


def owners(read, manifest, blob):
    base = c.BASE
    for name in ('compose.py', 'physical.py', 'generate.py'):
        read(base + name)
    proof = json.loads(read(base + 'proof.json'))
    rows = json.loads(read(base + 'selection.json'))
    ops = c.operands()
    read(c.OPS + 'operands.py')
    ledger = json.loads(read('recovery/accepted.json'))
    derived = ops.source_fields(manifest, ledger, rows)
    for key in ('fields_sha256', 'functions', 'field_kinds', 'physical_bytes', 'selection_sha256', 'native_sha256'):
        require(derived[key] == proof[key], 'Pascal operand derivation differs: ' + key)
    require(c.digest(blob) == proof['native_sha256'], 'Different native image')
    chunk, = [r for r in manifest['chunks'] if r.get(c.TAG) == c.MODULE]
    old = read('decomp/recovered/' + c.OLD_ASM)
    new = read('decomp/recovered/' + c.NEW_ASM)
    require(c.digest(old) == proof['old_source_sha256'] and c.digest(new) == proof['new_source_sha256'], 'Assembly hash')
    data_rows = json.loads(read(base + 'data-selection.json'))
    require(c.digest(read(base + 'data-selection.json')) == proof['data_selection_sha256'] and
            len(data_rows) == proof['data_words'], 'Different data selection')
    c_rows = json.loads(read(base + 'c-selection.json'))
    require(c.digest(read(base + 'c-selection.json')) == proof['c_selection_sha256'] and
            len(c_rows) == proof['c_words'], 'Different C selection')
    require(c.compose(old.decode('ascii'), chunk['file_offset'], rows, data_rows + c_rows).encode('ascii') == new,
            'Composed assembly differs from the selection')
    earlier = {row[0] for row in json.loads(read(c.OPS + 'selection.json'))}
    output = []
    image_base = manifest['image_base']
    sections = sorted((s['va'], s['va'] + s['virtual_size'], s['raw_offset']) for s in manifest['sections'])
    limit = max(end for _, end, _ in sections)
    for offset, field in data_rows:
        require(offset not in earlier, 'Word already owned by the earlier selection')
        word = 0x3000 | (field & 4095)
        require(blob[offset:offset + 2] == word.to_bytes(2, 'little'), 'Different data HIGHLOW')
        located = [raw + field - va for va, end, raw in sections if va <= field and field + 4 <= end]
        require(len(located) == 1, 'Relocated field outside the image sections')
        value = int.from_bytes(blob[located[0]:located[0] + 4], 'little')
        require(image_base <= value < limit, 'Relocated field does not hold an image address')
        output.append(dict(kind='source_owned_data', file_offset=offset, size=2,
                           va=chunk['va'] + offset - chunk['file_offset'],
                           source='decomp/recovered/' + c.NEW_ASM, evidence=base + 'proof.json', route='mixed build',
                           symbol=f'data field {field:#x} relocation'))
    for offset, owner, delta in rows:
        require(offset not in earlier, 'Word already owned by the earlier selection')
        word = 0x3000 | ((owner + delta) & 4095)
        require(blob[offset:offset + 2] == word.to_bytes(2, 'little'), 'Different HIGHLOW')
        output.append(dict(kind='source_owned_data', file_offset=offset, size=2,
                           va=chunk['va'] + offset - chunk['file_offset'],
                           source='decomp/recovered/' + c.NEW_ASM, evidence=base + 'proof.json', route='mixed build',
                           symbol=f'Pascal {owner:#x} + {delta} relocation'))
    c_bodies = sorted((f['va'], f['va'] + f['size']) for layer in manifest['pascal_layers']
                      if layer.get('origin') == 'recovered_c' for f in layer['functions'])
    for offset, site in c_rows:
        require(offset not in earlier, 'Word already owned by the earlier selection')
        require(any(lo <= site and site + 4 <= hi for lo, hi in c_bodies), 'C fixup site outside the installed C bodies')
        word = 0x3000 | (site & 4095)
        require(blob[offset:offset + 2] == word.to_bytes(2, 'little'), 'Different C HIGHLOW')
        output.append(dict(kind='source_owned_data', file_offset=offset, size=2,
                           va=chunk['va'] + offset - chunk['file_offset'],
                           source='decomp/recovered/' + c.NEW_ASM, evidence=base + 'proof.json', route='mixed build',
                           symbol=f'C absolute fixup {site:#x} relocation'))
    require(len(output) * 2 == proof['physical_bytes'] + 2 * (proof['data_words'] + proof['c_words']), 'Owned byte count')
    return output
