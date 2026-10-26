# GLScene five-group stage, 25 October 2026

Audited 127 previously unaccepted single-address survey candidates. **93 full Pascal
bodies / 3,939 indexed bytes** are installed in recovered/project.json. 22 full-proof
refusals and 12 selection/ownership exclusions are retained in candidate-audit.json;
none is installed or counted. The library's full method population is not 127.

The next module increment includes scene hierarchy/transform queries, vector lists,
texture/material properties, seven state-cache functions and six connectivity bodies.
See [module contract](../../recovered/pascal-glscene-scene/README.md) and
[the installed API](../../recovered/pascal-glscene-scene/API.md).

pass08 holds complete accepted/rejected instruction boundaries and strict
relocation proofs. `reference/*/catalog.json` records survey symbol tuples and
operand positions, with hashes of the original probe DLL/MAP. Upstream originals
are reconstructed from the working source by explicit inverse edits in
source-origins.json; original/adapted hashes are checked before use.
selection.json preserves overload/source-line evidence and archive/source hashes.
native-evidence.json pins all 127 original bodies and index intervals.
No source credit is awarded for whole carriers, ASM, startup or helper boundaries.

native-adaptations.json records the one explicit T-coordinate source change.
The only other adaptations are flat include paths and C- carrier assertion metadata;
selected IFOPT R+ asserts are inactive under the pinned R- build. Core checker is
unchanged. Pointer cells require full typed pointees or self-identifying VMTs and
independent native class metadata, not merely equal zero bytes.

Owned CPU fixtures cover 44,820 checks across 0.9.1 and the adapted 2003 source.
They test list values/capacity/normalize/translate/append, sorting key/object pairs,
scene child/index/local/world coordinates, direction/up, angles, matrix address and
S/T mapping. 0.9.1 lacks TByteList/MatrixAsAddress: its fixture uses integer storage
and copied local matrix; the 2003 fixture exercises the actual byte/matrix APIs.
The native renderer, OpenGL context/state changes and engine lifetime are not tested.
Fixtures use historical helpers; their source recovery is not inferred from tests.

After setup/sync and your own claim:
```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-scene-batch-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
```
The fresh verifier recompiles all candidates, rechecks refusals and the exact
installation whitelist, and reruns owned CPU fixtures from a new directory.
Native byte matching is verified without starting the game.

## Source-only repository layout

Editable Pascal and required Delphi dependencies live in `decomp/recovered/`.
This directory retains scripts, fixture sources, upstream provenance, native
evidence, installation bindings and the final complete proof reports. Repeated
source copies, probe DLLs, DCUs, MAPs, compiler logs and intermediate build archives
are not repository inputs. Fresh verification compiles probes and detailed MAPs
in ignored `.local` scratch directories and repeats the complete native byte,
CFG, source-line, relocation and ABI checks. The final proof reports are unchanged.
Full EXE byte matching and source coverage are unchanged; no game launch is needed.
