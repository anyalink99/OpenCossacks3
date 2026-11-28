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
PROFILES = (PROFILE, d7_case_cmc.PROFILE, d7_near_finally_link.PROFILE, d7_import_thunk_link.PROFILE,
            d7_case_byte_link.PROFILE, d7_case_byte_link_v2.PROFILE, d7_case_finally_link.PROFILE,
            d7_except_procvar_link.PROFILE, d7_except_dead_tail_link.PROFILE)


def extend_builder(builder, compile_fn):
    chain = _extend_cmc(_extend(previous.extend_builder(builder, compile_fn), compile_fn), compile_fn)
    chain = _extend_two2(_extend_two(_extend_thunk(_extend_near(chain, compile_fn), compile_fn), compile_fn), compile_fn)
    return _extend_exdead(_extend_exprocvar(_extend_casefin(chain, compile_fn), compile_fn), compile_fn)


mixed_main = specialize(previous.mixed_main, extend_builder=extend_builder)
source_data_backend = specialize(previous.source_data_backend, extend_builder=extend_builder)
