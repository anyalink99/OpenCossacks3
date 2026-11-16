# Game state-machine script handlers

`StateMachineHandles.pas` exposes eight recovered script callbacks for clearing
machine state, querying arguments and executing a named state. `StateProbe.dpr`
keeps their actual Pascal symbols for the reproducible pinned Delphi compile.
The view describes only the first 32 bytes of a live native state machine. Its
runtime, handle lookup, argument list, state execution and clear methods remain
native-owned. Never allocate, free, or copy this borrowed view as an owning
record. Exception lifetime for temporary owner-tag replacement has not been
proved; the exact native body also restores it only on normal return.

Editing the callback logic is supported in Pascal. Reproduce the exact source
proof with the experiment verifier, then build the complete mixed EXE per
CONTRIBUTING.md. Before claiming changed behavior, exercise the edited state
callback in an isolated script fixture or owned runtime. Those edit and
behavior checks remain pending. Removing the original image dependency next
requires owning the state runtime, validator and native machine/list methods;
their ABIs and lifetimes must be proved before replacing those boundaries.
