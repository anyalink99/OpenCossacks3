# Camera as an editable module in the main build

Two separate targets: practical main-build camera editing and at least 1.500%
unique indexed Pascal coverage. See [project direction](../../../DEVELOPMENT_DIRECTION.md)
and [editing guide](../../recovered/CAMERA.md).

Integration checkpoint `d56bc2e`: the main manifest consumes 38 additional
camera bodies (one of the 39 proved entries was already installed). The whole
EXE matches the pinned original. Production source moved from 17,572 to 25,152
indexed bytes, while total unique source coverage stayed **30,000 / 2,997,258 =
1.000914836%**. Integration earns no new total credit.

Editing checkpoint: the normal `mixed build --allow-changes` path supports
camera code with changed sizes, x87 arithmetic and read-only scalar constants.
The strict original graph profile is unchanged. Edited SEH/managed data,
indirect control flow, absolute writes, undeclared callees and public ABI changes
reject. Old tails and loader fixups stay valid; the new payload receives explicit
HIGHLOW entries. The runtime verifier reconstructs all declared changes and
rejects unrelated changes elsewhere in the image.

The representative main-source edit replaces cosine easing with **t³**.
`UpdateCameraMovement` grows **488 → 538 bytes**. All other 37 newly installed
camera bodies remain exact. `edited-demo/` freezes the source, carrier DLL/MAP,
full mixed image, placement/loader-fixup proof and source/archive hashes.
`verify_edit.py` freshly recompiles this source and reconstructs the complete
edited EXE exactly. No recovery credit is assigned to the intentional edit.

All **114 toolchain tests** pass, including seven camera backend controls for
public ABI, undeclared calls, interior entries, absolute stores, relocation
ownership and static image provenance.

`native_runtime.py` tests both full main mixed builds in separate owned game
processes. Every engine call runs on the window thread. With 600 ms duration and
explicit 150 ms steps of the full camera callback `007A6430`, the actual target
transform follows the source edit:

| Seconds | Baseline cosine X | Edited cubic X |
| ---: | ---: | ---: |
| 0 | 0 | 0 |
| 0.15 | 18.7451668 | 2.00000024 |
| 0.30 | 64.0000076 | 16.0000019 |
| 0.45 | 109.254837 | 54.0000076 |
| 0.60 | 128 | 128.000015 |

Both stop and keep the endpoint. The test also checks the interpolation
component separately. Preset counts and settings are restored; both owned
processes stop. Later audit found that the game rewrote shared mod configuration;
see the runtime follow-up below. Boundary checks and the
height restriction are temporarily disabled for the deterministic full callback
test, then restored. This confirms **explicit full callback/state progression**;
it does not prove spontaneous game-timer updates, a loaded map or rendered pixels.

The frame recovery checkpoint `frame10/` adds **15 complete bodies / 9,204
indexed bytes**, with a further **664-byte callback outside the fixed index**.
The VMT, IDR and complete CFG independently identify the callback; the historical
reason for its index omission is unknown. The index is known to be incomplete.
Its later audit/versioning is a separate task; the current target keeps the
original denominator.

The new main layer `pascal-camera-frame/CameraFrame.pas` owns the callback,
free/elastic movement, marked/dynamic following, terrain height restrictions,
parameter interpolation and two lexical timer helpers. Only accepted roots are
installed; compiler-only boundary placeholders never enter the game.
`frame-archive.json` pins source/carrier/proofs; `verify_frame.py` recompiles and
replays all 15 proofs. The main whole EXE remains byte-exact. **163 fixture
checks** exercise offsets, dynamic and marked following, timer boundaries,
free/elastic movement and bounds; terrain/vector dependencies are named fixtures.
They do not claim renderer or spontaneous game-frame verification.

Final recovery checkpoint `frame29/`: **20 complete bodies / 14,982 indexed
bytes**, plus the same 664-byte unindexed callback. This adds terrain/object height,
polygon projection, boundary hull/expansion and timed movement with rotation.
`frame-final-archive.json` preserves the final source/carrier/proofs alongside the
unchanged earlier `frame10/` archive. `verify_frame.py` replays all 20 proofs;
**219 fixture checks and five negative proof/coverage controls pass**. The full
main EXE is byte-exact with 854 production Pascal bodies / 40,134 indexed bytes.

Total source is **936 unique bodies / 44,982 indexed bytes = 1.500771705%**.
Full proved bytes are 45,676; the 694 outside-index bytes are excluded. The target
44,959 is crossed by the complete 2,223-byte boundary-expansion body. **No new
recovery candidates are selected after this checkpoint.** The fixed denominator
has not changed. `coverage-final.json` is the deduplicated ledger. Usage displayed
17% at the threshold versus 15% at start, same weekly window/reset. This is a
visible account-wide +2 percentage points, not exact per-model token cost.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/camera-module-20261016/verify_edit.py
python decomp/experiments/camera-module-20261016/verify_frame.py
python decomp/experiments/camera-module-20261016/frame_behavior.py --artifacts decomp/.local/frame-fixture-replay
python decomp/experiments/camera-module-20261016/test_frame_evidence.py
python -m unittest discover -s decomp/toolchain/c3 -p test_*.py
python decomp/toolchain/c3/source_coverage.py --output decomp/.local/coverage.json
python decomp/experiments/camera-module-20261016/native_runtime.py --edited-project decomp/.local/my-camera --assets decomp/.local/owned-assets
```

The native harness expects the edited project to contain `build/cossacks.cubic.exe`
and `camera-edit-report.json`; argument paths to this script use the caller's
working directory. Mixed-build CLI paths instead start at `decomp/`.
Usage snapshots retain the account-wide weekly window and quantization limits;
start was 15%, integration checkpoint displayed 16%. No exact per-model cost or
whole-game forecast is inferred.

Runtime follow-up after final integration: rebuilding the current full main project
reproduces both earlier A/B image hashes exactly. A first new run timed out;
one justified retry with 30 s startup confirmed the baseline's real callback
sequence again, while the cubic launch reported no main window (`error=8`).
The user observed a script-compile warning after installing a new mod. This is
consistent with an environment failure, but no exact offending script/mod/line
was identified: logging was disabled. Both owned processes stopped.
The failed reports are preserved separately from the earlier successful A/B
archive. No further launch loops were made.

`runtime-environment-audit.json` pins the installed script/mod inventory at the
failure; `runtime-environment/mods.ini` preserves the observed configuration.
Five Workshop mods were enabled, two local mods disabled. Earlier packages
shared `mods` and `scripts` through junctions, and the engine itself rewrote the
shared `mods.ini`. Therefore those historical tests do **not** prove that every
installed configuration file remained unchanged. Our tools did not disable mods
or restore the shared file. The precise script-compile cause remains unknown.

Future launch paths require a full **owned asset snapshot**; mutable scripts,
mods and INI files are copied, logging enabled only in the package, and a separate
owned profile selected. A mod-free profile changes only the owned `mods.ini`.
An enabled mod profile requires separate review and is rejected by the automatic
native harness. No additional native run was made after this isolation change.
