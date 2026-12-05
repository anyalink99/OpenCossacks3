"""class-reflection-tables-2-20261205 (wave 13 PROP): class-table pointer and count of fully owned published-field tables.

python verify.py [--install]
0. Compiler oracle (oracle()): the pinned DCC32 compiles TProbeForm = class(TComponent) publishing the fields
   A: TProbeChild; B: TComponent; C: TProbeChild. Its field table must hold type indices 0, 1, 0, its class-table
   pointer must address the word directly after the class's ClassName ShortString, and that class table must hold
   count 2 (distinct classes, first-use order) followed by the two class references.
1. Pins (inputs-sha256.json): the accepted class-reflection-tables selection, the class catalogue, the accepted
   editor-type-declarations model/producer/adapter/verifier, DCC32 and its System/SysInit units, NASM, this batch.
2. Every selected word is recomputed (declare.fields: placement and value from the accepted rows and the catalogue) and
   must equal the native bytes.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each affected
   chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/class_reflection_tables_2/, the manifest rows and proof.json.
"""
import argparse
from collections import Counter
import json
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


PROBE = """program FieldTableProbe;
{$APPTYPE CONSOLE}
uses Classes;
type
  TProbeChild = class(TComponent)
  end;
  TProbeForm = class(TComponent)
  published
    A: TProbeChild;
    B: TComponent;
    C: TProbeChild;
  end;
begin
  Writeln(TProbeForm.ClassName);
end.
"""


def oracle(read):
    """Class-table placement and count of a fresh compile with the pinned DCC32."""
    import subprocess
    import tempfile
    from pathlib import Path
    import pefile
    p = physical.producer
    delphi = physical.ROOT / 'decomp/recovered/tools/Delphi7'
    with tempfile.TemporaryDirectory() as temp:
        (Path(temp) / 'FieldTableProbe.dpr').write_text(PROBE)
        run = subprocess.run([str(delphi / 'bin/DCC32.EXE'), '-B', '-Q', '-U' + str(delphi / 'lib'), 'FieldTableProbe.dpr'],
                             cwd=temp, capture_output=True, creationflags=0x08000000)
        p.require(run.returncode == 0, 'Oracle compile failed')
        blob = (Path(temp) / 'FieldTableProbe.exe').read_bytes()
    pe = pefile.PE(data=blob)
    base = pe.OPTIONAL_HEADER.ImageBase
    off = lambda va: pe.get_offset_from_rva(va - base)
    u32 = lambda va: struct.unpack_from('<I', blob, off(va))[0]
    u16 = lambda va: struct.unpack_from('<H', blob, off(va))[0]
    sites = {base + e.rva for b in pe.DIRECTORY_ENTRY_BASERELOC for e in b.entries if e.type == 3}
    name = b'\x0aTProbeForm'
    vmts = []
    for site in sites:
        try:
            at = off(u32(site))
        except Exception:
            continue
        if blob[at:at + len(name)] == name and site + 44 - 76 in sites and u32(site + 44 - 76) == site + 44:
            vmts.append(site + 44)
    p.require(len(vmts) == 1, 'Oracle VMT')
    v = vmts[0]
    nm = u32(v - 44)
    ft = u32(v - 56)
    ct = u32(ft + 2)
    index, q = [], ft + 6
    for _ in range(u16(ft)):
        index.append(u16(q + 4))
        q += 7 + blob[off(q + 6)]
    child = []
    for k in range(u16(ct)):
        cls = u32(u32(ct + 2 + 4 * k))  # class table entries address the class reference cells (^TClass)
        at = off(u32(cls - 44))
        child.append(blob[at + 1:at + 1 + blob[at]])
    found = dict(table_after_name=ct == nm + len(name), count=u16(ct), index=index, classes=[c.split(b'\0')[0] for c in child])
    p.require(found['table_after_name'] and found['count'] == 2 and index == [0, 1, 0] and ft + 2 in sites and
              child == [b'TProbeChild', b'TComponent'],
              'Oracle class table: %r' % found)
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
