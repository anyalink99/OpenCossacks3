# State machine neighboring callbacks

Four callbacks for object state-machine handles and state handles are installed
as editable Pascal in the main mixed project. They yield 257 unique indexed
bytes with exact source/MAP/CFG/ABI/link replay proof. The two object lookups
preserve both race-name and race-index routes, including the zero-handle path.

The class views are borrowed. Race, object definition, property, machine, and
state objects and their VMTs remain native owned. The local exception bodies
of their method declarations are compile-only boundaries, never installed or
counted as source. Do not allocate or free these borrowed views. The two
neighboring state-creation callbacks need separate ownership and constructor
analysis and are outside this installed layer.

After editing, run the experiment verifier through `tools/recovery.py run`
under a claim, then build the full mixed EXE per CONTRIBUTING.md. A changed
callback needs an owned runtime fixture before its behavior can be claimed.
The full EXE and edited behavior checks for this increment are pending. To
remove the remaining original-image dependency, recover the native handle
validation, race lookup and state machine methods and data ownership.
