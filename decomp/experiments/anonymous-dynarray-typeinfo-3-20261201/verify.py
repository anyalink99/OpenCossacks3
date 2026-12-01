"""Anonymous dynamic-array TypeInfo (`.NN`) of rows kept by a source revision, from a fresh compile of the revision
layer paired with the kept row (third version, keep-one rule; witness.describe_kept), then replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): this family's files, the editor-type-declarations producer/adapter/verifier and
   model inputs it loads, the carrier compile, TypInfo.pas and NASM.
2. Witness (witness.describe_kept): every record of records.json is re-derived from fresh accepted carrier
   compiles of the kept row's layer and of the revision layer (both must be their rounds' compiles). The kept
   row's MAP symbol in the revision compile must hold the kept row's compiled bytes (relocated operands
   masked); its read of the record cell gives the compiled record, which must equal the native record and fill
   as in the first version. records.json must equal the result.
3. Every selected field computed by declare.py from records.json must equal the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each
   affected chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/anonymous_dynarray_typeinfo_31a/, the manifest rows and proof.json.
"""
import argparse
from collections import Counter
import json
import sys
from unittest.mock import patch

import physical
import witness


def native_checks(read):
    p = physical.producer
    data = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(data) == manifest['original_sha256'], 'Wrong game image')
    records = json.loads(read(physical.EXP + 'records.json'))
    wanted = [dict(cell=r['cell'], layer=r['layer'], reader=r['reader'], revision=r['revision'],
                   **({'previous': r['previous'], 'head': r['head']} if r['head'] else {})) for r in records]
    p.require(witness.describe_kept(manifest, witness.Image(data), wanted) == records, 'records.json differs from the compiler witness')
    counts = Counter()
    for off, symbol, role, blob, asm in physical.fields(read):
        p.require(data[off:off + len(blob)] == blob, 'Witnessed value differs from native: ' + symbol)
        counts[role] += len(blob)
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
