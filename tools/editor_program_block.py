"""The Delphi 7 program block rule of Act 1 (decomp/toolchain/c3/d7_program_block.py) for editor.exe.

The rule module pins the identities of cossacks.exe. This module loads a private copy of it and replaces exactly those
constants with the identities of the editor image; the code of the rule is the pinned Act 1 source, unchanged:

  HALT0, INITEXE, FINALLY   the same RTL routines at their editor addresses
  REFERENCE, its SHA-256    editor.exe, which is not packed, so its own PE entry point is the native program block
  PROFILE                   another name, so that a receipt says which image it was checked against

It also requires evidence for every operand as before: the callers bind them by their own witnesses.
"""
import hashlib
import importlib.util
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
C3 = ROOT / 'decomp/toolchain/c3'
if str(C3) not in sys.path:
    sys.path.insert(0, str(C3))
import address_link as al  # noqa: E402

RULE_SHA256 = 'a8f9247b16faa13ed79b3890be3e74441181bd5c62afede3a2dfa3d9dfe401ae'
HALT0 = 0x405234    # System.@Halt0
INITEXE = 0x407D68  # SysInit.@InitExe
FINALLY = 0x404CEC  # System.@HandleFinally
EDITOR = '.local/ed2/editor.exe'
EDITOR_SHA256 = '6501a96b41536dcdb3489ba977bac18c0113093dd3f38404f4a12622a82f2228'
PROFILE = 'd7-program-block-editor-v1'


def _load():
    path = C3 / 'd7_program_block.py'
    if hashlib.sha256(path.read_bytes()).hexdigest() != RULE_SHA256:
        raise al.LinkFailure('program_block_rule_changed', path.name)
    spec = importlib.util.spec_from_file_location('_editor_d7_program_block', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    module.HALT0, module.INITEXE, module.FINALLY = HALT0, INITEXE, FINALLY
    module.REFERENCE, module.REFERENCE_SHA256, module._REF = EDITOR, EDITOR_SHA256, None
    module.PROFILE, module.PROFILES = PROFILE, (PROFILE,)
    return module


RULE = _load()
map_program, entry_point, replay = RULE.map_program, RULE.entry_point, RULE.replay


def compiled_block(text, program, pe, halt0, handlers):
    """{main, finalization, contribution, size} of the program block in a program carrier."""
    out = RULE.map_program(text, program, pe)
    out['size'] = len(RULE.bounded(pe, out['main'], out['contribution'][1], halt0, tuple(handlers)))
    return out


def init_table_operand(pe, code, at, initexe):
    """The immediate of the `mov eax, imm32` before the only call of @InitExe."""
    ins = al.decode(code, at)
    calls = [k for k, i in enumerate(ins) if RULE._call_target(i) == initexe]
    if len(calls) != 1 or calls[0] < 1 or ins[calls[0] - 1].bytes[0] != 0xB8:
        raise al.LinkFailure('program_init_table_operand')
    return RULE._dword(pe, ins[calls[0] - 1].address + 1)


def native_finalization(pe, table):
    """The program's own Finalization: the last FInit entry of the InitTable. RULE.package_info checks that this
    routine is closed and ends exactly at the table."""
    count = RULE._dword(pe, table)
    if not 0 < count <= RULE.MAX_UNITS:
        raise al.LinkFailure('program_init_table_count', hex(table))
    return RULE._dword(pe, table + 8 * count + 4)


def native_block(pe):
    """(entry, code) of the native program block."""
    at = RULE.entry_point(pe)
    section = pe.get_section_by_rva(at - pe.OPTIONAL_HEADER.ImageBase)
    end = pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + min(section.Misc_VirtualSize, section.SizeOfRawData)
    return at, RULE.bounded(pe, at, min(end, at + 0x10000), HALT0, (FINALLY,))


def prove(code, at, cc, raw, va, n, bindings, *, halt0, initexe, finalization):
    """One call of the strict rule. An operand without a binding is refused as `unresolved_address_identity`; the
    caller witnesses it, adds the binding and calls again. Returns {patches, program}."""
    table = init_table_operand(n, raw, va, INITEXE)
    bound = dict(bindings)
    tails = RULE.tail_pchar_bindings(cc, at, code, n, va, raw, bound)
    return RULE.prove(code, at, cc, raw, va, n, bound, finally_handlers=(FINALLY,), compiled_halt0=halt0,
                      compiled_initexe=initexe, compiled_finalization=finalization,
                      native_finalization=native_finalization(n, table), tail_pchars=tails)


def recheck(cc, n, proof, witnesses):
    """Prove and replay a receipt again. Its operands are bound only by the recorded witnesses, not by the patches."""
    if proof.get('cfg_profile') != PROFILE:
        raise al.LinkFailure('program_profile')
    p = proof['program']
    at, va = RULE.entry_point(cc), RULE.entry_point(n)
    if (proof['compiled_va'], proof['native_va']) != (at, va):
        raise al.LinkFailure('program_receipt_entry')
    handlers = proof['compiled_finally_handlers']
    va, raw = native_block(n)
    code = al.image_bytes(cc, at, proof['size'])
    if (hashlib.sha256(code).hexdigest(), hashlib.sha256(raw).hexdigest()) != \
            (proof['compiled_sha256'], proof['native_sha256']):
        raise al.LinkFailure('program_receipt_bytes')
    bindings = {h: FINALLY for h in handlers}
    for w in witnesses:
        if bindings.setdefault(w['compiled'], w['native']) != w['native']:
            raise al.LinkFailure('conflicting_operand_identity', hex(w['compiled']))
    initexe = [c for c, v in bindings.items() if v == INITEXE]
    if len(initexe) != 1:
        raise al.LinkFailure('program_initexe_unbound')
    again = prove(code, at, cc, raw, va, n, bindings, halt0=p['halt0']['compiled'], initexe=initexe[0],
                  finalization=p['init_table']['compiled_finalization'])
    if again['program'] != p or again['patches'] != proof['patches']:
        raise al.LinkFailure('program_receipt_differs')
    if RULE.replay(code, at, cc, va, proof) != raw:
        raise al.LinkFailure('replay_differs')
    return raw
