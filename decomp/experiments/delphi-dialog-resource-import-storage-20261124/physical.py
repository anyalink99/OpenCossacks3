"""Produce the typed Dialogs table while preserving the surrounding assembly."""
import hashlib
import json
from pathlib import PurePosixPath
import re
import struct

MODULE = 'delphi-dialog-resource-import-storage-20261124'
REPORT = f'decomp/experiments/{MODULE}/proof.json'
PREFIX = 'decomp/recovered/'
TAG = 'resource_import_table_proof'
OPAQUE = re.compile(rb'^opaque (0x[0-9a-f]+), (0x[0-9a-f]+), (0x[0-9a-f]+)(\r?)$', re.M)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def payload_and_source(table):
    groups = table['arrays']
    bindings = {name: item['native_base'] for name, item in groups.items()}
    rows = table['records']
    assert table['size'] == 4 + 12*len(rows) == 184
    order = [(group, index) for group in ('ButtonCaptions', 'Captions')
             for index in reversed(range(len(groups[group]['resources'])))
             if groups[group]['resources'][index] is not None]
    assert [(r['array'], r['index']) for r in rows] == order
    payload = bytearray(struct.pack('<I', len(rows)))
    fields = [str(len(rows))]
    for row in rows:
        group, index = row['array'], row['index']
        label = groups[group]['resources'][index]
        assert re.fullmatch(r'SMsgDlg\w+', label)
        assert row['addend'] == 0
        cell = 'dlg_' + label
        assert bindings.setdefault(cell, row['native_import']) == row['native_import']
        fields.extend([f'{group} + {4*index}', cell, str(row['addend'])])
        payload.extend(struct.pack('<III', bindings[group] + 4*index, bindings[cell], row['addend']))
    return bytes(payload), bindings, fields


def span_source(bindings, fields, lo, hi):
    names = [f'{label} equ 0x{addr:08x}' for label, addr in bindings.items()]
    statements = []
    for offset, expression in enumerate(fields):
        start, end = max(lo,offset*4), min(hi,offset*4+4)
        if start >= end:
            continue
        if end-start == 4:
            statements.append(f'    dd {expression}')
        else:
            for index in range(start-offset*4,end-offset*4):
                statements.append(f'    db (({expression}) >> {index*8}) & 255')
    return [*names, '; Dialogs resource imports', *statements]


def produce(previous, text, table):
    assert digest(text) == previous['source_sha256']
    delta = table['va'] - previous['va']
    lo = max(0,delta)
    hi = min(previous['size'],delta+table['size'])
    assert 0 <= lo < hi <= previous['size']
    selected = []
    for match in OPAQUE.finditer(text):
        start, absolute, size = [int(x,16) for x in match.groups()[:3]]
        if start < hi and lo < start+size:
            assert start <= lo and hi <= start+size and absolute == previous['file_offset']+start
            selected.append((match, start, start+size))
    (match, start, end), = selected
    payload, bindings, fields = payload_and_source(table)
    assert digest(payload) == table['sha256']
    lines = span_source(bindings,fields,lo-delta,hi-delta)
    def retained(a, b):
        return f"opaque {a:#x}, {previous['file_offset']+a:#x}, {b-a:#x}"
    if start < lo:
        lines.insert(0, retained(start,lo))
    if hi < end:
        lines.append(retained(hi,end))
    new_text = text[:match.start()] + (b'\r\n' if match[4] else b'\n').join(
        line.encode('ascii') for line in lines) + match[4] + text[match.end():]
    path = PurePosixPath(previous['source'])
    row = dict(previous, source=str(path.with_name(path.stem+'_dialog_resources.asm')),
               source_sha256=digest(new_text), **{TAG:MODULE})
    return row, new_text, payload[lo-delta:hi-delta]


def checked(read, manifest):
    proof = json.loads(read(REPORT))
    for path, expected in proof['inputs'].items():
        assert digest(read(path)) == expected, path
    earlier = proof['previous_chunks']
    expected = [produce(old, read(PREFIX+old['source']), proof['table']) for old in earlier]
    installed = [r for r in manifest['chunks'] if r.get(TAG)==MODULE]
    assert installed == [row for row,_,_ in expected]
    assert all(read(PREFIX+row['source']) == text for row,text,_ in expected)
    payload = b''.join(data for _,_,data in expected)
    assert digest(payload) == proof['table']['sha256']
    return proof, earlier, installed, payload


def prior_manifest(read, manifest):
    _, earlier, installed, _ = checked(read, manifest)
    replacements = {new['source']:old for old,new in zip(earlier,installed,strict=True)}
    return dict(manifest,chunks=[replacements.get(r['source'],r) for r in manifest['chunks']])


def owners(read, manifest, blob):
    proof, earlier, _, payload = checked(read, manifest)
    assert digest(blob) == proof['baseline_sha256']
    va = proof['table']['va']
    first = earlier[0]
    start = first['file_offset'] + va-first['va']
    assert blob[start:start+len(payload)] == payload
    return [dict(kind='source_owned_data',va=va,file_offset=start,size=len(payload),
                 symbol='Dialogs resource imports', source=PREFIX+proof['table']['source'],
                 route='mixed build', evidence=REPORT)]
