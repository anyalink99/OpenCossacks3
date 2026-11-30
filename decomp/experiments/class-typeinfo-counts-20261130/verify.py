"""TypeInfo PropCount / ParentInfo from the version 2 declaration list: native binding checks, then replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): the predecessor declaration lists, placements, kinds, model, producer,
   adapter and verifier, System.pas, this batch's files.
2. The TObject binding of placements-v2.json is checked structurally against the image: its self cell
   holds the record address, the record is the only tkClass record named TObject of unit System, its
   ClassType is the bound VMT and that VMT's self pointer (VMT-76) holds it, ParentInfo is nil.
3. Every selected field is computed by the accepted model from the declarations (declare.fields): a
   PropCount needs a declared root and no redeclared property in the chain; a ParentInfo needs a placed
   ancestor. Each value must equal the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin,
   reassembles each affected chunk with the pinned NASM and requires the native chunk; --install writes
   the chunks under decomp/recovered/class_typeinfo_counts_30/, the manifest rows and proof.json.
"""
import argparse
from collections import Counter
import json
import re
import struct
import sys
from unittest.mock import patch

import physical


def native_checks(read):
    p = physical.producer
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    lo, hi = code['raw_offset'], code['raw_offset'] + code['raw_size']
    place = json.loads(read(physical.EXP + 'placements-v2.json'))['tkClass.TObject']
    u32 = lambda va: struct.unpack_from('<I', image, va - delta)[0]
    records = [m.start() for m in re.finditer(rb'\x07\x07TObject', image[lo:hi])]
    records = [lo + k for k in records if struct.unpack_from('<I', image, lo + k - 4)[0] == lo + k + delta]
    p.require(len(records) == 1 and records[0] + delta == place['cell'] + 4, 'TObject TypeInfo binding')
    r = records[0]
    vmt, parent = struct.unpack_from('<II', image, r + 9)
    p.require(vmt == place['vmt'] and u32(vmt - 76) == vmt and parent == 0, 'TObject VMT binding')
    p.require(image[r + 19:r + 26] == b'\x06System', 'TObject unit')
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Declared value differs from native: ' + symbol)
        counts[role] += len(data)
    return counts


def main(install):
    p = physical.producer
    p.pins(p.read)
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), roles=dict(counts))))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
