"""Version 1 typed-symbol spans of declared globals named in a round's targets.json (d7-declared-global-spans-v1).

tools/d7_lifter/dep_spans.py gives the strict proof (address_link.prove_body and the link profiles taking `spans`) one
span per `dep_<VA>` global, so a body that reads an interior field (`dep_008FAB90.F8`, `dep_008F7010[1]`) addresses
`start + k` with `typed_symbol_span` evidence. A source revision that declares the global under a real or descriptive
name (owner decision Q-DATA9-1: `FrameRecord: TG32 = (..)`) binds the start through targets.json
(`pinned_symbol_binding`), but its interior fields stayed unresolved.

This module applies exactly the dep_spans rule (COORDINATOR Q-DATA11-2, an extension of dep_spans) to declared
globals instead of `dep_` names:
* only targets.json keys whose MAP symbol occurs exactly once and lies in a non-code segment (segment 1 is never spanned);
* `dep_<VA>` names are left to dep_spans (no second span for them);
* compiled span = the MAP address up to the next MAP symbol of the same segment, at most dep_spans.LIMIT (256) bytes
  (address + 16 when no symbol follows, as dep_spans); native span start = the targets.json VA.
The prover keeps its own span checks (target inside one span at offset k with its access width, native = start + k).

`declared_extents` gives the same globals to d7_array_low_bound / d7_dep_span_extent in their `extents` form (an array
with a non-zero low bound addressed below its start, `array[1..14] of Integer` read as `[reg*4 + @A - 4]`), so those
binders apply their unchanged conditions (the start bound to the native start, the same distance below it) to a
declared global as to a `dep_<VA>` one.
"""
import re

LIMIT = 256
PROFILE = 'd7-declared-global-spans-v1'
_DEP = re.compile(r'[\w.]+\.dep_([0-9A-F]{8})$', re.I)


def declared_spans(entries, targets):
    count = {}
    for q in entries:
        count[q['symbol']] = count.get(q['symbol'], 0) + 1
    data = sorted((q['address'], q['segment'], q['symbol']) for q in entries if q['segment'] != 1)
    out = []
    for j, (address, segment, symbol) in enumerate(data):
        if symbol not in targets or _DEP.match(symbol) or count[symbol] != 1:
            continue
        following = next((b for b, s, _ in data[j + 1:] if s == segment and b > address), address + 16)
        out.append(dict(rebuilt=address, native=int(targets[symbol]), size=min(following - address, LIMIT)))
    return out


def declared_extents(entries, targets):
    """[(compiled start, native start, size)] of the same declared globals for d7_array_low_bound / d7_dep_span_extent
    (their `extents` rule for `dep_` names: MAP address up to the next symbol of the segment; the last symbol of its
    segment has no known extent and is left out)."""
    count = {}
    for q in entries:
        count[q['symbol']] = count.get(q['symbol'], 0) + 1
    data = sorted((q['address'], q['segment'], q['symbol']) for q in entries if q['segment'] != 1)
    out = []
    for j, (address, segment, symbol) in enumerate(data):
        if symbol not in targets or _DEP.match(symbol) or count[symbol] != 1:
            continue
        following = next((b for b, s, _ in data[j + 1:] if s == segment and b > address), None)
        if following is None:
            continue
        out.append((address, int(targets[symbol]), following - address))
    return out
