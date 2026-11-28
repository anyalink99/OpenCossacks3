"""Version 1 Delphi exception frames with calls through a relocated absolute procedure variable: the accepted
d7-except-multiframe-stack-v2 graph (d7_except_cfg_v2 + d7_except_link_v2, both SHA-pinned) with `call dword ptr
[abs]` admitted.

d7_except_cfg_v2 admits indirect calls through a register or a based/indexed memory operand (virtual and method-pointer
calls) and refuses a call through an absolute memory operand (`unresolved_indirect_control`): a call through a global
procedure variable (an OpenGL entry point, a Windows API pointer, a hook) inside a try/except or try/finally body. Such
a call returns to its successor exactly like a register call; its memory operand is an ordinary relocated address
field, bound and checked by the strict proof like any global operand. This module loads both pinned sources, admits
exactly that call (4-byte memory operand, no base, no index, no segment, HIGHLOW relocation on the displacement), and
names the profile `d7-except-procvar-v1`. Frames, runtimes, handler shapes, the strict proof and the replay are the
pinned code.
"""
import hashlib
from pathlib import Path
import types

PROFILE = 'd7-except-procvar-v1'
HERE = Path(__file__).resolve().parent
CFG = HERE / 'd7_except_cfg_v2.py'
CFG_SHA256 = '6e63f61dd52c61648005a581e6445b05f4829a628138abaa5bba2e8b6681b3c1'
LINK = HERE / 'd7_except_link_v2.py'
LINK_SHA256 = 'c449c7914bb6da12a84069a31dac954bd364887806ee2135ca4366c9cbfe7eec'
_CFG_EDITS = (("                require(ins.group(cs.CS_GRP_CALL) and op.size==4\n"
               "                        and (op.type==X86_OP_REG or (op.type==X86_OP_MEM and (op.mem.base or op.mem.index))),\n",
               "                require(ins.group(cs.CS_GRP_CALL) and op.size==4\n"
               "                        and (op.type==X86_OP_REG or (op.type==X86_OP_MEM and (op.mem.base or op.mem.index))\n"
               "                             or (op.type==X86_OP_MEM and not op.mem.base and not op.mem.index and not op.mem.segment\n"
               "                                 and highlow(at+ins.disp_offset))),\n"),)
_LINK_EDITS = (("from d7_except_cfg_v2 import bounded, require\n", ""),
               ("PROFILE = 'd7-except-multiframe-stack-v2'", f"PROFILE = '{PROFILE}'"))


def _text(path, digest, edits):
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == digest, f'{path.name} source changed'
    text = raw.decode('utf-8')
    for old, new in edits:
        assert text.count(old) == 1, old
        text = text.replace(old, new)
    return text


def _load():
    cfg = types.ModuleType('d7_except_cfg_procvar')
    cfg.__file__ = str(CFG)
    exec(compile(_text(CFG, CFG_SHA256, _CFG_EDITS), str(CFG) + ' [procvar]', 'exec'), cfg.__dict__)
    link = types.ModuleType('d7_except_link_procvar')
    link.__file__ = str(LINK)
    link.bounded, link.require = cfg.bounded, cfg.require
    exec(compile(_text(LINK, LINK_SHA256, _LINK_EDITS), str(LINK) + ' [procvar]', 'exec'), link.__dict__)
    assert link.PROFILE == PROFILE
    return link


_impl = _load()
prove, replay, bounded = _impl.prove, _impl.replay, _impl.bounded
