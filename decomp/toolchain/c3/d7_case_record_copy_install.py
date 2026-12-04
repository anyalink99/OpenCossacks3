"""Install guarded dense-case bodies with inline record copies (d7-guarded-dense-case-record-copy-v1) beside the frozen
installer chain.

The canonical builder of iteration 126 ends at zlib104_source_install. A row whose link proof names the record-copy case
profile has no replay there: the fixed-slot installer hands unknown profiles to nested_save_link, which refuses them
(`nested_profile_version_changed`). This head keeps the whole chain unchanged and adds one dedicated-layer extension,
the accepted pattern of d7_regexpr_switch_install: the generic dedicated-layer installer of d7_switch_install,
specialized with this profile and the profile's own replay (d7_case_record_copy, the SHA-pinned d7_case_link source with
only the three copy encodings admitted), and likewise for d7-guarded-dense-case-copy-cmc-v1 (d7_case_cmc: the same
profile with `cmc` also admitted), and likewise for d7-guarded-two-level-case-v1 (d7_case_byte_link: two-level
byte/jump tables and bts/btr). Layers with such rows must hold only rows of this profile, MAP-owned; every
other layer is installed by the unchanged chain.

Rules wave of 2026-11-30 (owner-approved prover rules): the same dedicated-layer extension for each new link profile,
with that profile's own replay: BASM inline data (d7_basm_condjump_data, and with loop* d7_basm_inline_data_loop),
BASM jump tables / computed jumps (d7_basm_indirect_link, and with external conditional jumps
d7_basm_indirect_condjump), threadvar accesses (d7_tls_link, both profiles; with inline data d7_tls_inline_data),
alignment filler between BASM chunks (d7_plain_imm_align_pad), the exception-frame combo constructs (d7_except_combo,
d7_except_combo_jmp) and the d7_opcodes instructions in exception frames and case bodies (d7_opcodes_except,
d7_opcodes_case). The bounds-only profiles of the wave (condjump, seh, plain-imm, basm/frames opcodes) and the
d7-data-refs-v1 binder produce ordinary link proofs that the unchanged chain replays.

Rules wave 2 of 2026-11-30 (RULES2): the same dedicated-layer extension for BASM bodies with indirect calls and pushed
in-body labels (d7_basm_indirect_call), dead code in BASM jump-table bodies (NOP runs, dead end-RET, unreachable code
after a computed jump: d7_basm_indirect_dead), BASM bodies with an in-body computed store ladder
(d7_basm_indirect_ladder)
and pushad/popad/cpuid in exception frames (d7_except_opcodes_v2), each with its own replay.

Rules wave 3 (RULES3): the same dedicated-layer extension for exception frames whose try block ends in Break/Continue/
Exit, with the compiler's dead normal unlink before the handler (d7_except_dead_unlink), and for plain bodies with an
unreachable statement right after a loop back edge (d7_dead_statement), and for BASM bodies with an in-body asm label
used as an immediate (d7_basm_label_entry), each with its own replay.

Rules wave 4 (RULES4): the same dedicated-layer extension for BASM bodies with the assembler's dead end-RET after a tail
jmp/ret (d7_basm_dead_end_ret, RULES3's profile, until then probe-only) and after a final computed `jmp reg`
(d7_basm_indirect_dead_end_ret), each with its own replay. The RULES2 binders
(d7_vmt_anyreg, d7_array_low_bound, d7_initwidestrings, d7_dep_span_extent, d7_except_spans) only bind operands of
rows that keep their profile's link proof, replayed by the unchanged chain or the profile's own replay.

Wave 10 (TOOLS): the same dedicated-layer extension for the RTL's BASM exception dispatchers
(d7_rtl_except_handler: label entries with the @HandleFinally continuation, computed jumps into the exception
descriptor, procedure-variable calls, explicit FS and threadvar accesses), with its own replay.

Wave 13 (owner decision Q-EXECC-2): d7_rtl_except_handler_v2 (the pinned v1 with a label entry or a computed jump,
and the dead end-RET after the final computed jump: System._DoneExcept, _RaiseAgain), with its own replay.

Wave 10 (TOOLS2): the same dedicated-layer extension for exception frames with compiler-generated early finally
transitions and the compiler's unreachable DoneExcept completion after a handler that leaves with Break/Exit
(d7_except_tail_dead_done: the pinned d7-except-compiler-tail-v4 walk/link with the pinned d7-except-dead-tail-v1
admission), with its own replay.
"""
import d7_switch_install as switch_installer
import zlib104_source_install as previous
import d7_case_cmc
import d7_near_finally_link
import d7_import_thunk_link
import d7_case_byte_link
import d7_case_byte_link_v2
import d7_case_finally_link
import d7_except_procvar_link
import d7_except_dead_tail_link
import d7_basm_condjump_data
import d7_basm_inline_data_loop
import d7_basm_indirect_link
import d7_basm_indirect_condjump
import d7_tls_link
import d7_tls_inline_data
import d7_plain_imm_align_pad
import d7_except_combo
import d7_except_combo_jmp
import d7_opcodes_except
import d7_opcodes_case
import d7_basm_indirect_call
import d7_basm_indirect_dead
import d7_basm_indirect_ladder
import d7_except_opcodes_v2
import d7_except_dead_unlink
import d7_dead_statement
import d7_basm_label_entry
import d7_basm_dead_end_ret
import d7_basm_indirect_dead_end_ret
import d7_rtl_except_handler
import d7_rtl_except_handler_v2
import d7_program_block
import d7_except_tail_dead_done
import d7_except_pop_leave
from d7_case_record_copy import PROFILE, replay
from d7_regexpr_switch import specialize

