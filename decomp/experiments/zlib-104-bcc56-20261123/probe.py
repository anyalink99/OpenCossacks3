"""Compile zlib 1.0.4 with Borland C++ 5.6 under several profiles and compare each _TEXT
segment with the Borland object shipped for Delphi 7 (fixup fields masked).

    python probe.py ZLIB_1_0_4_SOURCE_DIR BORLAND_OBJECT_DIR [results.json]

BCC32 is found through COSSACKS_BCB6_ROOT or .local/tools/bcb6/... of this checkout, as for
the JPEG C layer. Writes per-profile, per-object results; gives no source credit.
"""
import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
import combined_source_install as csi  # noqa: E402

BCB = Path(os.environ.get('COSSACKS_BCB6_ROOT') or ROOT / csi.BCB6_DEFAULT)
UNITS = ['adler32', 'deflate', 'infblock', 'infcodes', 'inffast', 'inflate', 'inftrees', 'infutil', 'trees']
PROFILES = [
    ['-3', '-a4', '-pr', '-O2', '-k-', '-d'],
    ['-3', '-a4', '-pr', '-O', '-k-', '-d'],
    ['-3', '-a4', '-pr', '-O1', '-k-', '-d'],
    ['-3', '-a4', '-pr', '-Od', '-k-'],
    ['-3', '-a4', '-pr', '-O', '-r-', '-k-'],
    ['-5', '-a4', '-pr', '-O2', '-k-', '-d'],
]


def text(obj):
    for s in obj.segments[1:]:
        if s['name'] == '_TEXT':
            b = bytearray(s['data'].get(i, 0) for i in range(s['size']))
            for off in s['fixups']:
                b[off:off + 4] = b'\0\0\0\0'
            return bytes(b)
    return b''


def compile_unit(src, unit, flags):
    with tempfile.TemporaryDirectory() as d:
        for f in src.glob('*.[ch]'):
            shutil.copy(f, d)
        r = subprocess.run([str(BCB / 'Bin/bcc32.exe'), *flags, '-I' + str(BCB / 'Include'), '-c', unit + '.c'],
                           cwd=d, capture_output=True, text=True, errors='replace')
        if r.returncode:
            raise RuntimeError(r.stdout + r.stderr)
        return csi.OmfObject((Path(d) / (unit + '.obj')).read_bytes())


def compare(ref, got):
    rt, ct = text(ref), text(got)
    pubs = sorted((off, n) for n, (seg, off) in ref.symbols.items() if ref.segments[seg]['name'] == '_TEXT')
    mine = {n: off for n, (seg, off) in got.symbols.items() if got.segments[seg]['name'] == '_TEXT'}
    ends = [o for o, _ in pubs[1:]] + [len(rt)]
    exact = [n for (o, n), e in zip(pubs, ends) if n in mine and ct[mine[n]:mine[n] + e - o] == rt[o:e]]
    return dict(reference_size=len(rt), compiled_size=len(ct), segment_equal=rt == ct,
                publics=len(pubs), exact_publics=exact)


def main():
    src, ref_dir = Path(sys.argv[1]), Path(sys.argv[2])
    out = Path(sys.argv[3]) if len(sys.argv) > 3 else Path(__file__).with_name('results.json')
    refs = {u: csi.OmfObject((ref_dir / (u + '.obj')).read_bytes()) for u in UNITS}
    report = dict(schema=1, compiler='bcc32 5.6 (C++Builder 6)', source_credit=0, profiles=[])
    for flags in PROFILES:
        rows = {u: compare(refs[u], compile_unit(src, u, flags)) for u in UNITS}
        report['profiles'].append(dict(flags=flags, objects=rows))
        print(' '.join(flags), {u: (r['compiled_size'], r['reference_size'], len(r['exact_publics'])) for u, r in rows.items()})
    out.write_text(json.dumps(report, indent=1) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
