"""Install RegExpr's exact exception profile alongside the established switch profiles."""
import d7_regexpr_first_set_install as previous
import d7_switch_install as fixed_slots
from d7_regexpr_raise import PROFILE, replay
from d7_regexpr_switch import specialize


_attach_raise = specialize(fixed_slots.extend_builder, PROFILE=PROFILE, replay=replay)


def extend_builder(builder, compile_fn):
    return _attach_raise(previous.extend_builder(builder, compile_fn), compile_fn)


mixed_main = specialize(previous.mixed_main, extend_builder=extend_builder)
source_data_backend = specialize(previous.source_data_backend, PROFILE=PROFILE,
                                 extend_builder=extend_builder, previous=previous)
