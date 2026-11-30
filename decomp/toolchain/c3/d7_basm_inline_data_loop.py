"""Version 1 BASM bodies with inline data and `loop` branches: d7-basm-inline-data-v1 (d7_basm_condjump_data,
SHA-pinned) composed with the `loop*` admission of d7-plain-imm-basm-bounds-v1 (d7_plain_imm_bounds, SHA-pinned).

SysUtils.FloatToText keeps a DD vector of local entry points, the 'INFNAN' templates and MoneyFormats inside the routine
(the construct of d7-basm-inline-data-v1) and counts digits with `LOOP` (the construct d7_plain_imm_bounds admits in its
BASM walk: capstone puts loop* in the relative-branch group, not the jump group, so the frozen regex-62 walk neither
follows it nor exempts its rel8 target from the image-immediate check). Each rule alone refuses the body.

This module executes the SHA-pinned text of d7_basm_condjump_data (its bounds, layout, proof and replay unchanged) as a
new module with exactly these asserted edits:

* the profile name `d7-basm-inline-data-loop-v1` (receipts carry it; the replay refuses any other);
* its walk (the frozen regex-62 source with the d7_basm_condjump_data edits) gains d7_plain_imm_bounds' loop edit
  (`jump = ... or q.mnemonic in LOOP_BRANCHES`): loop/loope/loopne with a direct target is walked as a conditional jump,
  its target must lie inside the body (an external target stays `regex62_external_jump`, the condjump admission names
  only ja..jnp), and the walk follows it;
* the image-immediate check skips loop* like jumps and calls (its rel8 is a branch displacement, not an immediate).
  Plain image-range immediates are not admitted here (the plain-immediate part of d7_plain_imm_bounds is not taken).

Because loop targets are walked instruction starts on both sides and the proof requires the same instruction layout,
data runs and cells, the rel8 displacement is position independent and compared byte for byte by
`non_address_bytes_differ`. Rows carry `cfg_profile = 'd7-basm-inline-data-loop-v1'` and replay through this module.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
PINS = {
    'd7_basm_condjump_data.py': 'ee2266b199e668633830c6e7411df33eeb3a45baead1fbda259c930234b1971a',
    'd7_basm_condjump_bounds.py': '1075b35be78e76b96d9a021f8f740e8a6fdb09a168683c5d19505221566dab51',
    'd7_plain_imm_bounds.py': '6bf56acd5ea6a9b8a95009828d210f38070030409cf9d8c54eb09cefff2d32ab',
}
for _name, _digest in PINS.items():
    assert hashlib.sha256((HERE / _name).read_bytes()).hexdigest() == _digest, _name + ' changed'

import d7_plain_imm_bounds as PI  # noqa: E402  (after the pins)

PROFILE = 'd7-basm-inline-data-loop-v1'
SOURCE = HERE / 'd7_basm_condjump_data.py'
SOURCE_SHA256 = PINS['d7_basm_condjump_data.py']
_IMM_OLD = ("    for q in instructions:\n"
            "        if not (q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP)):\n")
_IMM_NEW = ("    for q in instructions:\n"
            "        if not (q.group(capstone.CS_GRP_CALL) or q.group(capstone.CS_GRP_JUMP) or q.mnemonic in LOOP_BRANCHES):\n")
LOOP_EDITS = ((PI._R_LOOP_OLD, PI._R_LOOP_NEW), (_IMM_OLD, _IMM_NEW))
# edits of the d7_basm_condjump_data module text itself
MODULE_EDITS = (
    ("PROFILE = 'd7-basm-inline-data-v1'\n", f"PROFILE = '{PROFILE}'\n"),
    ("    module = CJ.namespace('d7_basm_condjump_data_impl')\n"
     "    exec(compile(CJ.source_text(EDITS) + _HELPER, str(CJ.SOURCE) + ' [basm inline data]', 'exec'), module.__dict__)\n",
     "    module = CJ.namespace('d7_basm_inline_data_loop_impl')\n"
     "    module.LOOP_BRANCHES = LOOPS\n"
     "    exec(compile(CJ.source_text(EDITS + LOOP_EDITS) + _HELPER, str(CJ.SOURCE) + ' [basm inline data loop]', 'exec'),\n"
     "         module.__dict__)\n"),
)


def _load():
    raw = SOURCE.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, 'd7_basm_condjump_data source changed'
    text = raw.decode('utf-8')
    for old, new in MODULE_EDITS:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    module = types.ModuleType('d7_basm_inline_data_loop_module')
    module.__file__ = str(SOURCE)
    module.LOOP_EDITS, module.LOOPS = LOOP_EDITS, PI.LOOPS
    exec(compile(text, str(SOURCE) + ' [inline data loop]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    # the walk text must take each loop edit exactly once (CJ.source_text asserts every edit matches once)
    module.CJ.source_text(module.EDITS + LOOP_EDITS)
    return module


_module = _load()
ERRORS = _module.ERRORS
bounded, prove, replay = _module.bounded, _module.prove, _module.replay
