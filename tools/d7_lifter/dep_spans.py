"""Typed-symbol spans of `dep_<native VA>` globals of a compiled probe/round image, for the strict prover's
`typed_symbol_span` evidence (address_link.prove_body / d7_case_link.prove `spans`).

A recovered unit declares a referenced native global as `var dep_<VA>: <type>`; the binding pins the variable's start
to the native start. A body that reads an interior field (a record field, the high dword of a Double, an element of a
static array) addresses `start + k`, which only the span evidence binds: the compiled target must lie inside one
compiled span at offset k (with its access width) and the native target must be the native start + k. The compiled
span is the variable's MAP address up to the next MAP symbol of the same segment, at most 256 bytes; the code
segment is never spanned.
"""
import re

LIMIT = 256
_DEP = re.compile(r'[\w.]+\.dep_([0-9A-F]{8})$', re.I)


def dep_spans(entries):
    data = sorted((q['address'], q['segment'], q['symbol']) for q in entries if q['segment'] != 1)
    out = []
    for j, (address, segment, symbol) in enumerate(data):
        m = _DEP.match(symbol)
        if not m:
            continue
        following = next((b for b, s, _ in data[j + 1:] if s == segment and b > address), address + 16)
        out.append(dict(rebuilt=address, native=int(m.group(1), 16), size=min(following - address, LIMIT)))
    return out
