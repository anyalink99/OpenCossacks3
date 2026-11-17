# Debug callback bridge retry — deferred, zero credit

The fresh accepted59-byte watcher constructor established the register/stack
argument order used by these callers. That was a new independent fact after
the November16 failed bridge probes, and justified this bounded retry.

Native DebugPoint0051D010 has179 bytes / RET16; DebugEnter0051D0C4 and
DebugLeave0051D174 have175 bytes / RET8 each. All three lie outside the fixed
historical function index. Their complete two-finally-frame native CFGs were
already independently bounded; native-evidence.json preserves that research.

Fresh stdcall Pascal with the confirmed constructor emits175/171/171 bytes.
The native version captures Block in EBX before GetDebugger and restores EBX
at return; the source retains its stack home and reloads it later. One targeted
const Block correction did not change these sizes or resolve the proof.
No further register-allocation permutations were attempted. All three bodies
remain deferred; neither their source nor the529 native identity bytes are
installed or credited. The checkers were unchanged.

Drafts remain here, outside recovered. build.py can reproduce the rejected
const probe under a fresh claim; it cannot install anything. Both source,
DLL/MAP and disassembly snapshots live in the owned local archives. The first
source snapshot was checked against its report hash and reconstructed by
reversing the single known const edit where necessary; snapshot-note.json
states that explicitly. Runtime and source-edit stages were not executed.

The mechanism remains useful research: two separate GetDebugger interface
temporaries are finalized together, an inner finally frees the watcher, and
the callback slots are+0C/+10/+14. A future retry requires an independent fact
about the original parameter/local declaration or compiler lifetime rules.
