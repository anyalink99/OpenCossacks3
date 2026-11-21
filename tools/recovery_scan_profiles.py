"""Additional Delphi CFG profiles used by the library recovery verifiers."""
from functools import lru_cache
import re

import d7_except_link_v2 as frames
import d7_except_link_v3 as early_finally
import d7_except_link_v4 as compiler_tail
import d7_switch_link as switch
from address_link import LinkFailure, image_bytes

# Names and VAs are the runtime contract of delphi-thread-entry-20261121/thread_witness.py.
# Pass a role only when the two actual maps independently name this exact address pair.
RUNTIMES = {
    'finally': ('system.@handlefinally', 0x404D1C),
    'any': ('system.@handleanyexception', 0x404A68),
    'typed': ('system.@handleonexception', 0x404B94),
    'done': ('system.@doneexcept', 0x404DD0),
    'raise': ('system.@raiseagain', 0x404D7C),
    'exit_finally': ('system.@tryfinallyexit', 0x404E00),
}


class Profiles:
    def __init__(self, image, native, entries, bindings):
        self.images = (image, native)
        compiled, original = {}, {}
        for role, (symbol, address) in RUNTIMES.items():
            found = {e['address'] for e in entries if e['segment'] == 1 and e['symbol'].casefold() == symbol}
            if len(found) == 1:
                at = next(iter(found))
                if bindings.get(at) == address:
                    compiled[role], original[role] = at, address
        self.runtimes = compiled, original
        self.bounds = lru_cache(maxsize=256)(self._bounds)
        self.options = lru_cache(maxsize=512)(self._options)

    def _options(self, ca, high):
        if not 0 < high-ca <= 32768:
            return ()
        raw = image_bytes(self.images[0], ca, high-ca)
        possible = []
        if b'\xff\x24' in raw:
            possible.append(switch)
        if b'\x55\x68' in raw and {'finally','any','done','raise'} <= self.runtimes[0].keys():
            possible.extend((frames, early_finally, compiler_tail))
        return tuple(possible)

    def _bounds(self, module, side, entry, high):
        runtime = self.runtimes[side]
        if module is switch:
            runtime = (runtime['finally'],) if 'finally' in runtime else ()
        try:
            code, shape, _, fields = module.bounded(self.images[side], entry, high, runtime)
            return code, shape, fields
        except (LinkFailure, KeyError, IndexError):
            return None

    def resolve(self, ca, high, va, native_high, known, lookup, minimum, eligible, declaration):
        for module in self.options(ca, high):
            left = self.bounds(module, 0, ca, high)
            if left is None or len(left[0]) < minimum or not eligible(len(left[0])):
                continue
            right = self.bounds(module, 1, va, native_high)
            if right is None or len(left[0]) != len(right[0]) or left[1] != right[1]:
                continue
            code, _, fields = left
            raw, _, targets = right
            source = declaration(len(code))
            trial = dict(known)
            missing = []
            witnesses = []
            if module is switch:
                options = {key: (r['finally'],) if 'finally' in r else ()
                           for key,r in zip(('compiled_finally','native_finally'), self.runtimes)}
            else:
                options = dict(zip(('compiled_runtimes','native_runtimes'), self.runtimes))
            while True:
                try:
                    proof = module.prove(code, ca, self.images[0], raw, va, self.images[1], trial, **options)
                    if module.replay(code, ca, self.images[0], va, proof) != raw:
                        raise ValueError('Different replay for '+module.PROFILE)
                    break
                except LinkFailure as exc:
                    match = re.search(r'unbound_operand_(0x[0-9a-f]+)_(0x[0-9a-f]+)_(\d+)$', str(exc))
                    if not match:
                        raise
                    a, b, offset = int(match[1],16), int(match[2],16), int(match[3])
                    matches = [f.kind for f,g in zip(fields,targets)
                               if f.offset == g.offset == offset and (f.target,g.target) == (a,b)]
                    if len(matches) != 1 or a in trial:
                        raise ValueError('Conflicting operand identity') from exc
                    trial[a] = b
                    identity = lookup(a,b,matches[0])
                    if identity:
                        witnesses.append(identity)
                    else:
                        missing.append((a,b,matches[0]))
            row = dict(size=len(code), declaration=source, missing=missing, profile=module.PROFILE)
            if witnesses:
                row['operand_witnesses'] = witnesses
            if missing:
                return dict(row, status='blocked')
            return dict(row, status='ready', proof=proof, code=code.hex(), native=raw.hex(),
                        compiled_upper=high, native_upper=native_high,
                        compiled_fields=[vars(f) for f in fields], native_fields=[vars(f) for f in targets])
        return None