_extend = specialize(switch_installer.extend_builder, PROFILE=PROFILE, replay=replay)
# the same dedicated-layer installer for the record-copy case profile with `cmc` admitted (d7_case_cmc)
_extend_cmc = specialize(switch_installer.extend_builder, PROFILE=d7_case_cmc.PROFILE, replay=d7_case_cmc.replay)
# and for ordinary bodies whose finally handler thunk jumps back with a near jmp (d7_near_finally_link)
_extend_near = specialize(switch_installer.extend_builder, PROFILE=d7_near_finally_link.PROFILE,
                          replay=d7_near_finally_link.replay)
# and for `external` routine thunks `jmp [IAT cell]` (d7_import_thunk_link)
_extend_thunk = specialize(switch_installer.extend_builder, PROFILE=d7_import_thunk_link.PROFILE,
                           replay=d7_import_thunk_link.replay)
# and for case bodies with two-level tables (byte index table, then the jump table) or bts/btr (d7_case_byte_link)
_extend_two = specialize(switch_installer.extend_builder, PROFILE=d7_case_byte_link.PROFILE,
                         replay=d7_case_byte_link.replay)
# and for v2 of that profile (the dead jmp right after a table admitted; d7_case_byte_link_v2)
_extend_two2 = specialize(switch_installer.extend_builder, PROFILE=d7_case_byte_link_v2.PROFILE,
                          replay=d7_case_byte_link_v2.replay)
# and for case tables inside the body of a finally frame (d7_case_finally_link)
_extend_casefin = specialize(switch_installer.extend_builder, PROFILE=d7_case_finally_link.PROFILE,
                             replay=d7_case_finally_link.replay)
# and for exception frames with calls through a relocated absolute procedure variable (d7_except_procvar_link)
_extend_exprocvar = specialize(switch_installer.extend_builder, PROFILE=d7_except_procvar_link.PROFILE,
                               replay=d7_except_procvar_link.replay)
# and for exception frames with the compiler's unreachable DoneExcept / post-table jmp tails (d7_except_dead_tail_link)
_extend_exdead = specialize(switch_installer.extend_builder, PROFILE=d7_except_dead_tail_link.PROFILE,
                            replay=d7_except_dead_tail_link.replay)
