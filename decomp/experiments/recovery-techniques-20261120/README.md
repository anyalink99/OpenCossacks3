# Local Evaluation of Five Techniques

This series uses saved carriers, previously accepted proofs, and two standalone
Delphi test programs. Commands operate on copies and local Git objects. The
accepted ledger and strict verification rules remain unchanged.

## 1. Searching Accepted Witnesses

The index holds 5,846 entries from pinned revision `a8a21f9d`. Keys include both
DLL address and native address. Lookup returns references to accepted bodies,
and replay verifies MAP, both body bytes, and full replay before emitting a pair.
On `TScreen.Create`, lookup found two operands in separately accepted `TScreen.Destroy`.
An earlier snapshot had zero matching witnesses. The final 342-byte proof matched.
Shifting either pair to address `+4` caused rejection. For `SetDown`, the saved
DLL/MAP also reproduced the full 94-byte proof.

Median time across six queries over two bindings with replay was 104.11 ms by
linear scan vs. 103.47 ms with the index (inventory already loaded before timing).
Index construction took 0.82 ms. No meaningful speedup was confirmed on this
sample. [Witnesses and refusals](witnesses.json)

## 2. Signatures and Confirmed Neighbors

Masking replaces only parsed address fields outside the body; masked bytes are
distinguished from literal zero. Comparison requires full decoding of the MAP
boundary. Hints factor in identical import thunks, unique matching bodies without
external operands, and identical read-only data. Matching by shape and these links
carries hint status only.

| Hard sample of 20 queries and 60 candidates | Correct match in top-5 | No result |
| --- | ---: | ---: |
| Previous heuristic | 12 | — |
| Saved BSim | 20 | — |
| Exact signature | 0 | 20 |
| Masked instruction similarity | 7 | 13 |
| Instructions plus links | 7 | 13 |

The hard sample explicitly excludes cases that matched under old address
normalization. A separate set of 20 near-identical bodies was chosen by another
rule: MAP address changed while old normalization gave the same hash. The exact
index found **17 of 20** in a library of 80 names, leaving three unanswered with
zero false top-1 matches. Preparing both images and the index took 7.60 s; median
lookup in the built table was 5.15 µs without decoding. On a separate fixture,
two identical masks were separated by a confirmed callee body while numeric
constants stayed intact. BSim remains the primary search for the hard sample.
[Candidate lists and results](signatures.json)

## 3. Stack Summary in Standard Diagnostics

`proof_diagnostics.py` reports EBP- and ESP-relative accesses, widths, callee-save
register pushes on entry, and `ret` stack cleanup, highlighting frame regions for
standard EBP prologues. Observation alone does not assign original slot types or
names. Summaries matched on accepted `SetDown`. Two archived refusals lack a
compiled side, leaving comparison partial. In tests, mutating slot width or stack
cleanup is detected without altering the verdict.
[Archived reports](stack.json)

## 4. Instruction-Bound Type Hints

In `SetDown`, a hint is recorded for reading `EAX` with values 0 and 1 at
`0x0045A629`. The JSON pins image, body, instruction, its bytes, and proof hash.
Two independent copies applied the hint identically; re-running changed nothing,
and manual notes survived conflicts. Mutations to image, instruction, register,
or proof were rejected. Verification operates on portable JSON; automatic Ghidra
write-back was outside this series.
[Hint](type-hints.json) · [Import controls](type-hint-checks.json)

## 5. Targeted Delphi Probes

On two small fixtures, exhaustive search over four known parameter pairs was
compared with pre-filtering by stack cleanup and overflow-check branch. Achieving
the same exact result, candidate compilations dropped from six to two and total
compile time from 0.200 s to 0.086 s. With identical stack layout, an extra
arithmetic operation failed exact comparison. This checks two Delphi shapes;
generalization to arbitrary refusals is unmeasured.
[Variants and controls](delphi-variants.json)

## Reproduction

From the repository root, run `run_chain.py` with the local recovery Python and
pass a new directory under `.local`. Requires saved carrier
`roadmap15-followup-pair/carrier-1` and the DLL/MAP pair from the BSim check in
`canonical-pe-cache-242d3222/artifacts`. For standalone portable hints, run
`python tools/recovery_type_hints.py HINTS --annotations JSON` (`--out` writes to
a new file).

## Comparing Two Routes Across Six Families

Snapshot `f9188d40` and locally saved Git refs are pinned in
[the plan](route-plan.json). The archived VCL142 refusal selector produced two
candidates and zero eligible under the standard checker profile. For comparison,
we used four pre-pinned `Controls` families and two `TScreen` bodies, all six
recompiled under one Delphi profile. Both routes shared one fresh DLL/MAP in each
of four alternating pairs.

In both routes, standard checks prepare known witnesses. On refusal, the current
route searches the same saved snapshot for a confirmed address pair; the indexed
route searches before the first probe. No witness from a body in the checked
group is permitted. Across both arms, all 16 strict proofs matched their saved
results.

| Median of four pairs | Current route | Indexed route |
| --- | ---: | ---: |
| Strict probes | 17 | 16 |
| Proven bytes | 2,905 | 2,905 |
| To first acceptance (preloaded inventory) | 2.823 s | 2.704 s |
| To last acceptance (preloaded inventory) | 4.026 s | 3.496 s |
| Proven bytes/h (preloaded inventory) | 2,598,081 | 2,992,685 |
| To last acceptance (with one-time inventory load) | 18.895 s | 18.365 s |
| Proven bytes/h (with one-time inventory load) | 553,470 | 569,450 |

Timings cover fresh compilation, DLL/MAP acceptance, witness lookup, and strict
verification. One-time loading of the two Git inventories took 14.870 s. With
preloaded inventory, speedup was 13.2% and appeared in three of four pairs. All
probe-count differences occurred in `TScreen.Create`, whose family median dropped
from 0.512 s to 0.341 s. The first body in the shared queue was identical in both
modes. [Per-family timings](route-results.json)

No stack or ABI failures occurred on these bodies. On a separate Delphi fixture,
an intentionally wrong ABI produced different stack cleanup: after refusal,
exhaustive search needed three extra compilations vs. one for targeted selection.
This control was counted separately from the 2,905 bytes. [ABI control](abi-control.json)

On a second disjoint DLL pair, the exact index found 15 of 20 near-identical
bodies, left five unanswered, and produced zero false top-1 matches. Hard search
remains with BSim. [Independent fast path](exact-fast-path.json)

The verified route suits replays with an already-loaded inventory. In this series
one family sped up thanks to two addresses from saved revision `a8a21f9d`, not
yet in local `main`. Default general search did not change. Results reflect
re-verification speed; source credit is zero.

To reproduce, pass `route-selector.json` and a new directory under `.local` to
`route_benchmark.py`. The script reads only pinned local Git objects and saved
archives.
