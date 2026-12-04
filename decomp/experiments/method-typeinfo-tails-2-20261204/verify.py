"""tkMethod tails, version 2: witness, System cells, typeless names, native values, then the accepted replay.

python verify.py [--install]
1. Pins (inputs-sha256.json): version 1's declare/witness (loaded unchanged), the signature declarations,
   selection and bindings, the class placements, the TObject placement, builtins-v2.json, typeless.json, the
   accepted layer manifest and the declaring sources, the probe, the accepted producer/adapter/verifier, DCC32,
   the System/SysInit DCUs, NASM.
2. witness.py: version 1's fixture, then the accepted layer compiled with the probe: typeless names declared in
   their sources and without TypeInfo, nil references for them, Single/TObject/Boolean references by name.
   For each selected method the compiled parameter list equals the native one (owned by the accepted signature
   route) and the compiled references agree with the resolution of declare.py.
3. builtins-v2.json (version 1's): each System cell holds its own address + 4, its record has the
   declared kind and name. typeless.json: no native TypeInfo record carries a typeless name.
4. Every field is computed from the declarations (declare.fields) and must equal the native bytes.
5. The accepted editor-type-declarations verifier inverts every selected byte, reassembles each affected chunk
   with NASM and requires the native chunk; --install writes decomp/recovered/method_typeinfo_tails_32/,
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

KINDS = {'tkInteger': 1, 'tkEnumeration': 3, 'tkFloat': 4, 'tkLString': 10}
V1 = 'decomp/experiments/method-typeinfo-tails-20261130/'


def no_native_typeinfo(image, code, names):
    """No TypeInfo record (self cell, kind, name) of the native CODE section carries one of `names`."""
    delta = code['va'] - code['raw_offset']
    lo, hi = code['raw_offset'], code['raw_offset'] + code['raw_size']
    for name in names:
        for m in re.finditer(re.escape(bytes([len(name)]) + name.encode()), image[lo:hi]):
            k = lo + m.start() - 1
            physical.producer.require(not (0 < image[k] < 22 and struct.unpack_from('<I', image, k - 4)[0] == k + delta),
                                      'Native TypeInfo record of a typeless type: ' + name)


def native_checks(read, fixture):
    p = physical.producer
    declare = physical.declare
    image = read('decomp/game/cossacks.exe')
    manifest = json.loads(read('decomp/recovered/project.json'))
    p.require(p.digest(image) == manifest['original_sha256'], 'Wrong game image')
    code = [s for s in manifest['sections'] if s['name'] == 'CODE'][0]
    delta = code['va'] - code['raw_offset']
    for name, entry in json.loads(read(V1 + 'builtins-v2.json')).items():
        at = entry['cell'] - delta
        rec = at + 4
        p.require(struct.unpack_from('<I', image, at)[0] == entry['cell'] + 4, 'System cell ' + name)
        p.require(image[rec] == KINDS[entry['kind']] and image[rec + 1:rec + 2 + len(name)] == bytes([len(name)]) + name.encode(),
                  'System record ' + name)
    no_native_typeinfo(image, code, json.loads(read(physical.EXP + 'typeless.json')))
    # witness agreement: compiled parameter lists equal native ones; references agree with the resolution
    selection = json.loads(read(physical.EXP + 'selection.json'))
    plan = {}
    for off, key, role, typ in declare.layout(read, physical.EXP):
        plan.setdefault(key, []).append((off, role, typ))
    names = declare.cells(read, physical.EXP)
    typeless = {n.lower() for n in json.loads(read(physical.EXP + 'typeless.json'))}
    for key in sorted({k for _, k, _ in selection}):
        method = key.split('.', 1)[1]
        p.require(method in fixture['methods'], 'Selected method without witness record: ' + method)
        w = fixture['methods'][method]
        rows = plan[key]
        first = rows[0][0]
        sig = bytes.fromhex(w['signature'])
        p.require(image[first - len(sig):first] == sig, 'Compiled parameter list differs from native: ' + method)
        typed = [typ for _, role, typ in rows if typ is not None]
        p.require(len(typed) == len(w['refs']), 'Reference count of ' + method)
        for typ, ref in zip(typed, w['refs']):
            if typ.lower() in typeless:
                p.require(ref is None, 'Typeless type compiled with a TypeInfo: ' + typ)
            else:
                p.require(ref is not None and ref.lower() == typ.lower() and len(names[typ.lower()]) == 1,
                          'Compiled reference names another type: %s %s' % (typ, ref))
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Declared value differs from native: ' + symbol)
        counts[role.split('_')[0] if role.startswith('parameter') else role] += len(data)
    return counts


def main(install):
    p = physical.producer
    p.pins(p.read)
    fixture = witness.check(p.ROOT)
    counts = native_checks(p.read, fixture)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), roles=dict(counts), witness=dict(
        v1=fixture['v1'], methods={k: v['refs'] for k, v in fixture['methods'].items()}))))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
