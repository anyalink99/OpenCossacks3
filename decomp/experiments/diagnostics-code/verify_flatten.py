"""Focused native checks for command flattening; no execution or source credit."""
import hashlib
import json
from pathlib import Path
import capstone
import pefile

ROOT = Path(__file__).resolve().parents[3]
raw = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
assert hashlib.sha256(raw).hexdigest() == '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
pe = pefile.PE(data=raw)
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
targets = {
    0x52ebd4: ('imul', 'eax, dword ptr [ebp - 0x40], 0x39'),
    0x52ebdb: ('cmp', 'byte ptr [edx + eax + 0x38], 1'),
    0x52ebe0: ('jne', '0x52ece7'),
    0x52eb1f: ('call', '0x529208'),
    0x52eb5e: ('call', '0x529208'),
    0x52ebb0: ('call', '0x529208'),
    0x52ec55: ('call', '0x529208'),
    0x52ec99: ('call', '0x529208'),
    0x52ecdc: ('call', '0x529208'),
    0x52eceb: ('mov', 'edx, dword ptr [edi + 4]'),
    0x52ecee: ('add', 'edx, eax'),
    0x52ecf2: ('call', '0x529208'),
}
for va, expected in targets.items():
    ins = next(md.disasm(pe.get_data(va - 0x400000, 15), va))
    assert (ins.mnemonic, ins.op_str) == expected, hex(va)
print(json.dumps(dict(status='passed', static_instruction_checks=len(targets), game_executed=False)))
