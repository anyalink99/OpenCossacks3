"""Shared loader of the RULES3 test fixture (module rules3_fixture; the RULES2 tests import `fixture`): the probe
libraries (GameProbe.dll/.map per toolchain) of the rule targets, their target list, and the native image
decomp/game-g/cossacks.exe. Test helper only (no rule logic); the binding helpers repeat the probe's binders.
"""
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[4]
NATIVE = ROOT / 'decomp/game-g/cossacks.exe'
TARGETS = HERE / 'targets.json'
READY = NATIVE.is_file() and TARGETS.is_file() and all((HERE / tc / 'GameProbe.dll').is_file() for tc in ('delphi70', 'delphi71'))
FINALLY = 0x404D1C
NATIVE_RT = {'finally': 0x404D1C, 'any': 0x404A68, 'typed': 0x404B94, 'done': 0x404DD0, 'raise': 0x404D7C, 'exit_finally': 0x404E00}
RT_NAMES = {'finally': 'System.@HandleFinally', 'any': 'System.@HandleAnyException', 'typed': 'System.@HandleOnException',
            'done': 'System.@DoneExcept', 'raise': 'System.@RaiseAgain', 'exit_finally': 'System.@TryFinallyExit'}
_NATIVE = {}


def native(data=None):
    """The native image (cached), or a fresh one from patched file bytes."""
    import pefile
    if data is not None:
        return pefile.PE(data=bytes(data))
    if 'pe' not in _NATIVE:
        _NATIVE['bytes'] = NATIVE.read_bytes()
        _NATIVE['pe'] = pefile.PE(data=_NATIVE['bytes'])
    return _NATIVE['pe']


def patched(changes):
    """The native image with {va: bytes} written at their file offsets."""
    pe = native()
    data = bytearray(_NATIVE['bytes'])
    for va, b in changes.items():
        off = pe.get_offset_from_rva(va - pe.OPTIONAL_HEADER.ImageBase)
        data[off:off + len(b)] = b
    return native(data)


