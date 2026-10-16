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
processes stop. Installed game files are untouched. Boundary checks and the
height restriction are temporarily disabled for the deterministic full callback
test, then restored. This confirms **explicit full callback/state progression**;
it does not prove spontaneous game-timer updates, a loaded map or rendered pixels.

The callback itself is a separately identified 664-byte, currently unindexed
body. Its recovery would improve the module but cannot increase indexed coverage.
The remaining coverage goal needs **14,959** new unique indexed bytes. Recovery
will focus on camera updates, parameters, serialization and real scene/geometry
dependencies; after crossing 44,959 bytes no new candidates will be selected.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/camera-module-20261016/verify_edit.py
python -m unittest discover -s decomp/toolchain/c3 -p test_*.py
python decomp/toolchain/c3/source_coverage.py --output decomp/.local/coverage.json
python decomp/experiments/camera-module-20261016/native_runtime.py --edited-project decomp/.local/my-camera
```

The native harness expects the edited project to contain `build/cossacks.cubic.exe`
and `camera-edit-report.json`; argument paths to this script use the caller's
working directory. Mixed-build CLI paths instead start at `decomp/`.
Usage snapshots retain the account-wide weekly window and quantization limits;
start was 15%, integration checkpoint displayed 16%. No exact per-model cost or
whole-game forecast is inferred.
