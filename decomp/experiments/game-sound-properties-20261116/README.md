# Game sound handle and source properties

Thirty-three complete Pascal script callbacks add 913 unique indexed bytes.
The pinned Delphi 7 compile, actual MAP, complete source/native CFG, native
index extents, borrowed view sizes, strict native binding identities, exact
replay and exclusive interval ownership are checked by `verify.py`. Native
sound engine methods, local exception stubs and source VMTs earn no credit.

The borrowed handle points to a native-owned sound source at `+18` and holds
the pause flag at `+32`. The source view describes group, priority, volume,
distance, cone, loop, frequency and radius fields through `+54`. The getter
and setter bodies check only the handle for null; the source pointer must be
valid under the native allocation contract. `Loop` means a source loop count
greater than one; the setter maps Boolean to native counts 2 or 1. The code
does not claim owning allocation, teardown or natural playback behavior.

Run `python decomp/experiments/game-sound-properties-20261116/verify.py`
through shared claim/run. Full EXE and edited behavior are separate stages.
