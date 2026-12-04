"""Version 2 of the RTL exception-dispatcher profile: d7-rtl-except-handler-v2, the SHA-pinned v1
(d7_rtl_except_handler.py, frozen by round 340) executed from its verified text with exactly two scope edits
(owner decision Q-EXECC-2, 2026-12-04).

The last two hand-written RTL exception helpers of Delphi 7.1 System.pas combine v1's constructs differently:

* System._DoneExcept (00404DD0, 48 B): the threadvar RaiseListPtr through `call @GetTls` (two accesses), the FS write
  `mov fs:[eax], ecx`, the computed terminal `jmp edx` and the assembler's dead end-RET after it; no label entry;
* System._RaiseAgain (00404D7C, 81 B): the threadvar (two accesses), the FS read `mov edx, fs:[eax]` and the in-body label
  `mov [eax].TExcFrame.desc, offset @@exit` (a label entry); no computed jump.

v1 requires a label entry and a computed jump and owns no byte past the walk. Version 2 changes only:

1. scope of the body: at least one explicit FS access (unchanged: d7-basm-seh-bounds-v1's `no_seh_fs_access`) and at
   least one label entry or computed terminal jump, instead of both (walk: `no_label_entry_or_computed_jump`; prove:
   the compiled and native walks still agree on the labels and on the computed jumps, and at least one is present);
2. the dead end-RET right after the final computed jump is owned as in d7-basm-indirect-dead-end-ret-v1: the walk's last
   instruction is a computed jump ending at the walked end, the next byte is C3 inside the item extent, no relocation
   touches it, and no walked edge targets it (otherwise it would have been walked). The walk then ends one byte later
   (shape `dead_ret`: its offset, or None); both walks must agree on it, the strict proof compares it as a non-address
   byte, and the closed CFG (address_link.closed_cfg, the pinned text with v1's edits) admits exactly that one
   unreachable C3 after a reached computed jump at the end of the body.

Everything else is v1's code: the walk (d7-basm-label-entry-v1 over d7-basm-seh-bounds-v1 over the frozen regex-62 walk),
the TLS site mapping and witness, the procedure-variable calls, the computed-jump forms, the label-entry runtime set, the
pinned address_link.prove_body and replay_link, the receipt (plus `dead_ret`) and the replay (plus the `dead_ret` check).
Rows carry `cfg_profile = 'd7-rtl-except-handler-v2'`; the installer head replays them through `replay`.
"""
import hashlib
from pathlib import Path
import types

HERE = Path(__file__).resolve().parent
V1 = HERE / 'd7_rtl_except_handler.py'
V1_SHA256 = 'eb3b76745a4f46a9cd8474fd91afe742bcf948195ad3576f25f758c67c311943'
PROFILE = 'd7-rtl-except-handler-v2'
VERSION = 2

