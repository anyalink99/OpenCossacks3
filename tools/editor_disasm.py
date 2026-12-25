"""Annotated disassembly of editor.exe for recovery work.

    python tools/editor_disasm.py unit U [--from VA] [--count N]   functions of a unit (catalog), in image order
    python tools/editor_disasm.py va VA [SIZE]                     one function or range
    python tools/editor_disasm.py list U                           inventory of a unit: classes, functions, sizes
    python tools/editor_disasm.py linux TEXT                       signatures of the Linux build that contain TEXT
    python tools/editor_disasm.py diff RECEIPT [SYMBOL]            compiled against original bytes of unproved bodies

Names come from the catalog, the game transfer map, the game symbol map, import names and proved receipts; strings and
float constants are read from the image. Output goes to the console only.
"""
import bisect
import json
import re
import struct
import sys
from pathlib import Path

import capstone
import pefile

ROOT = Path(__file__).resolve().parents[1]
L = ROOT / '.local/ed2'


def load(p, default=None):
    try:
        return json.loads(Path(p).read_text(encoding='utf-8'))
    except OSError:
        return default


class Img:
    def __init__(self):
        self.pe = pefile.PE(str(L / 'editor.exe'), fast_load=True)
        self.pe.parse_data_directories([1])
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        self.mem = self.pe.get_memory_mapped_image()
        self.names = {}
        self.items = load(L / 'catalog.json')['items']
        idr = {}
        for line in (L / 'cossacks_idr.map').read_text(encoding='latin1').splitlines():
            m = re.match(r'\s*0001:([0-9A-F]{8})\s+(\S+)', line)
            if m:
                idr[0x401000 + int(m[1], 16)] = m[2]
        for g, t in load(L / 'transfer.json')['map'].items():
            if t.get('editor_va'):
                e = t['editor_va']
                e = int(e, 16) if isinstance(e, str) else e
                self.names[e] = 'game:' + idr.get(int(g, 16), g)
        for f in load(ROOT / 'recovery-editor/accepted.json')['functions']:
            if f.get('name'):
                self.names[f['va']] = f['name']
        for x in self.items:
            if x.get('name') and x['kind'] not in ('align', 'const', 'string'):
                n = x['name']
                self.names.setdefault(x['va'], n if '.' in n else '%s:%s' % (x['kind'], n))
        for d in self.pe.DIRECTORY_ENTRY_IMPORT:
            for i in d.imports:
                self.names[i.address] = '%s!%s' % (d.dll.decode(), (i.name or b'#%d' % (i.ordinal or 0)).decode())
        self.md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        self.sizes = {x['va']: x['size'] for x in self.items if x['kind'] == 'function'}

    def rd(self, va, n):
        return self.mem[va - self.base:va - self.base + n]

    def text(self, va):
        """Annotation of an address operand: name, string literal, VMT, float."""
        if va in self.names:
            return self.names[va]
        if not self.base < va < self.base + len(self.mem) - 16:
            return ''
        ref, ln = struct.unpack('<iI', self.rd(va - 8, 8))
        if ref == -1 and 0 < ln < 4096:
            return repr(self.rd(va, ln).decode('cp1251', 'replace'))[:120]
        wl = struct.unpack('<I', self.rd(va - 4, 4))[0]
        if 1 < wl < 2048 and wl % 2 == 0 and self.rd(va + wl, 2) == b'\0\0' and self.rd(va + 1, 1) == b'\0':
            return 'W' + repr(self.rd(va, wl).decode('utf-16le', 'replace'))[:120]
        p = struct.unpack('<I', self.rd(va, 4))[0]
        if p == va + 0x4C and self.base < p < self.base + len(self.mem):  # VMT cell: vmtSelfPtr points behind the header
            nm = struct.unpack('<I', self.rd(va + 0x20, 4))[0]
            if self.base < nm < self.base + len(self.mem):
                n = self.rd(nm, 1)[0]
                return 'class ' + self.rd(nm + 1, n).decode('latin1')
        if p in self.names:
            return '-> ' + self.names[p]
        return ''

    def dis(self, va, size):
        out = []
        for i in self.md.disasm(self.rd(va, size), va):
            t, notes = i.op_str, []
            for h in re.findall(r'0x([0-9a-f]{6,8})\b', t):
                n = self.text(int(h, 16))
                m = re.search(r'\b([dqt])?word ptr \[0x%s\]|xword ptr \[0x%s\]' % (h, h), t)
                if m and i.mnemonic.startswith('f'):
                    a = int(h, 16)
                    if 'xword' in t or 'tbyte' in t:
                        q, e = struct.unpack('<QH', self.rd(a, 10))
                        n = 'ext %r' % ((q / 2 ** 63) * 2.0 ** ((e & 0x7FFF) - 16383) * (-1 if e >> 15 else 1) if q else 0.0)
                    elif 'qword' in t:
                        n = 'dbl %r' % struct.unpack('<d', self.rd(a, 8))
                    elif not n:
                        n = 'sgl %r' % struct.unpack('<f', self.rd(a, 4))
                if n:
                    notes.append(n)
            out.append('%08X  %-7s %-44s%s' % (i.address, i.mnemonic, t, ('; ' + ' | '.join(notes)) if notes else ''))
        return out