# rules wave 2026-11-30: one dedicated-layer extension per new link profile, each with that profile's own replay
_RULES_WAVE = (
    (d7_basm_condjump_data.PROFILE, d7_basm_condjump_data.replay),          # BASM inline data
    (d7_basm_inline_data_loop.PROFILE, d7_basm_inline_data_loop.replay),    # BASM inline data with loop*
    (d7_basm_indirect_link.PROFILE, d7_basm_indirect_link.replay),          # BASM jump tables / computed jumps
    (d7_basm_indirect_condjump.PROFILE, d7_basm_indirect_condjump.replay),  # the same with external conditional jumps
    (d7_tls_link.PROFILE, d7_tls_link.replay),                              # threadvar accesses
    (d7_tls_link.EXCEPT_PROFILE, d7_tls_link.replay),                       # threadvar accesses in exception frames
    (d7_tls_inline_data.PROFILE, d7_tls_inline_data.replay),                # threadvar accesses in BASM inline data
    (d7_plain_imm_align_pad.PROFILE, d7_plain_imm_align_pad.replay),        # alignment filler between BASM chunks
    (d7_except_combo.PROFILE, d7_except_combo.replay),                      # exception-frame combo constructs
    (d7_except_combo_jmp.PROFILE, d7_except_combo_jmp.replay),              # the same with the dead jmp after a jmp
    (d7_opcodes_except.PROFILE, d7_opcodes_except.replay),                  # d7_opcodes instructions in exception frames
    (d7_opcodes_case.PROFILE, d7_opcodes_case.replay),                      # d7_opcodes instructions in case bodies
    # rules wave 2 (RULES2)
    (d7_basm_indirect_call.PROFILE, d7_basm_indirect_call.replay),          # BASM indirect calls, pushed in-body labels
    (d7_basm_indirect_dead.PROFILE, d7_basm_indirect_dead.replay),          # dead code in BASM jump-table bodies
    (d7_basm_indirect_ladder.PROFILE, d7_basm_indirect_ladder.replay),      # BASM in-body computed store ladders
    (d7_except_opcodes_v2.PROFILE, d7_except_opcodes_v2.replay),            # pushad/popad/cpuid in exception frames
    # rules wave 3 (RULES3)
    (d7_except_dead_unlink.PROFILE, d7_except_dead_unlink.replay),          # dead normal unlink after Break/Continue/Exit
    (d7_dead_statement.PROFILE, d7_dead_statement.replay),                  # unreachable statement after a loop back edge
    (d7_basm_label_entry.PROFILE, d7_basm_label_entry.replay),              # BASM in-body label immediates
    # rules wave 4 (RULES4)
    (d7_basm_dead_end_ret.PROFILE, d7_basm_dead_end_ret.replay),            # dead end-RET after a BASM tail jmp/ret
    (d7_basm_indirect_dead_end_ret.PROFILE, d7_basm_indirect_dead_end_ret.replay),  # dead end-RET after a computed jmp
    # wave 10 (TOOLS)
    (d7_rtl_except_handler.PROFILE, d7_rtl_except_handler.replay),  # the RTL's BASM exception dispatchers
    # wave 13 (owner decision Q-EXECC-2): v2 on the pinned v1, label entry or computed jump, dead end-RET after it
    (d7_rtl_except_handler_v2.PROFILE, d7_rtl_except_handler_v2.replay),  # _DoneExcept, _RaiseAgain
    # wave 10 (TOOLS2)
    (d7_except_tail_dead_done.PROFILE, d7_except_tail_dead_done.replay),  # early finally transitions + dead DoneExcept
    # wave 10 (PROG)
    (d7_program_block.PROFILE, d7_program_block.replay),  # the program block of a program carrier (cossacks.dpr)
    # wave 13 (SYNPROF)
    (d7_except_pop_leave.PROFILE, d7_except_pop_leave.replay),  # early finally transitions + pop-form try leave
)
_extend_rules = tuple(specialize(switch_installer.extend_builder, PROFILE=k, replay=v) for k, v in _RULES_WAVE)
PROFILES = (PROFILE, d7_case_cmc.PROFILE, d7_near_finally_link.PROFILE, d7_import_thunk_link.PROFILE,
            d7_case_byte_link.PROFILE, d7_case_byte_link_v2.PROFILE, d7_case_finally_link.PROFILE,
            d7_except_procvar_link.PROFILE, d7_except_dead_tail_link.PROFILE) + tuple(k for k, _ in _RULES_WAVE)
assert len(set(PROFILES)) == len(PROFILES)


def extend_builder(builder, compile_fn):
    chain = _extend_cmc(_extend(previous.extend_builder(builder, compile_fn), compile_fn), compile_fn)
    chain = _extend_two2(_extend_two(_extend_thunk(_extend_near(chain, compile_fn), compile_fn), compile_fn), compile_fn)
    chain = _extend_exdead(_extend_exprocvar(_extend_casefin(chain, compile_fn), compile_fn), compile_fn)
    for extend in _extend_rules:
        chain = extend(chain, compile_fn)
    return chain


mixed_main = specialize(previous.mixed_main, extend_builder=extend_builder)
source_data_backend = specialize(previous.source_data_backend, extend_builder=extend_builder)
