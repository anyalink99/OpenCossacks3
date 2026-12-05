"""Fresh compile of the accepted recovered_c layers' _DATA segments (c-layer-data-tails-1-20261205).

compile_all(manifest) -> {module: dict(image=bytes of _DATA, absolute=[VA of absolute fixups inside _DATA],
                                       spans=[(object, va, size)] of _DATA contributions)}
Each layer is compiled by its own accepted producer (the same functions the mixed build calls): zlib with
zlib104_source_install.compile_layer (Borland C++ 5.0), IJG with combined_source_install.compile_c_layer (5.6).
The pinned compilers are found as the mixed build finds them (COSSACKS_BC50_ROOT / COSSACKS_BCB6_ROOT or the
enclosing checkout's .local/tools).
"""
import sys

import physical

sys.path.insert(0, str(physical.ROOT / 'decomp/toolchain/c3'))
import combined_source_install as c56  # noqa: E402
import zlib104_source_install as c50  # noqa: E402

PRODUCERS = {c50.PROFILE: c50.compile_layer, c56.C_PROFILE: c56.compile_c_layer}


def compile_all(manifest):
    out = {}
    for module, layer in sorted(physical.layers(manifest).items()):
        details = {}
        image = PRODUCERS[layer['compiler_profile']](physical.ROOT / 'decomp/recovered', layer, details=details)
        base, size = layer['bases']['_DATA'], layer['sizes']['_DATA']
        data = image['_DATA']
        physical.require(len(data) == size, 'Different compiled _DATA size: ' + module)
        out[module] = dict(base=base, image=data,
                           absolute=sorted(a for a in details['absolute'] if base <= a < base + size),
                           spans=[(s['unit'], s['va'], s['size']) for s in details['spans'] if s['section'] == '_DATA'])
    return out


def locate(compiled, module, va):
    """(object, offset inside its contribution) of a _DATA address; padding after an object belongs to it."""
    spans = compiled[module]['spans']
    owner = [s for s in spans if s[1] <= va]
    physical.require(owner, 'Address before the first C object')
    unit, start, _ = owner[-1]
    return unit, va - start
