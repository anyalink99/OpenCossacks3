# Script array vectors and ordering

Four complete Pascal callbacks add 624 unique indexed bytes: affine-vector
lookup/pop and integer-array flip/sort. The pinned Delphi carrier, MAP,
complete source/native CFG, native index extents, three borrowed class sizes,
strict named native bindings, exact replay and exclusive interval ownership
are checked by `verify.py`. Native vector methods and the script root accessor
remain boundaries with no source credit.

The native-owned script root holds integer and affine-vector arrays at `+54`
and `+58`. A vector is three Single values returned to caller-owned output
parameters. Flip swaps elements from both ends. Sort compares every later
element against the current element; `Grow=True` swaps on `<` (descending
integer order), while `Grow=False` swaps on `>` (ascending order). The
Pascal `TIntData` bound is only a compile-time pointer view; it does not
establish an owning allocation or native capacity.

The first six-function probe deferred vector push `006C33FC` and indexed set
`006C3460`. Their native code preserves the local vector address around the
root accessor call; the inspected source form computes it afterward, leaving
each carrier body two bytes short. Changing the borrowed method parameter
from `const` to `var` did not change this order. Their VA claims were released.

Run `python decomp/experiments/game-array-vectors-20261116/verify.py` through
shared claim/run to reproduce this source proof. Full EXE and edited behavior
are separate pending stages.
