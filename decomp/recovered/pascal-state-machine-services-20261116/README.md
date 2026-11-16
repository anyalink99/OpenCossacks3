# Game state-machine services

`StateMachineServices.pas` recovers twelve script callbacks for file names and
loading, current state, variable transfer to/from parser and stack, argument
keys and records, and library checksums. `ServiceProbe.dpr` keeps the Pascal symbols for a
reproducible Delphi 7 compile. The types are borrowed views over native-owned
objects, lists and strings. Never construct or destroy them as source-owned
objects, or copy the views as records. The native runtime, handle lookup,
parser/stack operations and list methods remain explicit boundaries; their
local exception bodies compile call identities but are not installed.

The source permits editing the callback logic. Run the experiment verifier for
the exact baseline, then build the complete mixed EXE per CONTRIBUTING.md and
exercise a changed callback in an isolated script fixture or owned runtime
before claiming changed behavior. Those edit/behavior stages are pending.
Removing the remaining original image dependency requires source ownership
for the runtime, parser, state machine and list methods, including managed
string lifetime, before replacing the retained boundaries.
