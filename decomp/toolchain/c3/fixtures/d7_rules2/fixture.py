"""Shared loader of the RULES2 test fixture: the probe libraries (GameProbe.dll/.map per toolchain) of the rule targets,
their target list, and the native image decomp/game-g/cossacks.exe. Test helper only (no rule logic).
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
