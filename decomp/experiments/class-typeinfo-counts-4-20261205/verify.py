"""Version 4 (class-typeinfo-counts-4-20261205, wave 13 PROP): PropInfo NameIndex words of declared chains.

python verify.py [--install]
0. Compiler oracle (oracle()): the pinned DCC32 compiles a probe ($M+ TA publishing X, Y; TB = class(TA) publishing
   Z, redeclaring X with a default, then W; TC = class(TB) redeclaring W and Y and adding V). The compiled PropData
   tables must list the own declarations in declaration order with NameIndex TA X 0, Y 1; TB Z 2, X 0, W 3;
   TC W 3, Y 1, V 4: a new name takes the next distinct number of the chain, a redeclaration keeps the ancestor's
   number. This ties declare.name_indices to the compiler.
1. Pins (inputs-sha256.json): the version 3 declaration lists and its declare.py, the accepted editor-type-declarations
   model, producer, adapter and verifier, DCC32 and its System/SysInit units, the official Delphi 7 units, this batch.
2. Every selected word is recomputed from the declarations (declare.fields: placement from the placed TypeInfo cell and
   the declared names, value from the chain numbering) and must equal the native bytes.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each affected
   chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/class_typeinfo_counts_33/, the manifest rows and proof.json.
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
    counts = Counter()
    for off, symbol, role, data, asm in physical.fields(read):
        p.require(image[off:off + len(data)] == data, 'Declared value differs from native: ' + symbol)
        counts[role] += len(data)
    return counts


PROBE = """program NameIndexProbe;
{$APPTYPE CONSOLE}
type
{$M+}
  TA = class(TObject)
  private
    FX, FY: Integer;
  published
    property X: Integer read FX write FX;
    property Y: Integer read FY write FY;
  end;
{$M-}
  TB = class(TA)
  private
    FZ, FW: Integer;
  published
    property Z: Integer read FZ write FZ;
    property X default 5;
    property W: Integer read FW write FW;
  end;
  TC = class(TB)
  private
    FV: Integer;
  published
    property W default 7;
    property Y default 3;
    property V: Integer read FV write FV;
  end;
var P: Pointer;
begin
  P := TC.ClassInfo;
end.
"""
EXPECTED = {'TA': [('X', 0), ('Y', 1)], 'TB': [('Z', 2), ('X', 0), ('W', 3)], 'TC': [('W', 3), ('Y', 1), ('V', 4)]}


def oracle(read):
    """Own PropInfo order and NameIndex of a redeclaring chain from a fresh compile with the pinned DCC32."""
    import subprocess
    import tempfile
    from pathlib import Path
    p = physical.producer
    delphi = physical.ROOT / 'decomp/recovered/tools/Delphi7'
    with tempfile.TemporaryDirectory() as temp:
        (Path(temp) / 'NameIndexProbe.dpr').write_text(PROBE)
        run = subprocess.run([str(delphi / 'bin/DCC32.EXE'), '-B', '-Q', '-U' + str(delphi / 'lib'), 'NameIndexProbe.dpr'],
                             cwd=temp, capture_output=True, creationflags=0x08000000)
        p.require(run.returncode == 0, 'Oracle compile failed')
        blob = (Path(temp) / 'NameIndexProbe.exe').read_bytes()
    found = {}
    for name in (b'TA', b'TB', b'TC'):
        at = [m.start() for m in re.finditer(re.escape(bytes([7]) + bytes([len(name)]) + name), blob)]
        p.require(len(at) == 1, 'Oracle record ' + name.decode())
        q = at[0] + 2 + len(name)
        unit = blob[q + 10]
        own = struct.unpack_from('<H', blob, q + 11 + unit)[0]
        pos = q + 13 + unit
        props = []
        for _ in range(own):
            n = blob[pos + 26]
            props.append((blob[pos + 27:pos + 27 + n].decode('ascii'), struct.unpack_from('<H', blob, pos + 24)[0]))
            pos += 27 + n
        found[name.decode()] = props
    p.require(found == EXPECTED, 'Oracle NameIndex semantics: %r' % found)
    return found


def main(install):
    p = physical.producer
    p.pins(p.read)
    oracle(p.read)
    counts = native_checks(p.read)
    with patch.dict(sys.modules, {'producer': p, 'physical': physical}):
        verifier = physical.load('verify')
    verifier.main(install)
    print(json.dumps(dict(bytes=sum(counts.values()), roles=dict(counts))))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    main(parser.parse_args().install)
