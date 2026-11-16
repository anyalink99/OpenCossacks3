# Ambient sound handle services

Two complete Pascal callbacks add 97 unique indexed bytes: find an ambient
thread by name, and select its active sound by name. The pinned Delphi carrier,
MAP, complete source/native CFG, native index extents, borrowed ambient thread
VMT size, strict native binding identities, exact replay and exclusive interval
ownership are checked by `verify.py`. Five called native methods and the script
root accessor remain external boundaries with no source credit.

The script root owns the submanager pointer at `+4c`; the ambient thread points
to its native-owned sound collection at `+08`. The callbacks do not own these
objects or their lifetime. Selection returns false for a null thread or
unknown name; otherwise it calls the native active-sound method.

The initial six-function probe deferred `SndGetOrCreateAmbientThread` at
`006BB324`: the native compiler holds the name in EBX, whereas the inspected
source form reloads it from the argument stack. Three 31-byte wrappers at
`006BB510`, `006BB530` and `006BB550` similarly hold the thread in EBX;
the direct source form uses EAX, and an explicit result initializer changes
instruction order. They were removed from the installed layer and their VA
claims released. A future attempt needs a newly evidenced source shape.

Run `python decomp/experiments/game-ambient-handles-20261116/verify.py` through
shared claim/run to reproduce this source proof. Full EXE and edited behavior
are separate pending stages.
