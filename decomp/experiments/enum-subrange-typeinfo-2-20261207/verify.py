"""Enumeration subrange tails, version 2: witness, placements, native values, then the accepted replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): subranges.json, the probe, this family's code, the editor-type-declarations
   placements/producer/adapter/verifier, the accepted layer manifest and all its sources, DCC32 and its lib, NASM.
2. witness.py: the accepted declaring layer compiled with the probe; each description (ordinal type, bounds, parent
   enumeration, unit name) must equal the compiled subrange record.
3. Native: the subrange and its parent are placed tkEnumeration records (self cell holds cell + 4, kind, name),
   the parent name is unique among native tkEnumeration records.
4. Every field is computed from the description (declare.fields) and must equal the native bytes.
5. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/enum_subrange_typeinfo_2_33/,
   the manifest rows and proof.json.
"""
import argparse
from collections import Counter
import json
import re
import struct
import sys
from unittest.mock import patch

import physical
import witness


def native_checks(read, compiled):
    p = physical.producer
    declare = physical.declare
    image = read('decomp/game/cossacks.exe')
    p.require(p.digest(image) == json.loads(read('decomp/recovered/project.json'))['original_sha256'], 'Wrong game image')
    delta = declare.code_delta(read)
    described = json.loads(read(physical.EXP + 'subranges.json'))
    places = declare.places(read, set(described) | {d['base_type'] for d in described.values()})
    for key, d in described.items():
        p.require(key in compiled, 'No witness record: ' + key)
        p.require({k: d[k] for k in compiled[key]} == compiled[key], 'Description differs from the compiled record: ' + key)
        for k in (key, d['base_type']):
            p.require(k in places, 'Unplaced record ' + k)
            cell = places[k]['cell']
            name = k.split('.', 1)[1].encode('ascii')
            at = cell - delta
            p.require(struct.unpack_from('<I', image, at)[0] == cell + 4 and image[at + 4] == 3
                      and image[at + 5:at + 6 + len(name)] == bytes([len(name)]) + name, 'Placed record ' + k)
        pname = d['base_type'].split('.', 1)[1].encode('ascii')
        heads = [m.start() - 1 for m in re.finditer(re.escape(bytes([len(pname)]) + pname), image)
                 if image[m.start() - 1] == 3 and struct.unpack_from('<I', image, m.start() - 5)[0] == m.start() - 1 + delta]
        p.require(len(heads) == 1, 'Parent enumeration not unique: ' + d['base_type'])
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Declared value differs from native: ' + symbol)
        counts[role] += len(data)
    return counts


def main(install):
    p = physical.producer
    p.pins(p.read)
    compiled = witness.check(p.ROOT)
    counts = native_checks(p.read, compiled)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), roles=dict(counts), witness=compiled)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
