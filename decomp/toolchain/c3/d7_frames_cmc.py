"""Version 1 frame-aware bounds with `cmc` besides the d7_opcodes instructions: d7-frames-cmc-v1, d7-frames-opcodes-v1
(d7_opcodes_frames, itself the SHA-pinned d7_frames_bounds_v2 text with the v3 constructor window and the d7_opcodes
rule) with exactly one more admitted encoding.

Delphi compiles a Boolean -> LongBool/ByteBool conversion as `cmp dl, 1; cmc; sbb edx, edx`. The frame-aware walk is
the only accepted walk that admits a call through a relocated absolute procedure variable (`call dword ptr [abs]`), and
the large-body walk with `cmc` (d7-large-body-cmc-bounds-v1) has no such calls, so a plain frameless body with both
(Win32NLSEnableIME 00496FAC: `cmp dl,1; cmc; sbb edx,edx; push edx; push eax; call dword ptr [WINNLSEnableIME]`) is
refused by every walk although every byte compiles identically.

This module takes the text d7_opcodes_frames executes and changes exactly two things:

* the profile name `d7-frames-cmc-v1`;
* an instruction outside the frozen set is admitted when d7_opcodes.admit accepts it (as in v1) or when the whole
  instruction is the single byte F5 (`cmc`: no prefix, no operand, no branch).

Frames, the CFG walk, owned bytes, relocated immediates and closed_cfg are the pinned code; the strict prove_body
compares every byte and binds every field. Rows are ordinary link proofs (address_link.replay_link), like the rows of
every bounds profile.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {'d7_opcodes_frames.py': 'b7f3de1eacdf0b9b326f786c0033a4a2ee62fea1f15d965aea5aa656da802729',
        'd7_frames_bounds_v3.py': '8fc17ac8ea9d1b452f06f5ede14c2ab25df413ea5fbcecd022a8d40e9329a042'}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_opcodes_frames as OPF  # noqa: E402  (after the pins)
import d7_opcodes as OPC  # noqa: E402

PROFILE = 'd7-frames-cmc-v1'
ERRORS = ('graph_instruction_not_supported: cmc',)
CMC = b'\xf5'
EDITS = tuple((old, new.replace(f"PROFILE = '{OPF.PROFILE}'", f"PROFILE = '{PROFILE}'")) for old, new in OPF.EDITS) + (
    ("        if ins.mnemonic not in supported and not _OPC.admit(ins, relocations):\n",
     "        if ins.mnemonic not in supported and not _OPC.admit(ins, relocations) and bytes(ins.bytes) != _CMC:\n"),
)


def _load():
    raw = OPF.SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == OPF.SOURCE_SHA256, 'd7_frames_bounds_v2 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_frames_cmc_impl')
    module.__file__ = str(OPF.SOURCE)
    module._OPC, module._CMC = OPC, CMC
    exec(compile(text, str(OPF.SOURCE) + ' [frames cmc]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()


def bounded(pe, address, upper, runtimes):
    """Same result shape as d7_frames_bounds_v3.bounded: (code, fields, shape)."""
    return _impl.bounded(pe, address, upper, runtimes)
