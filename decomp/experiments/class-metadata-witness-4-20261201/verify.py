"""Check every witness field against the native class records, then replay each complete affected NASM chunk.

Fourth route (class-metadata-witness-4-20261201): a copy of the third route's verify.py; only the experiment directory differs
(the IDR segment unit rule lives in discover.py, which selects; this verifier recomputes and replays as before).


The witness fields are recomputed from a fresh DCC32 compile of every group (witness.fields). Independently of the
selection, the native side is re-checked: each class row resolves to the unique delphi_metadata VMT whose parent
chain and self cell match, each emitted value equals the native bytes, and each bound pointer carries a PE HIGHLOW
record and has the declared structural relation in the native image. The accepted type-declaration verifier then
inverts all selected bytes, reassembles the affected chunks and (with --install) installs them.
"""
import argparse
from collections import Counter
import json
import sys
from unittest.mock import patch

import physical

W = physical.witness


def native_checks(read):
    manifest = json.loads(read('decomp/recovered/project.json'))
    native = W.Image(read('decomp/game/cossacks.exe'))
    W.require(W.sha256(native.data).hexdigest() == manifest['original_sha256'], 'Wrong game image')
    meta = json.loads(read('decomp/reference/delphi_metadata.json'))
    vmts = {}
    for c in meta['classes']:
        if native.u32(c['vmt'] - 76) == c['vmt']:
            vmts.setdefault(c['name'], []).append(c['vmt'])
    cells = native.typeinfo_cells()
    bindings = json.loads(read(W.EXP + 'bindings.json'))
    entries = W.fields(read)
    rows = {r[0]: r for r in json.loads(read(W.EXP + 'selection.json'))}
    counts = Counter()
    for off, symbol, role, data, asm in entries:
        _, size, _, cls, _ = rows[off]
        va = off + native.delta
        W.require(native.data[off:off + size] == data, 'Witness value differs from native: ' + symbol)
        name = cls.split('.', 1)[1]
        if role.startswith('enum.'):
            ti, = cells[(3, name)]
            fields = {r: a for a, _, r in native.record(ti)}
            W.require(fields[role[5:]] == va, 'Enum field placement: ' + symbol)
        else:
            candidates = [v for v in vmts.get(name, ()) if va in (v - 40, v - 72, native.u32(v - 44))
                          or (native.u32(v - 60) and va in {a for a, _, _ in native.record(native.u32(v - 60))})
                          or (native.u32(v - 64) and va in {a for a, _, _ in native.record(native.u32(v - 64)) or ()})]
            W.require(len(candidates) == 1, 'Class field placement: ' + symbol)
        if role in W.POINTER_ROLES or role.startswith('init.field_type#'):
            target = bindings[str(off)]['target']
            W.require(va in native.reloc and native.u32(va) == target, 'Native pointer binding: ' + symbol)
            if role == 'ti.class_type':
                W.require(native.u32(target - 76) == target and native.sstr(native.u32(target - 44)) == name, 'ClassType')
            elif role == 'ti.parent_info':
                v, = candidates
                W.require(native.u32(target) == native.u32(native.parent(v) - 60), 'ParentInfo')
            elif role == 'enum.base_type':
                W.require(native.u32(target) == ti, 'BaseType')
            elif role.startswith('init.field_type#'):
                ref = W.type_ref(native, target)
                W.require(ref and native.u32(target) == target + 4 and cells.get(ref) == [target + 4]
                          and bindings[str(off)]['item'] == 'TypeInfo cell of ' + ref[1], 'InitTable TypeInfo cell')
        counts[role.split('.')[0] if '.' in role else role] += size
    return counts


def main(install):
    counts = native_checks(physical.producer.read)
    with patch.dict(sys.modules, {'producer': physical.producer, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(witness_bytes=sum(counts.values()), parts=dict(counts))))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
