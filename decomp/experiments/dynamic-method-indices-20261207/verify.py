"""dynamic-method-indices-20261207 (wave 14 THUNK14): index words of dynamic method table entries whose table count and
method pointer the accepted families own.

python verify.py [--install]
0. Compiler oracle (oracle()): the pinned DCC32 7.1 compiles a program that uses the stock Classes; the dynamic method
   tables of TPersistent and TComponent in its image, named through the detailed MAP, must be exactly declare.STOCK
   (index and method name, in table order). An override of an inherited dynamic method therefore carries the index of
   the introducing stock declaration.
1. Pins (inputs-sha256.json): the accepted class-reflection-tables and dynamic-method-pointers selections, the class
   catalogue, the accepted editor-type-declarations model/producer/adapter/verifier, DCC32 7.1 and its System/SysInit/
   Classes units, NASM, this batch.
2. Every selected word is recomputed (declare.fields: placement and value from the accepted rows and the catalogue) and
   must equal the native bytes.
3. The accepted editor-type-declarations verifier inverts every selected byte in opaque.bin, reassembles each affected
   chunk with the pinned NASM and requires the native chunk; --install writes the chunks under
   decomp/recovered/dynamic_method_indices/, the manifest rows and proof.json.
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


PROBE = """program DynProbe;
{$APPTYPE CONSOLE}
uses Classes;
begin
  Writeln(TComponent.ClassName, TPersistent.ClassName);
end.
"""


def oracle(read):
    """Dynamic method tables of the stock TPersistent and TComponent in a fresh compile with the pinned DCC32 7.1."""
    import re
    import subprocess
    import tempfile
    from pathlib import Path
    import pefile
    p = physical.producer
    delphi = physical.ROOT / 'decomp/recovered/tools/Delphi71'
    with tempfile.TemporaryDirectory() as temp:
        (Path(temp) / 'DynProbe.dpr').write_text(PROBE)
        run = subprocess.run([str(delphi / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U' + str(delphi / 'lib'), 'DynProbe.dpr'],
                             cwd=temp, capture_output=True, creationflags=0x08000000)
        p.require(run.returncode == 0, 'Oracle compile failed')
        blob = (Path(temp) / 'DynProbe.exe').read_bytes()
        text = (Path(temp) / 'DynProbe.map').read_text(errors='replace')
    pe = pefile.PE(data=blob)
    base = pe.OPTIONAL_HEADER.ImageBase
    code = pe.sections[0].VirtualAddress + base
    off = lambda va: pe.get_offset_from_rva(va - base)
    u32 = lambda va: struct.unpack_from('<I', blob, off(va))[0]
    sites = {base + e.rva for b in pe.DIRECTORY_ENTRY_BASERELOC for e in b.entries if e.type == 3}
    names = {}
    for m in re.finditer(r'^ 0001:([0-9A-F]{8})\s+(\S+)\s*$', text, re.M):
        names.setdefault(code + int(m.group(1), 16), set()).add(m.group(2))
    found = {}
    for cls in physical.declare.STOCK:
        raw = bytes([len(cls)]) + cls.encode()
        vmts = []
        for site in sites:
            try:
                at = off(u32(site))
            except Exception:
                continue
            if blob[at:at + len(raw)] == raw and site + 44 - 76 in sites and u32(site + 44 - 76) == site + 44:
                vmts.append(site + 44)
        p.require(len(vmts) == 1, 'Oracle VMT ' + cls)
        v = vmts[0]
        p.require(v - 48 in sites, 'Oracle dynamic table pointer ' + cls)
        t = u32(v - 48)
        n = struct.unpack_from('<H', blob, off(t))[0]
        index = struct.unpack_from('<%dh' % n, blob, off(t + 2))
        rows = []
        for k in range(n):
            target = u32(t + 2 + 2 * n + 4 * k)
            label = sorted(names.get(target, ()))
            p.require(len(label) == 1 and label[0].startswith(cls + '.'), 'Oracle method name %s %r' % (cls, label))
            rows.append((index[k], label[0][len(cls) + 1:]))
        found[cls] = rows
        p.require(rows == physical.declare.STOCK[cls], 'Oracle dynamic table %s: %r' % (cls, rows))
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
