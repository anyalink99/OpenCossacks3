"""Version 1 frame-aware bounds with the d7_opcodes instructions: d7_frames_bounds_v3 (the SHA-pinned v2 text with
the v3 constructor window) plus the exact instruction rule of d7_opcodes.

d7_frames_bounds_v2/v3 walk bodies with try/finally frames and constructor frames over the recovery integer/x87 set
plus `movsd`/`rep movsd`. Delphi also compiles `bt` (`in` on a set), `bts`/`btr` (Include/Exclude) and record copies
that end in `movsw`/`movsb` (or are a single `rep movsb`) inside such bodies; v3 refuses them
(`graph_instruction_not_supported`) although every byte is compiled. This module loads the pinned v2 text, applies
exactly the v3 edits and two more:

* an instruction outside the frozen set is admitted only when d7_opcodes.admit accepts it (exact encodings, no
  branch, only the prefixes its encoding needs, no segment override, absolute memory operands relocated);
* the implicit es: destination of the exact string moves d7_opcodes.STRING (A4, A5, 66 A5, F3 A4, F3 A5) is the flat
  data segment, like v2's A5/F3 A5; any other segment reference still needs a recognized frame or constructor pop.

The profile is `d7-frames-opcodes-v1`. Frames, the CFG walk, owned bytes, relocated immediates and closed_cfg are the
pinned code; the strict prove_body compares every byte and binds every field. Installed rows replay as ordinary bodies
(address_link.replay_link), like the rows of every bounds profile.
"""
import hashlib
import types

import d7_frames_bounds_v3 as V3
import d7_opcodes as OPC

PROFILE = 'd7-frames-opcodes-v1'
ERRORS = ('graph_instruction_not_supported', 'frames_unrecognized_segment_reference')
SOURCE, SOURCE_SHA256 = V3.V2, V3.V2_SHA256
EDITS = (V3.EDITS[0],
         ("PROFILE = 'd7-frames-bounds-v2'", f"PROFILE = '{PROFILE}'"),
         ("        if ins.mnemonic not in supported:\n",
          "        if ins.mnemonic not in supported and not _OPC.admit(ins, relocations):\n"),
         ("               not (op.mem.segment == X86_REG_ES and bytes(ins.bytes) in (bytes([0xA5]), bytes([0xF3, 0xA5])))\n",
          "               not (op.mem.segment == X86_REG_ES and (bytes(ins.bytes) in (bytes([0xA5]), bytes([0xF3, 0xA5]))\n"
          "                                                   or _OPC.string_move(ins)))\n"))


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'd7_frames_bounds_v2 source changed'
    text = raw.decode('utf-8')
    for old, new in EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_opcodes_frames_impl')
    module.__file__ = str(SOURCE)
    module._OPC = OPC
    exec(compile(text, str(SOURCE) + ' [opcodes]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()


def bounded(pe, address, upper, runtimes):
    """Same result shape as d7_frames_bounds_v3.bounded: (code, fields, shape)."""
    return _impl.bounded(pe, address, upper, runtimes)
