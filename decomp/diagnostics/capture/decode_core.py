"""Decode an owned CoreDrain byte record outside the faulting process."""
import base64
import struct

from decomp.diagnostics.contracts import wire

REGISTER_OFFSETS = dict(edi=156, esi=160, ebx=164, edx=168, ecx=172, eax=176,
                        ebp=180, eip=184, eflags=192, esp=196)


def fault_from_core(raw, *, session_id, build_sha256, event_id, generation_ids, modules=()):
    wire.check(isinstance(raw, bytes) and len(raw) >= 116, 'Truncated core capture header')
    words = struct.unpack_from('<29I', raw)
    wire.check(words[0] == 116 and words[1] == 1, 'Unsupported core descriptor')
    wire.check(words[6] <= 15 and words[22] == 0 and words[25] == 0, 'Invalid parameters or leaked borrowed pointers')
    context_size, stack_size = words[23], words[26]
    wire.check(context_size <= 4096 and stack_size <= 4096 and
               len(raw) == 116 + context_size + stack_size, 'Invalid/truncated core payload')
    context, stack = raw[116:116+context_size], raw[116+context_size:]
    registers = dict.fromkeys(wire.REGISTERS, 0)
    notes = ['Core record only: native VEH/Delphi correlation and complete snapshot delivery are not validated']
    if len(context) >= 204 and struct.unpack_from('<I', context)[0] & 0x00ff0003 == 0x00010003:
        registers.update({name: struct.unpack_from('<I', context, offset)[0] for name, offset in REGISTER_OFFSETS.items()})
    else:
        notes.append('Missing x86 CONTROL/INTEGER context: zero register placeholders are not captured values')
    if not stack: notes.append('Stack bytes were not captured')
    result = dict(schema_version=1, kind='fault_event', session_id=session_id, build_sha256=build_sha256,
                  event_id=event_id, thread_id=words[2], sequence=words[27] | words[28] << 32,
                  exception=dict(code=words[3], flags=words[4], address=words[5], parameters=list(words[7:7+words[6]])),
                  registers=registers, context_b64=base64.b64encode(context).decode(), stack_address=words[24],
                  stack_b64=base64.b64encode(stack).decode(), modules=list(modules), generation_ids=list(generation_ids),
                  frames=[dict(pc=words[5], pc_kind='fault', method='context', generation_id=None, module_id=None)],
                  last_observed=[], capture_status='partial', notes=notes)
    wire.validate_fault(result)
    return result
