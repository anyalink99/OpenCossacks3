# Game script array scalar operations

Seven complete Pascal callbacks add 404 unique indexed bytes. The pinned
Delphi carrier, MAP, complete source/native CFG, native index extents, three
borrowed class sizes, strict named native bindings, exact replay and exclusive
interval ownership are checked by `verify.py`. Native array method bodies and
the script root accessor remain boundaries with no source credit.

The native-owned script root holds an integer array at `+54` and an affine
vector array at `+58`. Their counts are at `+0c` and `+08` respectively.
Callbacks validate index bounds before delete, lookup, assignment or swap.
The integer-array count callback grows through native `AddMany` and shrinks
through native `DeleteRange`; it does not own storage or element lifetime.

The first nine-function probe deferred `ArrayDeleteItemsByRange` at `006C374C`
and `ArraySwapValues` at `006C3680`. Native code loads the first index into
EBX before the second into ESI, while the inspected source shape does the
reverse. A nested-if source correction also failed exact proof. These two
functions are absent from this layer and their VA claims were released.

Run `python decomp/experiments/game-script-arrays-20261116/verify.py` through
shared claim/run to reproduce the source proof. Full EXE and edited behavior
are separate pending stages.
