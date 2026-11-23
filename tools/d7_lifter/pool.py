"""Build a lifter pool: single-chunk game routines of the frozen index that nobody owns or claims.

    python tools/d7_lifter/pool.py OUT.json [--max-size 512] [--no-sync]

Each item: va, size, IDR name, asm lines and hex bytes. Library units (RTL/VCL and other stock
code) are skipped. Every lifter rejects the shapes it does not handle, so one pool serves all.
"""
import argparse, bisect, json, re, sys
from pathlib import Path
import capstone

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
from address_link import load_pe, image_bytes
from accepted import accepted_vas, taken_ranges

LIB = re.compile(r'^(system|sysutils|classes|controls|forms|graphics|windows|messages|variants|typinfo|math|strutils|dialogs|stdctrls|extctrls|comctrls|menus|buttons|imglist|actnlist|registry|inifiles|jpeg|syn|tnt|id|opengl|zlib|contnrs|commctrl|activex|comobj|shellapi|sysinit|clipbrd|printers|grids|mask|checklst|filectrl|consts|rtlconsts|multimon|themes)', re.I)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('out'); ap.add_argument('--max-size', type=int, default=512); ap.add_argument('--no-sync', action='store_true')
    a = ap.parse_args()
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    pe = load_pe((ROOT / 'decomp/game/cossacks.exe').read_bytes())
    idx = json.loads((ROOT / 'decomp/reference/native_ranges.json').read_bytes())['ranges']
    taken = taken_ranges(not a.no_sync); starts = [x for x, _ in taken]; done = accepted_vas()

    def busy(lo, hi):
        i = bisect.bisect_right(starts, hi)
        return any(x < hi and lo < y for x, y in taken[max(0, i - 400):i])
    names = {}
    for _, label, addr in re.findall(r'^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$', (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1'), re.I | re.M):
        names.setdefault(int(addr, 16), label)
    out = []
    for k, r in idx.items():
        va = int(k)
        if len(r['chunks']) != 1 or r['chunks'][0]['start'] != va or va in done:
            continue
        end = r['chunks'][0]['end']; n = end - va
        if not 0 < n <= a.max_size or busy(va, end):
            continue
        nm = names.get(va, '')
        if LIB.match(nm.split('.')[0]):
            continue
        code = image_bytes(pe, va, n); ins = list(md.disasm(code, va))
        if sum(i.size for i in ins) != n:
            continue
        out.append(dict(va=va, size=n, name=nm or 'sub_%08X' % va, asm=[f'{i.mnemonic} {i.op_str}' for i in ins], hex=code.hex()))
    Path(a.out).write_text(json.dumps(out))
    print(len(out), sum(o['size'] for o in out))


if __name__ == '__main__':
    main()
