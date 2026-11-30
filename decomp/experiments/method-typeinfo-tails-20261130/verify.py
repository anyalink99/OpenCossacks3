"""tkMethod tails of the declared signatures: witness, System cell bindings, native values, then the accepted replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): the signature declarations, selection and bindings, the class placements, the
   TObject placement of class-typeinfo-counts-20261130, the accepted producer/adapter/verifier, DCC32 and the
   System/SysInit DCUs, NASM.
2. witness.py: a fresh DCC32 compile shows the tail layout (ResultTypeRef, TCallConv 0, ParamTypeRefs) and that
   each reference is the self cell of the declared type.
3. builtins-v2.json: each System cell holds its own address + 4 and its record has the declared kind and name.
4. Every field is computed from the declarations (declare.fields) and must equal the native bytes.
5. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/method_typeinfo_tails_30/,
   the manifest rows and proof.json.
"""
import argparse
from collections import Counter
import json
import struct
import sys
from unittest.mock import patch

import physical
import witness

KINDS = {'tkInteger': 1, 'tkFloat': 4, 'tkLString': 10}


def native_checks(read):
    p = physical.producer
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    for name, entry in json.loads(read(physical.EXP + 'builtins-v2.json')).items():
        at = entry['cell'] - delta
        rec = at + 4
        p.require(struct.unpack_from('<I', image, at)[0] == entry['cell'] + 4, 'System cell ' + name)
        p.require(image[rec] == KINDS[entry['kind']] and image[rec + 1:rec + 2 + len(name)] == bytes([len(name)]) + name.encode(),
                  'System record ' + name)
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Declared value differs from native: ' + symbol)
        counts[role.split('_')[0] if role.startswith('parameter') else role] += len(data)
    return counts


def main(install):
    p = physical.producer
    p.pins(p.read)
    fixture = witness.check(p.ROOT / 'decomp/recovered/tools/Delphi7')
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), roles=dict(counts), witness=fixture)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