# (v1 text, v2 text): each v1 text occurs exactly once in d7_rtl_except_handler.py
EDITS = (
    ("PROFILE = 'd7-rtl-except-handler-v1'\n", "PROFILE = 'd7-rtl-except-handler-v2'\n"),
    # edit 2 (closed CFG): the dead end-RET right after the reached final computed jump at the end of the body
    (r'''     "                raise LinkFailure('indirect_jump_requires_table_proof', hex(at))\n"),
)
link = types.ModuleType('address_link_rtl_except')
''', r'''     "                raise LinkFailure('indirect_jump_requires_table_proof', hex(at))\n"),
    # d7-rtl-except-handler-v2: the assembler's dead end-RET right after the body's final computed jump owns its byte
    ("    if visited != set(rows):\n",
     "    dead = instructions[-1]\n"
     "    if (set(rows) - visited == {dead.address} and bytes(dead.bytes) == b'\\xc3' and len(instructions) > 1\n"
     "            and instructions[-2].address in visited and instructions[-2].address + instructions[-2].size == dead.address\n"
     "            and computed_jump(instructions[-2])):\n"
     "        visited.add(dead.address)  # d7-rtl-except-handler-v2: the dead end-RET after the final computed jump\n"
     "    if visited != set(rows):\n"),
)
link = types.ModuleType('address_link_rtl_except_v2')
'''),
    # edit 1 (walk): a label entry or a computed jump (the FS access stays required)
    (r'''     "    require(bool(labels), 'no_label_entry')\n    require(bool(computed), 'no_computed_jump')\n"),
''', r'''     "    require(bool(labels) or bool(computed), 'no_label_entry_or_computed_jump')\n"),
'''),
    # edit 2 (walk): one byte past the walk for the dead end-RET after the final computed jump; reported as `dead_ret`
    (r'''     "computed=[a-start for a in sorted(computed)], "),
)
''', r'''     "computed=[a-start for a in sorted(computed)], dead_ret=dead_ret, "),
    # d7-rtl-except-handler-v2: the assembler's dead end-RET right after the final computed jump (as
    # d7-basm-indirect-dead-end-ret-v1): the last walked instruction is a computed jump ending at the walked end, the next
    # byte is C3 inside the extent, no relocation touches it (no walked edge targets it, or it would have been walked)
    ("    require([q.address for q in decode(code, start)] == [q.address for q in instructions], 'unowned_bytes')\n",
     "    require([q.address for q in decode(code, start)] == [q.address for q in instructions], 'unowned_bytes')\n"
     "    dead_ret = None\n"
     "    if (instructions[-1].address in computed and end < upper and raw[end-start] == 0xc3\n"
     "            and not any(r in relocs for r in range(end-3, end+1))):\n"
     "        dead_ret = end-start; end += 1; code = raw[:end-start]\n"),
)
'''),
    ("    module = types.ModuleType('d7_rtl_except_handler_impl')\n",
     "    module = types.ModuleType('d7_rtl_except_handler_v2_impl')\n"),
    # edit 1 (prove): the walks agree on labels and computed jumps, at least one is present; edit 2: and on the dead RET
    ("    _require(cshape['labels'] == nshape['labels'] and cshape['labels'], 'rtl_except_labels_differ')\n"
     "    _require(cshape['computed'] == nshape['computed'] and cshape['computed'], 'rtl_except_computed_jumps_differ')\n",
     "    _require(cshape['labels'] == nshape['labels'], 'rtl_except_labels_differ')\n"
     "    _require(cshape['computed'] == nshape['computed'], 'rtl_except_computed_jumps_differ')\n"
     "    _require(cshape['labels'] or cshape['computed'], 'rtl_except_no_label_or_computed_jump')  # v2 scope edit 1\n"
     "    _require(cshape['dead_ret'] == nshape['dead_ret'], 'rtl_except_dead_ret_differs')  # v2 scope edit 2\n"),
    ("                labels=nshape['labels'], computed=nshape['computed'], seh_fs=nfs,\n",
     "                labels=nshape['labels'], computed=nshape['computed'], dead_ret=nshape['dead_ret'], seh_fs=nfs,\n"),
    ("    _require(shape['labels'] == proof['labels'] and shape['computed'] == proof['computed'], 'rtl_except_walk_changed')\n",
     "    _require(shape['labels'] == proof['labels'] and shape['computed'] == proof['computed']\n"
     "             and shape['dead_ret'] == proof['dead_ret'], 'rtl_except_walk_changed')\n"),
)


def source():
    """The v1 text with the v2 edits (refuses a changed v1)."""
    raw = V1.read_bytes()
    if hashlib.sha256(raw).hexdigest() != V1_SHA256:
        raise AssertionError('pinned d7_rtl_except_handler.py (v1) changed')
    text = raw.decode('utf-8')
    for old, new in EDITS:
        if text.count(old) != 1:
            raise AssertionError('d7_rtl_except_handler.py (v1) has no single ' + repr(old.strip()[:70]))
        text = text.replace(old, new)
    return text


def _load():
    module = types.ModuleType('d7_rtl_except_handler_v2_profile')
    module.__file__ = str(V1)
    exec(compile(source(), str(V1) + ' [v2]', 'exec'), module.__dict__)
    assert module.PROFILE == PROFILE
    return module


_impl = _load()
link, EXCEPT_RUNTIMES, FINALLY = _impl.link, _impl.EXCEPT_RUNTIMES, _impl.FINALLY
computed_jump, procvar_call, tls_sites = _impl.computed_jump, _impl.procvar_call, _impl.tls_sites
bounded, compiled_except_handlers, prove, replay = _impl.bounded, _impl.compiled_except_handlers, _impl.prove, _impl.replay
