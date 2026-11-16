# Game ambient sound script properties

Twenty-three complete Pascal callbacks add 531 unique indexed bytes. All were
freshly compiled with the pinned Delphi 7 profile and checked against full
compiler/native CFGs, MAP owners, the fixed native index, borrowed view size,
strict native binding identities, exact instruction replay and exclusive
interval ownership. `api.json` selects only installed callback bodies; the
native thread methods, exception stubs and source VMT earn no source credit.

The borrowed thread view covers flags at `+10..+13`, priority/delay at `+14`,
volume at `+18`, frequency at `+1C`, and range state at `+30..+39`. The +14
slot is a variant of integer priority and Single delay. Range callbacks use a
typed borrowed parameter to preserve the original register allocation. The
playing getter leaves its result undefined for a null thread, as in the native
body; callers must not infer a default Boolean from that path. Setter methods
remain named native boundaries, and the live thread's allocation/lifetime
remains native-owned.

Run `python decomp/experiments/game-ambient-sound-20261116/verify.py` through
shared claim/run. The current full-image checkpoint and edited behavior are
separate stages.