class Library:
    """One probe library: image, MAP entries (as library_batch.map_entries), names and the targets."""

    def __init__(self, toolchain):
        import pefile
        self.pe = pefile.PE(str(HERE / toolchain / 'GameProbe.dll'))
        self.text = (HERE / toolchain / 'GameProbe.map').read_text(errors='replace')
        self.entries = _map_entries(self.text, self.pe)
        self.names = {}
        for q in self.entries:
            self.names.setdefault(q['symbol'], q['address'])
        self.targets = {t['key']: t for t in json.loads(TARGETS.read_bytes())['targets'][toolchain]}

    def dep_bindings(self):
        """{compiled: native} of every `Unit.[Class.]dep_<VA>` MAP name (as probe.py binds them)."""
        out = {}
        for q in self.entries:
            m = re.match(r'[\w.]+\.dep_([0-9A-F]{8})$', q['symbol'], re.I)
            if m:
                out[q['address']] = int(m.group(1), 16)
        return out

    def bindings(self, key):
        """The probe's bindings for one target: dep_ names, the RTL identities of the compiled System routines (as
        probe.py: tools/d7_lifter/rtl_identity over the IDR names) and the target's own binds."""
        import sys as _sys
        for p in (ROOT / 'tools', ROOT / 'tools/d7_lifter'):
            if str(p) not in _sys.path:
                _sys.path.insert(0, str(p))
        from recovery_scan_inputs import names_and_bounds
        import rtl_identity
        ids = rtl_identity.apply(names_and_bounds()[0])
        out = self.dep_bindings()
        for q in self.entries:
            if q['segment'] == 1 and (q['symbol'].startswith('System.') or q['symbol'].startswith('@')):
                v = ids.get(('system.' + q['symbol'] if q['symbol'].startswith('@') else q['symbol']).casefold(), set())
                if len(v) == 1:
                    out.setdefault(q['address'], next(iter(v)))
        for s, v in self.targets[key].get('binds', {}).items():
            if s in self.names:
                out[self.names[s]] = v
        return out

    def constant_bindings(self, at, code, va, raw, bind):
        """The probe's float and typed-constant binders (tools/d7_lifter/probe.py float_bindings / tconst_bindings, the
        same rules): a compiled memory operand of the same instruction binds to the native one when both hold the same
        bytes (x87: both in code sections; others: native in code, compiled in an initialized section)."""
        import re as _re
        from address_link import decode, image_bytes
        n = native()
        widths = {'dword': 4, 'qword': 8, 'tbyte': 10, 'xword': 10, 'word': 2, 'byte': 1}
        sec = lambda pe, x: pe.get_section_by_rva(x - pe.OPTIONAL_HEADER.ImageBase)
        for a, b in zip(decode(code, at), decode(raw, va)):
            if a.mnemonic != b.mnemonic:
                continue
            ma = _re.search(r'(dword|qword|tbyte|xword|word|byte) ptr \[(0x[0-9a-f]+)\]', a.op_str)
            mb = _re.search(r'(dword|qword|tbyte|xword|word|byte) ptr \[(0x[0-9a-f]+)\]', b.op_str)
            if not ma or not mb or ma[1] != mb[1] or a.op_str.replace(ma[2], 'A') != b.op_str.replace(mb[2], 'A'):
                continue
            ct, nt, w = int(ma[2], 16), int(mb[2], 16), widths[ma[1]]
            cs, ns = sec(self.pe, ct), sec(n, nt)
            if cs is None or ns is None or not ns.Characteristics & 0x20000000:
                continue
            if a.mnemonic.startswith('f'):
                if not cs.Characteristics & 0x20000000:
                    continue
            elif cs.Characteristics & 0x80 or ct in bind:
                continue
            try:
                if image_bytes(self.pe, ct, w) != image_bytes(n, nt, w):
                    continue
            except Exception:
                continue
            bind.setdefault(ct, nt)
        return bind

    def cell_bindings(self, at, code, va, raw, bind):
        """The probe's imported-data cell binder (tools/d7_lifter/probe.py cell_bindings, the same rule): a compiled
        relocated DATA cell operand binds to the native one at the same offset when both cells are relocated and hold
        the addresses of a variable pair already bound."""
        from address_link import image_bytes, relocation_types
        n = native()
        nrel, crel = set(relocation_types(n)), set(relocation_types(self.pe))
        sec = lambda pe, a: (lambda s: s.Name.rstrip(bytes(1)) if s else None)(pe.get_section_by_rva(a - pe.OPTIONAL_HEADER.ImageBase))
        for off in range(len(raw) - 3):
            if va + off not in nrel or at + off not in crel:
                continue
            nt, ct = int.from_bytes(raw[off:off + 4], 'little'), int.from_bytes(code[off:off + 4], 'little')
            if sec(n, nt) != b'DATA' or sec(self.pe, ct) != b'DATA' or nt not in nrel or ct not in crel:
                continue
            nv, cv = int.from_bytes(image_bytes(n, nt, 4), 'little'), int.from_bytes(image_bytes(self.pe, ct, 4), 'little')
            if cv in bind and bind[cv] == nv and sec(n, nv) in (b'DATA', b'BSS'):
                bind.setdefault(ct, nt)
        return bind

    def body(self, key):
        """(compiled VA, compiled bytes, native VA, native bytes) of a target, of the proved size."""
        from address_link import image_bytes
        t = self.targets[key]
        at = self.names[t['symbol']]
        return at, image_bytes(self.pe, at, t['size']), t['va'], image_bytes(native(), t['va'], t['size'])


def _map_entries(text, pe):
    code = next(s for s in pe.sections if s.Characteristics & 0x20)
    data = next(s for s in pe.sections if s.Name.rstrip(b'\0').lower() in (b'data', b'.data'))
    bases = {1: pe.OPTIONAL_HEADER.ImageBase + code.VirtualAddress, 2: pe.OPTIONAL_HEADER.ImageBase + data.VirtualAddress}
    contributions, publics = [], set()
    for line in text.splitlines():
        match = re.match(r'\s*000([12]):([0-9a-fA-F]{8})\s+(.*)', line)
        if not match:
            continue
        segment, offset, words = int(match[1]), int(match[2], 16), match[3].split()
        if len(words) > 1 and any(w.startswith('M=') for w in words):
            owner = next(w[2:] for w in words if w.startswith('M='))
            contributions.append((segment, offset, offset + int(words[0], 16), owner))
        elif len(words) == 1:
            publics.add((segment, offset, words[0]))
    result = []
    for segment, offset, name in sorted(publics):
        if name.startswith('.'):
            continue
        owners = {owner for section, lo, hi, owner in contributions if section == segment and lo <= offset < hi}
        if len(owners) != 1:
            continue
        owner = next(iter(owners))
        if not name.lower().startswith(owner.lower() + '.'):
            name = owner + '.' + name
        result.append({'symbol': name, 'address': bases[segment] + offset, 'segment': segment})
    return result


def image(pe, va, size):
    from address_link import image_bytes
    return image_bytes(pe, va, size)
