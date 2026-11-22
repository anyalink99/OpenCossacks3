"""Install the separately bounded RegExpr set-builder profile."""
import d7_regexpr_switch_install as previous
import d7_switch_install as switch_installer
from d7_regexpr_first_set import PROFILE, replay
from d7_regexpr_switch import specialize


_extend_set_builder = specialize(switch_installer.extend_builder, PROFILE=PROFILE, replay=replay)


def extend_builder(builder, compile_fn):
    return _extend_set_builder(previous.extend_builder(builder, compile_fn), compile_fn)


mixed_main = specialize(previous.mixed_main, extend_builder=extend_builder)
source_data_backend = specialize(previous.source_data_backend, PROFILE=PROFILE,
                                 extend_builder=extend_builder, previous=previous)