def linux(text, limit=60):
    n = 0
    for s in load(L / 'linux_symbols.json')['symbols']:
        full = '%s.%s.%s(%s)%s' % (s.get('unit'), s.get('cls') or '', s.get('name'), ', '.join(s.get('params') or []),
                                   ': ' + s['result'] if s.get('result') else '')
        if s.get('kind') in ('method', 'routine') and text.lower() in full.lower():
            print('%-6s %s' % (s.get('size'), full))
            n += 1
            if n >= limit:
                print('... more, narrow the text')
                return


def main():
    a = sys.argv[1:]
    if not a or a[0] in ('-h', '--help'):
        print(__doc__)
        return
    if a[0] == 'linux':
        return linux(a[1])
    im = Img()
    if a[0] == 'va':
        va = int(a[1], 16)
        print('\n'.join(im.dis(va, int(a[2], 0) if len(a) > 2 else im.sizes.get(va, 256))))
    elif a[0] in ('unit', 'list'):
        its = [x for x in im.items if str(x.get('unit')).lower() == a[1].lower()]
        fr = int(a[a.index('--from') + 1], 16) if '--from' in a else 0
        cnt = int(a[a.index('--count') + 1]) if '--count' in a else 10 ** 6
        for x in its:
            if x['kind'] == 'function':
                if x['va'] < fr or cnt <= 0:
                    continue
                cnt -= 1
                print('%s{ %08X, %d bytes } %s [%s]' % ('\n' if a[0] == 'unit' else '', x['va'], x['size'], x['name'],
                                                        x.get('name_source')))
                if a[0] == 'unit':
                    print('\n'.join(im.dis(x['va'], x['size'])))
            elif a[0] == 'list' and x['kind'] in ('vmt', 'typeinfo', 'string', 'const', 'resstring', 'table'):
                extra = ' parent %s size %s' % (x['parent'], x['instance_size']) if x.get('instance_size') else ''
                txt = im.text(x['va'] + 8) if x['kind'] == 'string' else ''
                print('  %08X %5d %-9s %s%s %s' % (x['va'], x['size'], x['kind'], x.get('name') or '', extra, txt))
                if x.get('field_table') and x.get('instance_size'):
                    n, ct = struct.unpack('<HI', im.rd(x['field_table'], 6))
                    p = x['field_table'] + 6
                    for _ in range(n):
                        off, ci = struct.unpack('<IH', im.rd(p, 6))
                        ln = im.rd(p + 6, 1)[0]
                        cell = struct.unpack('<I', im.rd(ct + 2 + 4 * ci, 4))[0]
                        vmt = struct.unpack('<I', im.rd(cell, 4))[0]
                        cn = struct.unpack('<I', im.rd(vmt - 0x2C, 4))[0]
                        print('      $%03X %s: %s;' % (off, im.rd(p + 7, ln).decode('latin1'),
                                                       im.rd(cn + 1, im.rd(cn, 1)[0]).decode('latin1')))
                        p += 7 + ln
    elif a[0] == 'diff':
        p = L / 'carrier_proofs' / (a[1] + '.json')
        d = load(p)
        stage = L / 'carrier_build' / a[1]
        pe = pefile.PE(str(stage / 'carrier.dll'), fast_load=True)
        cm, cb = pe.get_memory_mapped_image(), pe.OPTIONAL_HEADER.ImageBase
        for f in d['functions']:
            if f['status'] == 'proved' or (len(a) > 2 and a[2].lower() not in f['symbol'].lower()):
                continue
            c = f['compiled_va']
            c = int(c, 16) if isinstance(c, str) else c
            e = f.get('editor_va')
            e = int(e, 16) if isinstance(e, str) else e
            print('\n### %s compiled %d bytes, editor %s (%s)' % (f['symbol'], f['size'], '%08X' % e if e else 'not located',
                                                               str(f.get('reason') or f.get('failure'))[:200]))
            if not e:
                continue
            x = [i for i in im.md.disasm(cm[c - cb:c - cb + f['size']], c)]
            n = im.sizes.get(e, f['size'])
            y = [i for i in im.md.disasm(im.rd(e, n), e)]
            norm = lambda i: i.mnemonic + ' ' + re.sub(r'0x[0-9a-f]{6,8}', 'ADDR', i.op_str)  # noqa: E731
            import difflib
            X, Y = [norm(i) for i in x], [norm(i) for i in y]
            print('editor %d bytes' % n)
            for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, X, Y, autojunk=False).get_opcodes():
                if op == 'equal':
                    if i2 - i1 > 4:
                        print('    ... %d equal' % (i2 - i1))
                    continue
                for i in x[i1:i2]:
                    print('  - %06X %s %s' % (i.address - c, i.mnemonic, i.op_str))
                for i in y[j1:j2]:
                    print('  + %08X %s %s' % (i.address, i.mnemonic, i.op_str))


if __name__ == '__main__':
    main()
