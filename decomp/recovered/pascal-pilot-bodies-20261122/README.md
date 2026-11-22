# October pilot bodies

80 small game-code routines first proved by the October 2026 pilots, installed
from their original Pascal. Each `PilotBody<VA>.pas` holds one `sub_<VA>` body;
names and prototypes are the pilots' hypotheses, not original declarations.

`dep_<VA>` routines and the few named stubs (`GetRoot`, `GetPool`, ...) are
native call boundaries declared in
`decomp/experiments/pilot-bodies-20261122/targets.json`. Their bodies are empty
placeholders that only compile the call; the installed code calls the original
native routine. Pointer arithmetic over `PData`/`PInts` views describes borrowed
native memory: never allocate or free through these types.

Do not edit these files by hand to change provenance: `prepare.py --check`
compares them with the pinned pilot sources. A behavior edit is supported in
principle but needs a new strict proof, a full EXE check and a runtime check;
that stage is pending. Removing the remaining original-image dependency needs
source ownership of each declared boundary target.
