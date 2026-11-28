"""Corrected identities of the System RTL record/array helpers over the frozen IDR map.

    python tools/d7_lifter/rtl_identity.py        (checks the revision against the native image and System.pas)

`derived/cossacks_idr.map` is a frozen proof input. IDR named 0x406154/0x406184/0x406218 as @AddRefRecord/@AddRefArray/
@AddRef and 0x406368/0x4063B0 as @InitializeRecord/@InitializeArray, and left 0x406270 unnamed. Delphi 7 links System's
implementations in source order, and the bodies show which is which:
  - System.pas implements _InitializeRecord, _InitializeArray, _Initialize, _FinalizeRecord, _VarClr, _FinalizeArray,
    _Finalize, _AddRefRecord, _VarAddRef, _AddRefArray in this order; the native addresses (with the map's own
    @FinalizeRecord, @VarClr, @Finalize, @VarAddRef) increase in the same order;
  - _Initialize is `mov ecx, 1; jmp _InitializeArray` and _Finalize is `mov ecx, 1; jmp _FinalizeArray`;
  - _InitializeRecord and _AddRefRecord walk the record's managed fields and call their Array helper with ecx = 1.
`decomp/experiments/rtl-identity-revision-20261127/revision.json` records the corrected names; `apply(named)` applies them
to a casefolded name -> {va} table (as recovery_scan_inputs.names_and_bounds and the round builds' idr_names return).
The frozen map and the proofs that pinned it are unchanged; only new probes and rounds that apply the revision use it.
"""
import json
from pathlib import Path
import re
import struct

ROOT = Path(__file__).resolve().parents[2]
REVISION = ROOT / 'decomp/experiments/rtl-identity-revision-20261127/revision.json'
SYSTEM = ROOT / 'decomp/reference/delphi7/Source/Rtl/Sys/System.pas'
ORDER = ('_InitializeRecord', '_InitializeArray', '_Initialize', '_FinalizeRecord', '_VarClr', '_FinalizeArray',
         '_Finalize', '_AddRefRecord', '_VarAddRef', '_AddRefArray')
MAP_OWN = {'_FinalizeRecord': 0x406224, '_VarClr': 0x406258, '_Finalize': 0x40635C, '_VarAddRef': 0x406398}


def names():
    return json.loads(REVISION.read_bytes())['names']


def apply(named):
    """Return a copy of a casefolded name -> set(va) table with the revision applied."""
    result = {k: set(v) for k, v in named.items()}
    for key, va in names().items():
        if va is None:
            result.pop(key, None)
        else:
            result[key] = {va}
    return result


def check():
    import pefile
    pe = pefile.PE(str(ROOT / 'decomp/game/cossacks.exe'), fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    image = pe.get_memory_mapped_image()
    va = {('_' + k.split('@', 1)[1]).casefold(): v for k, v in names().items() if v is not None}
    at = {name: va.get(name.casefold(), MAP_OWN.get(name)) for name in ORDER}
    assert all(at.values()), at
    text = SYSTEM.read_text(encoding='latin-1')
    lines = []
    for name in ORDER:
        found = [m.start() for m in re.finditer(r'^(?:procedure|function)\s+' + re.escape(name) + r'\b', text, re.M | re.I)]
        lines.append(found[-1])  # the implementation follows the interface declaration
    assert lines == sorted(lines), 'System.pas implementation order'
    assert [at[n] for n in ORDER] == sorted(at[n] for n in ORDER), 'native order differs from the source order'

    def thunk(entry, target):
        raw = image[entry - base:entry - base + 10]
        return raw[:6] == bytes([0xB9, 1, 0, 0, 0, 0xE9]) and entry + 10 + struct.unpack('<i', raw[6:])[0] == target

    assert thunk(at['_Initialize'], at['_InitializeArray']), '_Initialize thunk'
    assert thunk(at['_Finalize'], at['_FinalizeArray']), '_Finalize thunk'
    for record, array in (('_InitializeRecord', '_InitializeArray'), ('_AddRefRecord', '_AddRefArray')):
        body = image[at[record] - base:at[record] - base + 0x30]
        call = body.find(bytes([0xB9, 1, 0, 0, 0, 0xE8]))
        assert call > 0 and at[record] + call + 10 + struct.unpack_from('<i', body, call + 6)[0] == at[array], record
    return {n: hex(v) for n, v in at.items()}


if __name__ == '__main__':
    print(json.dumps(check(), indent=1))
