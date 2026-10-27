# Object graph stage 1, batch 01

Scope: 60 complete castle/wall graph functions, 7,209 Pascal bytes = 6,881 indexed
plus 328 outside the fixed index. This is the first related slice of stage 1.
`selection.json` fixes the whitelist; deferred geometry functions are not credited.
The enclosing map loader was already accepted; this batch adds its castle-graph
child serializer and reference reconstruction.

`build.py` compiles with pinned Delphi/DCU settings in a short temporary directory.
Each compiler body has a distinct detailed MAP owner and a complete reachable CFG.
Native indexed ownership and strict finally/constructor bounds establish native
extent independently of compiler size. `prove_body` checks the full body without
instruction masking. Class name/parent/size facts establish native VMT bindings;
source VMTs are never copied. Named RTL ABI spans are checked separately and earn
no source credit. `proof.json` archives original and compiled bytes, instruction
sizes, complete graphs, address patches, class facts and retained boundaries.

`result_finally_bounds.py` is an additive local D7 profile for a result in ESI.
It preserves the frozen ordinary-finally grammar and adds only the exact `mov eax,
esi` epilogue form; registration, runtime thunks, cleanup returns, relocations,
closed CFG and frame counts remain strict. Existing checkers and old proofs have
not changed. Negative cases reject every truncated accepted body and damaged
runtime/frame/return boundaries. This profile does not normalize machine code.

`verify.py` recompiles and reruns the owned `GraphChecks.dpr`; the frozen result
contains 86 positive checks and 66 rejection checks. It also checks stock ABI spans
and current manifest/source pins. `inputs-sha256.json` pins explicit source,
verifier and final evidence paths; generated compiler files are excluded.

`baseline.json` records the whole main EXE byte comparison. `edit-demo.json` records
the owned naming edit, full EXE diff scope and the changed behavior fixture.
The demo command builds a separate ignored `decomp/.local/` copy and preserves it.
No game process, Steam, installed assets, mods or user profiles are involved.

Reproduce through the claimed guarded workflow using the commands in the
[module guide](../../recovered/pascal-castle-graph/README.md). `--freeze` is a deliberate
maintainer step for reviewing a new proof, not an alternative to verification.
Only source, scripts, final JSON evidence and documentation belong in commits.
