"""Version 1 rule of a routine's own final RET past its fixed-index entry: d7-ret-tail-v1 (RULES4, owner-approved
prover rules of 2026-11-30, versioned; no accepted check changes).

The frozen index sometimes ends an entry right before the routine's final `ret`: System.EndThread (004053F8) is
`push eax; call ExitThread; ret` (7 bytes, Delphi 7.1 System) but its single-chunk entry is 004053F8..004053FE (6 bytes,
IDR cut it after the call to the no-return API). The round build extends a row past its single-chunk entry only over a
checked HandleFinally tail (handler_tail) or a constructor tail (d7-ctor-tail-v1, rules wave 2), so such a row is refused
('ctor tail: no constructor prologue') although the probe proves the 7 bytes exactly.

`ret_tail` admits the tail [entry_end, end) of a row whose fixed-index entry starts at the row VA when all of these hold
(else LinkFailure with the reason):

* the entry has exactly one chunk, [va, entry_end), and entry_end < end <= entry_end + 3;
* the tail decodes as exactly one instruction, `ret` (C3) or `ret imm16` (C2 iw), filling [entry_end, end);
* the entry decodes linearly to exactly [va, entry_end) and its last instruction falls through into the RET (not a
  `ret`, `jmp`, `int3`, or any other transfer that does not continue at the next byte; a `call` continues);
* no relocation touches the RET bytes (no relocated dword overlaps [entry_end, end));
* no fixed-index entry starts in [entry_end, end) and no chunk of another entry overlaps it.

The admitted extent is the contiguous [va, end). The row is otherwise ordinary: the bounds walk of the whole extent must
close exactly at `end` (the RET is its last walked instruction, reached by fall-through) and the strict prove_body and
replay_link cover every byte; the link proof is the ordinary one (no cfg_profile), replayed by the unchanged chain.
The round build records each such row in the report (`ret_tail_rows`).
"""
import capstone

from address_link import LinkFailure, decode, image_bytes, relocation_types

PROFILE = 'd7-ret-tail-v1'
MAX_TAIL = 3
_NO_FALL = ('ret', 'retf', 'jmp', 'ljmp', 'int3', 'hlt', 'ud2', 'iret', 'iretd')


def _require(condition, reason):
    if not condition:
        raise LinkFailure(reason)


def tail_instruction(pe, entry_end, end):
    """The single `ret` / `ret imm16` filling [entry_end, end), or None."""
    if not 0 < end - entry_end <= MAX_TAIL:
        return None
    ins = list(decode(image_bytes(pe, entry_end, end - entry_end), entry_end))
    if len(ins) != 1 or ins[0].size != end - entry_end or ins[0].mnemonic != 'ret':
        return None
    return ins[0]


def ret_tail(pe, va, entry_end, end, index):
    """d7-ret-tail-v1: the checked extent [va, end) of a row whose single-chunk index entry [va, entry_end) misses only
    the routine's own final RET; returns [dict(start=va, end=end)] (see the module text)."""
    row = index['ranges'].get(str(va))
    _require(row is not None and len(row['chunks']) == 1 and row['chunks'][0]['start'] == va
             and row['chunks'][0]['end'] == entry_end, 'ret_tail_entry_not_single_chunk')
    _require(entry_end < end <= entry_end + MAX_TAIL, 'ret_tail_size')
    _require(tail_instruction(pe, entry_end, end) is not None, 'ret_tail_not_ret')
    body = list(decode(image_bytes(pe, va, entry_end - va), va))
    _require(body and sum(i.size for i in body) == entry_end - va, 'ret_tail_entry_decode')
    last = body[-1]
    _require(last.mnemonic not in _NO_FALL and not (last.group(capstone.CS_GRP_JUMP) and last.mnemonic == 'jmp')
             and not last.group(capstone.CS_GRP_RET) and not last.group(capstone.CS_GRP_INT), 'ret_tail_not_fall_through')
    relocs = relocation_types(pe)
    _require(not any(r in relocs for r in range(entry_end - 3, end)), 'ret_tail_relocated')
    for k, r in index['ranges'].items():
        if int(k) == va:
            continue
        _require(not entry_end <= int(k) < end, 'ret_tail_index_entry_starts_inside')
        _require(not any(c['start'] < end and entry_end < c['end'] for c in r['chunks']), 'ret_tail_overlaps_index_entry')
    return [dict(start=va, end=end)]
