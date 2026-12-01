"""Anonymous dynamic-array TypeInfo (`.NN`) from a fresh compile of the accepted reading layer, then replay (v2).

v2 (anonymous-dynarray-typeinfo-2-20261130): the v1 verifier, with element records (witness.py, `outer`).

python verify.py [--install]
1. Pins (inputs-sha256.json): this family's files, the editor-type-declarations producer/adapter/verifier and
   model inputs it loads, the carrier compile, TypInfo.pas and NASM.
2. Witness (witness.py): every record of records.json is re-derived from a fresh accepted carrier compile of
   its reading layer. The compile must be the round's (each reader's compiled_sha256 at its compiled_va); the
   reader's link-proof patch on the native self cell gives the compiled record; the compiled record, its
   name `.NN`, element data, varType, DynUnitName and the code fill around it must equal the native bytes,
   the self cells excepted (each holds its own record address). records.json must equal the result.
3. Every selected field computed by declare.py from records.json must equal the native bytes.
4. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each
   affected chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/anonymous_dynarray_typeinfo_2_30/, the manifest rows and proof.json.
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
    wanted = [dict(cell=r['cell'], layer=r['layer'], reader=r['reader'], **({'previous': r['previous'], 'head': r['head']} if r['head'] else {}),
                   **({'outer': r['outer']} if r.get('outer') else {}))
              for r in records]
    p.require(witness.describe(manifest, witness.Image(data), wanted) == records, 'records.json differs from the compiler witness')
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
